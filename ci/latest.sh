#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-or-later
# Prints the latest stable OpenIDEA version whose release carries both RPMs, or nothing.
# Needs gh with GH_TOKEN.
set -eu

release=$(gh api repos/l0ng-ai/openidea/releases/latest)
ver=$(printf '%s' "$release" | jq -r .tag_name | sed 's/^v//')
echo "$ver" | grep -qE '^[0-9]+\.[0-9]+\.[0-9]+$' || { echo "unexpected upstream tag: $ver" >&2; exit 1; }

assets=$(printf '%s' "$release" | jq -r '.assets[].name')
for arch in x86_64 aarch64; do
    printf '%s\n' "$assets" | grep -qxF "OpenIDEA-$ver-1.$arch.rpm" || { echo "release v$ver has no $arch RPM yet" >&2; exit 0; }
done
echo "$ver"
