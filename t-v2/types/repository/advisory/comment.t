#!perl

=encoding utf8

=head1 NAME

comment.t - test Ghojo::Type::Repository::Advisory::Comment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Advisory::Comment>, which
holds a comment on a repository security advisory.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Advisory::Comment';

my %comment = (
	id                 => 1,
	node_id            => 'MDEzOlJlcG9zaXRvcnlBZHZpc29yeUNvbW1lbnQx',
	body               => 'Thanks for the report. We are working on a fix.',
	author_association => 'OWNER',
	url                => 'https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh/comments/1',
	html_url           => 'https://github.com/octocat/Hello-World/security/advisories/GHSA-abcd-1234-efgh#advisory-comment-1',
	advisory_url       => 'https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh',
	);

my %timestamps = (
	created_at => '2022-01-01T00:00:00Z',
	updated_at => '2022-01-02T03:04:05Z',
	);

my %user = (
	login => 'octocat',
	id    => 1,
	type  => 'User',
	);

my %required = ( %comment, %timestamps, user => { %user } );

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

The object keeps every comment field it is given.

=cut

subtest 'new' => sub {
	my $comment = $class->new( { %required } );
	isa_ok $comment, $class;
	is_deeply [ sort keys $comment->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $comment = $class->new( { %required } );
	is $comment->id, 1, 'id';
	is $comment->node_id, 'MDEzOlJlcG9zaXRvcnlBZHZpc29yeUNvbW1lbnQx', 'node_id';
	is $comment->body, 'Thanks for the report. We are working on a fix.', 'body';
	is $comment->author_association, 'OWNER', 'author_association';
	is $comment->url, 'https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh/comments/1', 'url';
	is $comment->html_url, 'https://github.com/octocat/Hello-World/security/advisories/GHSA-abcd-1234-efgh#advisory-comment-1', 'html_url';
	is $comment->advisory_url, 'https://api.github.com/repos/octocat/Hello-World/security-advisories/GHSA-abcd-1234-efgh', 'advisory_url';
	};

=item * user

The C<user> is a L<Ghojo::Type::User>, and an undefined one stays
undefined.

=cut

subtest 'user' => sub {
	my $comment = $class->new( { %required } );
	isa_ok $comment->user, 'Ghojo::Type::User', 'user';
	is $comment->user->login, 'octocat', 'user login';

	my $nobody = $class->new( { %required, user => undef } );
	isa_ok $nobody, $class, 'with an undefined user';
	ok ! defined $nobody->user, 'undefined user stays undefined';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $comment = $class->new( { %required } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $comment->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $comment->created_at->as_utc_string, '2022-01-01T00:00:00Z', 'created_at keeps the time';
	is $comment->updated_at->as_utc_string, '2022-01-02T03:04:05Z', 'updated_at keeps the time';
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
		my $comment = $class->new( \%hash );
		ok ! defined $comment, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an advisory comment field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $comment = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $comment->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Advisory::Comment>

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
