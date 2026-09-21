#!/bin/sh

# Copyright (C) 2025-2026 Simon Josefsson <simon@josefsson.org>
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

set -eu

V=${1:-}
test -n "$V" || (echo "Usage: $0 VERSION"; exit 1)

URLS=""
BASEURL="https://gitlab.com/debdistutils/diffos/live/-/releases/$V/downloads"
for a in amd64 arm64 ppc64el riscv64; do
    for d in slim standard gnome kde xfce mate cinnamon lxde lxqt; do
	(test $a = ppc64el || test $a = riscv64) \
	    && (test $d != standard && test $d != gnome) \
	    && continue;

	test -f diffos-$V-$a-$d.iso.SHA256SUM || \
	    URLS="$URLS $BASEURL/diffos-$V-$a-$d.iso.SHA256SUM"
	test -f diffos-$V-$a-$d.iso || \
	    URLS="$URLS $BASEURL/diffos-$V-$a-$d.iso"
    done
done
test -n "$URLS" && wget2 $URLS

sha256sum -c diffos-$V-*.SHA256SUM

cat $(ls diffos-$V-*.SHA256SUM | sort) > diffos-$V.SHA256SUM

gpg --detach-sign --armor diffos-$V.SHA256SUM
