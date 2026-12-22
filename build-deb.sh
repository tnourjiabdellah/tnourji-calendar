#!/bin/sh
# Builds dist/tnourji-calendar_VERSION_all.deb
set -eu
cd "$(dirname "$0")"
VERSION=1.1.1
MAINT="Abdellah Tnourji <62544253+tnourjiabdellah@users.noreply.github.com>"
ROOT=$(mktemp -d); trap 'rm -rf "$ROOT"' EXIT
chmod 755 "$ROOT"
S=$ROOT/usr/share; DOC=$S/doc/tnourji-calendar
install -Dm755 src/tnourji-calendar "$ROOT/usr/bin/tnourji-calendar"
install -Dm644 src/index.html "$S/tnourji-calendar/index.html"
install -Dm644 -t "$S/tnourji-calendar/fonts" src/fonts/*.woff2
install -Dm644 -t "$S/applications" data/ma.tnourji.Calendar.desktop
install -Dm644 -t "$S/metainfo" data/ma.tnourji.Calendar.metainfo.xml
install -Dm644 -t "$S/icons/hicolor/scalable/apps" data/ma.tnourji.Calendar.svg
install -d "$S/man/man1" "$DOC" "$ROOT/DEBIAN" dist
gzip -9nc data/tnourji-calendar.1 > "$S/man/man1/tnourji-calendar.1.gz"
printf 'tnourji-calendar (%s) noble; urgency=medium\n\n  * Fix the app not opening on Ubuntu 24.04: add the AppArmor profile WebKit needs.\n\n -- %s  Tue, 22 Dec 2026 13:20:00 +0000\n' "$VERSION" "$MAINT" | gzip -9nc > "$DOC/changelog.gz"
{
  printf 'Tnourji Calendar\n================\n\n'; cat LICENSE
  printf '\nFont: Newsreader\n================\n\n'; cat src/fonts/OFL-Newsreader.txt
  printf '\nFont: Instrument Sans\n=====================\n\n'; cat src/fonts/OFL-InstrumentSans.txt
} > "$DOC/copyright"
install -Dm644 data/tnourji-calendar.apparmor "$ROOT/etc/apparmor.d/tnourji-calendar"
echo /etc/apparmor.d/tnourji-calendar > "$ROOT/DEBIAN/conffiles"
cat > "$ROOT/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = configure ] && command -v aa-enabled >/dev/null && aa-enabled --quiet 2>/dev/null; then
    apparmor_parser -r -T -W /etc/apparmor.d/tnourji-calendar || true
fi
EOF
cat > "$ROOT/DEBIAN/postrm" <<'EOF'
#!/bin/sh
set -e
if [ "$1" = remove ] && [ -e /sys/kernel/security/apparmor/profiles ] && command -v apparmor_parser >/dev/null; then
    printf 'profile tnourji-calendar {}\n' | apparmor_parser -R 2>/dev/null || true
fi
EOF
chmod 755 "$ROOT/DEBIAN/postinst" "$ROOT/DEBIAN/postrm"
cat > "$ROOT/DEBIAN/control" <<EOF
Package: tnourji-calendar
Version: $VERSION
Architecture: all
Maintainer: $MAINT
Installed-Size: $(du -sk "$ROOT/usr" | cut -f1)
Depends: systemd, python3 (>= 3.10), python3-gi, gir1.2-gtk-4.0, gir1.2-adw-1 (>= 1.4), gir1.2-webkit-6.0, gir1.2-javascriptcoregtk-6.0, gir1.2-ecal-2.0, gir1.2-edataserver-1.2, evolution-data-server
Recommends: gnome-control-center, gnome-online-accounts, gnome-calendar
Section: gnome
Priority: optional
Homepage: https://github.com/tnourjiabdellah/tnourji-calendar
Description: write a note and it goes to your calendar
 Write a meeting in plain English or French, check what was understood,
 and add it to your calendar. Shows your next meeting and every calendar
 for the next 14 days, using the accounts set up in Ubuntu.
EOF
find "$ROOT" -type d -exec chmod 755 {} +
chmod 644 "$DOC"/* "$S"/man/man1/*
dpkg-deb --root-owner-group -Zxz --build "$ROOT" "dist/tnourji-calendar_${VERSION}_all.deb"
