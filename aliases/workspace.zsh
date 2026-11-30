# Project shortcuts
# -----------------
# Override these roots in ~/.zshrc *before* sourcing .zsh_aliases, e.g.
#   export WORKSPACE="$HOME/work"
#   export PERSONAL_PROJECTS="$HOME/src"
#   export DEVDAILY_WEBROOT="/srv/devdaily"

: "${WORKSPACE:=$HOME/Desktop/namespace/working}"
: "${PERSONAL_PROJECTS:=$HOME/Desktop/personal/github}"
: "${DEVDAILY_WEBROOT:=/web/apache/htdocs/devdaily}"

# cd into a project under $WORKSPACE; takes a single directory name.
proj() {
  if [[ -z "$1" ]]; then
    print -u2 -- 'usage: proj <project-name>'
    return 1
  fi
  local target="$WORKSPACE/$1"
  if [[ ! -d "$target" ]]; then
    print -u2 -- "proj: no such directory: $target"
    return 1
  fi
  cd "$target"
}

alias working="cd '$WORKSPACE'"
alias oxmart='proj oxmart'
alias calcu-app='proj calcu_web-app'
alias calcu-api='proj calcu_web-api'
alias affiliateman='proj affiliateman'
alias oriai-relatedly='proj oriai_relatedly'
alias nft-app='proj nft-app'
alias riverexpress-web='proj riverexpress_admin-web'
alias riverexpress-api='proj riverexpress-api'
alias techbrain-app='proj techbrain-app'
alias worldtimes='proj worldtimes'
alias klotho='proj klotho'

alias petshop="cd '$PERSONAL_PROJECTS/rajdhani-petshop'"
alias codemantra="cd '$PERSONAL_PROJECTS/codemantras'"

alias html="cd '$DEVDAILY_WEBROOT/html'"
alias logs="cd '$DEVDAILY_WEBROOT/logs'"
