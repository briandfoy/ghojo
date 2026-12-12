#!perl

=encoding utf8

=head1 NAME

protection.t - test Ghojo::Type::Repository::Branch::Protection

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Branch::Protection>,
which holds the protection settings of a branch.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Branch::Protection';

my $base = 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection';

my %updated = (
	url                    => $base,
	required_status_checks => {
		url          => "$base/required_status_checks",
		strict       => true,
		contexts     => [ 'continuous-integration/travis-ci' ],
		contexts_url => "$base/required_status_checks/contexts",
		checks       => [ { context => 'continuous-integration/travis-ci', app_id => undef } ],
		},
	required_pull_request_reviews => {
		url                             => "$base/required_pull_request_reviews",
		dismiss_stale_reviews           => true,
		require_code_owner_reviews      => true,
		required_approving_review_count => 2,
		},
	required_signatures => {
		url     => "$base/required_signatures",
		enabled => true,
		},
	enforce_admins => {
		url     => "$base/enforce_admins",
		enabled => true,
		},
	required_linear_history          => { enabled => true },
	allow_force_pushes               => { enabled => false },
	allow_deletions                  => { enabled => false },
	block_creations                  => { enabled => true },
	required_conversation_resolution => { enabled => true },
	lock_branch                      => { enabled => false },
	allow_fork_syncing               => { enabled => false },
	restrictions                     => {
		url       => "$base/restrictions",
		users_url => "$base/restrictions/users",
		teams_url => "$base/restrictions/teams",
		apps_url  => "$base/restrictions/apps",
		users     => [],
		teams     => [],
		apps      => [],
		},
	);

my %got = (
	%updated,
	enabled        => true,
	name           => 'main',
	protection_url => $base,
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

The object keeps every field it is given, as settings from an update
and as settings from a get, and has no fields when it is given
nothing.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ updated => \%updated ], [ got => \%got ] ) {
		my( $name, $hash ) = $shape->@*;
		my $protection = $class->new( { $hash->%* } );
		isa_ok $protection, $class, $name;
		is_deeply [ sort keys $protection->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and settings from an
update have no C<enabled>, C<name>, or C<protection_url>.

=cut

subtest 'fields' => sub {
	my $protection = $class->new( { %got } );
	is $protection->url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection', 'url';
	ok $protection->enabled, 'enabled';
	is $protection->name, 'main', 'name';
	is $protection->protection_url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection', 'protection_url';

	ok $protection->required_status_checks->{strict}, 'required_status_checks strict';
	is_deeply $protection->required_status_checks->{contexts}, [ 'continuous-integration/travis-ci' ], 'required_status_checks contexts';
	is $protection->required_pull_request_reviews->{required_approving_review_count}, 2, 'required_pull_request_reviews count';
	ok $protection->required_signatures->{enabled}, 'required_signatures enabled';

	ok $protection->required_linear_history->{enabled}, 'required_linear_history';
	ok ! $protection->allow_force_pushes->{enabled}, 'allow_force_pushes';
	ok ! $protection->allow_deletions->{enabled}, 'allow_deletions';
	ok $protection->block_creations->{enabled}, 'block_creations';
	ok $protection->required_conversation_resolution->{enabled}, 'required_conversation_resolution';
	ok ! $protection->lock_branch->{enabled}, 'lock_branch';
	ok ! $protection->allow_fork_syncing->{enabled}, 'allow_fork_syncing';

	my $updated = $class->new( { %updated } );
	ok ! defined $updated->enabled, 'updated has no enabled';
	ok ! defined $updated->name, 'updated has no name';
	ok ! defined $updated->protection_url, 'updated has no protection_url';
	};

=item * contained types

C<enforce_admins> is a
L<Ghojo::Type::Repository::Branch::Protection::AdminEnforced>, and
C<restrictions> is a
L<Ghojo::Type::Repository::Branch::Protection::Restrictions>.

=cut

subtest 'contained types' => sub {
	my $protection = $class->new( { %got } );

	isa_ok $protection->enforce_admins, 'Ghojo::Type::Repository::Branch::Protection::AdminEnforced', 'enforce_admins';
	ok $protection->enforce_admins->enabled, 'enforce_admins enabled';
	is $protection->enforce_admins->url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/enforce_admins', 'enforce_admins url';

	isa_ok $protection->restrictions, 'Ghojo::Type::Repository::Branch::Protection::Restrictions', 'restrictions';
	is $protection->restrictions->users_url, 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection/restrictions/users', 'restrictions users_url';
	is_deeply $protection->restrictions->users, [], 'restrictions users';
	};

=item * unknown keys

A key that is not a protection field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $protection = $class->new( { url => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection', bogus => 1 } );
	is_deeply [ keys $protection->%* ], [ 'url' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/\Q$class\E does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Branch::Protection>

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
