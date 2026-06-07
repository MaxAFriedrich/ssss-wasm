#ifndef _WASM_STUB_SYS_MMAN_H
#define _WASM_STUB_SYS_MMAN_H

#include_next <sys/mman.h>

#ifndef MCL_CURRENT
#define MCL_CURRENT 1
#endif

#ifndef MCL_FUTURE
#define MCL_FUTURE 2
#endif

#endif
