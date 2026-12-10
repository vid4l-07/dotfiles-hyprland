#!/usr/bin/env bash

reset=$'\e[0m'

printf '\n'
printf 'ANSI COLOR TEST\n'
printf '%s\n\n' '────────────────────────────────────'

for i in {0..7}; do
    printf '\e[3%sm  normal %d  %s\e[0m' "$i" "$i" "$reset"
    printf '   '
    printf '\e[9%sm  bright %d  %s\e[0m\n' "$i" "$i" "$reset"
done

printf '\n%s\n' '────────────────────────────────────'

printf '\nForeground / Background combinations:\n\n'

for fg in {0..15}; do
    for bg in {0..15}; do
        printf '\e[38;5;%d;48;5;%dm %2d/%2d \e[0m' "$fg" "$bg" "$fg" "$bg"
    done
    printf '\n'
done

printf '\n%s\n' '────────────────────────────────────'

printf '\nSemantic simulation:\n\n'

printf '\e[31mERROR\e[0m      Something went wrong\n'
printf '\e[32mSUCCESS\e[0m    Operation completed\n'
printf '\e[33mWARNING\e[0m    Something may be wrong\n'
printf '\e[34mINFO\e[0m       Information\n'
printf '\e[35mDEBUG\e[0m      Debug information\n'
printf '\e[36mSELECTED\e[0m   Selected item\n'
printf '\e[30mBlack\e[0m | \e[90mBright Black\e[0m | \e[39mNormal\e[0m\n'
printf '\n'
printf '\e[1mBold text\e[0m\n'
printf '\e[2mDim text\e[0m\n'
printf '\e[4mUnderlined text\e[0m\n'
printf '\e[7mReverse text\e[0m\n'
printf '\n'
