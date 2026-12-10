#!perl

=encoding utf8

=head1 NAME

comment.t - test Ghojo::Type::Repository::Issue::Comment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue::Comment>, which
holds a comment on an issue or pull request.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue::Comment';

my %comment = (
	id                 => 1,
	node_id            => 'MDEyOklzc3VlQ29tbWVudDE=',
	url                => 'https://api.github.com/repos/octocat/Hello-World/issues/comments/1',
	html_url           => 'https://github.com/octocat/Hello-World/issues/1347#issuecomment-1',
	issue_url          => 'https://api.github.com/repos/octocat/Hello-World/issues/1347',
	body               => 'Me too',
	author_association => 'COLLABORATOR',
	pin                => undef,
	minimized          => { reason => 'low-quality' },
	);

my %timestamps = (
	created_at => '2011-04-14T16:00:49Z',
	updated_at => '2011-04-15T16:00:49Z',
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

The object keeps every comment field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %comment, %timestamps, user => { login => 'octocat', id => 1 } );
	my $comment = $class->new( { %all } );
	isa_ok $comment, $class;
	is_deeply [ sort keys $comment->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $comment = $class->new( { %comment } );
	foreach my $field ( sort keys %comment ) {
		is_deeply $comment->$field(), $comment{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a comment field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $comment = $class->new( { body => 'Me too', bogus => 1 } );
	is_deeply [ keys $comment->%* ], [ 'body' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * user

C<user> is a L<Ghojo::Type::User> object.

=cut

subtest 'user' => sub {
	my $comment = $class->new( { %comment, user => { login => 'octocat', id => 1 } } );
	isa_ok $comment->user, 'Ghojo::Type::User', 'user';
	is $comment->user->login, 'octocat', 'keeps the login';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $comment = $class->new( { %comment, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $comment->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $comment->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue::Comment>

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
