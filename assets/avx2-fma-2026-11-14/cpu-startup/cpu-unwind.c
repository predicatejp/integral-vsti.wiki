// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only

#include <windows.h>
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
static void check_body(uintptr_t address, size_t offset, size_t stack_bytes, int saved_rbx) {
    DWORD64 image_base=0;
    PRUNTIME_FUNCTION fn=RtlLookupFunctionEntry(address+offset,&image_base,NULL);
    assert(fn);
    uintptr_t stack[16]={0};
    const uintptr_t caller=0x1234567812345678ULL;
    const uintptr_t rbx=0xabcdef0123456789ULL;
    stack[stack_bytes/sizeof(uintptr_t)]=caller;
    if(saved_rbx)stack[0]=rbx;
    CONTEXT context={0};
    context.Rip=address+offset;context.Rsp=(uintptr_t)stack;context.Rbx=saved_rbx?0:rbx;
    PVOID data=NULL;DWORD64 establisher=0;
    RtlVirtualUnwind(UNW_FLAG_NHANDLER,image_base,context.Rip,fn,&context,&data,&establisher,NULL);
    assert(context.Rip==caller);
    assert(context.Rsp==(uintptr_t)stack+stack_bytes+8);
    assert(context.Rbx==rbx);
    printf("unwind +%zu: stack %zu, RBX preserved\n",offset,stack_bytes);
}
int main(int argc,char **argv) {
    assert(argc==2);
    HMODULE dll=LoadLibraryA(argv[1]); assert(dll);
    uintptr_t factory=(uintptr_t)GetProcAddress(dll,"GetPluginFactory");assert(factory);
    unsigned char *code=(unsigned char*)factory;
    // この検証ビルドの入口: sub rsp,40; call supported。
    assert(code[0]==0x48 && code[1]==0x83 && code[2]==0xec && code[3]==40 && code[4]==0xe8);
    int32_t delta;memcpy(&delta,code+5,4);uintptr_t supported=factory+9+delta;
    assert(*(unsigned char*)supported==0x53); // push rbx
    check_body(factory,0,0,0);
    check_body(factory,4,40,0);
    check_body(factory,9,40,0);
    check_body(factory,11,40,0);
    check_body(factory,13,40,0);
    check_body(factory,18,40,0);
    check_body(factory,22,0,0);
    check_body(supported,0,0,0);
    check_body(supported,1,8,1);
    const size_t offsets[]={3,5,17,31,36,44,53,61,68,70};
    for(size_t i=0;i<sizeof(offsets)/sizeof(offsets[0]);++i)check_body(supported,offsets[i],8,1);
    check_body(supported,71,0,0);
    FreeLibrary(dll);
    puts("CPU gate unwind passed");
}
