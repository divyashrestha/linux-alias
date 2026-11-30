# Git shortcuts
# -------------

alias g='git'
alias gp='git push'
alias gl='git pull'
alias gs='git status'
alias gb='git branch'
alias gco='git checkout'

# Push the current branch to origin (the old `gpom` assumed master).
gpush() {
  local branch
  branch=$(git branch --show-current) || return 1
  if [[ -z "$branch" ]]; then
    print -u2 -- 'gpush: detached HEAD — nothing to push'
    return 1
  fi
  git push origin "$branch"
}
alias gpom='gpush' # legacy name kept for muscle memory
