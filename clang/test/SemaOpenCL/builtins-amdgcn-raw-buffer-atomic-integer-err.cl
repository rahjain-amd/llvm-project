// RUN: %clang_cc1 -triple amdgpu9.0a-unknown-unknown -S -verify -o - %s
// REQUIRES: amdgpu-registered-target

void test_non_constant_aux(__amdgpu_buffer_rsrc_t r, int v, long lv, unsigned int uv, unsigned long ulv, int o, int s, int aux) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_add_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_add_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_add_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_add_i64' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_sub_i64' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_and_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_and_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_and_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_and_i64' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_or_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_or_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_or_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_or_i64' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_xor_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_xor_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_xor_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_xor_i64' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_smin_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_smin_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_smin_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_smin_i64' must be a constant integer}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_smax_i32(v, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_smax_i32' must be a constant integer}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_smax_i64(lv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_smax_i64' must be a constant integer}}
  uv = __builtin_amdgcn_raw_ptr_buffer_atomic_umin_u32(uv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_umin_u32' must be a constant integer}}
  ulv = __builtin_amdgcn_raw_ptr_buffer_atomic_umin_u64(ulv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_umin_u64' must be a constant integer}}
  uv = __builtin_amdgcn_raw_ptr_buffer_atomic_umax_u32(uv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_umax_u32' must be a constant integer}}
  ulv = __builtin_amdgcn_raw_ptr_buffer_atomic_umax_u64(ulv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_umax_u64' must be a constant integer}}
  uv = __builtin_amdgcn_raw_ptr_buffer_atomic_inc_u32(uv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_inc_u32' must be a constant integer}}
  ulv = __builtin_amdgcn_raw_ptr_buffer_atomic_inc_u64(ulv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_inc_u64' must be a constant integer}}
  uv = __builtin_amdgcn_raw_ptr_buffer_atomic_dec_u32(uv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_dec_u32' must be a constant integer}}
  ulv = __builtin_amdgcn_raw_ptr_buffer_atomic_dec_u64(ulv, r, o, s, aux);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_dec_u64' must be a constant integer}}
}

void test_wrong_argument_types(__amdgpu_buffer_rsrc_t r, int v, long lv, int o, int s, __global int *gp) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(r, v, o, s, 0);
  // expected-error@-1{{passing '__private __amdgpu_buffer_rsrc_t' to parameter of incompatible type 'int'}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(v, r, o, s);
  // expected-error@-1{{too few arguments to function call, expected 5, have 4}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(v, r, o, s, 0, 0);
  // expected-error@-1{{too many arguments to function call, expected 5, have 6}}
  lv = __builtin_amdgcn_raw_ptr_buffer_atomic_add_i64(r, lv, o, s, 0);
  // expected-error@-1{{passing '__private __amdgpu_buffer_rsrc_t' to parameter of incompatible type 'long'}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_xor_i32(gp, r, o, s, 0);
  // expected-error@-1{{incompatible pointer to integer conversion passing '__global int *__private' to parameter of type 'int'}}
}
