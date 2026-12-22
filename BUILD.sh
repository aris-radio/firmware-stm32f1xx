#!/bin/bash
# ./BUILD.sh            build with the arm-none-eabi-gcc of this machine
# ./BUILD.sh docker     build in a container (nothing to install)
set -e
cd "$(dirname "$0")"
./lib/configure.sh
if [ "$1" = docker ]; then
    docker run --rm -v "$(cd .. && pwd)":/w -w "/w/$(basename "$PWD")" debian:12-slim sh -c \
        'apt-get -qq update && apt-get -qq install -y make gcc-arm-none-eabi libnewlib-arm-none-eabi >/dev/null && make clean all'
else
    make clean && make -j4
fi
