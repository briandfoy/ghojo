#!perl
use v5.40;
use Test::More 1;
use Test::Pod::Coverage 1.10;

use lib qw(lib-v2);

foreach my $module ( sort( all_modules( qw(lib-v2) ) ) ) {
	pod_coverage_ok( $module, { also_private => [ qr/\ACARP_TRACE\z/ ] } );
	}

done_testing();
