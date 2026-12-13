#!/bin/bash
# Copyright (c) 2026 b-data GmbH
# Copyright (c) 2026 Neovim contributors
# Distributed under the terms of the MIT License.

set -e

# Install the Zig version that build.zig.zon requires, from ziglang.org.
os=$(uname -s | tr '[:upper:]' '[:lower:]')
version=$(sed -n 's/.*minimum_zig_version = "\(.*\)".*/\1/p' build.zig.zon)
zig=zig-$(uname -m | sed 's/^amd64$/x86_64/')-$os-$version
url=https://ziglang.org/download/$version/$zig.tar.xz

curl -sSL "$url" -o /tmp/zig.tar.xz

xz -dc /tmp/zig.tar.xz | tar -xf - -C /usr
ln -s "/usr/$zig/zig" /usr/bin/zig
