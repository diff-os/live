#!/bin/sh

# Copyright (C) 2023-2026 Simon Josefsson <simon@josefsson.org>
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

df -h

apt-get update -q
apt-get dist-upgrade -q -y

if false; then
    apt-get install -q -y live-build
else
    apt-get install -q -y git dpkg-dev
    apt-get install -q -y devscripts gettext po4a # Build-Depends
    apt-get install -q -y cpio debootstrap # Depends
    apt-get install -q -y apt-utils bzip2 cryptsetup file live-boot-doc live-config-doc live-manual-html rsync systemd-container wget xz-utils # Recommends
    apt-get install -q -y e2fsprogs eatmydata git mtd-utils parted # Suggests

    git clone -b diffos https://gitlab.com/debdistutils/diffos/packages/live-build.git

    cd live-build
    git log -1
    dpkg-buildpackage -b -uc -us
    cd ..

    apt-get remove -q -y --purge dpkg-dev devscripts gettext po4a # Build-Depends
    eatmydata apt-get autoremove -q -y --purge

    # It seems 'apt-get install devscripts' pulls in gpgv but 'apt-get
    # remove --purge devscripts' followed by 'apt-get autoremove
    # --purge' will not remove gpgv.  So remove it manually otherwise
    # you'll trigger this error, presumably because gpgv doesn't
    # handle ASCII-armored keys but require a GnuPG keyring file.
    #
    # P: Running debootstrap (download-only)...
    # I: Retrieving InRelease
    # I: Checking Release signature
    # E: Release signed by unknown key (key id 1ABA2DC1D33FAB92)
    #    The specified keyring /builds/debdistutils/tacos/live/config/archives/tacos.key.chroot may be incorrect or out of date.
    #    You can find the latest Debian release key at https://ftp-master.debian.org/keys.html
    # E: An unexpected failure occurred, exiting...
    apt-get remove -q -y --purge gpgv
    apt-get autoremove -q -y --purge

    dpkg -i live-build_*.deb
fi

apt-get install -q -y libcap2-bin curl

df -h
rm -rf /var/lib/apt/lists/*
rm -rf /usr/lib/*-linux-gnu/gconv /usr/lib/*-linux-gnu/perl* /usr/share/doc /usr/share/locale /usr/share/perl* /usr/share/man /usr/share/X11
df -h

exit 0
