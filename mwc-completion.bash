# Bash completion for mwc (Matt's workflow commands)

_mwc_completions() {
    local cur prev words cword
    _init_completion 2>/dev/null || {
        cur="${COMP_WORDS[COMP_CWORD]}"
        prev="${COMP_WORDS[COMP_CWORD-1]}"
        words=("${COMP_WORDS[@]}")
        cword=$COMP_CWORD
    }

    local commands="addpath create-repo search-repos help"

    # Complete command name (first argument after mwc)
    if [[ $cword -eq 1 ]]; then
        COMPREPLY=($(compgen -W "$commands" -- "$cur"))
        return
    fi

    local cmd="${words[1]}"

    case "$cmd" in
        create-repo)
            local opts="-d --description -p --public -n --no-clone -h --help"
            case "$prev" in
                -d|--description)
                    # Description expects free text, no completion
                    return
                    ;;
                *)
                    if [[ "$cur" == -* ]]; then
                        COMPREPLY=($(compgen -W "$opts" -- "$cur"))
                    fi
                    ;;
            esac
            ;;
        search-repos)
            local opts="-o --org -u --user -l --limit -f --format --public --private --forks -h --help"
            case "$prev" in
                -o|--org|-u|--user)
                    # Suggest known aliases
                    COMPREPLY=($(compgen -W "mwc rccteam" -- "$cur"))
                    ;;
                -f|--format)
                    COMPREPLY=($(compgen -W "table json names" -- "$cur"))
                    ;;
                -l|--limit)
                    # Suggest common limits
                    COMPREPLY=($(compgen -W "10 20 30 50 100" -- "$cur"))
                    ;;
                *)
                    if [[ "$cur" == -* ]]; then
                        COMPREPLY=($(compgen -W "$opts" -- "$cur"))
                    fi
                    ;;
            esac
            ;;
        addpath|help)
            # No additional completions
            ;;
    esac
}

complete -F _mwc_completions mwc
