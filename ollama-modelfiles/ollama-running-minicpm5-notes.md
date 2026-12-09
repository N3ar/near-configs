# Using MiniCPM5 15B A2.5B in NearLab

I will be running this on my 16gb VRAM card on my gaming computer.
This means that I don't want to just permanently give away all graphics capability.
I use 3 concurrent 4k monitors.
When I am not on that computer, though, I want to be able to have decent service.

## 16 GB Card

I need to degrade cache to get more context.
I can get full context if I don't allow parallel requests, which fits my use case.
Keep alive prevents unload unless it hasn't heard for an hour.

```bash
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KV_CACHE_TYPE=q8_0
export OLLAMA_KEEP_ALIVE=1h
export OLLAMA_NUM_PARALLEL=1
```

This will all need to go into the ollama systemd.

### LiteLLM Safeguard

Because things will stack up, we need to handle for timeouts.

```yaml
model_list:
    - model_name: minicpm5-256k
    litellm_params:
        model: ollama_chat/minicpm5-tuned
        api_base: https://ollama.sff.nearlab.io
        timeout: 600 # Waits up to 10m in case a long-context job is running
```

## 32 GB Card

This is too big and should be running qwen4:35b / CoderTiel / or similar.

## 24 GB Card

This is the ideal card size. I don't have it.

