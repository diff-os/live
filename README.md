# DiffOS Live Images

This project build and publish the DiffOS Live Images.

## Supported images

- [live-image-amd64.hybrid.iso](https://gitlab.com/api/v4/projects/74605792/packages/generic/diffos-live/main/live-image-amd64.hybrid.iso)
- [live-image-amd64.hybrid.iso.SHA256SUMS](https://gitlab.com/api/v4/projects/74605792/packages/generic/diffos-live/main/live-image-amd64.hybrid.iso.SHA256SUMS)

## Usage

```
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/diffos-live/main/live-image-amd64.hybrid.iso
wget https://gitlab.com/api/v4/projects/74605792/packages/generic/diffos-live/main/live-image-amd64.hybrid.iso.SHA256SUMS
sha256sum -c live-image-amd64.hybrid.iso.SHA256SUMS
kvm -cdrom live-image-amd64.hybrid.iso -m 8G
```

## Design

Images are built using
[live-build](https://live-team.pages.debian.net/live-manual/html/live-manual/index.en.html)
from the [Debian Live Team](https://wiki.debian.org/DebianLive/).
Inspiration has been taken from [Reproducible Live
Images](https://wiki.debian.org/ReproducibleInstalls/LiveImages) and
[Kali Live](https://gitlab.com/kalilinux/build-scripts/kali-live).

The pipeline [.gitlab-ci.yml](.gitlab-ci.yml) `container` job creates
a container with live-build installed, defined in
[container/Containerfile](container/Containerfile).  The `build` job
then invokes [run.sh](run.sh) that includes a run to `lb build`, and
then upload the image to the [package
registry](https://gitlab.com/debdistutils/diffos/live/-/packages).

## License

Any file in this project is free software: you can redistribute it
and/or modify it under the terms of the GNU Affero General Public
License as published by the Free Software Foundation, either version 3
of the License, or (at your option) any later version.

See the file [COPYING](COPYING) or
[https://www.gnu.org/licenses/agpl-3.0.en.html] for license text.
