#!/usr/bin/bash

# Usage:
#   str_unescape <<< 'A string\n\tThat will be \"unescaped\"'
function str_unescape {
  mapfile all < /dev/stdin
  printf -v input '%s' "${all[@]}"
  input="${input//\\\"/\"}"
  printf "%s" "${input@E}"
}
