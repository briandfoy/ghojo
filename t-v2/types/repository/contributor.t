#!perl

=encoding utf8

=head1 NAME

contributor.t - test Ghojo::Type::Repository::Contributor

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Contributor>, someone who
committed to a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Contributor';

my %account = (
	login         => 'octocat',
	id            => 1,
	node_id       => 'MDQ6VXNlcjE=',
	avatar_url    => 'https://github.com/images/error/octocat_happy.gif',
	gravatar_id   => '',
	url           => 'https://api.github.com/users/octocat',
	html_url      => 'https://github.com/octocat',
	type          => 'User',
	site_admin    => false,
	contributions => 32,
	);

my %anonymous = (
	type          => 'Anonymous',
	name          => 'Mona Lisa',
	email         => 'mona@example.com',
	contributions => 3,
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every contributor field it is given, for an account
and for an anonymous contributor, and has no fields when it is given
nothing.

=cut

subtest 'new' => sub {
	foreach my $hash ( \%account, \%anonymous ) {
		my $contributor = $class->new( { $hash->%* } );
		isa_ok $contributor, $class;
		is_deeply [ sort keys $contributor->%* ], [ sort keys $hash->%* ], 'keeps every field';
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	foreach my $hash ( \%account, \%anonymous ) {
		my $contributor = $class->new( { $hash->%* } );
		foreach my $field ( sort keys $hash->%* ) {
			is $contributor->$field(), $hash->{$field}, "$hash->{type} $field";
			}
		}
	};

=item * unknown keys

A key that is not a contributor field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $contributor = $class->new( { login => 'octocat', bogus => 1 } );
	is_deeply [ keys $contributor->%* ], [ 'login' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Contributor>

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
