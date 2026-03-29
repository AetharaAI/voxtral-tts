FROM nvidia/cuda:12.8.1-cudnn-runtime-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        gcc \
        g++ \
        make \
        python3 \
        python3-dev \
        python3-pip \
        ffmpeg \
        git \
    && rm -rf /var/lib/apt/lists/*

# Mirror the validated host flow:
# 1) install latest vLLM
# 2) install vLLM-Omni from git
RUN python3 -m pip install --break-system-packages -U vllm \
    && python3 -m pip install --break-system-packages "git+https://github.com/vllm-project/vllm-omni.git"

ENV CC=gcc \
    CXX=g++
