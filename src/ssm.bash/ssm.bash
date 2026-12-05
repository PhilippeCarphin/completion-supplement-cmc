#!/usr/bin/env bash # hint for editors

_ssm_arg_options=()
_ssm_flag_options=(-h --help --debug)
_ssm_options=("${_ssm_arg_options[@]}" "${_ssm_flag_options[@]}")
_ssm_subcommands=(diffd invd listd install uninstall publish unpublish cloned created upgraded)
declare -gA _ssm_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [--debug]="Turn on debug logging"
    [diffd]="subcommand: Compare two domains and show the differences."
    [invd]="subcommand: Take an inventory of a domain and return a JSON object."
    [listd]="subcommand: List packages in a domain"
    [install]="subcommand: Install package to domain"
    [uninstall]="subcommand: Uninstall package from domain."
    [publish]="subcommand: Publish package to domain."
    [unpublish]="subcommand: Unpublish package from domain."
    [cloned]="subcommand: Clone one or more existing domains."
    [created]="subcommand: Create a new domain at dompath."
    [upgraded]="subcommand: Upgrade domain to current version."
)

_ssm_diffd_arg_options=(--meta --installed --published --debug --force --verbose)
_ssm_diffd_flag_options=(-h --help)
_ssm_diffd_options=("${_ssm_diffd_arg_options[@]}" "${_ssm_diffd_flag_options[@]}")
declare -gA _ssm_diffd_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [--meta]="Compare domain meta information."
    [--installed]="Compare installed package list."
    [--published]="Compare published package list."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_invd_arg_options=(-d --debug --verbose)
_ssm_invd_flag_options=(-h --help)
_ssm_invd_options=("${_ssm_invd_arg_options[@]}" "${_ssm_invd_flag_options[@]}")
declare -gA _ssm_invd_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-d]="The domain to inspect"
    [--debug]="Enable debugging."
    [--verbose]="Enable verbose output."
)

_ssm_listd_arg_options=(-p -pp --debug --force --verbose)
_ssm_listd_flag_options=(-h --help)
_ssm_listd_options=("${_ssm_listd_arg_options[@]}" "${_ssm_listd_flag_options[@]}")
declare -gA _ssm_listd_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-p]="Package name pattern with * and ? wilcard support."
    [-pp]="Platform pattern with * and ? wildcard support."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_install_arg_options=(-d -f -p -x -s --debug --force --verbose --name -r)
_ssm_install_flag_options=(-h --help --reinstall --skeleton)
_ssm_install_options=("${_ssm_install_arg_options[@]}" "${_ssm_install_flag_options[@]}")
declare -gA _ssm_install_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-d]="Domain path."
    [-f]="Package file (ending in .ssm)."
    [-p]="Package name (found in repository or in domain)."
    [-x]="Package reference for domain and package."
    [-s]="Source directory from which to install."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
    [--name]="CSV list of top-lvel object names to import."
    [-r]="Repository URL."
    [--reinstall]="Allow install over existing installation."
    [--skeleton]="Install package skeleton (control.json, etc). For use with -p only."
)

_ssm_uninstall_arg_options=(-d -p -x --debug --force --verbose)
_ssm_uninstall_flag_options=(-h --help)
_ssm_uninstall_options=("${_ssm_uninstall_arg_options[@]}" "${_ssm_uninstall_flag_options[@]}")
declare -gA _ssm_uninstall_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-d]="Domain path."
    [-p]="Package name (found in repository or in domain)."
    [-x]="Package reference for domain and package."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_publish_arg_options=(-d -P -p -pp -x --debug --force --verbose)
_ssm_publish_flag_options=(-h --help)
_ssm_publish_options=("${_ssm_publish_arg_options[@]}" "${_ssm_publish_flag_options[@]}")
declare -gA _ssm_publish_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-d]="Domain path."
    [-P]="Alternate Domain path to publish to."
    [-p]="Package name (found in repository or in domain)."
    [-pp]="Platform"
    [-x]="Package reference for domain and package."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_unpublish_arg_options=(-d -p -pp -x --debug --force --verbose)
_ssm_unpublish_flag_options=(-h --help)
_ssm_unpublish_options=("${_ssm_unpublish_arg_options[@]}" "${_ssm_unpublish_flag_options[@]}")
declare -gA _ssm_unpublish_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-d]="Domain path."
    [-p]="Package name (found in repository or in domain)."
    [-pp]="Platform"
    [-x]="Package reference for domain and package."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_cloned_arg_options=(--installed --published --published-src -L -pp -r --debug --force --verbose)
_ssm_cloned_flag_options=(-h --help)
_ssm_cloned_options=("${_ssm_cloned_arg_options[@]}" "${_ssm_cloned_flag_options[@]}")
declare -gA _ssm_cloned_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [--installed]="Clone installed packages."
    [--published]="Clone published packages."
    [--published-src]="Clone published packages from <srcdompath> rather"
    [-L]="Short label for domain"
    [-pp]="Platform"
    [-r]="Repository URL."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_created_arg_options=(-L -d -r --debug --force --verbose)
_ssm_created_flag_options=(-h --help)
_ssm_created_options=("${_ssm_created_arg_options[@]}" "${_ssm_created_flag_options[@]}")
declare -gA _ssm_created_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-L]="Short label for domain"
    [-d]="Domain path."
    [-r]="Repository URL."
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm_upgraded_arg_options=(-d -c --legacy --debug --force --verbose)
_ssm_upgraded_flag_options=(-h --help)
_ssm_upgraded_options=("${_ssm_upgraded_arg_options[@]}" "${_ssm_upgraded_flag_options[@]}")
declare -gA _ssm_upgraded_descriptions=(
    [-h]="show this help message and exit"
    [--help]="show this help message and exit"
    [-d]="Domain path."
    [-c]="Component names that need upgrading. Default is all"
    [--legacy]="Upgrade applies to a legacy domain (v10 and before)"
    [--debug]="Enable debugging."
    [--force]="Force operation."
    [--verbose]="Enable verbose output."
)

_ssm(){
    local cur prev words cword completed_option posarg_number=0
    _init_completion || return

    local subcommand subcommand_index=${subcommand_index:-0}
    for((i=subcommand_index+1;i<${#words[@]};i++)) ; do
        case ${words[i]} in
            diffd|invd|listd|install|uninstall|publish|unpublish|cloned|created|upgraded) subcommand=${words[i]}; subcommand_index=$i ; break ;;
        esac
    done

    if [[ -z ${subcommand} ]] ; then
        case $prev in
            *) COMPREPLY=($(compgen -W "${_ssm_subcommands[*]} ${_ssm_options[*]}" -- "${cur}")) ;;
        esac

        _ssm_add_descriptions_by_ref _ssm_descriptions
    else
        _ssm_${subcommand}
        _ssm_add_descriptions_by_ref _ssm_${subcommand}_descriptions
    fi
}

_ssm_diffd(){
    local completed_option posarg_number=0

    case $prev in
        --meta) _ssm_diffd_meta_values ;;
        --installed) _ssm_diffd_installed_values ;;
        --published) _ssm_diffd_published_values ;;
        --debug) _ssm_diffd_debug_values ;;
        --force) _ssm_diffd_force_values ;;
        --verbose) _ssm_diffd_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_diffd_options[*]}" -- "${cur}"))
            case ${posarg_number} in
                0) _ssm_diffd_ldomain_values ;;
                1) _ssm_diffd_rdomain_values ;;
            esac ;;
    esac
}

_ssm_invd(){
    local completed_option posarg_number=0

    case $prev in
        -d) _ssm_invd_d_values ;;
        --debug) _ssm_invd_debug_values ;;
        --verbose) _ssm_invd_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_invd_subcommands[*]} ${_ssm_invd_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_listd(){
    local completed_option posarg_number=0

    case $prev in
        -p) _ssm_listd_p_values ;;
        -pp) _ssm_listd_pp_values ;;
        --debug) _ssm_listd_debug_values ;;
        --force) _ssm_listd_force_values ;;
        --verbose) _ssm_listd_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_listd_subcommands[*]} ${_ssm_listd_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_install(){
    local completed_option posarg_number=0

    case $prev in
        -d) _ssm_install_d_values ;;
        -f) _ssm_install_f_values ;;
        -p) _ssm_install_p_values ;;
        -x) _ssm_install_x_values ;;
        -s) _ssm_install_s_values ;;
        --debug) _ssm_install_debug_values ;;
        --force) _ssm_install_force_values ;;
        --verbose) _ssm_install_verbose_values ;;
        --name) _ssm_install_name_values ;;
        -r) _ssm_install_r_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_install_subcommands[*]} ${_ssm_install_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_uninstall(){
    local completed_option posarg_number=0

    case $prev in
        -d) _ssm_uninstall_d_values ;;
        -p) _ssm_uninstall_p_values ;;
        -x) _ssm_uninstall_x_values ;;
        --debug) _ssm_uninstall_debug_values ;;
        --force) _ssm_uninstall_force_values ;;
        --verbose) _ssm_uninstall_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_uninstall_subcommands[*]} ${_ssm_uninstall_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_publish(){
    local completed_option posarg_number=0

    case $prev in
        -d) _ssm_publish_d_values ;;
        -P) _ssm_publish_P_values ;;
        -p) _ssm_publish_p_values ;;
        -pp) _ssm_publish_pp_values ;;
        -x) _ssm_publish_x_values ;;
        --debug) _ssm_publish_debug_values ;;
        --force) _ssm_publish_force_values ;;
        --verbose) _ssm_publish_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_publish_subcommands[*]} ${_ssm_publish_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_unpublish(){
    local completed_option posarg_number=0

    case $prev in
        -d) _ssm_unpublish_d_values ;;
        -p) _ssm_unpublish_p_values ;;
        -pp) _ssm_unpublish_pp_values ;;
        -x) _ssm_unpublish_x_values ;;
        --debug) _ssm_unpublish_debug_values ;;
        --force) _ssm_unpublish_force_values ;;
        --verbose) _ssm_unpublish_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_unpublish_subcommands[*]} ${_ssm_unpublish_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_cloned(){
    local completed_option posarg_number=0

    case $prev in
        --installed) _ssm_cloned_installed_values ;;
        --published) _ssm_cloned_published_values ;;
        --published-src) _ssm_cloned_published_src_values ;;
        -L) _ssm_cloned_L_values ;;
        -pp) _ssm_cloned_pp_values ;;
        -r) _ssm_cloned_r_values ;;
        --debug) _ssm_cloned_debug_values ;;
        --force) _ssm_cloned_force_values ;;
        --verbose) _ssm_cloned_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_cloned_options[*]}" -- "${cur}"))
            case ${posarg_number} in
                0) _ssm_cloned_dstdompath_values ;;
                1) _ssm_cloned_srcdompath_values ;;
            esac ;;
    esac
}

_ssm_created(){
    local completed_option posarg_number=0

    case $prev in
        -L) _ssm_created_L_values ;;
        -d) _ssm_created_d_values ;;
        -r) _ssm_created_r_values ;;
        --debug) _ssm_created_debug_values ;;
        --force) _ssm_created_force_values ;;
        --verbose) _ssm_created_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_created_subcommands[*]} ${_ssm_created_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_upgraded(){
    local completed_option posarg_number=0

    case $prev in
        -d) _ssm_upgraded_d_values ;;
        -c) _ssm_upgraded_c_values ;;
        --legacy) _ssm_upgraded_legacy_values ;;
        --debug) _ssm_upgraded_debug_values ;;
        --force) _ssm_upgraded_force_values ;;
        --verbose) _ssm_upgraded_verbose_values ;;
        *) COMPREPLY=($(compgen -W "${_ssm_upgraded_subcommands[*]} ${_ssm_upgraded_options[*]}" -- "${cur}")) ;;
    esac
}

_ssm_add_descriptions_by_ref(){

    local -n _descriptions=$1

    if (( ${#COMPREPLY[@]} <= 1 )) ; then
        return
    fi

    local max_comp=0
    for c in "${COMPREPLY[@]}" ; do
        if ((${#c} > max_comp)) ; then
            max_comp=${#c}
        fi
    done

    local i max_desc_len=$((COLUMNS - max_comp - 4))
    if ((max_desc_len < 10 )) ; then
        return 1
    fi

    for((i=0;i<${#COMPREPLY[@]};i++));do
        local comp=${COMPREPLY[i]}
        local desc=${_descriptions[$comp]}

        if [[ -z ${desc} ]] ; then
            continue
        fi
        if ((${#desc} > max_desc_len)) ; then
            desc=${desc:0:$((max_desc_len-1))}
            desc+='…'
        fi
        printf -v COMPREPLY[i] "%-${max_comp}s (%s)" "${comp}" "${desc}"
    done

}
_ssm_diffd_meta_values(){
    : TODO
}

_ssm_diffd_installed_values(){
    : TODO
}

_ssm_diffd_published_values(){
    : TODO
}

_ssm_diffd_debug_values(){
    : TODO
}

_ssm_diffd_force_values(){
    : TODO
}

_ssm_diffd_verbose_values(){
    : TODO
}

_ssm_diffd_ldomain_values(){
    _filedir
}

_ssm_diffd_rdomain_values(){
    _filedir
}

_ssm_invd_d_values(){
    _filedir
}

_ssm_invd_debug_values(){
    : TODO
}

_ssm_invd_verbose_values(){
    : TODO
}

_ssm_listd_p_values(){
    : TODO
}

_ssm_listd_pp_values(){
    : TODO
}

_ssm_listd_debug_values(){
    : TODO
}

_ssm_listd_force_values(){
    : TODO
}

_ssm_listd_verbose_values(){
    : TODO
}

_ssm_install_d_values(){
    _filedir
}

_ssm_install_f_values(){
    _filedir
}

_ssm_install_p_values(){
    : TODO
}

_ssm_install_x_values(){
    : TODO
}

_ssm_install_s_values(){
    : TODO
}

_ssm_install_debug_values(){
    : TODO
}

_ssm_install_force_values(){
    : TODO
}

_ssm_install_verbose_values(){
    : TODO
}

_ssm_install_name_values(){
    : TODO
}

_ssm_install_r_values(){
    : TODO
}

_ssm_uninstall_d_values(){
    _filedir
}

_ssm_uninstall_p_values(){
    : TODO
}

_ssm_uninstall_x_values(){
    : TODO
}

_ssm_uninstall_debug_values(){
    : TODO
}

_ssm_uninstall_force_values(){
    : TODO
}

_ssm_uninstall_verbose_values(){
    : TODO
}

_ssm_publish_d_values(){
    _filedir
}

_ssm_publish_P_values(){
    : TODO
}

_ssm_publish_p_values(){
    : TODO
}

_ssm_publish_pp_values(){
    : TODO
}

_ssm_publish_x_values(){
    : TODO
}

_ssm_publish_debug_values(){
    : TODO
}

_ssm_publish_force_values(){
    : TODO
}

_ssm_publish_verbose_values(){
    : TODO
}

_ssm_unpublish_d_values(){
    _filedir
}

_ssm_unpublish_p_values(){
    : TODO
}

_ssm_unpublish_pp_values(){
    : TODO
}

_ssm_unpublish_x_values(){
    : TODO
}

_ssm_unpublish_debug_values(){
    : TODO
}

_ssm_unpublish_force_values(){
    : TODO
}

_ssm_unpublish_verbose_values(){
    : TODO
}

_ssm_cloned_installed_values(){
    : TODO
}

_ssm_cloned_published_values(){
    : TODO
}

_ssm_cloned_published_src_values(){
    : TODO
}

_ssm_cloned_L_values(){
    : TODO
}

_ssm_cloned_pp_values(){
    : TODO
}

_ssm_cloned_r_values(){
    : TODO
}

_ssm_cloned_debug_values(){
    : TODO
}

_ssm_cloned_force_values(){
    : TODO
}

_ssm_cloned_verbose_values(){
    : TODO
}

_ssm_cloned_dstdompath_values(){
    _filedir
}

_ssm_cloned_srcdompath_values(){
    _filedir
}

_ssm_created_L_values(){
    : TODO
}

_ssm_created_d_values(){
    _filedir
}

_ssm_created_r_values(){
    : TODO
}

_ssm_created_debug_values(){
    : TODO
}

_ssm_created_force_values(){
    : TODO
}

_ssm_created_verbose_values(){
    : TODO
}

_ssm_upgraded_d_values(){
    _filedir
}

_ssm_upgraded_c_values(){
    : TODO
}

_ssm_upgraded_legacy_values(){
    : TODO
}

_ssm_upgraded_debug_values(){
    : TODO
}

_ssm_upgraded_force_values(){
    : TODO
}

_ssm_upgraded_verbose_values(){
    : TODO
}

complete -F _ssm ssm
