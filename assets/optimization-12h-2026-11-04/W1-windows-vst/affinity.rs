#[link(name="kernel32")]
unsafe extern "system" {
    fn GetCurrentProcess() -> *mut core::ffi::c_void;
    fn GetCurrentProcessId() -> u32;
    fn GetProcessAffinityMask(process: *mut core::ffi::c_void, process_mask: *mut usize, system_mask: *mut usize) -> i32;
}
fn main() {
    let (mut process, mut system)=(0_usize,0_usize);
    unsafe { assert_ne!(GetProcessAffinityMask(GetCurrentProcess(),&mut process,&mut system),0); println!("windows_pid={} process_mask={process:#x} system_mask={system:#x}",GetCurrentProcessId()); }
    std::thread::sleep(std::time::Duration::from_secs(6));
}
