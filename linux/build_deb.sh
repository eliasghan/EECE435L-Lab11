#!/bin/bash
set -e
cd "$(dirname "$0")/.."
OUT="$(pwd)"
WORK="$(mktemp -d)"

gcc -o "$WORK/helloworld" src/helloworld.c

mkdir -p "$WORK/myapp/DEBIAN"
mkdir -p "$WORK/myapp/usr/local/bin"
mkdir -p "$WORK/myapp/usr/share/doc/helloworld"

cp "$WORK/helloworld" "$WORK/myapp/usr/local/bin/"
cp docs/README.md docs/user_guide.txt docs/help.txt "$WORK/myapp/usr/share/doc/helloworld/"
cp linux/control "$WORK/myapp/DEBIAN/control"
chmod -R u=rwX,go=rX "$WORK/myapp"
find "$WORK/myapp/usr/share" -type f -exec chmod 644 {} +
chmod 755 "$WORK/myapp/usr/local/bin/helloworld"

dpkg-deb --root-owner-group --build "$WORK/myapp" "$WORK/helloworld_elias_ghanem.deb"
cp "$WORK/helloworld_elias_ghanem.deb" "$OUT/"
rm -rf "$WORK"

dpkg-deb -I helloworld_elias_ghanem.deb
dpkg-deb -c helloworld_elias_ghanem.deb
