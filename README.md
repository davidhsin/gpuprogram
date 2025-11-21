# CUDA Programming

## Environment:
- OS: ubuntu 22.04
- GPU: NVIDIA GEFORCE 940MX (Compute Capability 5.0)

## Installation:
```sh
$ wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2204/x86_64/cuda-keyring_1.1-1_all.deb
$ sudo dpkg -i cuda-keyring_1.1-1_all.deb
$ sudo apt-get update
$ sudo apt-get -y install cuda-toolkit-12-6
```

## Usage:
```sh
$ nvcc -arch=sm_50 hello.cu -o hello && ./hello
```
