export EDITOR=vim
export VISUAL=vim
export LESS="-ErX $LESS"
export DISABLE_SPRING=1

# Add a directory to PATH only if it isn't already there.
path_prepend() { [[ ":$PATH:" == *":$1:"* ]] || PATH="$1:$PATH"; }
path_append()  { [[ ":$PATH:" == *":$1:"* ]] || PATH="$PATH:$1"; }

# /usr/bin, /usr/local/bin etc. come from /etc/paths. /opt/homebrew/bin is needed so 004_brew.sh can find brew.
path_prepend /opt/homebrew/bin
path_prepend "$HOME/bin"
export PATH
