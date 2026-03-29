FROM vllm/vllm-openai:nightly-36735fd77224467e6580f3bd48eb32d4fca8c72e

RUN apt-get update \
    && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

# Minimal Voxtral TTS runtime: pinned vLLM image + vLLM-Omni support.
RUN python3 -m pip install --no-cache-dir --upgrade "vllm>=0.18.0" \
    && python3 -m pip install --no-cache-dir --upgrade "git+https://github.com/vllm-project/vllm-omni.git"
