// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -S -verify -o - %s
// REQUIRES: amdgpu-registered-target

#pragma OPENCL EXTENSION cl_khr_fp16 : enable
typedef __bf16 bf16x2 __attribute__((ext_vector_type(2)));

void test_non_constant_aux(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s, int aux, bf16x2 x) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32' must be a constant integer}}
  x = __builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16(x, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16' must be a constant integer}}
}

void test_wrong_argument_types(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s, bf16x2 x) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(r, v, o, s, 0);
  // expected-error@-1{{passing '__private __amdgpu_buffer_rsrc_t' to parameter of incompatible type 'unsigned int'}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, o, s);
  // expected-error@-1{{too few arguments to function call, expected 5, have 4}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, o, s, 0, 0);
  // expected-error@-1{{too many arguments to function call, expected 5, have 6}}
  x = __builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16(r, r, o, s, 0);
  // expected-error@-1{{passing '__private __amdgpu_buffer_rsrc_t' to parameter of incompatible type '__bf16 __attribute__((ext_vector_type(2)))'}}
}
