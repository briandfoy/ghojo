#!perl

=encoding utf8

=head1 NAME

review_request.t - test Ghojo::Type::Repository::PullRequest::ReviewRequest

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::Repository::PullRequest::ReviewRequest>, which holds the
users and teams asked to review a pull request.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest::ReviewRequest';

my %request = (
	users => [
		{ login => 'octocat', id => 1, type => 'User' },
		{ login => 'hubot',   id => 2, type => 'User' },
		],
	teams => [
		{ id => 1, name => 'Justice League', slug => 'justice-league' },
		],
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

The object keeps every field it is given, and does not change the hash
it is given.

=cut

subtest 'new' => sub {
	my $object = $class->new( \%request );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ qw(teams users) ], 'keeps every field';
	is ref $request{users}[0], 'HASH', 'the given users stay plain hashes';
	is ref $request{teams}[0], 'HASH', 'the given teams stay plain hashes';
	};

=item * required fields

With no argument, or without C<users>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <teams>/, 'warning names teams';

	@warnings = ();
	my $missing = $class->new( { teams => [] } );
	ok ! defined $missing, 'missing users returns nothing';
	is scalar @warnings, 1, 'missing users warns once';
	like $warnings[0], qr/\Q$class\E is missing required key <users>/, 'warning names the class and users';
	};

=item * fields

The users are L<Ghojo::Type::User> objects and the teams are
L<Ghojo::Type::Organization::Team> objects, and both lists can be
empty.

=cut

subtest 'fields' => sub {
	my $object = $class->new( { %request } );

	is scalar $object->users->@*, 2, 'two users';
	isa_ok $object->users->[0], 'Ghojo::Type::User';
	is $object->users->[0]->login, 'octocat', 'first user login';
	is $object->users->[1]->login, 'hubot', 'second user login';

	is scalar $object->teams->@*, 1, 'one team';
	isa_ok $object->teams->[0], 'Ghojo::Type::Organization::Team';
	is $object->teams->[0]->slug, 'justice-league', 'team slug';

	my $none = $class->new( { users => [], teams => [] } );
	isa_ok $none, $class, 'no reviewers';
	is_deeply $none->users, [], 'users can be empty';
	is_deeply $none->teams, [], 'teams can be empty';
	};

=item * unknown keys

A key that is not a review request field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { users => [], teams => [], bogus => 1 } );
	is_deeply [ sort keys $object->%* ], [ qw(teams users) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest::ReviewRequest>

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
