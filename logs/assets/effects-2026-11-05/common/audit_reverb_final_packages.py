"""Independently reproduce complete RV12/RV15/RV17 archives using saved timing data."""
from pathlib import Path
import argparse,hashlib,json,os,subprocess,sys,tarfile,tempfile
import numpy as np
ROOT=Path(__file__).resolve().parent.parent

def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def extract(archive,destination,prefix):
    seen=set()
    with tarfile.open(archive)as package:
        for member in package.getmembers():
            name=Path(member.name)
            assert member.isfile() and not name.is_absolute() and '..' not in name.parts
            assert name.parts[0]==prefix and member.name not in seen
            seen.add(member.name);target=destination/name;target.parent.mkdir(parents=True,exist_ok=True)
            target.write_bytes(package.extractfile(member).read())
    base=destination/prefix
    if (base/'source-sha256.json').exists():
        records=json.loads((base/'source-sha256.json').read_text())
        for name,expected in records.items():
            path=(base/name).resolve();assert path.is_relative_to(base.resolve());assert digest(path)==expected,name
    else:
        records=json.loads((base/'archive-members.json').read_text())['files']
        for name,expected in records.items():
            path=(base/name).resolve();assert path.is_relative_to(base.resolve())
            assert path.stat().st_size==expected['bytes'] and digest(path)==expected['sha256'],name
    return base,len(records)

def main():
    parser=argparse.ArgumentParser();parser.add_argument('families',nargs='+',choices=['rv12','rv15','rv17']);args=parser.parse_args();records=[]
    for family in args.families:
        original=ROOT/'reverb/results'/family;archive=original/'reproduction.tar.gz'
        with tempfile.TemporaryDirectory(prefix=family+'-full-independent-')as temporary:
            base,count=extract(archive,Path(temporary),family);data=base/'reverb/results'/family;execution=[]
            env=os.environ.copy();env['OPENBLAS_NUM_THREADS']='1';env['OMP_NUM_THREADS']='1'
            def run(command):
                result=subprocess.run(command,cwd=base,env=env,capture_output=True,text=True)
                execution.append({'command':['python3'if p==sys.executable else p for p in command],
                    'exit_code':result.returncode,'stdout':result.stdout.replace(str(base),'<extracted>'),
                    'stderr':result.stderr.replace(str(base),'<extracted>')})
                assert result.returncode==0,result.stderr
                print(family,command[-1],'passed',flush=True)
                return result.stdout
            if family=='rv12':
                run(['rustc','--edition=2024','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16','reverb/output_buffer/main.rs','-o','reverb/output_buffer/effects'])
                validation=json.loads(run(['reverb/output_buffer/effects','validate']))
                assert validation==json.loads((data/'validation.json').read_text())
                run([sys.executable,'reverb/output_buffer/report.py'])
                metrics=['validation.json','summary.json'];arrays=[]
            elif family=='rv15':
                # The five explicit commands in REPRODUCE-SAVED.md preserve the
                # original measured-binary provenance across the new build.
                run(['cp','reverb/parametric_matrix/manifest.json','manifest-rv15-measured.json'])
                run(['sh','reverb/parametric_matrix/build.sh'])
                run([sys.executable,'reverb/parametric_matrix/analyze.py'])
                rebuilt=digest(base/'reverb/parametric_matrix/effects')
                run(['mv','manifest-rv15-measured.json','reverb/parametric_matrix/manifest.json'])
                run([sys.executable,'reverb/parametric_matrix/report.py'])
                metrics=['validation.json','conditions.json','metrics.json'];arrays=['curves.npz']
            else:
                run(['sh','reverb/block_schedule/build.sh'])
                run([sys.executable,'reverb/block_schedule/analyze.py'])
                run([sys.executable,'common/audit_rv17_performance.py'])
                assert json.loads((data/'performance-audit.json').read_text())['status']=='passed'
                run([sys.executable,'reverb/block_schedule/report.py'])
                metrics=['validation.json'];arrays=['selected-waveforms.npz']
            for name in metrics:assert json.loads((data/name).read_text())==json.loads((original/name).read_text()),name
            audio=[]
            for name in arrays:
                with np.load(data/name)as actual,np.load(original/name)as expected:
                    assert set(actual.files)==set(expected.files)
                    for key in actual.files:
                        a,b=actual[key],expected[key]
                        assert a.dtype==b.dtype and a.shape==b.shape and a.tobytes()==b.tobytes(),(name,key)
                    audio.append({'file':name,'arrays':len(actual.files),'dtype_shape_bytes_identical':True})
            figures=[]
            for path in (original/'figures').glob('*.png'):
                assert digest(data/'figures'/path.name)==digest(path),path.name
                figures.append({'file':path.name,'sha256':digest(path)})
            title='Effects-Reverb-'+family.upper()+'-2026-11-05.md'
            assert (base/'reverb/manuscripts'/title).read_bytes()==(ROOT/'reverb/manuscripts'/title).read_bytes(),title
            if family=='rv12':assert (data/'statistics.md').read_bytes()==(original/'statistics.md').read_bytes()
            record={'family':family,'status':'passed','archive_sha256':digest(archive),'source_members_verified':count,
                    'commands':execution,'metric_json_equal':metrics,'arrays':audio,'figures_byte_identical':figures,'manuscript_byte_identical':True,
                    'scope':'Safe extraction and every member SHA, a new build, all acoustic validations, saved-result plots and report; performance timing is not repeated.'}
            if family=='rv15':record['rebuilt_binary_sha256']=rebuilt;record['saved_measured_manifest_restored']=True
            (original/'full-archive-audit.json').write_text(json.dumps(record,indent=2,allow_nan=False)+'\n');records.append(record)
    (ROOT/'reverb/results/package-audit-rv12-rv15-rv17.json').write_text(json.dumps({'all_passed':True,'families':records},indent=2)+'\n')
if __name__=='__main__':main()
