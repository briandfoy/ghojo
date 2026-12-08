#!perl
use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $Base    = 'Ghojo::Result::Base';
my $Success = 'Ghojo::Result::Success';
my $Failure = 'Ghojo::Result::Failure';

my @methods = qw(
	new simple_success simple_failure
	collection_class failure_class success_class
	errors has_errors is_success is_failure
	objects has_objects if else
	);

subtest 'sanity' => sub {
	use_ok $_ for $Base, $Success, $Failure;
	can_ok $_, @methods for $Base, $Success, $Failure;
	isa_ok $Success, $Base;
	isa_ok $Failure, $Base;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 255;
		};

subtest 'class methods' => sub {
	is $Base->collection_class, 'Mojo::Collection', 'collection_class';
	is $Base->success_class,    $Success,           'success_class';
	is $Base->failure_class,    $Failure,           'failure_class';
	};

subtest 'Base answers false to both' => sub {
	ok ! $Base->is_success, 'is_success';
	ok ! $Base->is_failure, 'is_failure';
	};

subtest 'Base new with no errors makes a Success' => sub {
	my $r = $Base->new;
	isa_ok $r, $Success;
	ok $r->is_success, 'is_success';
	};

subtest 'Base new with empty errors makes a Success' => sub {
	my $r = $Base->new( errors => [] );
	isa_ok $r, $Success;
	};

subtest 'Base new with errors makes a Failure' => sub {
	my $r = $Base->new( errors => [ 'abc', 'def' ] );
	isa_ok $r, $Failure;
	ok $r->is_failure, 'is_failure';
	is_deeply $r->errors->to_array, [ 'abc', 'def' ], 'errors';
	};

subtest 'success' => sub {
	my $r = $Success->new;
	isa_ok $r, $Success;
	ok $r, 'true in boolean context';
	ok $r->is_success, 'is_success';
	ok ! $r->is_failure, 'not is_failure';

	isa_ok $r->errors, 'Mojo::Collection';
	is $r->errors->size, 0, 'no errors';
	ok ! $r->has_errors, 'not has_errors';

	isa_ok $r->objects, 'Mojo::Collection';
	is $r->objects->size, 0, 'no objects';
	ok ! $r->has_objects, 'not has_objects';
	};

subtest 'success with objects' => sub {
	my $r = $Success->new( objects => [ 'abc', 'def' ] );
	ok $r->has_objects, 'has_objects';
	is_deeply $r->objects->to_array, [ 'abc', 'def' ], 'objects';
	};

subtest 'success ignores errors' => sub {
	my $r = $Success->new( errors => [ 'abc' ] );
	ok $r->is_success, 'is_success';
	ok ! $r->has_errors, 'not has_errors';
	};

subtest 'simple_success' => sub {
	my $r = $Base->simple_success;
	isa_ok $r, $Success;
	ok $r->is_success, 'is_success';
	};

subtest 'failure' => sub {
	my $r = $Failure->new( errors => [ 'abc', 'def' ] );
	isa_ok $r, $Failure;
	ok ! $r, 'false in boolean context';
	ok $r->is_failure, 'is_failure';
	ok ! $r->is_success, 'not is_success';

	isa_ok $r->errors, 'Mojo::Collection';
	ok $r->has_errors, 'has_errors';
	is_deeply $r->errors->to_array, [ 'abc', 'def' ], 'errors';

	isa_ok $r->objects, 'Mojo::Collection';
	ok ! $r->has_objects, 'not has_objects';
	};

subtest 'failure with no errors gets one' => sub {
	foreach my $args ( [], [ errors => [] ] ) {
		my $r = $Failure->new( @$args );
		ok $r->has_errors, 'has_errors';
		is_deeply $r->errors->to_array, [ 'Unspecified error' ], 'errors';
		}
	};

subtest 'simple_failure' => sub {
	my $r = $Base->simple_failure( 'abc', 'def' );
	is ref $r, $Failure, 'returns a Failure object';
	ok $r->is_failure, 'is_failure';
	is_deeply $r->errors->to_array, [ 'abc', 'def' ], 'errors';
	};

subtest 'failure is a null object' => sub {
	my $r = $Failure->new;
	is refaddr( $r->anything ), refaddr( $r ), 'unknown method returns the failure';
	is refaddr( $r->anything->at->all ), refaddr( $r ), 'chains return the same failure';
	};

subtest 'stringifies to the plain reference' => sub {
	TODO: {
		local our $TODO = '"" overloading is not settled';
		like "" . $Success->new, qr/\A\Q$Success\E=HASH\(0x[0-9a-f]+\)\z/, 'success';
		like "" . $Failure->new, qr/\A\Q$Failure\E=HASH\(0x[0-9a-f]+\)\z/, 'failure';
		}
	};

subtest 'if runs on success' => sub {
	my $r = $Success->new;
	my $seen;
	my $returned = $r->if( sub { $seen = $_; 'from callback' } );
	is refaddr( $seen ), refaddr( $r ), '$_ is the result';
	is $returned, 'from callback', 'returns what the callback returned';
	};

subtest 'if with no callback returns a success' => sub {
	my $r = $Success->new;
	is refaddr( $r->if ), refaddr( $r ), 'returns the result';
	};

subtest 'if skips a failure' => sub {
	my $r = $Failure->new;
	my $ran = 0;
	my $returned = $r->if( sub { $ran++ } );
	is $ran, 0, 'callback did not run';
	is refaddr( $returned ), refaddr( $r ), 'returns the result';
	};

subtest 'else runs on failure' => sub {
	my $r = $Failure->new;
	my $seen;
	my $returned = $r->else( sub { $seen = $_; 'from callback' } );
	is refaddr( $seen ), refaddr( $r ), '$_ is the result';
	is $returned, 'from callback', 'returns what the callback returned';
	};

subtest 'else skips a success' => sub {
	my $r = $Success->new;
	my $ran = 0;
	my $returned = $r->else( sub { $ran++ } );
	is $ran, 0, 'callback did not run';
	is refaddr( $returned ), refaddr( $r ), 'returns the result';
	};

subtest '$_ is restored after a callback' => sub {
	local $_ = 'outside';
	$Success->new->if( sub { 1 } );
	is $_, 'outside', 'after if';
	$Failure->new->else( sub { 1 } );
	is $_, 'outside', 'after else';
	};

subtest 'if and else chain when the callback returns the result' => sub {
	my @ran;
	$Success->new->if( sub { push @ran, 'if'; $_ } )->else( sub { push @ran, 'else'; $_ } );
	$Failure->new->if( sub { push @ran, 'if'; $_ } )->else( sub { push @ran, 'else'; $_ } );
	is_deeply \@ran, [ 'if', 'else' ], 'one branch each';
	};

subtest 'Base is abstract' => sub {
	ok   $Base->is_abstract, 'is_abstract';
	ok ! $Base->is_concrete, 'is_concrete';
	};

subtest 'Base defaults to empty collections' => sub {
	my $r = bless {}, $Base;
	isa_ok $r->errors,  'Mojo::Collection', 'errors';
	isa_ok $r->objects, 'Mojo::Collection', 'objects';
	is $r->errors->size,  0, 'no errors';
	is $r->objects->size, 0, 'no objects';
	};

subtest 'success with empty objects' => sub {
	my $r = $Success->new( objects => [] );
	isa_ok $r, $Success;
	ok ! $r->has_objects, 'has no objects';
	};

done_testing();
