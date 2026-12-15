// RUN: %clang_cc1 -triple amdgpu12.00-unknown-unknown -S -verify -o - %s
// REQUIRES: amdgpu-registered-target

void test_sub_clamp32_errors(__global unsigned *p, unsigned v) {
  v = __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_SEQ_CST + 1, "workgroup");
  // expected-warning@-1{{memory order argument to atomic operation is invalid}}
  v = __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_CONSUME, "workgroup");
  int order;
  v = __builtin_amdgcn_atomic_sub_clamp32(p, v, order, "workgroup");
  // expected-error@-1{{used type 'unsigned int' where integer is required}}
  const char scope[] = "workgroup";
  v = __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_ACQUIRE, scope);
  // expected-error@-1{{expression is not a string literal}}
  v = __builtin_amdgcn_atomic_sub_clamp32(p, v, __ATOMIC_ACQUIRE, "bogus");
  // expected-error@-1{{unsupported atomic synchronization scope 'bogus'}}
  v = __builtin_amdgcn_atomic_sub_clamp32(p, v);
  // expected-error@-1{{too few arguments to function call, expected 4, have 2}}
}

void test_cond_sub32_errors(__global unsigned *p, unsigned v) {
  v = __builtin_amdgcn_atomic_cond_sub32(p, v, __ATOMIC_SEQ_CST + 1, "");
  // expected-warning@-1{{memory order argument to atomic operation is invalid}}
  int order;
  v = __builtin_amdgcn_atomic_cond_sub32(p, v, order, "agent");
  // expected-error@-1{{used type 'unsigned int' where integer is required}}
}
