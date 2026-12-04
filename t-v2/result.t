#!perl
use Test::More 1;

use lib qw(lib-v2);
my $class = 'Ghojo::Result::Base';
my @methods = qw(is_success is_failure has_errors errors);

subtest 'sanity' => sub {
	use_ok $class;
	can_ok $class, @methods;
	} or do {
		plan skip_all => 'sanity failed, cannot continue';
		done_testing;
		exit(255);
		};

subtest 'basic objects' => sub {
	subtest 'no errors' => sub {
		%args = ();
		my $result = $class->new(%args);
		isa_ok $result, $class;
		can_ok $class, @methods;
		isa_ok $result->errors, 'Mojo::Collection';

		ok $result->is_success, 'was successful';
		ok ! $result->is_failure, 'was not a failure';
		ok ! $result->has_errors, 'there are no errors'

		};

	subtest 'with errors' => sub {
		%args = ( errors => [ 'abc', 'def'] );
		my $result = $class->new(%args);
		isa_ok $result, $class;
		can_ok $class, @methods;
		isa_ok $result->errors, 'Mojo::Collection';

		ok ! $result->is_success, 'was not successful ';
		ok $result->is_failure, 'was a failure';
		};

	};

done_testing();
