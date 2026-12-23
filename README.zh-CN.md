<p align="center">
  <img src="./icon.svg" alt="Ollama" width="64" height="64">
</p>

<h1 align="center">NoctNode Ollama</h1>

<p align="center">在 GPU 实例上下载并运行大语言模型。可以直接在终端对话，也可以通过本机 HTTP 接口调用。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `0.40.23-cuda13.0-r3` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| GPU 运行时 | Ollama 内置 CUDA 13.0 运行时 · NVIDIA R580+（**不含 `nvcc` 与完整 CUDA Toolkit**） |
| 预装工具 | Ollama 0.40.23 · Python 3.12 · Git · `curl` · `wget` · `tmux` · `jq` · `htop` |
| 默认配置 | 本机接口 `127.0.0.1:11434` · 模型目录 `~/.ollama/models` |

镜像仅包含 Ollama 所需的 CUDA 运行时，**不含 `nvcc` 和完整 CUDA Toolkit**，也不含模型权重。拉取大模型前请核对模型许可、磁盘容量和单卡显存需求。

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **Ollama**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 启动服务

直接以默认用户运行 `ollama serve`，默认监听 `127.0.0.1:11434` 并将模型保存到数据盘上的 `~/.ollama/models`。仅在需要自定义路径或端口时，在启动命令前直接写 `OLLAMA_MODELS=... OLLAMA_HOST=... ollama serve`。

```bash
ollama serve
```

## 发送问题并确认 GPU 使用情况

保持服务运行。在**实例的另一个终端**里运行小模型，首次下载需要外网连接。

```bash
ollama run qwen2.5:0.5b "What is 6 times 7?"
ollama ps
```

收到回答后立即查看 **PROCESSOR** 列：`100% GPU` 表示整个模型已加载到显卡，`100% CPU` 表示回退到 CPU。

## 从 Python 调用同一模型

```bash
python - <<'PY'
import json
from urllib.request import urlopen

body = {"model": "qwen2.5:0.5b", "prompt": "Write one haiku.", "stream": False}
with urlopen("http://127.0.0.1:11434/api/generate", json.dumps(body).encode()) as r:
    print(json.load(r)["response"])
PY
```

## 常见问题

**连接被拒绝？** 检查第一个终端里的 `ollama serve` 是否仍在运行，接口保持监听本机 `127.0.0.1:11434`。

**需要安装额外 Python 客户端依赖？** 在 `/home/work` 下的项目目录创建虚拟环境（`python -m venv .venv && source .venv/bin/activate`），再使用 `python -m pip install`。

**模型只有一部分在 GPU 上？** 换用更小参数或量化版本；执行 `ollama stop qwen2.5:0.5b` 可卸载显存并保留磁盘上的模型文件。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
