#!/usr/bin/env bash

set -xeuo pipefail

# this is just an example, substitute where necessary
subproject=simbody
subproject_url=https://github.com/nickbianco/simbody
subproject_branch=moving_path_points

rm -rf "${subproject}"
git clone --depth=1 --branch="${subproject_branch}" "${subproject_url}" "${subproject}"
git --git-dir "${subproject}/.git" rev-parse HEAD > "${subproject}.version"
rm -rf "${subproject}/.git"

# apply any downstream patches
cd "${subproject}"
for patch in $(find "../${subproject}-patches" -name "*.patch" | sort); do
    patch -p1 < "${patch}"
done
cd -
