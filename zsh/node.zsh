# Node.js prompt segment - shows the node version mise resolves for the cwd,
# only when the cwd looks like a Node project.

_node_prompt_update() {
  NODE_PROMPT=''

  [[ -f package.json || -f .nvmrc || -f .node-version || -d node_modules ]] || return

  if (( ! $+commands[mise] )); then
    NODE_PROMPT=" %F{202}${NODE_SYMBOL} mise not found%f"
    return
  fi

  local node_version
  node_version=$(mise current node 2>/dev/null)
  [[ -z $node_version ]] && return

  NODE_PROMPT=" %F{green}${NODE_SYMBOL} ${node_version}%f"
}

precmd_functions+=( _node_prompt_update )
