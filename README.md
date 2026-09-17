# DiffOS Live Images

This project build and publish the DiffOS Live Images.

## Test images

The following images tracks latest `main` branch, and may or may not
work (or even exist).

| Architecture | Configuration | Image | Checksum |
| ------------ | ------------- | ----- | -------- |
| amd64 | GNOME | [diffos-main-amd64-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-gnome.iso.SHA256SUM) |
| amd64 | KDE | [diffos-main-amd64-kde.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-kde.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-kde.iso.SHA256SUM) |
| amd64 | XFCE | [diffos-main-amd64-xfce.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-xfce.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-xfce.iso.SHA256SUM) |
| amd64 | Standard | [diffos-main-amd64-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-standard.iso.SHA256SUM) |
| amd64 | slim | [diffos-main-amd64-slim.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-slim.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-slim.iso.SHA256SUM) |
| arm64 | GNOME | [diffos-main-arm64-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-gnome.iso.SHA256SUM) |
| arm64 | KDE | [diffos-main-arm64-kde.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-kde.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-kde.iso.SHA256SUM) |
| arm64 | XFCE | [diffos-main-arm64-xfce.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-xfce.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-xfce.iso.SHA256SUM) |
| arm64 | Standard | [diffos-main-arm64-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-standard.iso.SHA256SUM) |
| arm64 | slim | [diffos-main-arm64-slim.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-slim.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-arm64-slim.iso.SHA256SUM) |
| ppc64el | standard | [diffos-main-ppc64el-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-ppc64el-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-ppc64el-standard.iso.SHA256SUM) |
| ppc64el | GNOME | [diffos-main-ppc64el-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-ppc64el-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-ppc64el-gnome.iso.SHA256SUM) |
| riscv64 | standard | [diffos-main-riscv64-standard.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-riscv64-standard.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-riscv64-standard.iso.SHA256SUM) |
| riscv64 | GNOME | [diffos-main-riscv64-gnome.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-riscv64-gnome.iso) | [SHA256](https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-riscv64-gnome.iso.SHA256SUM) |

## Usage

Download an image:

```
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-gnome.iso
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/live/main/diffos-main-amd64-gnome.iso.SHA256SUM
sha256sum -c diffos-main-amd64-gnome.iso.SHA256SUM
```

Run in a virtual machine:

```
dd if=/dev/zero of=hda.raw count=20 bs=1G conv=sparse
kvm -m 12G -hda hda.raw -cdrom diffos-main-amd64-gnome.iso
```

Burn to an USB drive for installation on physical hardware:

```
dd if=diffos-main-amd64-gnome.iso of=/dev/sdX # use sdX for USB drive
```

Most of the [Debian CD FAQ](https://www.debian.org/CD/faq/) applies to
our images.  See also the [Debian Installation
Guide](https://www.debian.org/releases/stable/installmanual).

## Design

See [debian-libre-live](https://gitlab.com/debdistutils/debian-libre/debian-libre-live).

## License

Any file in this project is free software: you can redistribute it
and/or modify it under the terms of the GNU Affero General Public
License as published by the Free Software Foundation, either version 3
of the License, or (at your option) any later version.

See the file [COPYING](COPYING) or
[https://www.gnu.org/licenses/agpl-3.0.en.html] for license text.
