#!perl

=encoding utf8

=head1 NAME

update_response.t - test Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse>, which
holds the run that a code quality setup update started.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse';

my %response = (
	run_id  => 42,
	run_url => 'https://api.github.com/repos/octocat/hello-world/actions/runs/42',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field it is given, and has no fields when it is
given nothing or an empty object, as GitHub sends with status 200.

=cut

subtest 'new' => sub {
	my $response = $class->new( { %response } );
	isa_ok $response, $class;
	is_deeply [ sort keys $response->%* ], [ qw(run_id run_url) ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';

	my $empty_object = $class->new( {} );
	isa_ok $empty_object, $class, 'with an empty object';
	is_deeply [ keys $empty_object->%* ], [], 'empty object has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $response = $class->new( { %response } );
	is $response->run_id, 42, 'run_id';
	is $response->run_url, 'https://api.github.com/repos/octocat/hello-world/actions/runs/42', 'run_url';

	my $empty = $class->new( {} );
	ok ! defined $empty->run_id, 'empty object has no run_id';
	ok ! defined $empty->run_url, 'empty object has no run_url';
	};

=item * unknown keys

A key that is not a response field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $response = $class->new( { run_id => 42, bogus => 1 } );
	is_deeply [ keys $response->%* ], [ 'run_id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse>

=head1 SOURCE AVAILABILITY

This module is in Github:

	https://github.com/briandfoy/ghojo

=head1 AUTHOR

brian d foy, C<< <bdfoy@cpan.org> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2026, brian d foy <bdfoy@cpan.org>. All rights reserved.

This program is free software; you can redistribute it and/or modify
it under the Artistic License 2. A LICENSE file should have accompanied
this distribution.

=cut
