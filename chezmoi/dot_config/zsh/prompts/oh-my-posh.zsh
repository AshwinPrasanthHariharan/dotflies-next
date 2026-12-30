typeset -g ZSH_PROMPT_ENGINE=oh-my-posh

if command -v oh-my-posh >/dev/null 2>&1; then
    eval "$(oh-my-posh init zsh --config "$HOME/.config/oh-my-posh/config.toml")"
else
    print -u2 "oh-my-posh is not installed"
    return 1
fi
