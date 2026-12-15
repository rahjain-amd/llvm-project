// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -O0 -emit-llvm -o - %s | FileCheck %s
// REQUIRES: amdgpu-registered-target
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1200 -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1310 -emit-llvm -o - %s | FileCheck %s

// CHECK-LABEL: @test_sub_clamp32(
// CHECK: atomicrmw usub_sat
unsigned test_sub_clamp32(__global unsigned *p, unsigned v) {
  return __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_RELAXED, "agent");
}

// CHECK-LABEL: @test_cond_sub32(
// CHECK: atomicrmw usub_cond
unsigned test_cond_sub32(__global unsigned *p, unsigned v) {
  return __builtin_amdgcn_atomic_cond_sub32(p, v, __ATOMIC_RELAXED, "agent");
}

// CHECK-LABEL: @test_ordered_add_b64(
// CHECK: @llvm.amdgcn.global.atomic.ordered.add.b64
long test_ordered_add_b64(__global long *p, long v) {
  return __builtin_amdgcn_global_atomic_ordered_add_b64(p, v);
}
