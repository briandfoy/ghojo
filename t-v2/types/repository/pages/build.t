#!perl

=encoding utf8

=head1 NAME

build.t - test Ghojo::Type::Repository::Pages::Build

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Pages::Build>, which
holds a GitHub Pages build.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Pages::Build';

my %required = (
	url        => 'https://api.github.com/repos/github/developer.github.com/pages/builds/5472601',
	status     => 'built',
	error      => { message => undef },
	pusher     => { login => 'octocat', id => 1, type => 'User' },
	commit     => '351391cdcb88ffae71ec3028c91f375a8036a26b',
	duration   => 2104,
	created_at => '2014-02-10T19:00:49Z',
	updated_at => '2014-02-10T19:00:51Z',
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

The object keeps every field it is given, without warnings.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $build = $class->new( { %required } );
	isa_ok $build, $class;
	is_deeply [ sort keys $build->%* ], [ sort keys %required ], 'keeps every field';
	is scalar @warnings, 0, 'does not warn';
	};

=item * fields

Each field that holds a plain value is a method that returns it, and
C<error> is a plain hash.

=cut

subtest 'fields' => sub {
	my $build = $class->new( { %required } );
	is $build->url, 'https://api.github.com/repos/github/developer.github.com/pages/builds/5472601', 'url';
	is $build->status, 'built', 'status';
	is $build->commit, '351391cdcb88ffae71ec3028c91f375a8036a26b', 'commit';
	is $build->duration, 2104, 'duration';
	is ref $build->error, 'HASH', 'error is a plain hash';
	ok ! defined $build->error->{message}, 'error message is undefined';

	my $failed = $class->new( { %required, status => 'errored', error => { message => 'Page build failed.' } } );
	is $failed->error->{message}, 'Page build failed.', 'error message';
	};

=item * sub-types

C<pusher> is a L<Ghojo::Type::User>, the timestamps are
L<Ghojo::Type::Value::DateTime> objects, and the hash given to C<new>
is not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %required;
	my $build = $class->new( \%given );

	isa_ok $build->pusher, 'Ghojo::Type::User', 'pusher';
	is $build->pusher->login, 'octocat', 'pusher keeps its fields';
	isa_ok $build->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $build->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $build->created_at->moment, '2014-02-10T19:00:49Z', 'created_at keeps the moment';
	is $build->updated_at->moment, '2014-02-10T19:00:51Z', 'updated_at keeps the moment';

	is ref $given{pusher}, 'HASH', 'given pusher is still a hash';
	};

=item * undefined fields

An undefined C<pusher>, which the schema allows, stays C<undef>, and
the object is still made.

=cut

subtest 'undefined fields' => sub {
	my $build = $class->new( { %required, pusher => undef } );
	isa_ok $build, $class;
	ok ! defined $build->pusher, 'undef pusher stays undef';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $build = $class->new( \%hash );
		ok ! defined $build, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a Pages build field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $build = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $build->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Pages::Build>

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
