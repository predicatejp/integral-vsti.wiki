"""Resolve the unchanged initial registration and explicit recovery overlay."""
from pathlib import Path
import hashlib,json
ROOT=Path(__file__).resolve().parent.parent
def load_registration():
 path=ROOT/'common/extension-registration.json';registration=json.loads(path.read_text())
 recovery_path=ROOT/'common/extension-recovery-registration.json'
 if recovery_path.exists():
  recovery=json.loads(recovery_path.read_text())
  assert hashlib.sha256(path.read_bytes()).hexdigest()==recovery['original_registration_sha256']
  registration['families'].update(recovery['replacement_entries'])
  registration['recovery_registration_sha256']=hashlib.sha256(recovery_path.read_bytes()).hexdigest()
 return registration
