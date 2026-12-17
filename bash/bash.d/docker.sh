export COMPOSE_MENU=false

alias dc='docker compose'
alias d='docker'

# Completion for the aliases, using docker's own completion (which understands `docker compose`).
# Loaded on first <TAB> so shell startup doesn't pay for it.
_docker_cobra_load() { declare -F __start_docker >/dev/null || source <(command docker completion bash); }
_d_complete() {
  _docker_cobra_load
  COMP_WORDS[0]=docker; COMP_LINE="docker${COMP_LINE#d}"; ((COMP_POINT += 5))
  __start_docker
}
_dc_complete() {
  _docker_cobra_load
  COMP_WORDS=(docker compose "${COMP_WORDS[@]:1}"); ((COMP_CWORD += 1))
  COMP_LINE="docker compose${COMP_LINE#dc}"; ((COMP_POINT += 12))
  __start_docker
}
complete -o default -F _d_complete d
complete -o default -F _dc_complete dc
