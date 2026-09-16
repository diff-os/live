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

set -eux

export SOURCE_DATE_EPOCH=$(git log -1 --format=%cd --date=unix)

if test -d /live-build; then
    git -C /live-build log -1
    LIVE_BUILD_EXAMPLES=/live-build/examples
else
    LIVE_BUILD_EXAMPLES=/usr/share/doc/live-build/examples
fi

SUITE=trixie

ARCH=$(dpkg --print-architecture)
case ${CONFIGURATION} in
    "slim")
	PACKAGES=""
	;;
    "standard")
	PACKAGES="live-task-standard"
	;;
    "gnome")
	PACKAGES="live-task-gnome spice-vdagent"
	;;
    "kde")
	PACKAGES="live-task-kde spice-vdagent"
	;;
    "xfce")
	PACKAGES="live-task-xfce spice-vdagent"
	;;
    *)
	echo "Unknown CONFIGURATION"
	exit 1
esac

mkdir -pv config/package-lists

cat<<EOF > config/package-lists/diffos.list
wpasupplicant
iw
EOF

echo "$PACKAGES" > config/package-lists/desktop.list.chroot

echo "espeakup" > config/package-lists/accessibility.list.binary
echo "brltty" >> config/package-lists/accessibility.list.binary

mkdir -pv config/bootloaders
wget -nv  -O "config/bootloaders/splash.svg" \
     "https://www.diffos.org/logo/splash.svg"

mkdir -p config/hooks/normal
cp -a ${LIVE_BUILD_EXAMPLES}/hooks/reproducible/* config/hooks/normal

# https://lists.debian.org/debian-live/2026/03/msg00004.html
rm -fv config/hooks/normal/5000-reproducible-timestamp-for-pool.hook.binary
rm -fv config/hooks/normal/5010-reproducible-timestamp-for-installer-kernel.hook.binary

cat<<EOF > config/package-lists/diffos.list.chroot
firmware-ath9k-htc
firmware-carl9170
firmware-linux-free
parted
EOF

mkdir -p config/hooks/live
cat <<EOF > config/hooks/live/5000-calamares-sources-final-fix.hook.chroot
#!/bin/sh
set -e
echo "P: \$(basename \$0) DiffOS Live Calamares sources-final hook"
if test -e /usr/share/calamares/helpers/calamares-sources-final; then
  sed -i -e 's/ non-free-firmware//' /usr/share/calamares/helpers/calamares-sources-final
  sed -i -e 's,debian.org/debian,diffos.org/diffos,' /usr/share/calamares/helpers/calamares-sources-final
  sed -i -e 's,trixie,diffos-trixie,' /usr/share/calamares/helpers/calamares-sources-final
  sed -i -e 's,\(.*backports\),#\1,' /usr/share/calamares/helpers/calamares-sources-final
  echo "P: \$(basename \$0) Bugfix hook has been applied"
  cat /usr/share/calamares/helpers/calamares-sources-final
else
  echo "P: \$(basename \$0) Calamares not found, ignoring"
fi
EOF

lb config \
   --distribution "diffos-$SUITE" \
   --distribution-binary "diffos-$SUITE" \
   --distribution-chroot "diffos-$SUITE" \
   --firmware-binary false \
   --firmware-chroot false \
   --iso-application "DiffOS Live ${CI_COMMIT_TAG:-$SUITE} $CONFIGURATION $ARCH" \
   --iso-publisher "DiffOS; https://www.diffos.org/" \
   --iso-volume "diffos-${CI_COMMIT_TAG:-$SUITE}-$CONFIGURATION-$ARCH" \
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
