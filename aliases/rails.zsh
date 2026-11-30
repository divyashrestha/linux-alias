# Rails development
# -----------------

alias r='rails'
alias rg='rails g'
alias rs='rails s'
alias rsb='rs -b 0.0.0.0'
alias rc='rails c'
alias rn='rails new'
alias rdb='rails dbconsole' # renamed from `rb`, which clashed with `ruby`
alias rp='rails plugin'
alias ra='rails application'
alias rd='rails destroy'
alias rjobs='r jobs:work'
alias dbm='rake db:migrate'

alias rubocop='bundle exec rubocop'
alias rspec='bundle exec rspec'
alias rspec-d='rails db:create RAILS_ENV=test && bundle exec rspec'
alias rspec-p='rake parallel:setup parallel:spec parallel:drop'

alias rails-clear='rails tmp:clear log:clear jobs:clear'
# `javascript:clobber`/`css:clobber` were removed in modern Rails; assets:clobber covers both.
alias rails-clobber='rails assets:clobber'
alias rails-clear-all='rails-clobber && rails-clear'
alias rails-annotate='bundle exec annotate --models'
alias rails-reannotate='rails-annotate -d && rails-annotate'
alias rails-test='bundle exec rspec && rails-clear'
alias rails-check='bundle exec rake lint && rails-test'
alias rails-prepare='rails-check && rails-annotate'
alias rails-start='overmind start -f Procfile.dev'
alias rails-stop='rm -f ./.overmind.sock'
alias rails-restart='rails-stop && rails-start'
alias rails-connect='overmind connect'

if (( $+commands[microsoft-edge] )); then
  alias open-coverage='microsoft-edge coverage/index.html'
fi
