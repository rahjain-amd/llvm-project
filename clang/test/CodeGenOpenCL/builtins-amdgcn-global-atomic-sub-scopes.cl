// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -O0 -emit-llvm -o - %s | FileCheck %s
// REQUIRES: amdgpu-registered-target

unsigned test_scopes_and_orders(__global unsigned *p, unsigned v) {
  unsigned r = 0;
  r += __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_RELAXED, "");
  // CHECK: atomicrmw usub_sat ptr addrspace(1) %{{.*}}, i32 %{{.*}} monotonic
  r += __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_ACQUIRE, "agent");
  // CHECK: syncscope("agent") acquire
  r += __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_RELEASE, "workgroup");
  // CHECK: syncscope("workgroup") release
  r += __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_ACQ_REL, "wavefront");
  // CHECK: syncscope("wavefront") acq_rel
  r += __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_SEQ_CST, "agent");
  // CHECK: syncscope("agent") seq_cst
  return r;
}

unsigned test_cond_sub_orders(__global unsigned *p, unsigned v) {
  return __builtin_amdgcn_atomic_cond_sub32(p, v, __ATOMIC_ACQUIRE, "");
  // CHECK: atomicrmw usub_cond ptr addrspace(1) %{{.*}}, i32 %{{.*}} acquire
}

void discard_sub_clamp(__global unsigned *p, unsigned v) {
  (void)__builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_RELAXED, "agent");
  // CHECK: atomicrmw usub_sat ptr addrspace(1) %{{.*}}, i32 %{{.*}} syncscope("agent") monotonic
}
