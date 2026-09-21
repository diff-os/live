# DiffOS Live Images

The [DiffOS Live](https://codeberg.org/DiffOS/live) project build and
publish DiffOS Live Images, for running and installing DiffOS on
physical (or virtual) machines.

## Release Images

Release images are published on the [DiffOS Live GitLab
Releases](https://gitlab.com/debdistutils/diffos/live/-/releases)
page.  They can be downloaded from the command-line directly if you
replace `X.Y.Z` with the release tag in the following example:

```
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/live/X.Y.Z/diffos-X.Y.Z-amd64-gnome.iso
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/live/X.Y.Z/diffos-X.Y.Z-amd64-gnome.iso.SHA256SUM
sha256sum -c diffos-X.Y.Z-amd64-gnome.iso.SHA256SUM
```

Run in a virtual machine (`-m 12G` means 12GB RAM):

```
kvm -m 12G -cdrom diffos-X.Y.Z-amd64-gnome.iso
```

Add `-bios /usr/share/qemu/OVMF.fd` to boot with EFI:

```
kvm -m 12G -bios /usr/share/qemu/OVMF.fd -cdrom diffos-X.Y.Z-amd64-gnome.iso
```

Run and install in a virtual machine to a disk image:

```
dd if=/dev/zero of=hda.raw count=20 bs=1G conv=sparse
kvm -m 12G -hda hda.raw -cdrom diffos-X.Y.Z-amd64-gnome.iso
```

Burn to an USB drive for installation on physical hardware:

```
dd if=diffos-X.Y.Z-amd64-gnome.iso of=/dev/sdX # use sdX for USB drive
```

Review the [Debian CD FAQ](https://www.debian.org/CD/faq/) and the
[Debian GNU/Linux Installation
Guide](https://www.debian.org/releases/stable/installmanual) for more
help.

## Test Images

Images are generated weekly by the [DiffOS Live GitLab CI/CD
Pipeline](https://gitlab.com/debdistutils/diffos/live/-/pipelines) and
stored in the [DiffOS Live GitLab Package
registry](https://gitlab.com/debdistutils/diffos/live/-/packages).

The following images and may or may not work (or even exist).

| Architecture | Configuration | Image | Checksum |
| ------------ | ------------- | ----- | -------- |
| amd64 | Cinnamon | [diffos-trixie-amd64-cinnamon.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-cinnamon.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-cinnamon.iso.SHA256SUM) |
| amd64 | GNOME | [diffos-trixie-amd64-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-gnome.iso.SHA256SUM) |
| amd64 | KDE | [diffos-trixie-amd64-kde.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-kde.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-kde.iso.SHA256SUM) |
| amd64 | LXDE | [diffos-trixie-amd64-lxde.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-lxde.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-lxde.iso.SHA256SUM) |
| amd64 | LXQt | [diffos-trixie-amd64-lxqt.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-lxqt.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-lxqt.iso.SHA256SUM) |
| amd64 | MATE | [diffos-trixie-amd64-mate.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-mate.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-mate.iso.SHA256SUM) |
| amd64 | Xfce | [diffos-trixie-amd64-xfce.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-xfce.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-xfce.iso.SHA256SUM) |
| amd64 | slim | [diffos-trixie-amd64-slim.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-slim.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-slim.iso.SHA256SUM) |
| amd64 | standard | [diffos-trixie-amd64-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-standard.iso.SHA256SUM) |
| arm64 | Cinnamon | [diffos-trixie-arm64-cinnamon.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-cinnamon.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-cinnamon.iso.SHA256SUM) |
| arm64 | GNOME | [diffos-trixie-arm64-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-gnome.iso.SHA256SUM) |
| arm64 | KDE | [diffos-trixie-arm64-kde.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-kde.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-kde.iso.SHA256SUM) |
| arm64 | LXDE | [diffos-trixie-arm64-lxde.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-lxde.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-lxde.iso.SHA256SUM) |
| arm64 | LXQt | [diffos-trixie-arm64-lxqt.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-lxqt.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-lxqt.iso.SHA256SUM) |
| arm64 | MATE | [diffos-trixie-arm64-mate.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-mate.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-mate.iso.SHA256SUM) |
| arm64 | Xfce | [diffos-trixie-arm64-xfce.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-xfce.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-xfce.iso.SHA256SUM) |
| arm64 | slim | [diffos-trixie-arm64-slim.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-slim.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-slim.iso.SHA256SUM) |
| arm64 | standard | [diffos-trixie-arm64-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-arm64-standard.iso.SHA256SUM) |
| ppc64el | GNOME | [diffos-trixie-ppc64el-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-ppc64el-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-ppc64el-gnome.iso.SHA256SUM) |
| ppc64el | standard | [diffos-trixie-ppc64el-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-ppc64el-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-ppc64el-standard.iso.SHA256SUM) |
| riscv64 | GNOME | [diffos-trixie-riscv64-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-riscv64-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-riscv64-gnome.iso.SHA256SUM) |
| riscv64 | standard | [diffos-trixie-riscv64-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-riscv64-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-riscv64-standard.iso.SHA256SUM) |

Usage example:

```
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-gnome.iso
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/live/trixie/diffos-trixie-amd64-gnome.iso.SHA256SUM
sha256sum -c diffos-trixie-amd64-gnome.iso.SHA256SUM
kvm -m 12G -cdrom diffos-trixie-amd64-gnome.iso
kvm -m 12G -bios /usr/share/qemu/OVMF.fd -cdrom diffos-trixie-amd64-gnome.iso
dd if=/dev/zero of=hda.raw count=20 bs=1G conv=sparse
kvm -m 12G -hda hda.raw -cdrom diffos-trixie-amd64-gnome.iso
kvm -m 12G -bios /usr/share/qemu/OVMF.fd -hda hda.raw -cdrom diffos-trixie-amd64-gnome.iso
dd if=diffos-trixie-amd64-gnome.iso of=/dev/sdX # use sdX for USB drive
```

## Design

See [debian-libre-live](https://gitlab.com/debdistutils/debian-libre/debian-libre-live).

## License

Any file in this project is free software: you can redistribute it
and/or modify it under the terms of the GNU Affero General Public
License as published by the Free Software Foundation, either version 3
of the License, or (at your option) any later version.

See the file [COPYING](COPYING) or
[https://www.gnu.org/licenses/agpl-3.0.en.html] for license text.
