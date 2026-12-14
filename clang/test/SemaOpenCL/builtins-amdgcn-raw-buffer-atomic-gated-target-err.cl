// RUN: %clang_cc1 -triple amdgpu9.0a-unknown-unknown -S -verify -o - %s
// REQUIRES: amdgpu-registered-target
void t(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, o, s, 0);
  // expected-error@-1{{'__builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32' needs target feature gfx10_b-encoding|gfx12-insts}}
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, o, s, 0);
  // expected-error@-1{{'__builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32' needs target feature gfx12-insts}}
}
