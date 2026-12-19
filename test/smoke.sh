# Smoke scenario for test/headless-shell.sh: the extension loads, shows its icon, offers to
# start the app (which is not running here) and cleans up on disable. Fails on a JS error.
state=$(gnome-extensions info "$UUID" | grep -i state)
echo "state:  $state"
echo "icon:   $(ev "$A._icon.visible")"
echo "badge:  $(ev "$A._badge.visible")"
ev "$A.menu.open()" >/dev/null; sleep 1
echo "menu:   $(ev "$A.menu._getMenuItems().map(i => i.label?.text).filter(t => t).join(\"; \")")"
gnome-extensions disable "$UUID"; sleep 1
echo "after disable: $(ev "String(Main.panel.statusArea[\"$UUID\"])")"
kill $SHELL_PID 2>/dev/null; wait $SHELL_PID 2>/dev/null || true
echo "--- extension-related log lines ---"
grep -B3 -A12 -iE "whatsapp|JS ERROR" /tmp/shell.log | grep -vE "dbus-daemon|dbusmock" || echo "(none)"
grep -q ACTIVE <<<"$state" || { echo "FAIL: extension is not active"; exit 1; }
! grep -q "JS ERROR" /tmp/shell.log || { echo "FAIL: JS error in the shell log"; exit 1; }
