// RUN: %clang_cc1 -triple amdgpu9.0a-unknown-unknown -S -verify -o - %s
// REQUIRES: amdgpu-registered-target
void t(__amdgpu_buffer_rsrc_t r, int v, int o, int s, int x) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(v, r, o, s, x);
  // expected-error@-1{{argument to '__builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32' must be a constant integer}}
}
