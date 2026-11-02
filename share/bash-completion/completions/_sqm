# sqm list
#     [--format-f csv|json]
#     [<generic-options>]
# sqm modify
#     [--limits LOW HIGH]
#     [<generic-options>]
declare -gA _sqm_desc=(
    [list]="Show quota information for a user/group and directory"
    [modify]="Set quota information for a user/group and directory"
    [--user]="User to show/set the quota for"
    [-u]="same as --user"
    [--group]="Group to show/set the quota for"
    [-g]="same as --group"
    [--format]="Output in JSON or CSV format"
    [-f]="Same as --format"
    [--inode]="show/set inode quotas"
    [-i]="Same as --inode"
    [--directory]="Directory to show/set the quota for"
    [-d]="Same as --directory"
    [--byte_mult]="Units for space quotas"
    [-m]="Same as --byte_mult"
    [--limits]="Space limit to set"
    [-l]="Same as --limits"
    [--help]="Print help and exit"
    [-h]="Same as --help"
)

_sqm(){
    local cur=${COMP_WORDS[COMP_CWORD]}
    local prev=${COMP_WORDS[COMP_CWORD-1]}
    _sqm_main
    _sqm_add_descriptions
}

_sqm_main(){
    if ((COMP_CWORD == 1)) ; then
        COMPREPLY=($(compgen -W "list modify" -- "${cur}"))
    else
        local subcommand=${COMP_WORDS[1]}
        if _sqm_generic_option_args ; then return ; fi
        case ${subcommand} in
            list)
                if _sqm_list_option_args ; then return ; fi
                _sqm_list_options
                ;;
            modify)
                if _sqm_modify_option_args ; then return ; fi
                _sqm_modify_options
                ;;
            *)
                _sqm_compinfo "Unknown subcommand '${subcommand}'"
                return
                ;;
        esac
        _sqm_generic_options
    fi
}

_sqm_add_descriptions(){
    # EASY:
    # - do nothing if ${#COMPREPLY[@]} <= 1
    # - Get length of longest candidate
    # - Inject descriptions into COMPREPLY[i]
    local N=${#COMPREPLY[@]}
    if (( N <= 1 )) ; then
        return
    fi
    local i comp desc max_len=0
    for comp in "${COMPREPLY[@]}" ; do
        if ((${#comp} > max_len)) then max_len=${#comp} ; fi
    done

    for((i=0;i<${N};i++));do
        comp=${COMPREPLY[i]}
        desc=${_sqm_desc[${comp}]}
        if [[ -z ${desc} ]] ; then continue ; fi
        printf -v COMPREPLY[i] "%-${max_len}s (%s)" "${comp}" "${desc}"
    done
}
_sqm_compinfo(){
    if [[ -n ${SQM_NO_COMPINFO} ]] ; then
        return
    fi
    printf "\nSQM COMPINFO: %s\n%s%s" "$*" "${PS1@P}" "${COMP_LINE}"
}

_sqm_generic_options(){
    COMPREPLY+=($(compgen -W "-i --inode -h --help -u --user -g --group -d --directory -m --byte_mult" -- "${cur}"))
}
_sqm_list_options(){
    COMPREPLY+=($(compgen -W "-f --format" -- "${cur}"))
}
_sqm_modify_options(){
    COMPREPLY+=($(compgen -W "-l --limits" -- "${cur}"))
}

_sqm_generic_option_args(){
    case $prev in
        -i|--inode) return ;;
        -u|--user) COMPREPLY=($(compgen -u -- "${cur}")) ;;
        -g|--groups) COMPREPLY=($(compgen -g -- "${cur}")) ;;
        -d|--directory) _filedir -d ;;
        -m|--byte_mult) COMPREPLY=($(compgen -W "K M G T" -- "${cur}")) ;;
        *) return 1 ;;
    esac
}

_sqm_modify_option_args(){
    # --limits takes two args so we have to check two arguments back
    for i in {1..2}; do
        case "${COMP_WORDS[COMP_CWORD-i]}" in
            -l|--limits) _sqm_compinfo "NOTE: --limits takes two arguments";  return ;;
        esac
    done
    return 1
}

_sqm_list_option_args(){
    case $prev in
        --format) COMPREPLY=($(compgen -W "json csv" -- "${cur}")) ;;
        *) return 1 ;;
    esac
}

complete -F _sqm sqm
