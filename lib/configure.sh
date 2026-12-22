#!/bin/bash
# Fetches the two libraries the firmware is built from. Sibling checkouts (../firmware-core,
# ../lib-protoarisr-c) take precedence, so this is not needed when working on all repos at once.
set -e
cd "$(dirname "$0")"
ORG=https://github.com/aris-radio
for r in firmware-core:${CORE_REF:-main} lib-protoarisr-c:${PROTO_REF:-master}; do
    name=${r%%:*}; ref=${r##*:}
    if [ -d "../../$name" ]; then echo "$name: using ../$name"; continue; fi
    if [ -d "$name/.git" ]; then echo "$name: already installed"; continue; fi
    git clone --depth 1 --branch "$ref" "$ORG/$name.git" "$name"
done
