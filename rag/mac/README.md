## RAG on my Mac

## Prepare System Prompt

```sh
cat rag/mac/system-prompt-header.md > rag/mac/system-prompt.md;cat docs/user-guide.md >> rag/mac/system-prompt.md
```

## Model Serving

```sh
# in a separate terminal
    # -c 49152 \
    # --reasoning-effort low \
# unsloth run --model unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS \
unsloth run --model unsloth/Qwen3.5-35B-A3B-GGUF:UD-IQ3_S \
    -c 24576 \
    -fa 1 \
    --parallel 3 \
    --load-mode none \
    --cache-type-k q4_0 \
    --cache-type-v q4_0 \
    --temp 1.0 \
    --top-p 0.95 \
    --top-k 20 \
    --min-p 0.0 \
    --presence-penalty 0.0 \
    --repeat-penalty 1.0 \
    --reasoning off \
    --no-mmproj \
    --host 0.0.0.0

unsloth run --model unsloth/Qwen3.5-35B-A3B-GGUF:UD-IQ3_S \
    -c 24576 \
    -fa 1 \
    --parallel 2 \
    --cache-type-k q8_0 \
    --cache-type-v q8_0 \
    --temperature 0.7 \
    --top-p 0.8 \
    --top-k 20 \
    --min-p 0.0 \
    --presence-penalty 1.5 \
    --repetition-penalty 1.0 \
    --reasoning off \
    --no-mmproj \
    --disable-tools \
    --host 0.0.0.0

# for dev only
unsloth start pi

# Start chat
unsloth chat --system-prompt "$(cat rag/mac/system-prompt.md)" unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS 
unsloth chat --system-prompt "$(cat rag/mac/system-prompt.md)" unsloth/Qwen3.5-35B-A3B-GGUF:UD-IQ3_S
```
