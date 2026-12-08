#!perl
use v5.40;
use Test::More 1;
use Test::Pod 1.52;

all_pod_files_ok( all_pod_files( qw(lib-v2) ) );
