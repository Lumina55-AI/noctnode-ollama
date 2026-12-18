<p align="center">
  <img src="./icon.svg" alt="Ollama" width="64" height="64">
</p>

<h1 align="center">NoctNode Ollama</h1>

<p align="center">Run a language model locally on the instance. Use the terminal for a quick chat or call the same model from Python.</p>

| Environment | Details |
| --- | --- |
| Version | `0.40.23-cuda13.0-r1` |
| Platform | Ubuntu 24.04 · x86-64 · GPU |
| GPU runtime | CUDA 13.0 · NVIDIA R580+ |
| Tools | Ollama 0.40.23 · Python 3.12 |
| API | `127.0.0.1:11434` |

Choose a **GPU** plan. Under **Preinstalled environment**, select **Ollama** and check the version above. Open the web terminal or connect over SSH when the instance is running.

## Start the server

The image contains no model weights. The first run downloads a model to the data disk. Check the model license, download size and memory needs before choosing a larger model.

```bash
export OLLAMA_MODELS=/home/work/ollama/models
mkdir -p "$OLLAMA_MODELS"
OLLAMA_HOST=127.0.0.1:11434 ollama serve
```

## Ask a question and check GPU use

Leave the server running. In a **second terminal on the instance**, run a small model. Internet access is required for the initial download.

```bash
ollama run qwen2.5:0.5b "What is 6 times 7?"
ollama ps
```

After the response, check **PROCESSOR**. `100% GPU` means the model is loaded on the GPU. `100% CPU` means it is running on CPU. Run `ollama ps` before the idle model unloads.

## Call the same model from Python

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

**Connection refused?** Start the server in the first terminal and leave it open. Keep the API bound to localhost.

**Model missing after a restart?** Start the server with the same `OLLAMA_MODELS` path. Run `ollama list` in the second terminal to see which models it finds.

**Partly on CPU?** Try a smaller model or free GPU memory. Use `ollama stop qwen2.5:0.5b` to unload the example without deleting its files.

> Keep your files in `/home/work` and back them up outside the instance before destroying it. Closing a terminal does not stop billing for a running instance.
