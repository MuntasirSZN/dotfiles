fish_config theme choose catppuccin-mocha --color-theme=dark
fenv source /etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh

zoxide init --cmd cd fish | source
atuin init fish | source
batpipe | source
direnv hook fish | source
fnm env --use-on-cd --shell fish | source

function starship_transient_prompt_func
    starship module character
end

if status is-interactive
    alias x86sim "x86sim x86sim"
    if type -q nix-your-shell
        nix-your-shell fish | source
    end
    herdr 2>/dev/null
    for _f in $HOME/.config/herdr/plugins/github/herdr-automatic-rename-*/shell/hook.fish
        test -r "$_f"; and source "$_f"; and break
    end
    fastfetch
    getquotes --offline
    fzf --fish | source
    pay-respects fish --alias | source
    starship init fish | source
    # @fish-lsp-disable-next-line 7001
    enable_transience

    if set -q SSH_CONNECTION
        set -gx EDITOR nano
        set -gx TERM xterm-256color
    else
        set -gx EDITOR nvim
        set -gx TERM xterm-ghostty
    end

    alias gearlever="flatpak run it.mijorus.gearlever"

    # Key sequence timeout (zsh KEYTIMEOUT=100 = 1s, fish is ms)
    set -g fish_escape_delay_ms 1000

    set -gx GITHUB_TOKEN (gh auth token)
    set -gx GOPATH "$HOME/.go"
    set -gx MANPAGER "env BATMAN_IS_BEING_MANPAGER=yes bash /etc/profiles/per-user/muntasir/bin/batman"
    set -gx MANROFFOPT -c
    set -gx BUN_INSTALL "$HOME/.bun"
    set -gx GLAMOUR_STYLE "/home/muntasir/.config/glow/catppuccin-mocha.json"
    set -gx BATPIPE_ENABLE_COLOR true
    set -gx BATDIFF_USE_DELTA true
    set -gx EZA_ICONS_AUTO true
    set -gx LS_COLORS (vivid generate catppuccin-mocha)
    set -gx MANPATH "/usr/local/man:$MANPATH"
    set -gx HINDSIGHT_API_LLM_PROVIDER groq
    set -gx FZF_DEFAULT_OPTS " \
    --color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
    --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
    --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
    --color=selected-bg:#45475a \
    "
    set -gx PNPM_HOME "$HOME/.local/share/pnpm"

    if type -q doppler
        doppler secrets download --no-file --format env | sed 's/^export //; s/^/set -gx /; s/=/ /' | source
    end

    fish_add_path \
        "$HOME/.spicetify" \
        "$HOME/.turso" \
        "$HOME/.cargo/bin" \
        "$HOME/bin" \
        "$HOME/.local/bin" \
        "$HOME/.go/bin" \
        /usr/local/bin \
        /usr/bin \
        "$HOME/.adb/platform-tools" \
        "$HOME/.local/share/nvim/mason/bin" \
        "$BUN_INSTALL/bin" \
        "$PNPM_HOME/bin" \
        "$PNPM_HOME"
    bind escape,escape 'set -l cmd (commandline -c); commandline -r "sudo $cmd"'
end

function rfg --argument-names editor
    set -l RELOAD 'reload:rg --column --color=always --smart-case {q} || true'
    set -l OPENER "if test \$FZF_SELECT_COUNT -eq 0
          $editor {1} +{2}
        else
          $editor +cw -q {+f}
        end"

    set -l query_args
    if set -q argv[2]
        set query_args --query (string join " " $argv[2..])
    end

    fzf --disabled --ansi --multi --style=full \
        --bind "start:$RELOAD" --bind "change:$RELOAD" \
        --bind "enter:become:$OPENER" \
        --bind "ctrl-o:execute:$OPENER" \
        --bind 'alt-a:select-all,alt-d:deselect-all,ctrl-/:toggle-preview' \
        --delimiter : \
        --preview 'bat --style=full --color=always --highlight-line {2} {1}' \
        --preview-window '~4,+{2}+4/3,<80(up)' \
        $query_args
end

function rfn --wraps='rfg nvim'
    rfg nvim $argv
end

function rfv --wraps='rfg vim'
    rfg vim $argv
end

# pnpm
set -gx PNPM_HOME '/home/muntasir/.local/share/pnpm'
if not string match -q -- "$PNPM_HOME/bin" $PATH
    set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

# opencode
fish_add_path /home/muntasir/.opencode/bin
# >>> kache test runner >>>
if test -z "$CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_RUNNER"
    set -gx CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_RUNNER 'kache test-runner'
else
    set -gx CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_RUNNER $CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_RUNNER
end
# <<< kache test runner <<<
# >>> kache compiler cache >>>
if test "$PATH[1]" != '/home/muntasir/.local/lib/kache/shims'
    set -gx PATH '/home/muntasir/.local/lib/kache/shims' $PATH
end
# <<< kache compiler cache <<<
