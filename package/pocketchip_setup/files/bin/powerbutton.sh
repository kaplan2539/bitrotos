#!/bin/sh
HOLD=3          # seconds the button must be held
GRACE=2         # seconds the message stays visible before poweroff
MSG="### POWER BUTTON HELD: system is shutting down in ${GRACE}s ###"

broadcast() {
  for t in /dev/tty[0-9]* /dev/ttyS[0-9]* /dev/ttyGS[0-9]* /dev/pts/[0-9]* /dev/console; do
    [ -c "$t" ] || continue
    # background each write so a stuck terminal can't block the shutdown
    printf '\r\n\r\n%s\r\n\r\n' "$MSG" > "$t" 2>/dev/null &
  done
}

do_shutdown() {
  trap '' TERM        # past the point of no return: releasing the button no longer cancels
  broadcast
  sleep "$GRACE"
  poweroff
}

DEV=""
for d in /sys/class/input/event*; do
  if grep -q axp20x-pek "$d/device/name" 2>/dev/null; then
    DEV=/dev/input/$(basename "$d")
  fi
done
[ -z "$DEV" ] && { echo "AXP209 power button not found" >&2; exit 1; }

timer=""
stdbuf -oL evtest "$DEV" | while read -r line; do
  case "$line" in
    *"(KEY_POWER), value 1"*)
      ( sleep "$HOLD"; do_shutdown ) &
      timer=$!
      ;;
    *"(KEY_POWER), value 0"*)
      [ -n "$timer" ] && kill "$timer" 2>/dev/null
      timer=""
      ;;
  esac
done
