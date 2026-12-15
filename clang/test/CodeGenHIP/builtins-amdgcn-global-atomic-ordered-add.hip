// REQUIRES: amdgpu-registered-target
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1200 -fcuda-is-device -x hip -S -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple amdgcn-amd-amdhsa -target-cpu gfx1310 -fcuda-is-device -x hip -S -o - %s | FileCheck %s

// CHECK-LABEL: _Z7ordered
// CHECK: global_atomic_ordered_add_b64
__attribute__((device)) long ordered(
    __attribute__((address_space(1))) long *p, long v) {
  return __builtin_amdgcn_global_atomic_ordered_add_b64(p, v);
}
