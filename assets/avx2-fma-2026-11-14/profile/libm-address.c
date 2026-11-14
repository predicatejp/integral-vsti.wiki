#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdint.h>
#include <stdio.h>
int main(void) {
    void *libm = dlopen("libm.so.6", RTLD_NOW);
    void *libc = dlopen("libc.so.6", RTLD_NOW);
    const char *names[] = {"tan", "exp2", "memcpy", "memmove", "memset"};
    for (int i = 0; i < 5; ++i) {
        void *address = dlsym(i < 2 ? libm : libc, names[i]);
        Dl_info info;
        if (!address || !dladdr(address, &info)) return 1;
        printf("%s %s 0x%zx\n", names[i], info.dli_fname,
               (size_t)((uintptr_t)address - (uintptr_t)info.dli_fbase));
    }
    return 0;
}
