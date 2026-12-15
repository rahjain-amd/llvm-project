// RUN: %clang_cc1 -triple amdgpu10.3-unknown-unknown -emit-llvm -o - %s -DTEST_CLAMP | FileCheck %s --check-prefix=CLAMP
// RUN: %clang_cc1 -triple amdgpu11.00-unknown-unknown -emit-llvm -o - %s -DTEST_CLAMP | FileCheck %s --check-prefix=CLAMP
// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -emit-llvm -o - %s -DTEST_CONDSUB | FileCheck %s --check-prefix=CONDSUB
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1200 -x cl -emit-llvm -o - %s -DTEST_CONDSUB | FileCheck %s --check-prefix=CONDSUB
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1200 -x cl -emit-llvm -o - %s -DTEST_BF16 | FileCheck %s --check-prefix=BF16
// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -O0 -emit-llvm -o - %s -DTEST_BF16 | FileCheck %s --check-prefix=BF16
// REQUIRES: amdgpu-registered-target

#pragma OPENCL EXTENSION cl_khr_fp16 : enable
typedef __bf16 bf16x2 __attribute__((ext_vector_type(2)));

#ifdef TEST_CLAMP
// CLAMP-LABEL: @test_sub_clamp(
// CLAMP: @llvm.amdgcn.raw.ptr.buffer.atomic.sub.clamp.u32
unsigned test_sub_clamp(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, 9, 13, 2);
}

void discard_sub_clamp(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  (void)__builtin_amdgcn_raw_ptr_buffer_atomic_sub_clamp_u32(v, r, 9, 13, 2);
}
#endif

#ifdef TEST_CONDSUB
// CONDSUB-LABEL: @test_cond_sub(
// CONDSUB: @llvm.amdgcn.raw.ptr.buffer.atomic.cond.sub.u32
unsigned test_cond_sub(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, 4, 8, 1);
}

void discard_cond_sub(__amdgpu_buffer_rsrc_t r, unsigned v, int o, int s) {
  (void)__builtin_amdgcn_raw_ptr_buffer_atomic_cond_sub_u32(v, r, 4, 8, 1);
}
#endif

#ifdef TEST_BF16
// BF16-LABEL: @test_fadd_v2bf16(
// BF16: @llvm.amdgcn.raw.ptr.buffer.atomic.fadd.v2bf16
bf16x2 test_fadd_v2bf16(__amdgpu_buffer_rsrc_t r, bf16x2 x, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16(x, r, 5, 6, 3);
}

void discard_fadd_v2bf16(__amdgpu_buffer_rsrc_t r, bf16x2 x, int o, int s) {
  (void)__builtin_amdgcn_raw_ptr_buffer_atomic_fadd_v2bf16(x, r, 5, 6, 3);
}
#endif
