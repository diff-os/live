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
    "cinnamon")
	PACKAGES="live-task-cinnamon spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	;;
    "gnome")
	PACKAGES="live-task-gnome spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	# live-build/test/rebuild.sh
	PACKAGES="$PACKAGES spice-webdavd"
	PACKAGES="$PACKAGES thunderbird- thunderbird-l10n-ja-"
	PACKAGES="$PACKAGES kasumi-"
	PACKAGES="$PACKAGES debian-reference-it-"
	PACKAGES="$PACKAGES debian-reference-es-"
	PACKAGES="$PACKAGES systemsettings-"
	PACKAGES="$PACKAGES goldendict-ng-"
	PACKAGES="$PACKAGES uim-gtk2.0-"
	PACKAGES="$PACKAGES mlterm-"
	PACKAGES="$PACKAGES hdate-applet-"
	PACKAGES="$PACKAGES xiterm+thai-"
	PACKAGES="$PACKAGES fcitx5-"
	PACKAGES="$PACKAGES fcitx- fcitx-frontend-all-"
	PACKAGES="$PACKAGES fcitx-m17n-"
	PACKAGES="$PACKAGES fcitx-config-gtk-"
	PACKAGES="$PACKAGES fcitx-frontend-gtk2- fcitx-frontend-gtk3-"
	PACKAGES="$PACKAGES fcitx5-frontend-gtk2-"
	PACKAGES="$PACKAGES fcitx5-frontend-gtk3- fcitx5-frontend-gtk4-"
	PACKAGES="$PACKAGES fcitx5-m17n-"
	PACKAGES="$PACKAGES ibus-m17n im-config"
	PACKAGES="$PACKAGES ibus-libpinyin"
	PACKAGES="$PACKAGES ibus-chewing"
	PACKAGES="$PACKAGES ibus-anthy"
	if test $ARCH != ppc64el; then
	    # https://bugs.debian.org/1130733
	    PACKAGES="$PACKAGES ibus-mozc"
	fi
	PACKAGES="$PACKAGES manpages-ja-dev-"
	PACKAGES="$PACKAGES manpages-pl-dev-"
	PACKAGES="$PACKAGES fortunes-it-"
	PACKAGES="$PACKAGES fortunes-debian-hints-"
	PACKAGES="$PACKAGES maint-guide-it-"
	;;
    "kde")
	PACKAGES="live-task-kde spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	;;
    "lxde")
	PACKAGES="live-task-lxde spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	;;
    "lxqt")
	PACKAGES="live-task-lxqt spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	;;
    "mate")
	PACKAGES="live-task-mate spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	;;
    "xfce")
	PACKAGES="live-task-xfce spice-vdagent"
	PACKAGES="$PACKAGES calamares-settings-diffos calamares-settings-debian- desktop-base-diffos"
	;;
    *)
	echo "Unknown CONFIGURATION"
	exit 1
esac

mkdir -pv config/package-lists

cat<<EOF > config/package-lists/diffos.list
iw
wireless-tools
wpasupplicant
EOF

echo "$PACKAGES" > config/package-lists/desktop.list.chroot

if test $CONFIGURATION != "slim"; then
    echo "espeakup" > config/package-lists/accessibility.list.binary
    echo "brltty" >> config/package-lists/accessibility.list.binary
fi

mkdir -pv config/bootloaders
wget -nv -O "config/bootloaders/splash.svg" \
     "https://www.diffos.org/logo/splash.svg"

mkdir -p config/hooks/normal
cp -a ${LIVE_BUILD_EXAMPLES}/hooks/reproducible/* config/hooks/normal

cat << EOFHOOK > config/hooks/normal/9090-diffos.hook.chroot
#!/bin/sh
set -e
if test -f /usr/lib/live/init-config.sh; then
    sed -i 's/LIVE_HOSTNAME="debian"/LIVE_HOSTNAME="diffos"/' /usr/lib/live/init-config.sh
    sed -i 's/LIVE_USER_FULLNAME="Debian Live user"/LIVE_USER_FULLNAME="DiffOS Live user"/' /usr/lib/live/init-config.sh
fi
# https://bugs.debian.org/1144959
if test -f /usr/share/ibus-mozc/ibus-mozc-gnome-initial-setup.sh && ! grep -q ja_JP /usr/share/ibus-mozc/ibus-mozc-gnome-initial-setup.sh; then
    sed -i '1a locale | grep -q 'ja_JP' || exit 0' /usr/share/ibus-mozc/ibus-mozc-gnome-initial-setup.sh
fi
# https://bugs.debian.org/992753
if test -f /usr/share/ibus-anthy/ibus-anthy-gnome-initial-setup.sh && ! grep -q ja_JP /usr/share/ibus-anthy/ibus-anthy-gnome-initial-setup.sh; then
    sed -i '1a locale | grep -q 'ja_JP' || exit 0' /usr/share/ibus-anthy/ibus-anthy-gnome-initial-setup.sh
fi
echo "P: \$(basename \$0) Bugfix hook has been applied"
EOFHOOK
chmod +x config/hooks/normal/9090-diffos.hook.chroot

cat<<EOF > config/package-lists/diffos.list.chroot
firmware-ath9k-htc
firmware-carl9170
firmware-linux-free
parted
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
