# Retrieval-Augmented Generation (RAG)

I plan to setup a super simple RAG on an old laptop to explain what this project does. 

## Setup

### take 1

```sh
# todo - set this up with direnv

# start server in its own terminal window
export OLLAMA_FLASH_ATTENTION="1"
export OLLAMA_KV_CACHE_TYPE="q8_0" 
export OLLAMA_KEEP_ALIVE=-1 
/home/linuxbrew/.linuxbrew/opt/ollama/bin/ollama serve

  # verify
ollama run llama3.2:3b --verbose
```

### take 2

```sh
ollama create 4bit-instructor -f rag/Modelfile/Modelfile

ollama list

ollama run 4bit-instructor  --verbose "Summarize the main overview of this project in three bullet points."
```