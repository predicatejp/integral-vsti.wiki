// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only

#include <assert.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#if defined(_WIN32)
#include <windows.h>
#define OPEN(path) LoadLibraryA(path)
#define SYMBOL(module,name) GetProcAddress(module,name)
#define CLOSE(module) FreeLibrary(module)
#else
#include <dlfcn.h>
#define OPEN(path) dlopen(path, RTLD_NOW)
#define SYMBOL(module,name) dlsym(module,name)
#define CLOSE(module) dlclose(module)
#endif
int main(int argc,char **argv) {
    assert(argc==3);
    bool expected=atoi(argv[2])!=0;
    void *module=OPEN(argv[1]);
    if(!module){fprintf(stderr,"load failed\n");return 2;}
    void *(*factory)(void)=(void *(*)(void))SYMBOL(module,"GetPluginFactory");
#if defined(_WIN32)
    bool (*entry)(void)=(bool (*)(void))SYMBOL(module,"InitDll");
    bool (*exit_module)(void)=(bool (*)(void))SYMBOL(module,"ExitDll");
#else
    bool (*entry)(void*)=(bool (*)(void*))SYMBOL(module,"ModuleEntry");
    bool (*exit_module)(void)=(bool (*)(void))SYMBOL(module,"ModuleExit");
#endif
    assert(factory && entry && exit_module);
    // Factoryを先に呼ぶホストでも、同じ拒否契約を持つ。
    void *object=factory();
    assert((object!=NULL)==expected);
    if(object){unsigned (**vt)(void*)=*(unsigned (***)(void*))object;vt[2](object);}
#if defined(_WIN32)
    bool actual=entry();
#else
    bool actual=entry(module);
#endif
    assert(actual==expected);
    object=factory();assert((object!=NULL)==expected);
    if(object){unsigned (**vt)(void*)=*(unsigned (***)(void*))object;vt[2](object);}
    assert(exit_module());CLOSE(module);
    printf("loaded; module=%u factory=%u; expected=%u\n",actual,expected,expected);
}
