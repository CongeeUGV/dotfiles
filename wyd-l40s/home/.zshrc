# --------------------------------------
# ~/.zshrc 配置清单
# --------------------------------------

# ---- Oh My Zsh 核心设置 ----
export ZSH="$HOME/.oh-my-zsh"  # Oh My Zsh 主目录
ZSH_THEME="robbyrussell"       # 轻量主题，保证提示符响应快
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)  # 常用的 Git 与提示插件
source "$ZSH/oh-my-zsh.sh"

# ---- 启动性能调优 ----
DISABLE_AUTO_UPDATE="true"     # 禁用自动更新检查，加快启动
DISABLE_MAGIC_FUNCTIONS="true" # 关闭耗时的魔法函数，避免大型仓库迟滞

# ---- 历史记录策略 ----
HISTSIZE=10000                 # 内存中保存 1 万条命令
SAVEHIST=100000                 # 磁盘上保存 1 万条命令
setopt inc_append_history      # 命令执行后立即写入历史文件
setopt share_history           # 多个 shell 共享历史

# ---- 环境变量与镜像 ----
export HF_ENDPOINT="https://hf-mirror.com"                            # Hugging Face 镜像
# export UV_INDEX_URL="https://mirrors2.westlake.edu.cn/pypi/simple"    # uv 旧版镜像变量
# export UV_DEFAULT_INDEX="https://mirrors2.westlake.edu.cn/pypi/simple" # uv 推荐镜像变量

unset UV_INDEX_URL
unset UV_DEFAULT_INDEX
export PATH="/home/jiangzhou/nvim-linux-x86_64/bin:/home/jiangzhou/.local/bin:/home/jiangzhou/bin:/home/jiangzhou/.cargo/bin:/home/jiangzhou/miniconda3/condabin:/home/jiangzhou/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin"

# ---- 外部环境初始化 ----
[[ -r "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"                 # 自定义环境变量
[[ -r "$HOME/.config/mihomo/mihomo.sh" ]] && source "$HOME/.config/mihomo/mihomo.sh"  # 代理脚本
[[ -r "/home/jiangzhou/miniconda3/etc/profile.d/conda.sh" ]] && source "/home/jiangzhou/miniconda3/etc/profile.d/conda.sh" # Conda 初始化
[[ -r "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"                         # Rust 工具链

# ---- 安全默认值 ----
unset CUDA_VISIBLE_DEVICES     # 默认不占用 GPU，到用时再显式设置

# ---- 彩色目录输出 ----
if command -v dircolors >/dev/null; then
  if [[ -r "$HOME/.dircolors" ]]; then
    eval "$(dircolors -b "$HOME/.dircolors")"
  else
    eval "$(dircolors -b)"
  fi
  alias ls='ls --color=auto'   # 支持彩色输出时自动开启
fi

# ---- 常用别名 ----
alias ll='ls -lh'              # 长列表 + 人类可读大小
alias la='ls -A'               # 显示隐藏文件
alias l='ls -CF'               # 多列展示
alias gs='git status'          # 快速查看 Git 状态
alias ..='cd ..'               # 返回上级目录
alias grep='grep --color=auto' # grep 高亮结果

# ---- 自定义函数 ----
function diffusers_env() {     # 进入 Diffusers 实验虚拟环境
  source /home/jiangzhou/CODE/MyDiffusers/.venv/bin/activate
}

function freeze_top() {        # 导出顶层依赖列表
  local req_file="${1:-requirements.txt}"
  uv pip tree --depth 0 | sed "s/ v/==/g" >"$req_file"
  echo "top level dependencies are frozen in $req_file"
}

function freeze_all() {        # 完整冻结当前依赖
  local req_file="${1:-requirements.txt}"
  uv pip freeze >"$req_file"
  echo "all dependencies are frozen in $req_file"
}

function hg() {                # 在历史记录中搜索关键字
  if [[ -z "$1" ]]; then
    echo "用法: hg <关键词>"
    return
  fi
  history | grep "$1"
}

function CVD() {               # 快速设置 CUDA_VISIBLE_DEVICES
  export CUDA_VISIBLE_DEVICES=$1
  echo "CUDA_VISIBLE_DEVICES is set to $CUDA_VISIBLE_DEVICES"
}
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
#
#
ZSH_THEME="robbyrussell"
# plugins=(git)
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# ===============================
# History
# ===============================
HISTSIZE=10000
SAVEHIST=10000
setopt inc_append_history
setopt share_history



# ===============================
# Safety for HPC / Slurm
# ===============================
unset CUDA_VISIBLE_DEVICES

# ===============================
# Aliases
# ===============================
alias ll='ls -lh'
alias la='ls -A'
alias gs='git status'
alias ..='cd ..'

# ===============================
# Prompt speed
# ===============================
DISABLE_AUTO_UPDATE="true"
DISABLE_MAGIC_FUNCTIONS="true"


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

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# plugins=(git)
#
# source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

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

# ===============================
# Imports & environment from ~/.bashrc
# ===============================
if [[ -r "$HOME/.local/bin/env" ]]; then
  source "$HOME/.local/bin/env"
fi



function hg() {
  if [[ -z "$1" ]]; then
    echo "用法: hg <关键词>"
    return
  fi

  history | grep "$1"
}

function CVD() {
  export CUDA_VISIBLE_DEVICES=$1
  echo "CUDA_VISIBLE_DEVICES is set to $CUDA_VISIBLE_DEVICES"
}

alias l='ls -CF'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

if command -v dircolors >/dev/null; then
  if [[ -r "$HOME/.dircolors" ]]; then
    eval "$(dircolors -b "$HOME/.dircolors")"
  else
    eval "$(dircolors -b)"
  fi
  alias ls='ls --color=auto'
fi

if [[ -r "/home/jiangzhou/miniconda3/etc/profile.d/conda.sh" ]]; then
  source "/home/jiangzhou/miniconda3/etc/profile.d/conda.sh"
fi

if [[ -r "$HOME/.cargo/env" ]]; then
  source "$HOME/.cargo/env"
fi


export HF_ENDPOINT="https://hf-mirror.com"

# export UV_INDEX_URL="https://mirrors2.westlake.edu.cn/pypi/simple"
# export UV_DEFAULT_INDEX="https://mirrors2.westlake.edu.cn/pypi/simple"

export PATH="/home/jiangzhou/nvim-linux-x86_64/bin:/home/jiangzhou/.local/bin:/home/jiangzhou/bin:/home/jiangzhou/.cargo/bin:/home/jiangzhou/miniconda3/condabin:/home/jiangzhou/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin"
if [[ -r "/home/jiangzhou/tools/mihomo/script/common.sh" && -r "/home/jiangzhou/tools/mihomo/script/clashctl.sh" ]]; then
  source /home/jiangzhou/tools/mihomo/script/common.sh
  source /home/jiangzhou/tools/mihomo/script/clashctl.sh
  watch_proxy
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# export ANTHROPIC_BASE_URL="https://your-anthropic-compatible-endpoint"
# export ANTHROPIC_AUTH_TOKEN="replace-me"

# codex-physical-cwd-wrapper
# Use the physical cwd so Codex does not receive a symlinked workdir like /home/... when the
# real project lives under /datapool/..., which can trigger ENOENT during cwd normalization.
function codex() {
  local arg
  for arg in "$@"; do
    case "$arg" in
      -C|--cd|--cd=*)
        command codex "$@"
        return $?
        ;;
    esac
  done

  local physical_pwd
  physical_pwd="$(pwd -P 2>/dev/null)" || physical_pwd="$PWD"
  command codex -C "$physical_pwd" "$@"
}
