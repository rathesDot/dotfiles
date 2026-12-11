# Shortcuts
alias copyssh="pbcopy < $HOME/.ssh/id_rsa.pub"
alias reloadcli="source $HOME/.zshrc"
alias reloaddns="dscacheutil -flushcache && sudo killall -HUP mDNSResponder"
alias ll="${HOMEBREW_PREFIX:-/opt/homebrew}/opt/coreutils/libexec/gnubin/ls -ahlF --color --group-directories-first"
alias weather="curl -4 http://wttr.in"
alias shrug="echo '¯\_(ツ)_/¯' | pbcopy"

# Directories
# No argument: go to the repo. doctor: check this Mac. sync: pull and re-link.
dotfiles() {
  case "$1" in
    doctor) sh "$DOTFILES/scripts/doctor.sh" ;;
    sync) git -C "$DOTFILES" pull --ff-only && sh "$DOTFILES/scripts/link.sh" ;;
    *) cd "$DOTFILES" ;;
  esac
}
alias library="cd $HOME/Library"

alias h="cd $HOME/Herd"
alias d="cd $HOME/Developer"

# Laravel
alias a="php artisan"

# Python
alias python='python3'
alias pip='pip3'