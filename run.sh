#!/bin/sh

# Copyright (C) 2025 Simon Josefsson <simon@josefsson.org>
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

set -eux

SUITE=trixie

apt-get update
apt-get download $(grep '^firmware-' config/package-lists/debian-libre.list.chroot)
mkdir -pv config/includes.installer/
for f in firmware-*.deb; do
    dpkg -x $f config/includes.installer/
done

lb config \
   --distribution "diffos-$SUITE" \
   --distribution-binary "diffos-$SUITE" \
   --distribution-chroot "diffos-$SUITE" \
   --firmware-binary false \
   --firmware-chroot false \
   --iso-application "DiffOS" \
   --iso-publisher "DiffOS; https://www.diffos.org/" \
   --iso-volume "DiffOS Live $SUITE" \
   --keyring-packages "diffos-archive-keyring" \
   --memtest memtest86+ \
   --mirror-binary "http://deb.diffos.org/diffos/" \
   --mirror-binary-security "http://security.diffos.org/" \
   --mirror-bootstrap "http://deb.diffos.org/diffos/" \
   --mirror-chroot "http://deb.diffos.org/diffos/" \
   --mirror-chroot-security "http://security.diffos.org/" \
   --parent-distribution-binary "diffos-trixie" \
   --parent-distribution-chroot "diffos-trixie" \
   --parent-mirror-binary "http://deb.diffos.org/diffos/" \
   --parent-mirror-binary-security "http://security.diffos.org/" \
   --parent-mirror-bootstrap "http://deb.diffos.org/diffos/" \
   --parent-mirror-chroot "http://deb.diffos.org/diffos/" \
   --parent-mirror-chroot-security "http://security.diffos.org/" \

lb build \
    --debug \
    --verbose \

exit 0
