# Bash programmable completion for OLS commands.
# This file is loaded only in interactive Bash sessions.

_ols_cicd_completion() {
    local current_word

    COMPREPLY=()
    current_word="${COMP_WORDS[COMP_CWORD]}"

    # Complete the first argument with supported cicd subcommands.
    if (( COMP_CWORD == 1 )); then
        mapfile -t COMPREPLY < <(compgen -W "init --help" -- "$current_word")
        return 0
    fi

    return 0
}

_ols_completion() {
    local current_word

    COMPREPLY=()
    current_word="${COMP_WORDS[COMP_CWORD]}"

    if (( COMP_CWORD == 1 )); then
        mapfile -t COMPREPLY < <(compgen -W "doctor update clean --help --version" -- "$current_word")
        return 0
    fi

    return 0
}

complete -o bashdefault -o default -F _ols_cicd_completion cicd
complete -o bashdefault -o default -F _ols_completion ols
