#!/bin/sh

set -e

libtoolize --copy --force
aclocal
autoheader
automake --verbose --gnu --add-missing --force-missing
autoconf
