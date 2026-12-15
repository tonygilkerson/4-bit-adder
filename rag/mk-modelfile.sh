#!/usr/bin/env bash
cat rag/Modelfile-header > rag/Modelfile
cat docs/user-guide.md >> rag/Modelfile
printf '\n"""\n' >> rag/Modelfile
