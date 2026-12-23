'builtin' 'local' '-a' 'p10k_config_opts'
[[ ! -o 'aliases'         ]] || p10k_config_opts+=('aliases')
[[ ! -o 'sh_glob'         ]] || p10k_config_opts+=('sh_glob')
[[ ! -o 'no_brace_expand' ]] || p10k_config_opts+=('no_brace_expand')
'builtin' 'setopt' 'no_aliases' 'no_sh_glob' 'brace_expand'

() {
  emulate -L zsh -o extended_glob

  unset -m '(POWERLEVEL9K_*|DEFAULT_USER)~POWERLEVEL9K_GITSTATUS_DIR'

  # =================================
  # PROMPT LAYOUT
  # =================================
  typeset -g POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(
    ssh_session
    dir
    vcs
    newline
    prompt_char
  )

  typeset -g POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(
    pixi
    python
    timer
  )

  # =================================
  # SPACING & PLAIN SEPARATORS
  # =================================
  typeset -g POWERLEVEL9K_MODE=nerdfont-v3
  typeset -g POWERLEVEL9K_BACKGROUND=
  typeset -g POWERLEVEL9K_LEFT_SEGMENT_SEPARATOR=''
  typeset -g POWERLEVEL9K_RIGHT_SEGMENT_SEPARATOR=''
  typeset -g POWERLEVEL9K_LEFT_SUBSEGMENT_SEPARATOR=''
  typeset -g POWERLEVEL9K_RIGHT_SUBSEGMENT_SEPARATOR=''
  typeset -g POWERLEVEL9K_LEFT_PROMPT_FIRST_SEGMENT_START_SYMBOL=''
  typeset -g POWERLEVEL9K_LEFT_PROMPT_LAST_SEGMENT_END_SYMBOL=''
  typeset -g POWERLEVEL9K_RIGHT_PROMPT_FIRST_SEGMENT_START_SYMBOL=''
  typeset -g POWERLEVEL9K_RIGHT_PROMPT_LAST_SEGMENT_END_SYMBOL=''
  typeset -g POWERLEVEL9K_EMPTY_LINE_LEFT_PROMPT_FIRST_SEGMENT_END_SYMBOL='%{%}'
  typeset -g POWERLEVEL9K_EMPTY_LINE_RIGHT_PROMPT_FIRST_SEGMENT_START_SYMBOL='%{%}'
  typeset -g POWERLEVEL9K_WHITESPACE_BETWEEN_LEFT_SEGMENTS=''
  typeset -g POWERLEVEL9K_WHITESPACE_BETWEEN_RIGHT_SEGMENTS=' '
  typeset -g POWERLEVEL9K_MULTILINE_FIRST_PROMPT_PREFIX=
  typeset -g POWERLEVEL9K_MULTILINE_NEWLINE_PROMPT_PREFIX=
  typeset -g POWERLEVEL9K_MULTILINE_LAST_PROMPT_PREFIX=
  typeset -g POWERLEVEL9K_MULTILINE_FIRST_PROMPT_SUFFIX=
  typeset -g POWERLEVEL9K_MULTILINE_NEWLINE_PROMPT_SUFFIX=
  typeset -g POWERLEVEL9K_MULTILINE_LAST_PROMPT_SUFFIX=
  typeset -g POWERLEVEL9K_MULTILINE_FIRST_PROMPT_GAP_CHAR=' '

  typeset -g POWERLEVEL9K_PROMPT_ADD_NEWLINE=false
  typeset -g POWERLEVEL9K_TRANSIENT_PROMPT=always
  typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
  typeset -g POWERLEVEL9K_DISABLE_HOT_RELOAD=true

  function p10k-on-pre-prompt() {
    p10k display '1'=show
    [[ $P9K_TTY == old ]] && p10k display 'empty_line'=show || p10k display 'empty_line'=hide
    [[ $ZGIT == 1 ]] && p10k display '*/left/vcs'=show || p10k display '*/left/vcs'=hide
    [[ $ZSSH == 1 ]] && p10k display '*/left/ssh_session'=show || p10k display '*/left/ssh_session'=hide
    [[ $ZPY == 1 ]] && p10k display '*/right/pixi'=show '*/right/python'=show ||
      p10k display '*/right/pixi'=hide '*/right/python'=hide
    [[ $ZTIMER == 1 ]] && p10k display '*/right/timer'=show || p10k display '*/right/timer'=hide
  }

  function p10k-on-post-prompt() {
    p10k display 'empty_line|1'=hide
  }

  # =================================
  # PATH (always enabled, full style, blue)
  # =================================
  typeset -g POWERLEVEL9K_DIR_FOREGROUND=blue
  typeset -g POWERLEVEL9K_SHORTEN_STRATEGY=
  typeset -g POWERLEVEL9K_DIR_MAX_LENGTH=0
  typeset -g POWERLEVEL9K_DIR_SHOW_WRITABLE=v3
  typeset -g POWERLEVEL9K_DIR_CLASSES=()

  # =================================
  # GIT (Toggle: ZGIT=1 / 0)
  # =================================
  typeset -g POWERLEVEL9K_VCS_BACKEND=git
  typeset -g POWERLEVEL9K_VCS_MAX_INDEX_SIZE_DIRTY=-1
  typeset -g POWERLEVEL9K_VCS_STAGED_MAX_NUM=-1
  typeset -g POWERLEVEL9K_VCS_DISABLED_WORKDIR_PATTERN='~'
  function my_git_formatter() {
    emulate -L zsh
    if [[ -n $P9K_CONTENT ]]; then
      typeset -g my_git_format=$P9K_CONTENT
      return
    fi
    [[ $ZGIT == 1 ]] || { typeset -g my_git_format=; return; }

    local head=${VCS_STATUS_LOCAL_BRANCH:-${VCS_STATUS_TAG:-@${VCS_STATUS_COMMIT[1,7]}}}
    typeset -g my_git_format=" %F{242}|%f %F{#A277FF}${head//\%/%%}%f"
    (( VCS_STATUS_COMMITS_AHEAD > 0 )) &&
      my_git_format+=" %F{blue}⇡${VCS_STATUS_COMMITS_AHEAD}%f"
    (( VCS_STATUS_COMMITS_BEHIND > 0 )) &&
      my_git_format+=" %F{red}⇣${VCS_STATUS_COMMITS_BEHIND}%f"

    local staged=$(( VCS_STATUS_NUM_STAGED + VCS_STATUS_NUM_CONFLICTED ))
    (( staged > 0 )) && my_git_format+=" %F{green}±${staged}%f"
    (( VCS_STATUS_NUM_UNSTAGED + VCS_STATUS_NUM_UNTRACKED > 0 )) &&
      my_git_format+=" %F{yellow}✗%f"
  }
  functions -M my_git_formatter 2>/dev/null
  typeset -g POWERLEVEL9K_VCS_DISABLE_GITSTATUS_FORMATTING=true
  typeset -g POWERLEVEL9K_VCS_CONTENT_EXPANSION='${$((my_git_formatter(1)))+${my_git_format}}'
  typeset -g POWERLEVEL9K_VCS_LOADING_CONTENT_EXPANSION='${$((my_git_formatter()))+${my_git_format}}'
  typeset -g POWERLEVEL9K_VCS_VISUAL_IDENTIFIER_EXPANSION=''

  # =================================
  # SSH (Toggle: ZSSH=1 / 0, alongside the path)
  # =================================
  typeset -g POWERLEVEL9K_SSH_SESSION_FOREGROUND=green
  function prompt_ssh_session() {
    [[ $ZSSH == 1 ]] || return
    p10k segment -f green -t " %m %F{242}|%f " -e
  }

  # =================================
  # PIXI (Toggle: ZPY=1 / 0, takes priority over Python)
  # =================================
  typeset -g POWERLEVEL9K_PIXI_FOREGROUND=green
  function prompt_pixi() {
    [[ $ZPY == 1 ]] || return
    [[ -n $PIXI_PROJECT_NAME || -n $PIXI_ENVIRONMENT_NAME ]] || return
    p10k segment -f green -t "󰏗 ${PIXI_PROJECT_NAME}:${PIXI_ENVIRONMENT_NAME}"
  }

  # =================================
  # PYTHON / VENV (Toggle: ZPY=1 / 0, hidden when Pixi is active)
  # =================================
  typeset -g POWERLEVEL9K_PYTHON_FOREGROUND=green
  function prompt_python() {
    [[ $ZPY == 1 ]] || return
    [[ -z $PIXI_PROJECT_NAME && -z $PIXI_ENVIRONMENT_NAME ]] || return

    local py_bin
    if [[ -n $VIRTUAL_ENV ]]; then
      py_bin="$VIRTUAL_ENV/bin/python"
    elif [[ -n $CONDA_PREFIX ]]; then
      py_bin="$CONDA_PREFIX/bin/python"
    else
      return
    fi

    [[ -x $py_bin ]] || return
    local ver
    ver=$("$py_bin" -V 2>&1)
    ver=${ver#Python }
    p10k segment -f green -t " ${ver}"
  }

  # =================================
  # EXECUTION TIME (Toggle: ZTIMER=1 / 0, threshold = 5s)
  # =================================
  typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_THRESHOLD=5
  typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_PRECISION=0
  typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_FORMAT='d h m s'
  typeset -g POWERLEVEL9K_TIMER_FOREGROUND=yellow

  function prompt_timer() {
    [[ $ZTIMER == 1 ]] || return
    (( P9K_COMMAND_DURATION_SECONDS >= 5 )) || return
    local duration
    local separator=""
    printf -v duration "%.${POWERLEVEL9K_COMMAND_EXECUTION_TIME_PRECISION}f" "$P9K_COMMAND_DURATION_SECONDS"
    if [[ $ZPY == 1 ]]; then
      if [[ -n $PIXI_PROJECT_NAME || -n $PIXI_ENVIRONMENT_NAME ]]; then
        separator="%F{242}|%F{yellow} "
      elif [[ -n $VIRTUAL_ENV && -x $VIRTUAL_ENV/bin/python ]]; then
        separator="%F{242}|%F{yellow} "
      elif [[ -n $CONDA_PREFIX && -x $CONDA_PREFIX/bin/python ]]; then
        separator="%F{242}|%F{yellow} "
      fi
    fi
    p10k segment -f yellow -t "${separator}${duration}s"
  }

  # =================================
  # FINAL & TRANSIENT PROMPT (magenta on 0, red on >0)
  # =================================
  typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND=magenta
  typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND=red
  typeset -g POWERLEVEL9K_PROMPT_CHAR_{OK,ERROR}_{VIINS,VICMD,VIVIS,VIOWR}_CONTENT_EXPANSION='❯'
  typeset -g POWERLEVEL9K_PROMPT_CHAR_LEFT_PROMPT_LAST_SEGMENT_END_SYMBOL=''

  # =================================
  # SECONDARY PROMPT (PS2) & WINDOW TITLE
  # =================================
  PROMPT2='%F{magenta}❯❯ %f'
  function _p10k_set_title() {
    print -Pn "\e]0;zsh in %1~\a"
  }
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _p10k_set_title

  (( ! $+functions[p10k] )) || p10k reload
}

typeset -g POWERLEVEL9K_CONFIG_FILE=${${(%):-%x}:a}

(( ${#p10k_config_opts} )) && setopt ${p10k_config_opts[@]}
'builtin' 'unset' 'p10k_config_opts'
