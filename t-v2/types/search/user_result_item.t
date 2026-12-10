#!perl

=encoding utf8

=head1 NAME

user_result_item.t - test Ghojo::Type::Search::UserResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::UserResultItem>, which holds
an account that matched a user search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::UserResultItem';

my %item = (
	login               => 'mojombo',
	id                  => 1,
	node_id             => 'MDQ6VXNlcjE=',
	avatar_url          => 'https://secure.gravatar.com/avatar/25c7c18223fb42a4c6ae1c8db6f50f9b?d=https://a248.e.akamai.net/assets.github.com%2Fimages%2Fgravatars%2Fgravatar-user-420.png',
	gravatar_id         => '',
	url                 => 'https://api.github.com/users/mojombo',
	html_url            => 'https://github.com/mojombo',
	followers_url       => 'https://api.github.com/users/mojombo/followers',
	subscriptions_url   => 'https://api.github.com/users/mojombo/subscriptions',
	organizations_url   => 'https://api.github.com/users/mojombo/orgs',
	repos_url           => 'https://api.github.com/users/mojombo/repos',
	received_events_url => 'https://api.github.com/users/mojombo/received_events',
	following_url       => 'https://api.github.com/users/mojombo/following{/other_user}',
	gists_url           => 'https://api.github.com/users/mojombo/gists{/gist_id}',
	starred_url         => 'https://api.github.com/users/mojombo/starred{/owner}{/repo}',
	events_url          => 'https://api.github.com/users/mojombo/events{/privacy}',
	type                => 'User',
	score               => 1,
	site_admin          => true,
	name                => undef,
	hireable            => undef,
	);

my %timestamps = (
	created_at   => '2007-10-20T05:24:19Z',
	updated_at   => '2024-01-01T00:00:00Z',
	suspended_at => '2024-02-01T00:00:00Z',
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
given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %item, %timestamps );
	my $user = $class->new( { %all } );
	isa_ok $user, $class;
	is_deeply [ sort keys $user->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $user = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $user->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a user search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $user = $class->new( { login => 'mojombo', bogus => 1 } );
	is_deeply [ keys $user->%* ], [ 'login' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * timestamps

C<created_at>, C<updated_at>, and C<suspended_at> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $user = $class->new( { %item, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $user->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $user->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}

	my $active = $class->new( { %item, suspended_at => undef } );
	ok ! defined $active->suspended_at, 'undefined suspended_at stays undefined';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::UserResultItem>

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
