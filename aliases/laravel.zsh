# Laravel / Artisan
# -----------------

alias a:='php artisan'
alias sail='[ -f sail ] && bash sail || bash vendor/bin/sail'

# Cache
alias a:cacheclear='php artisan cache:clear'

# Commands (modern replacement for the old `command:make`)
alias a:command='php artisan make:command'

# Config
alias a:confpub='php artisan config:publish'

# Controllers
alias a:controller='php artisan make:controller'

# Database
alias a:seed='php artisan db:seed'
alias a:key='php artisan key:generate'
alias a:migrate='php artisan migrate'
alias a:mig='a:migrate'
alias a:miginstall='php artisan migrate:install'
alias a:migrefresh='php artisan migrate:refresh'
alias a:migreset='php artisan migrate:reset'
alias a:migrollback='php artisan migrate:rollback'
alias a:rollback='a:migrollback'
# `migrate:make`/`migrate:create` were renamed to `make:migration`.
alias a:migmake='php artisan make:migration'
alias a:migcreate='php artisan make:migration'

# Sessions
alias a:stable='php artisan session:table'
