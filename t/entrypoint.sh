#!/bin/ash

export PATH="/home/netdisco/perl5/bin:$PATH"
if ! command -v prove >/dev/null; then
    apk add --no-cache perl-utils || exit 1
fi

echo PERL5LIB=$PERL5LIB

echo "------ prove------"
echo 
echo 

cd /nd2-worker-plugin-aci/ 
if [ "${CI:-}" = true ]; then
    exec prove -v t/[0-9]*
fi
prove -v t/[0-9]*


echo
echo
echo "here's a shell in the testing container if you want to rerun stuff:"
echo
ash


