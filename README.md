<p align="center">
  <img src="./icon.svg" alt="Ollama" width="64" height="64">
</p>

<h1 align="center">NoctNode Ollama</h1>

<p align="center">Download and run language models on an NVIDIA GPU via the Ollama CLI or its local HTTP API.</p>

| Environment | Details |
| --- | --- |
| Version | `0.40.23-cuda13.0-r2` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| GPU runtime | Ollama CUDA 13.0 runtime · NVIDIA R580+ (no `nvcc` or full CUDA Toolkit) |
| Tools | Ollama 0.40.23 · Python 3.12 · Git · `curl` · `wget` · `tmux` · `jq` · `htop` |
| Local API | `127.0.0.1:11434` (default) · models in `~/.ollama/models` |

This image bundles Ollama's CUDA runtime libraries only—it **does not include `nvcc` or the full CUDA Toolkit**, nor does it pre-bundle model weights. Choose VRAM and data disk capacity to fit the models you plan to pull.

Choose a **GPU** plan. Under **Preinstalled environment**, select **Ollama** and check the version shown above. Once the instance is running, open the web terminal or connect over SSH.

## Start the server

Running `ollama serve` directly as the default login user listens on `127.0.0.1:11434` and stores downloaded models in `~/.ollama/models` (inside `/home/work` on the data disk). Override `OLLAMA_MODELS` or `OLLAMA_HOST` inline only if you need a different directory or port.

```bash
ollama serve
```

## Run a prompt and verify GPU usage

Keep the server running. In a **second terminal on the instance**, pull and run a small model (requires outbound internet on the first run):

```bash
ollama run qwen2.5:0.5b "What is 6 times 7?"
ollama ps
```

Check the **PROCESSOR** column from `ollama ps` right after the reply: `100% GPU` confirms the model ran on the GPU, while `100% CPU` indicates CPU fallback.

## Call the local HTTP API from Python

```bash
python - <<'PY'
import json
from urllib.request import urlopen

body = {"model": "qwen2.5:0.5b", "prompt": "Write one haiku.", "stream": False}
with urlopen("http://127.0.0.1:11434/api/generate", json.dumps(body).encode()) as r:
    print(json.load(r)["response"])
PY
```

## Troubleshooting

**Connection refused?** Check that `ollama serve` is still running in the first terminal. Keep the service bound to localhost (`127.0.0.1:11434`).

**Need extra Python client libraries?** Create a virtual environment in your project folder under `/home/work` (`python -m venv .venv && source .venv/bin/activate`) before running `python -m pip install`.

**Model only partially on GPU?** Try a smaller quantization or free GPU memory with `ollama stop qwen2.5:0.5b` (keeps downloaded weights on disk).

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
