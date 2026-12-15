// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1100 -verify=pre12 %s -fcuda-is-device -S -o -
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1250 -verify=gfx125x %s -fcuda-is-device -S -o -
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1251 -verify=gfx125x %s -fcuda-is-device -S -o -
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1260 -verify=gfx125x %s -fcuda-is-device -S -o -
// REQUIRES: amdgpu-registered-target

#define __device__ __attribute__((device))

__device__ void test_ordered_add_unsupported(
    __attribute__((address_space(1))) long *p, long v) {
  // pre12-error@+2{{'__builtin_amdgcn_global_atomic_ordered_add_b64' needs target feature gfx12-insts}}
  // gfx125x-error@+1{{builtin is not supported on this target}}
  long result = __builtin_amdgcn_global_atomic_ordered_add_b64(p, v);
  (void)result;
}
