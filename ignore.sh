if [[ -v TERMUX_APP__PACKAGE_NAME ]]; then
  printf '%s\n' lpwa web-kiosk-wrap
else
  grep -lr '^# termux only$' | sed 's#.*/##'
fi
