# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"
# plugins=(git)

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git
zsh-autosuggestions
zsh-syntax-highlighting
)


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


# 添加 Python pip 路径
export PATH="/Users/jiangzhou/Library/Python/3.9/bin:$PATH"

export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api"
export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/brew.git"
export HOMEBREW_CORE_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/homebrew-core.git"
export PATH="$HOME/.local/bin:$PATH"

function set_proxy_from_macos() {
    local proxy_settings=$(scutil --proxy)
    local http_enabled=$(echo "$proxy_settings" | awk '/HTTPEnable/ { print $3 }')
    if [[ "$http_enabled" == "1" ]]; then
        local http_host=$(echo "$proxy_settings" | awk '/HTTPProxy/ { print $3 }')
        local http_port=$(echo "$proxy_settings" | awk '/HTTPPort/ { print $3 }')
        export http_proxy="http://${http_host}:${http_port}"
        export HTTP_PROXY="http://${http_host}:${http_port}"
    fi
    local https_enabled=$(echo "$proxy_settings" | awk '/HTTPSEnable/ { print $3 }')
    if [[ "$https_enabled" == "1" ]]; then
        local https_host=$(echo "$proxy_settings" | awk '/HTTPSProxy/ { print $3 }')
        local https_port=$(echo "$proxy_settings" | awk '/HTTPSPort/ { print $3 }')
        export https_proxy="http://${https_host}:${https_port}"
        export HTTPS_PROXY="http://${https_host}:${https_port}"
    fi
    local socks_enabled=$(echo "$proxy_settings" | awk '/SOCKSEnable/ { print $3 }')
    if [[ "$socks_enabled" == "1" ]]; then
        local socks_host=$(echo "$proxy_settings" | awk '/SOCKSProxy/ { print $3 }')
        local socks_port=$(echo "$proxy_settings" | awk '/SOCKSPort/ { print $3 }')
        export all_proxy="socks5://${socks_host}:${socks_port}"
        export ALL_PROXY="socks5://${socks_host}:${socks_port}"
    fi
    if [[ "$http_enabled" == "1" || "$https_enabled" == "1" || "$socks_enabled" == "1" ]]; then
        export no_proxy="localhost,127.0.0.1,localaddress,.local,192.168.0.0/16,10.0.0.0/8,172.16.0.0/12"
        export NO_PROXY="$no_proxy"
    fi
}
if [[ "$OSTYPE" == "darwin"* ]]; then
	## MacOS
	### env
	# alias ls="ls --color"
  function get_app_id() {
    osascript -e "id of app \"$1\""
  }
  set_proxy_from_macos
fi

# Quick attach to a persistent Zellij session for Ghostty Quick Terminal.
qz() {
    local session_name="${1:-quickterm}"
    if [[ -n "${ZELLIJ:-}" ]]; then
        print -P "%F{yellow}Already inside Zellij.%f"
        return 0
    fi
    command zellij attach -c "$session_name"
}

alias zls='zellij list-sessions'

# User Python command-line tools, including yt-dlp.
export PATH="$HOME/Library/Python/3.14/bin:$PATH"
