
#include <stdint.h>
#include <stdio.h>
#include <riscv_vector.h>

#define SIZE 32

void down(uint8_t* a, uint16_t* b) {
  size_t vl = __riscv_vsetvl_e8m1(SIZE);
  vuint16m2_t vwa1 = __riscv_vzext_vf2_u16m2(__riscv_vle8_v_u8m1(a, vl), vl);
  vuint16m2_t vr = __riscv_vslidedown_vx_u16m2(vwa1, vl >> 1, vl);
  __riscv_vse16_v_u16m2(b, vr, vl);
}

int main() {
  uint8_t a[SIZE];
  uint16_t b[SIZE];

  for(int i = 0; i < SIZE; i++) {
    a[i] = 2*i;
  }

  down(a, b);

  for(int i = 0; i < SIZE; i++) {
    printf("%d, ", a[i]);
  }
  printf("\n");

  return 0;
}
