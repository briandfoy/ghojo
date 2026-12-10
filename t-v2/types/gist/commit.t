#!perl

=encoding utf8

=head1 NAME

commit.t - test Ghojo::Type::Gist::Commit

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Gist::Commit>, which holds one revision
of a gist.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Gist::Commit';

my %commit = (
	url           => 'https://api.github.com/gists/aa5a315d61ae9438b18d/57a7f021a713b1c5a6a199b54cc514735d2d462f',
	version       => '57a7f021a713b1c5a6a199b54cc514735d2d462f',
	change_status => { total => 180, additions => 180, deletions => 0 },
	);

my %user = (
	login => 'octocat',
	id    => 1,
	type  => 'User',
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

The object keeps every revision field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %commit, committed_at => '2010-04-14T02:15:15Z', user => { %user } );
	my $commit = $class->new( { %all } );
	isa_ok $commit, $class;
	is_deeply [ sort keys $commit->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $commit = $class->new( { %commit } );
	foreach my $field ( sort keys %commit ) {
		is_deeply $commit->$field(), $commit{$field}, "$field";
		}
	};

=item * user

The C<user> is a L<Ghojo::Type::User>, and an undefined one stays
undefined.

=cut

subtest 'user' => sub {
	my $commit = $class->new( { %commit, user => { %user } } );
	isa_ok $commit->user, 'Ghojo::Type::User', 'user';
	is $commit->user->login, 'octocat', 'user login';

	my $nobody = $class->new( { %commit, user => undef } );
	ok ! defined $nobody->user, 'undefined user stays undefined';
	};

=item * committed_at

C<committed_at> is a L<Ghojo::Type::Value::DateTime> object, and an
undefined one stays undefined.

=cut

subtest 'committed_at' => sub {
	my $commit = $class->new( { %commit, committed_at => '2010-04-14T02:15:15Z' } );
	isa_ok $commit->committed_at, 'Ghojo::Type::Value::DateTime', 'committed_at';
	is $commit->committed_at->as_utc_string, '2010-04-14T02:15:15Z', 'keeps the time';

	my $undefined = $class->new( { %commit, committed_at => undef } );
	ok ! defined $undefined->committed_at, 'undefined committed_at stays undefined';
	};

=item * unknown keys

A key that is not a revision field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $commit = $class->new( { version => '57a7f021', bogus => 1 } );
	is_deeply [ keys $commit->%* ], [ 'version' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Gist::Commit>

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
