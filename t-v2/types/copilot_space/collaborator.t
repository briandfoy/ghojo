#!perl

=encoding utf8

=head1 NAME

collaborator.t - test Ghojo::Type::CopilotSpace::Collaborator

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CopilotSpace::Collaborator>, which
holds a user or team that collaborates on a Copilot Space.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CopilotSpace::Collaborator';

my %user = (
	actor_type          => 'User',
	role                => 'writer',
	login               => 'octocat',
	id                  => 12345,
	node_id             => 'MDQ6VXNlcjEyMzQ1',
	avatar_url          => 'https://github.com/images/error/octocat_happy.gif',
	gravatar_id         => '',
	url                 => 'https://api.github.com/users/octocat',
	html_url            => 'https://github.com/octocat',
	followers_url       => 'https://api.github.com/users/octocat/followers',
	following_url       => 'https://api.github.com/users/octocat/following{/other_user}',
	gists_url           => 'https://api.github.com/users/octocat/gists{/gist_id}',
	starred_url         => 'https://api.github.com/users/octocat/starred{/owner}{/repo}',
	subscriptions_url   => 'https://api.github.com/users/octocat/subscriptions',
	organizations_url   => 'https://api.github.com/users/octocat/orgs',
	repos_url           => 'https://api.github.com/users/octocat/repos',
	events_url          => 'https://api.github.com/users/octocat/events{/privacy}',
	received_events_url => 'https://api.github.com/users/octocat/received_events',
	type                => 'User',
	site_admin          => false,
	);

my %team = (
	actor_type => 'Team',
	role       => 'reader',
	id         => 1,
	node_id    => 'MDQ6VGVhbTE=',
	name       => 'Developers',
	slug       => 'developers',
	type       => 'Team',
	);

my %full_team = (
	%team,
	description          => 'The developers',
	privacy              => 'closed',
	notification_setting => 'notifications_enabled',
	url                  => 'https://api.github.com/teams/1',
	html_url             => 'https://github.com/orgs/github/teams/developers',
	members_url          => 'https://api.github.com/teams/1/members{/member}',
	repositories_url     => 'https://api.github.com/teams/1/repos',
	organization_id      => 9919,
	parent               => undef,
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

The object keeps every field it is given, as a user, as a team with
only its required fields, and as a team with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ user => \%user ], [ team => \%team ], [ full_team => \%full_team ] ) {
		my( $name, $hash ) = $shape->@*;
		my $collaborator = $class->new( { $hash->%* } );
		isa_ok $collaborator, $class, $name;
		is_deeply [ sort keys $collaborator->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * user fields

Each field of a user collaborator is a method that returns its value.

=cut

subtest 'user fields' => sub {
	my $user = $class->new( { %user, starred_at => '2020-07-09T00:17:55Z' } );
	is $user->actor_type, 'User', 'actor_type';
	is $user->role, 'writer', 'role';
	is $user->login, 'octocat', 'login';
	is $user->id, 12345, 'id';
	is $user->node_id, 'MDQ6VXNlcjEyMzQ1', 'node_id';
	is $user->gravatar_id, '', 'gravatar_id';
	is $user->html_url, 'https://github.com/octocat', 'html_url';
	is $user->type, 'User', 'type';
	ok ! $user->site_admin, 'site_admin';
	ok ! defined $user->slug, 'a user has no slug';

	isa_ok $user->starred_at, 'Ghojo::Type::Value::DateTime', 'starred_at';
	is $user->starred_at->moment, '2020-07-09T00:17:55Z', 'starred_at keeps the moment';
	};

=item * team fields

Each field of a team collaborator is a method that returns its value.

=cut

subtest 'team fields' => sub {
	my $team = $class->new( { %full_team } );
	is $team->actor_type, 'Team', 'actor_type';
	is $team->role, 'reader', 'role';
	is $team->id, 1, 'id';
	is $team->node_id, 'MDQ6VGVhbTE=', 'node_id';
	is $team->name, 'Developers', 'name';
	is $team->slug, 'developers', 'slug';
	is $team->type, 'Team', 'type';
	is $team->description, 'The developers', 'description';
	is $team->privacy, 'closed', 'privacy';
	is $team->notification_setting, 'notifications_enabled', 'notification_setting';
	is $team->members_url, 'https://api.github.com/teams/1/members{/member}', 'members_url';
	is $team->repositories_url, 'https://api.github.com/teams/1/repos', 'repositories_url';
	is $team->organization_id, 9919, 'organization_id';
	ok ! defined $team->parent, 'undefined parent stays undefined';
	ok ! defined $team->login, 'a team has no login';
	};

=item * missing required fields

Without one of its required fields, a user or a team, C<new> warns and
returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $shape ( [ user => \%user ], [ team => \%team ] ) {
		my( $name, $required ) = $shape->@*;
		foreach my $field ( sort keys $required->%* ) {
			my %hash = $required->%*;
			delete $hash{$field};

			my @warnings;
			local $SIG{__WARN__} = sub { push @warnings, @_ };
			my $collaborator = $class->new( \%hash );
			ok ! defined $collaborator, "no $name object without $field";
			is scalar @warnings, 1, "$name warns once without $field";
			like $warnings[0], qr/missing required key <\Q$field\E>/, "$name warning names $field";
			}
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a collaborator field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $collaborator = $class->new( { %team, bogus => 1 } );
	is_deeply [ sort keys $collaborator->%* ], [ sort keys %team ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CopilotSpace::Collaborator>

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
