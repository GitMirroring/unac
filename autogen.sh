#!/bin/sh

set -e

if `type autoconf2.50` > /dev/null 2>&1
then
    #
    # Most likely Debian style with auto detection of 
    # needed autoconf version.
    #
    autoconf=autoconf
    automake=automake
    autoheader=autoheader
    aclocal=aclocal
else
    #
    # RedHat-7.3 or Mandrake-9.0 need explicit version specification
    #
    autoconf=autoconf-2.53
    automake=automake-1.5
    autoheader=autoheader-2.53
    aclocal=aclocal-2.53
fi

libtoolize --copy --force
$aclocal
$autoheader
$automake --verbose --gnu --add-missing --force-missing
$autoconf
