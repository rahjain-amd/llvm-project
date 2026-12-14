// RUN: %clang_cc1 -triple amdgpu10.3-unknown-unknown -target-feature +gfx10_b-encoding -emit-llvm -o - %s -DTEST_CLAMP | FileCheck %s --check-prefix=CLAMP
// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -emit-llvm -o - %s -DTEST_CONDSUB | FileCheck %s --check-prefix=CONDSUB
// REQUIRES: amdgpu-registered-target

#ifdef TEST_CLAMP
// CLAMP-LABEL: @test_sub_clamp(
// CLAMP: @llvm.amdgcn.raw.ptr.buffer.atomic.sub.clamp.u32
unsigned test_sub_clamp(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, o, s, 0);
}
#endif

#ifdef TEST_CONDSUB
// CONDSUB-LABEL: @test_cond_sub(
// CONDSUB: @llvm.amdgcn.raw.ptr.buffer.atomic.cond.sub.u32
unsigned test_cond_sub(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, o, s, 0);
}
#endif
