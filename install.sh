#!/bin/bash

my_dir="$(dirname "$(realpath "$0")")"
cores="$(nproc)"

# Check if the script is being run as root
if [ "$EUID" -ne 0 ]; then
    echo "This script must be run as root (use sudo)."
    exit 1
fi

#build par2
(
 cd "$my_dir"/dependencies/par2cmdline || exit 1
 ./automake.sh
 ./configure
 make -j"$cores" install
)

mkdir -pv /usr/local/bin

mv -v "$my_dir"/tondozip /usr/local/bin
