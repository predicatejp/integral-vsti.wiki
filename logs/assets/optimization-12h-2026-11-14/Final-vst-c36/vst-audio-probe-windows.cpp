// Temporary comparison harness: reuse the repository's official-SDK ABI fixtures.
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define wmain original_abi_smoke_wmain
#define main original_abi_smoke_main
#include "abi-smoke.cpp"
#undef main
#undef wmain
#pragma GCC diagnostic pop
#include <chrono>
#include <fstream>
#include <iomanip>

using Clock = std::chrono::steady_clock;
using Ns = std::chrono::nanoseconds;

struct Module {
    HMODULE handle;
    bool (PLUGIN_API* exit)();
    IPluginFactory* factory;
    PClassInfo2 info {};
    explicit Module(const char* path) {
        handle = LoadLibraryA(path);
        if (!handle) { std::cerr << "LoadLibrary: " << GetLastError() << '\n'; std::abort(); }
        const auto entry = reinterpret_cast<bool (PLUGIN_API*)()>(GetProcAddress(handle,"InitDll"));
        exit = reinterpret_cast<bool (PLUGIN_API*)()>(GetProcAddress(handle,"ExitDll"));
        const auto get = reinterpret_cast<IPluginFactory* (PLUGIN_API*)()>(GetProcAddress(handle,"GetPluginFactory"));
        assert(entry && exit && get && entry());
        factory = get();
        auto* f2 = query<IPluginFactory2>(factory, IPluginFactory2_iid);
        assert(f2->getClassInfo2(0, &info) == kResultOk);
        f2->release();
    }
    ~Module() { factory->release(); assert(exit()); FreeLibrary(handle); }
};

struct Instance {
    IComponent* component;
    IAudioProcessor* processor;
    IEditController* controller;
    explicit Instance(Module& module) {
        void* object = nullptr;
        assert(module.factory->createInstance(module.info.cid, IComponent_iid, &object) == kResultOk);
        component = static_cast<IComponent*>(object);
        processor = query<IAudioProcessor>(component, IAudioProcessor_iid);
        controller = query<IEditController>(component, IEditController_iid);
        assert(component->initialize(module.factory) == kResultOk);
    }
    ~Instance() {
        assert(component->terminate() == kResultOk);
        processor->release(); controller->release(); component->release();
    }
    ParamID id(int index) {
        ParameterInfo info {};
        assert(controller->getParameterInfo(index, info) == kResultOk);
        return info.id;
    }
    double normalized(int index, double value) {
        return controller->plainParamToNormalized(id(index), value);
    }
    void set(int index, double value) {
        Points point; point.id=id(index); point.values={{0,normalized(index,value)}};
        Changes changes; changes.queues={&point};
        ProcessData data {}; data.inputParameterChanges=&changes;
        assert(processor->process(data)==kResultOk);
        StateStream saved; assert(component->getState(&saved)==kResultOk);
        assert(controller->setComponentState(&saved)==kResultOk);
        assert(std::abs(controller->getParamNormalized(point.id)-point.values[0].second)<1e-12);
    }
};

template <typename Sample>
int render(int argc, char** argv) {
    assert(argc >= 3);
    Module module(argv[1]);
    const std::string name = argv[2];
    if (name == "--check") {
        checkPrograms<float>(module.factory, module.info.cid, kSample32);
        checkPrograms<double>(module.factory, module.info.cid, kSample64);
        { Instance i(module); checkPitchBend<float>(i.component, i.processor, i.controller, kSample32); }
        { Instance i(module); checkPitchBend<double>(i.component, i.processor, i.controller, kSample64); }
        std::cout << "Program and Pitch ABI checks passed (float32/64)\n";
        return 0;
    }
    const bool pitch = name == "pitch-mono" || name == "pitch-poly" || name == "pitch-volume";
    const bool volume = name == "volume-mono" || name == "pitch-volume";
    const bool reverb = name == "reverb-mix";
    const bool poly = name == "pitch-poly" || reverb;
    assert(pitch || volume || reverb || name == "constant-mono");
    constexpr int rate = 48000, block = 256, preparation = rate * 2, measured = rate * 4;
    constexpr int total = preparation + measured;
    const long long burnMs = argc > 3 ? std::stoll(argv[3]) : 10;
    Instance i(module);
    i.set(12, 1); // Phase Zero
    i.set(8, poly ? 4 : 1);
    i.set(0, poly ? 3 : 0);
    i.set(6, poly ? 3 : 1);
    i.set(7, poly ? 12 : 0);
    i.set(133, 1200);
    configureEnvelope(i.processor, true);
    if (reverb) i.set(42, 6); // Reverb in the VST3 selection order
    constexpr int precision = std::is_same_v<Sample,float> ? kSample32 : kSample64;
    ProcessSetup setup {kRealtime, precision, block, double(rate)};
    assert(i.processor->setupProcessing(setup) == kResultOk);
    assert(i.component->activateBus(kAudio, kOutput, 0, true) == kResultOk);
    assert(i.component->setActive(true) == kResultOk);
    std::vector<Sample> left(total), right(total);
    Points p, v, r;
    p.id = 0x42454e44; v.id = volumeId; r.id = i.id(66);
    p.values = {{0,.5},{block-1,.5}};
    v.values = {{0,i.normalized(13,-6)},{block-1,i.normalized(13,-6)}};
    r.values = {{0,.25},{block-1,.25}};
    Changes changes;
    if (pitch) changes.queues.push_back(&p);
    if (volume) changes.queues.push_back(&v);
    if (reverb) changes.queues.push_back(&r);
    std::array<double, total / block + 1> bends {}, volumes {}, mixes {};
    for (size_t n=0; n<bends.size(); ++n) {
        double t = double(n * block) / rate;
        bends[n] = .5 + .25 * std::sin(t * 2 * std::acos(-1.) / 3);
        volumes[n] = i.normalized(13, -6 + 6*std::sin(t * 2*std::acos(-1.)/2.5));
        mixes[n] = .25 + .15*std::sin(t * 2*std::acos(-1.)/4);
    }
    Events events;
    for (int n=0;n<(poly?4:1);++n) events.values.push_back(note(true,0,n,60+3*n,0,.8f));
    ProcessData data {}; data.symbolicSampleSize=precision; data.numOutputs=1;
    AudioBusBuffers bus {}; bus.numChannels=2; data.outputs=&bus;
    data.inputParameterChanges=changes.queues.empty()?nullptr:&changes;
    long long duration = 0;
    auto cycle = [&] {
        assert(i.processor->setProcessing(false) == kResultOk);
        assert(i.processor->setProcessing(true) == kResultOk);
        Clock::time_point started;
        for (int start=0;start<total;start+=block) {
            const size_t n=size_t(start/block);
            p.values[0].second=bends[n]; p.values[1].second=bends[n+1];
            v.values[0].second=volumes[n]; v.values[1].second=volumes[n+1];
            r.values[0].second=mixes[n]; r.values[1].second=mixes[n+1];
            Sample* channels[]={left.data()+start,right.data()+start};
            if constexpr (std::is_same_v<Sample,float>) bus.channelBuffers32=channels;
            else bus.channelBuffers64=channels;
            data.numSamples=block;
            data.inputEvents=start==0?&events:nullptr;
            if (start==preparation) started=Clock::now();
            assert(i.processor->process(data)==kResultOk);
        }
        duration=std::chrono::duration_cast<Ns>(Clock::now()-started).count();
    };
    const auto burnStarted=Clock::now();
    long long burnNs=0, cycles=0;
    do { cycle(); ++cycles; burnNs=std::chrono::duration_cast<Ns>(Clock::now()-burnStarted).count(); }
    while (burnNs < burnMs*1000000);
    cycle();
    assert(argc > 5);
    std::ofstream dump(argv[4], std::ios::binary);
    assert(dump);
    for (int n=preparation;n<total;++n) {
        const double frame[]{double(left[n]), double(right[n])};
        dump.write(reinterpret_cast<const char*>(frame),sizeof frame);
    }
    dump.close(); assert(dump);
    double peak=0, squares=0; uint64_t hash=1469598103934665603ull;
    for (int n=preparation;n<total;++n) for (double value:{left[n],right[n]}) {
        peak=std::max(peak,std::abs(value)); squares+=value*value;
        uint64_t bits; std::memcpy(&bits,&value,sizeof bits);
        hash^=bits; hash*=1099511628211ull;
    }
    assert(i.processor->setProcessing(false)==kResultOk);
    assert(i.component->setActive(false)==kResultOk);
    std::cout << "case,ns,peak,rms,burn_in_ns,burn_in_cycles,measurement_ns,fingerprint\n"
              << name << ',' << std::setprecision(17) << double(duration)/measured << ','
              << peak << ',' << std::sqrt(squares/(2*measured)) << ',' << burnNs << ','
              << cycles << ',' << duration << ',' << std::hex << hash << '\n';
    return 0;
}

int main(int argc,char** argv) {
    assert(argc>5);
    return std::string(argv[5])=="32" ? render<float>(argc,argv) : render<double>(argc,argv);
}
