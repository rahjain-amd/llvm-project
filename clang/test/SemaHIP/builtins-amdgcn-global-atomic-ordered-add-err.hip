// RUN: %clang_cc1 -fsyntax-only -triple amdgcn-amd-amdhsa -target-cpu gfx1200 -verify %s -fcuda-is-device
// REQUIRES: amdgpu-registered-target

#define __device__ __attribute__((device))

__device__ void test_errors(__attribute__((address_space(0))) long *flat_ptr,
                            long v) {
  long result;
  result = __builtin_amdgcn_global_atomic_ordered_add_b64(flat_ptr, v);
  // expected-error@-1{{cannot initialize a parameter of type}}
}
