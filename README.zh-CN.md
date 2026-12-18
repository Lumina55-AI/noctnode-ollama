<p align="center">
  <img src="./icon.svg" alt="Ollama" width="64" height="64">
</p>

<h1 align="center">NoctNode Ollama</h1>

<p align="center">在实例上运行大语言模型。可以直接在终端对话，也可以从 Python 调用同一个模型。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `0.40.23-cuda13.0-r1` |
| 运行平台 | Ubuntu 24.04 · x86-64 · GPU |
| GPU 环境 | CUDA 13.0 · NVIDIA R580+ |
| 工具 | Ollama 0.40.23 · Python 3.12 |
| 本机接口 | `127.0.0.1:11434` |

创建实例时选择 **GPU** 套餐，在「预装环境与应用」中选择 **Ollama**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 启动服务

镜像不含模型权重。第一次运行模型时会下载到数据盘。更换大模型前，先核对模型许可、下载大小和显存需求。

```bash
export OLLAMA_MODELS=/home/work/ollama/models
mkdir -p "$OLLAMA_MODELS"
OLLAMA_HOST=127.0.0.1:11434 ollama serve
```

## 发送问题并确认 GPU 使用情况

保持服务运行。在**实例的另一个终端**里运行小模型，首次下载需要外网连接。

```bash
ollama run qwen2.5:0.5b "What is 6 times 7?"
ollama ps
```

收到回答后查看 **PROCESSOR** 列。`100% GPU` 表示整个模型已加载到显卡，`100% CPU` 表示使用 CPU。模型空闲后可能卸载，请在收到回答后立即检查。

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

**连接被拒绝？** 检查第一个终端里的服务是否仍在运行。接口只需监听本机。

**重启服务后找不到模型？** 用相同的 `OLLAMA_MODELS` 路径启动服务，再在另一个终端运行 `ollama list` 查看已有模型。

**模型只有一部分在 GPU 上？** 尝试更小的模型或释放显存。运行 `ollama stop qwen2.5:0.5b` 可以卸载示例模型并保留文件。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
