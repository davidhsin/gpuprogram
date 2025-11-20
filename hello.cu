#include <stdio.h>
#include <cuda_runtime.h>

__global__ void helloFromGPU() {
   printf("hello. Thread %d in block %d\n", threadIdx.x, blockIdx.x); 
}

int main() {
    printf("hello from CPU\n");
    helloFromGPU<<<2, 5>>>();
    cudaDeviceSynchronize(); 
    return 0;
}
