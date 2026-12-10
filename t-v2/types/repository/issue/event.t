#!perl

=encoding utf8

=head1 NAME

event.t - test Ghojo::Type::Repository::Issue::Event

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue::Event>, which holds
something that happened to an issue.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue::Event';

my %event = (
	id         => 1,
	node_id    => 'MDEwOklzc3VlRXZlbnQx',
	url        => 'https://api.github.com/repos/octocat/Hello-World/issues/events/1',
	event      => 'labeled',
	commit_id  => undef,
	commit_url => undef,
	label      => { name => 'bug', color => 'f29513' },
	rename     => { from => 'Old title', to => 'New title' },
	);

my @user_fields = qw(actor assignee assigner requested_reviewer review_requester);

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

The object keeps every event field it is given, and has no fields when
it is given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %event, created_at => '2011-04-14T16:00:49Z', map { $_ => { login => 'octocat', id => 1 } } @user_fields );
	my $event = $class->new( { %all } );
	isa_ok $event, $class;
	is_deeply [ sort keys $event->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $event = $class->new( { %event } );
	foreach my $field ( sort keys %event ) {
		is_deeply $event->$field(), $event{$field}, $field;
		}
	};

=item * unknown keys

A key that is not an event field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $event = $class->new( { event => 'closed', bogus => 1 } );
	is_deeply [ keys $event->%* ], [ 'event' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * users

C<actor>, C<assignee>, C<assigner>, C<requested_reviewer>, and
C<review_requester> are L<Ghojo::Type::User> objects, and an undefined
one stays undefined.

=cut

subtest 'users' => sub {
	my $event = $class->new( { %event, map { $_ => { login => 'octocat', id => 1 } } @user_fields } );
	foreach my $field ( @user_fields ) {
		isa_ok $event->$field(), 'Ghojo::Type::User', $field;
		}
	is $event->actor->login, 'octocat', 'actor keeps the login';

	my $ghost = $class->new( { %event, actor => undef } );
	ok ! defined $ghost->actor, 'undefined actor stays undefined';
	};

=item * created_at

C<created_at> is a L<Ghojo::Type::Value::DateTime> object.

=cut

subtest 'created_at' => sub {
	my $event = $class->new( { %event, created_at => '2011-04-14T16:00:49Z' } );
	isa_ok $event->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $event->created_at->moment, '2011-04-14T16:00:49Z', 'keeps the moment';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue::Event>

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
