// RUN: %clang_cc1 -triple amdgpu12.50-unknown-unknown -emit-llvm -o - %s | FileCheck %s
// REQUIRES: amdgpu-registered-target

// CHECK-LABEL: @test_global_sub_clamp(
// CHECK: atomicrmw usub_sat
unsigned test_global_sub_clamp(__global unsigned *p, unsigned v) {
  return __builtin_amdgcn_atomic_sub_clamp32(p, v, 0, "agent");
}

// CHECK-LABEL: @test_global_cond_sub(
// CHECK: atomicrmw usub_cond
unsigned test_global_cond_sub(__global unsigned *p, unsigned v) {
  return __builtin_amdgcn_atomic_cond_sub32(p, v, 0, "agent");
}

// CHECK-LABEL: @test_ordered_add(
// CHECK: @llvm.amdgcn.global.atomic.ordered.add.b64
long test_ordered_add(__global long *p, long v) {
  return __builtin_amdgcn_global_atomic_ordered_add_b64(p, v);
}
