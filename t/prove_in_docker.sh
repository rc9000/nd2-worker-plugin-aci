#!/bin/bash

options=(-it)
if [[ ${CI:-} == true ]]; then
    options=(-e CI=true)
fi

docker run --rm "${options[@]}" \
    -e "PERL5LIB=/nd2-worker-plugin-aci/lib:/home/netdisco/perl5/lib/perl5" \
    -e "JDIR=/nd2-worker-plugin-aci/t/testdata" \
    --mount type=bind,source="$PWD/..",target=/nd2-worker-plugin-aci -u root \
    --entrypoint /nd2-worker-plugin-aci/t/entrypoint.sh  \
    netdisco/netdisco:latest-backend 

