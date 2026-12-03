# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export EDITOR=/usr/bin/vim

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Which plugins would you like to load?
plugins=(
    # other plugins...
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf-tab
    ssh
    z
#    zsh-vi-mode
)

# zsh-vim-mode configuration
# CURSOR
#MODE_CURSOR_VIINS="#00ff00 blinking bar"
#MODE_CURSOR_REPLACE="$MODE_CURSOR_VIINS #ff0000"
#MODE_CURSOR_VICMD="green block"
#MODE_CURSOR_SEARCH="#ff00ff steady underline"
#MODE_CURSOR_VISUAL="$MODE_CURSOR_VICMD steady bar"
#MODE_CURSOR_VLINE="$MODE_CURSOR_VISUAL #00ffff"
# PROMPT
#MODE_INDICATOR_VIINS='%F{15}<%F{8}INSERT<%f'
#MODE_INDICATOR_VICMD='%F{10}<%F{2}NORMAL<%f'
#MODE_INDICATOR_REPLACE='%F{9}<%F{1}REPLACE<%f'
#MODE_INDICATOR_SEARCH='%F{13}<%F{5}SEARCH<%f'
#MODE_INDICATOR_VISUAL='%F{12}<%F{4}VISUAL<%f'
#MODE_INDICATOR_VLINE='%F{12}<%F{4}V-LINE<%f'

# fzf tab compleetion
# Enable fuzzy matching for completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z} r:|=*' 'l:|=*'

# Better UI for fzf-tab
zstyle ':fzf-tab:*' fzf-min-height 10
zstyle ':fzf-tab:*' switch-group ',' '.'

# Fuzzy autocomplete (fzf)
export FZF_DEFAULT_OPTS="
  --bind=j:down
  --bind=k:up
  --bind=ctrl-j:down
  --bind=ctrl-k:up
  --bind=h:preview-half-page-up
  --bind=l:preview-half-page-down
  --layout=reverse
"

# fzf-tab vim-style navigation
zstyle ':fzf-tab:*' fzf-bindings \
  'j:down' \
  'k:up' \
  'ctrl-j:down' \
  'ctrl-k:up'

# zsh-vi-mode
#
#ZVM_SYSTEM_CLIPBOARD_ENABLED=true
# The plugin will auto execute this zvm_after_select_vi_mode function
function zvm_after_select_vi_mode() {
  case $ZVM_MODE in
    $ZVM_MODE_NORMAL)
      # Something you want to do...
      MODE="%F{red}NORMAL%f"
    ;;
    $ZVM_MODE_INSERT)
      # Something you want to do...
      MODE="%F{green}INSERT%f"
    ;;
    $ZVM_MODE_VISUAL)
      # Something you want to do...
      MODE="%F{yellow}VISUAL%f"
    ;;
    $ZVM_MODE_VISUAL_LINE)
      # Something you want to do...
    ;;
    $ZVM_MODE_REPLACE)
      # Something you want to do...
      MODE="%F{cyan}REPLACE%f"
    ;;
  esac
  RPROMPT=" $MODE"
}

# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
#
#
# From bash
export PATH=~/.local/bin:$PATH
#source ~/py_envs/bin/activate
alias trs="tmux rename-session"
# Stern autocomplete
source <(stern --completion=zsh)

# Login to RedHat Openshift Clusters
# NonProd
alias oclogindcr="oc login https://api.cluster0016.non-prod.ichp.ing.net:6443 --username=ze58nl"
alias ocloginwpr="oc login https://api.cluster0017.non-prod.ichp.ing.net:6443 --username=ze58nl"
# PROD
alias oclogindcrprod="oc login https://api.cluster0018.prod.ichp.ing.net:6443 --username=ze58nl"
alias ocloginwprprod="oc login https://api.cluster0019.prod.ichp.ing.net:6443 --username=ze58nl"
# Open JDK paths from brew
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk@25/bin:$PATH"
export PATH="/opt/homebrew/bin:$PATH"

# oc tail logs using substring from podname
oclogs() {
    local follow=""

    if [ "$#" -eq 1 ]; then
        :
    elif [ "$#" -eq 2 ] && [ "$1" = "-f" ]; then
        follow="-f"
        shift
    else
        echo "Usage: oclogs [-f] <pod-name-pattern>" >&2
        return 1
    fi

    local pod
    pod=$(
        oc get po --no-headers \
        | awk '{print $1}' \
        | grep "$1" \
        | head -n1
    )

    if [ -z "$pod" ]; then
        echo "No pod found matching '$1'" >&2
        return 1
    fi

    oc logs $follow "$pod"
}
