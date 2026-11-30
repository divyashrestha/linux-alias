# Docker / Docker Compose
# -----------------------
# Helpers forward arguments safely with "$@".

if (( $+commands[docker] )); then
  dc-fn() { docker compose "$@" }
  dcr-fn() { docker compose run "$@" }

  alias dc=dc-fn
  alias dcr=dcr-fn
  alias dcud='docker compose up'
  alias dcu='docker compose up -d'
  alias dcd='docker compose down'
  alias dcrs='docker compose restart'
  alias dim='docker images'
  alias dps='docker ps'
  alias dpsa='docker ps -a'
  alias d-remove='docker rm'
  alias d-stop='docker stop'

  # The app container used by dcrd/dcrt is assumed to be named "app".
  alias dcrd='docker compose run --rm app bash'
  alias dcrt='docker compose run --rm -e RAILS_ENV=test app bash'

  # Pruning is destructive, so ask first.
  dsp() {
    local ans
    print -n 'Prune all unused Docker data? [y/N] '
    read -r ans
    [[ "$ans" == [yY] ]] && docker system prune --all
  }

  # Recreate phpMyAdmin (the old aliases were missing the image name).
  phpmyadmin-start() {
    docker rm -f phpmyadmin >/dev/null 2>&1
    docker run -d --name phpmyadmin \
      -e PMA_HOST=172.17.0.1 -e UPLOAD_LIMIT=5120M -p 8081:80 phpmyadmin
  }
  alias phpmyadmin='phpmyadmin-start'
  alias phpmyadmin-restart='phpmyadmin-start'
fi
