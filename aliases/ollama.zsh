# Claude Code via Ollama
# ----------------------
# Usage: cc [model_name] [extra_claude_flags...]

if (( $+commands[ollama] )); then
  # Pull a model; defaults to the model named in cc()'s error message.
  ccpull() { ollama pull "${1:-qwen3.5:9b}"; }

  cc() {
    local model=''

    # First non-flag argument is treated as the model name.
    if [[ -n "$1" && "$1" != -* ]]; then
      model="$1"
      shift
    else
      # Otherwise auto-detect the first installed model.
      model=$(ollama list 2>/dev/null | awk 'NR==2 {print $1}')
    fi

    if [[ -z "$model" ]]; then
      print -u2 -- "Error: No Ollama models found. Run 'ccpull qwen3.5:9b' first."
      return 1
    fi

    print -r -- "Launching Claude Code with model: $model"
    ollama launch claude --model "$model" -- "$@"
  }
fi
