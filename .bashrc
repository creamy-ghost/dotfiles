#
# ~/.bashrc
#

source ~/.private_bashrc
source ~/.secrets

# aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias cat='bat --paging=never'
alias tree='eza --icons=auto --tree'
alias find='fd'
alias t='tldr'
alias http='httpie'
alias ghc='gh copilot'
alias man='batman'
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export BAT_THEME="Dracula"
alias config='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
alias neofetch='fastfetch'
alias fastget='aria2c -j 4 -x 2 -s 2 -k 1M -c -m 5 --file-allocation=falloc'
alias turboget='aria2c -x 16 -s 16 -c -k 1M -m 0 --file-allocation=falloc'
# stupid 502 server issues:
alias slowget='aria2c -c --max-tries=0 --retry-wait=30 --timeout=120 --connect-timeout=60 --lowest-speed-limit=1024 --max-connection-per-server=2 --split=2 --min-split-size=50M --continue=true --auto-save-interval=30 --console-log-level=error --summary-interval=30 --user-agent="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36" --header="Accept: */*" --header="Accept-Language: en-US,en;q=0.9"'

# bashe theme
eval "$(starship init bash)"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion

# GOPATH
PATH=$PATH:$(go env GOPATH)/bin

# Created by `pipx` on 2025-02-08 22:04:14
export PATH="$PATH:$HOME/.local/bin"

# PYTHON
#export PYTHON_KEYRING_BACKEND=keyring.backends.null.Keyring

#export PIP_INDEX_URL=https://package-mirror.liara.ir/repository/pypi/simple

# PYENV
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"



# droid fleet
export PATH="$HOME/Projects/droid-mgmt/bin:$PATH"
