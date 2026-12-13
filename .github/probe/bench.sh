#!/bin/sh
#
# Copyright (c) 2026 Simon Peter
#
# SPDX-License-Identifier: BSD-2-Clause
#
# bench.sh LABEL -- the same configure + compile workload in every environment
# the probe compares; configure is fork/exec heavy like Gershwin's, the compile
# is plain clang work.
set -eu
LABEL=$1
cd /tmp
rm -rf make-4.4.1
fetch -q -o make.tgz https://ftp.gnu.org/gnu/make/make-4.4.1.tar.gz
tar -xzf make.tgz
cd make-4.4.1
echo "BENCH $LABEL: $(uname -m) $(uname -p) ncpu=$(sysctl -n hw.ncpu)"
t0=$(date +%s)
CC=clang ./configure -q > /dev/null
t1=$(date +%s)
make -s -j4 > /dev/null 2>&1
t2=$(date +%s)
file make | sed "s/^/BENCH $LABEL: /"
echo "BENCH $LABEL: configure $((t1 - t0))s, compile $((t2 - t1))s, total $((t2 - t0))s"
