// RUN: %clang_cc1 -triple amdgpu9.0a-unknown-unknown -S -verify -o - %s -DTEST_CLAMP_ERR
// RUN: %clang_cc1 -triple amdgpu11.0-unknown-unknown -S -verify -o - %s -DTEST_CONDSUB_ERR
// RUN: %clang_cc1 -triple amdgpu11.0-unknown-unknown -S -verify -o - %s -DTEST_BF16_ERR
// REQUIRES: amdgpu-registered-target

#pragma OPENCL EXTENSION cl_khr_fp16 : enable
typedef __bf16 bf16x2 __attribute__((ext_vector_type(2)));

#ifdef TEST_CLAMP_ERR
void test_sub_clamp_unsupported(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, o, s, 0);
  // expected-error@-1{{'__builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32' needs target feature gfx10_b-encoding|gfx12-insts}}
}
#endif

#ifdef TEST_CONDSUB_ERR
void test_cond_sub_unsupported(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  v = __builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, o, s, 0);
  // expected-error@-1{{'__builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32' needs target feature gfx12-insts}}
}
#endif

#ifdef TEST_BF16_ERR
void test_fadd_v2bf16_unsupported(__amdgpu_buffer_rsrc_t r, bf16x2 x, int o, int s) {
  x = __builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16(x, r, o, s, 0);
  // expected-error@-1{{'__builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16' needs target feature atomic-buffer-pk-add-bf16-inst}}
}
#endif
