// RUN: %clang_cc1 -fsyntax-only -triple amdgpu9.0a -verify %s -fcuda-is-device
// REQUIRES: amdgpu-registered-target

#define __device__ __attribute__((device))

__device__ void test_non_constant_aux(__amdgpu_buffer_rsrc_t r, int v, int o, int s, int aux) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_add_i64(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_add_i64' must be a constant integer}}
  unsigned u = 0;
  u = __builtin_amdgcn_raw_ptr_buffer_atomic_inc_u32(u, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_inc_u32' must be a constant integer}}
}

__device__ void test_wrong_types(__amdgpu_buffer_rsrc_t r, int v, int o, int s) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(r, v, o, s, 0);
  // expected-error@-1{{cannot initialize a parameter of type 'int' with an lvalue of type '__amdgpu_buffer_rsrc_t'}}
}
