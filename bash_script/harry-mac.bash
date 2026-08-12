#!/bin/bash
# Sourced from ~/.zshrc via harry-deploy.bash.

## set editor
export VISUAL=nvim
export EDITOR=nvim


#### Functions

## pass in a file and counts occurance of every word
harry-word-count() {
    tr -s '[:space:]' '\n' < "$1" | grep -v '^$' | sort | uniq -c | sort -bnr
}

## system info
harry-info() {
    echo '######## RAM'
    vm_stat
    echo '######## DISK'
    df -h /
}
