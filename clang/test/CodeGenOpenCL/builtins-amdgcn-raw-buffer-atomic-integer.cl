// RUN: %clang_cc1 -triple amdgpu9.0a-unknown-unknown -emit-llvm -o - %s | FileCheck %s
// REQUIRES: amdgpu-registered-target

// CHECK-LABEL: @test_sub_i32(
// CHECK: @llvm.amdgcn.raw.ptr.buffer.atomic.sub.i32
int test_sub_i32(__amdgpu_buffer_rsrc_t r, int v, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_sub_i32(v, r, o, s, 0);
}

// CHECK-LABEL: @test_add_i64(
// CHECK: @llvm.amdgcn.raw.ptr.buffer.atomic.add.i64
long test_add_i64(__amdgpu_buffer_rsrc_t r, long v, int o, int s) {
  return __builtin_amdgcn_raw_ptr_buffer_atomic_add_i64(v, r, o, s, 0);
}

