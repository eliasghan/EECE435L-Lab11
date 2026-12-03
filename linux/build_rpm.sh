#!/bin/bash
set -e
cd "$(dirname "$0")/.."
TOP="$HOME/rpmbuild"

mkdir -p "$TOP"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}
rm -rf "$TOP/SOURCES/helloworld-1.0"
mkdir -p "$TOP/SOURCES/helloworld-1.0"
cp src/helloworld.c docs/README.md docs/user_guide.txt docs/help.txt "$TOP/SOURCES/helloworld-1.0/"
tar -czf "$TOP/SOURCES/helloworld-1.0.tar.gz" -C "$TOP/SOURCES" helloworld-1.0
cp linux/helloworld.spec "$TOP/SPECS/"

rpmbuild -ba "$TOP/SPECS/helloworld.spec"
cp "$TOP"/RPMS/x86_64/helloworld-1.0-1*.rpm helloworld_elias_ghanem.rpm
rpm -qip helloworld_elias_ghanem.rpm
rpm -qlp helloworld_elias_ghanem.rpm
