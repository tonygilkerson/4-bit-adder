## RAG on my Mac

## Prepare System Prompt

```sh
cat rag/mac/system-prompt-header.md > rag/mac/system-prompt.md;cat docs/user-guide.md >> rag/mac/system-prompt.md
```

## Model Serving

```sh
# in a separate terminal
unsloth run --model unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS \
    -c 16384 \
    -fa 1 \
    --parallel 1 \
    --load-mode none \
    --cache-type-k q4_0 \
    --cache-type-v q4_0 \
    --temp 0.7 \
    --top-p 0.95 \
    --top-k 20 \
    --min-p 0.0 \
    --presence-penalty 0.0 \
    --repeat-penalty 1.1 \
    --reasoning on \
    --no-mmproj \
    --host 0.0.0.0

# for dev only
unsloth start pi

# Start chat
unsloth chat --system-prompt "$(cat rag/mac/system-prompt.md)" unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS 
```
