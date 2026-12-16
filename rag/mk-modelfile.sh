#!/usr/bin/env bash

# llama3.2-36
echo "FROM llama3.2:3b" > rag/Modelfile.llama3.2-3b
cat rag/Modelfile-header >> rag/Modelfile.llama3.2-3b
cat docs/user-guide.md >> rag/Modelfile.llama3.2-3b
printf '\n"""\n' >> rag/Modelfile.llama3.2-3b

# qwen3.5:2b
echo "FROM qwen3.5:2b" > rag/Modelfile.qwen3.5-2b
cat rag/Modelfile-header >> rag/Modelfile.qwen3.5-2b
cat docs/user-guide.md >> rag/Modelfile.qwen3.5-2b
printf '\n"""\n' >> rag/Modelfile.qwen3.5-2b

