#!/bin/sh

set -e

libtoolize --copy --force
aclocal
autoheader
# For RedHat-7.3
# automake-1.5 --verbose --gnu --add-missing --force-missing
automake --verbose --gnu --add-missing --force-missing
# For RedHat-7.3
# autoconf-2.53
autoconf
