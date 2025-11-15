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

See [debian-libre-live](https://gitlab.com/debdistutils/debian-libre/debian-libre-live).

## License

Any file in this project is free software: you can redistribute it
and/or modify it under the terms of the GNU Affero General Public
License as published by the Free Software Foundation, either version 3
of the License, or (at your option) any later version.

See the file [COPYING](COPYING) or
[https://www.gnu.org/licenses/agpl-3.0.en.html] for license text.
