#!perl
use v5.40;

use lib qw(lib-v2);
use Ghojo::Result::Failure;
use Ghojo::Result::Success;

my $thing =
	Ghojo::Result::Failure
		->new( errors => ['Fie Fie Foe'] )
		->if( sub { say "Success"; } )
		->else( sub { say "Failure"; } )
		->fee
		->fie
		->foe
		->fum
		;
say dumper($thing);

my $thing =
	Ghojo::Result::Success
		->new()
		->if( sub { say "Success"; } )
		->else( sub { say "Failure"; } )
		->errors
		;
say dumper($thing);

sub dumper { state $rc = require Data::Dumper; Data::Dumper->new([@_])->Indent(1)->Sortkeys(1)->Terse(1)->Useqq(1)->Dump }
