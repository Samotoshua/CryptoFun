#include <stdio.h>
#include <stdlib.h>

extern int calculate_sum(int* arr, int n);

int main() {
  int n;
  printf("Enter the number of elements: ");
  if (scanf("%d", &n) != 1 || n <= 0) {
    return 1;
  }

  int* arr = (int*)malloc(n * sizeof(int));
  if (!arr) {
    return 1;
  }

  printf("Enter %d integers:\n", n);
  for (int i = 0; i < n; i++) {
    scanf("%d", &arr[i]);
  }

  int result = calculate_sum(arr, n);

  printf("Sum: %d\n", result);

  free(arr);
  return 0;
}