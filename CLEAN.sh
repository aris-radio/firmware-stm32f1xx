#!/bin/bash
# ./CLEAN.sh [deep]     deep also removes the downloaded libraries
cd "$(dirname "$0")" && make clean
[ "$1" = deep ] && rm -rf lib/firmware-core lib/lib-protoarisr-c
exit 0
