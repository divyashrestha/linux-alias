# Navigation and listing
# ----------------------

# Long listing with file-type indicators.
alias ll='ls -alF'
# All entries except . and ..
alias la='ls -A'
# Detailed listing (kept the effective value of the two old `l` definitions).
alias l='ls -al'
# All entries, colored, with file-type indicators.
alias lf='ls -aFG'
# Page through a detailed listing.
alias lm='ls -al | more'
# Only directories in the current location.
alias dirs="ls -al | grep '^d'"

# Directory navigation.
alias ..='cd ..'
alias cd..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'

# Miscellaneous.
alias c='clear'
alias h='history'
alias f-size='du -sh'

if (( $+commands[xclip] )); then
  alias pbcopy='xclip -sel clip'
fi
