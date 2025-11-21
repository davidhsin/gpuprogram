#include <stdio.h>
#include <cuda_runtime.h>

/*
  Kernels:
  - __global__
  - number of CUDA threads <<<...>>> or <<< Grid, Block >>>
  - built-in variables: threadIdx

  Each thread execute kernel is given a unique therad ID.
*/
__global__ void vec_add(float *a, float *out) {
  int i = threadIdx.x;
  out[i] = a[i] + 10.f;
}

int main(void) {
  int N = 10;
  size_t size = N * sizeof(float);

  // CPU host 記憶體配置
  float *h_A = (float *)malloc(size);
  float *h_out = (float *)malloc(size);

  // 初始化輸入資料
  for(int i=0; i<N; i++) h_A[i] = i;

  // allocate vector in devcie memory
  float *d_A, *d_out;
  cudaMalloc(&d_A, size);
  cudaMalloc(&d_out, size);

  // data from CPU -> GPU
  cudaMemcpy(d_A, h_A, size, cudaMemcpyHostToDevice);

  // exec Kernel
  vec_add<<<1, 10>>>(d_A, d_out); // 1 Block, each block 10 threads

  // data from GPU -> CPU
  cudaMemcpy(h_out, d_out, size, cudaMemcpyDeviceToHost);

  // 驗證
  for (int i = 0; i < 10; i++)  {
    printf("out[%d] = %.2f\n", i, h_out[i]);
  }

  cudaFree(d_A);
  cudaFree(d_out);
  free(h_A);
  free(h_out);
}
