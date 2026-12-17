# Retrieval-Augmented Generation (RAG)

I plan to setup a super simple RAG on an old laptop to explain what this project does. 

## Setup

```sh
# todo - set this up with direnv

# start server in its own terminal window
export OLLAMA_FLASH_ATTENTION="1"
export OLLAMA_KV_CACHE_TYPE="q8_0" 
export OLLAMA_KEEP_ALIVE=-1 
/home/linuxbrew/.linuxbrew/opt/ollama/bin/ollama serve

# pull
ollama pull llama3.2:3b
ollama pull qwen3.5:2b

# Create
rag/thinkpad/mk-modelfile.sh
ollama create 4bit-llama3-2-3b -f rag/Modelfile.llama3.2-3b
ollama create 4bit-qwen3-5-2b -f rag/Modelfile.qwen3.5-2b

ollama list

ollama run 4bit-llama3-2-3b --verbose "Summarize the main overview of this project in three bullet points."
ollama run 4bit-qwen3-5-2b  --think=false --verbose "Summarize the main overview of this project in three bullet points."
ollama run 4bit-qwen3-5-2b --think=false --verbose "show me the example of adding binary number 1001 and 0010"
ollama run 4bit-qwen3-5-2b --verbose "show me the example of adding binary number 1001 and 0010"
ollama run 4bit-qwen3-5-2b --verbose
```
