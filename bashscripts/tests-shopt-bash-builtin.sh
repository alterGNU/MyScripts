#!/usr/bin/env bash

# ============================================================================================================
# TEST SCRIPT TO MANIP. SHOPT -S NULLGLOB OPTION
#
# This script is used to test the shopt builtin and its options
#
# DEPENDENCIES:
#   - Source and Curl fun. used to source remotly another project bash-fun: BashScriptLib/print.sh
#       - print_box_title [-t] [-c] <text_to_print_as_title>
#       - echol [-i] [-t] [-c] <line_to_print_in_the_box>
#       - print_last [-t] [-c]
#       - print_in_box [-t] [-c] <text_to_print_as_title>
#       - printif <test> <text> [<sep_symbol>, <success_symbol>, <fail_symbol>] (IF LEN NOT DEFINE:default 80)
# ============================================================================================================

# =[ VARIABLES ]==============================================================================================
BSL_PRINT_URL="https://raw.githubusercontent.com/alterGNU/BashScriptLib/de0ac58c164291a9ac77cbaba293123089c672a5/src/print.sh"
LEN=100                         # Terminal line maximum len
TEST_COUNT=0                    # Test counter
# -[ Colors ]-------------------------------------------------------------------------------------------------
E="\033[0m"             # END color balise
N0="\033[0;30m"         # START BLACK
R0="\033[0;31m"         # START RED
V0="\033[0;32m"         # START GREEN
M0="\033[0;33m"         # START BROWN
Y0="\033[0;93m"         # START YELLOW
B0="\033[0;34m"         # START BLUE
BU="\033[4;34m"         # START BLUE UNDERLINED
BC0="\033[0;36m"        # START AZURE
P0="\033[0;35m"         # START PINK
GU="\033[4;37m"         # START GREY UNDERLINED
G0="\033[2;37m"         # START GREY

# =[ FUNCTIONS ]==============================================================================================
print_test_title()
{
    local title=$(printf "${BU}TEST %02d${B0}: %s${E} " ${TEST_COUNT} "${1}")
    print_box_title -c b "${title}"
    TEST_COUNT=$(( TEST_COUNT + 1 ))
}

print_cmd_and_first_five_returns()
{
    CMD="${1}"
    tab[0]="${R0}$>${V0}${CMD}${E}"
    tab[5]="..."
    mapfile -t -n 4 -O 1 tab < <(eval "${CMD}")
    for elem in "${tab[@]}";do echol -c b "${G0}${elem//$'\t'/' '}${E}";done #substition of tabs by spaces
}

print_conclusion()
{
    for arg in "${@}";do echol -c b "${Y0}${arg}${E}";done
}

# ============================================================================================================
# MAIN
# ============================================================================================================
# -[ source BSL/print.sh ]------------------------------------------------------------------------------------
source <(curl -fsSL "${BSL_PRINT_URL}") || exit 1

# -[ shopt no arg ]-------------------------------------------------------------------------------------------
print_test_title "No Options/No Args"
print_cmd_and_first_five_returns "shopt"
print_conclusion "Without Options and Arguments 'shopt' displays a list of all settable options:" "  on = enable" "  off = desable"
print_last -c b

# -[ shopt -p ]-----------------------------------------------------------------------------------------------
print_test_title "-p option"
print_cmd_and_first_five_returns "shopt -p"
print_conclusion "-p->displays a list of all settable options:" "  -s :set = enable" "  -u :unset = desable"
print_last -c b

# -[ nullglob ]-----------------------------------------------------------------------------------------------
print_test_title "nullglob option"
echol -c b "${R0}$>${V0}emptylst${E}=(${HOME}/*.notanexistingextension)"
shopt -u nullglob && echol -c b "${G0}shopt -u nullglob${E}"
emptylst=(${HOME}/*.notanexistingextension)
echol -c b "${GU}Without nullglob option emptylist${E}='${G0}${emptylst[@]}${E}'"
shopt -s nullglob && echol -c b "${G0}shopt -s nullglob${E}"
emptylst=(${HOME}/*.notanexistingextension)
echol -c b "${GU}With nullglob option emptylist${E}='${G0}${emptylst[@]}${E}'"
print_conclusion "nullglob->Remove filename expansion patterns which match no files (expand to nothing)"
print_last -c b

# -[ xpg_echo ]-----------------------------------------------------------------------------------------------
print_test_title "xpg_echo option"
shopt -u xpg_echo && echol -c b "${G0}shopt -u xpg_echo${E}"
echo "  \t${R0}text in red${E}\n\t${M0}new line in brown${E}"
shopt -s xpg_echo && echol -c b "${G0}shopt -s xpg_echo${E}"
echo "  \t${R0}text in red${E}\n\t${M0}new line in brown${E}"
print_conclusion "xpg_echo->Echo calls expand backslash-escape sequences -> act like 'echo -e' option"
print_last -c b

# -[ dotglog ]------------------------------------------------------------------------------------------------
print_test_title "dotlog option"
shopt -u dotglob && echol -c b "${GU}shopt -u dotglob${E}"
for file in ${HOME}/*;do echol -c b "${G0}Processing ${file}${E}";done
shopt -s dotglob && echol -c b "${GU}shopt -s dotglob${E}"
for file in ${HOME}/*;do echol -c b "${G0}Processing ${file}${E}";done
print_conclusion "dotlog->Add dotfiles (hidden files) in filename expansion."
print_last -c b
