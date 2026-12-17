#!/usr/bin/env bash

# qwen3.5:2b
echo "FROM qwen3.5:2b" > rag/thinkpad/Modelfile.qwen3.5-2b
cat rag/thinkpad/Modelfile-header >> rag/thinkpad/Modelfile.qwen3.5-2b
cat docs/user-guide.md >> rag/thinkpad/Modelfile.qwen3.5-2b
printf '\n"""\n' >> rag/thinkpad/Modelfile.qwen3.5-2b

