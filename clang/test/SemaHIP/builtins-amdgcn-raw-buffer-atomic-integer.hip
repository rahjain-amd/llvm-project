// expected-no-diagnostics
// RUN: %clang_cc1 -fsyntax-only -triple amdgpu9.0a -verify %s -fcuda-is-device

#define __device__ __attribute__((device))

__device__ void test(__amdgpu_buffer_rsrc_t r, int i32, long i64, unsigned u32, int o, int so) {
  i32 = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(i32, r, o, so, 0);
  i64 = __builtin_amdgcn_raw_ptr_buffer_atomic_add_i64(i64, r, o, so, 0);
  u32 = __builtin_amdgcn_raw_ptr_buffer_atomic_inc_u32(u32, r, o, so, 0);
}
