#!/bin/bash
set -Eeuo pipefail

#
# Wire
# Copyright (C) 2025 Wire Swiss GmbH
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program. If not, see http://www.gnu.org/licenses/.
#

# Generates the Swift code with protoc and protoc-gen-swift built from the swift-protobuf
# version pinned in Package.resolved. Nothing needs to be installed, and the output only
# changes when that pin changes.

cd "$(dirname "${BASH_SOURCE[0]}")"

# Fail instead of silently picking another version if Package.resolved is out of date.
SWIFT_BUILD=(swift build --package-path .. --only-use-versions-from-resolved-file)

"${SWIFT_BUILD[@]}" --product protoc
"${SWIFT_BUILD[@]}" --product protoc-gen-swift
BIN_PATH=$("${SWIFT_BUILD[@]}" --show-bin-path)

"$BIN_PATH/protoc" --version
"$BIN_PATH/protoc-gen-swift" --version

"$BIN_PATH/protoc" \
    --plugin=protoc-gen-swift="$BIN_PATH/protoc-gen-swift" \
    --swift_opt=Visibility=Public \
    --swift_opt=UseAccessLevelOnImports=true \
    --swift_out=. \
    *.proto
