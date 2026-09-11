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

test -n "$CI_REGISTRY"

apt-get update -q 2>&1 | tail
apt-get install -qq -y buildah ca-certificates libcap2-bin 2>&1 | tail

pwd
ls -la /dev/fuse /dev/console || true
mount
capsh --print
setarch --list
setarch --show

# https://arnaudr.io/2025/03/24/build-container-images-with-buildahpodman-in-gitlab-ci/
export NETAVARK_FW=iptables

ARGS=
case $(uname -m) in
    ppc64le) ARGS="--isolation chroot";;
esac

# https://docs.gitlab.com/ci/docker/using_docker_build/#buildah-example
echo "$CI_REGISTRY_PASSWORD" | buildah login --password-stdin -u "$CI_REGISTRY_USER" "$CI_REGISTRY"
buildah build ${ARGS:-} -t $CI_REGISTRY_IMAGE:$CI_JOB_NAME container
test "$CI_COMMIT_REF_PROTECTED" = true && buildah push $CI_REGISTRY_IMAGE:$CI_JOB_NAME
buildah logout "$CI_REGISTRY"

exit 0
