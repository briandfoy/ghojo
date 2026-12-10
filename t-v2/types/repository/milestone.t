#!perl

=encoding utf8

=head1 NAME

milestone.t - test Ghojo::Type::Repository::Milestone

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Milestone>, which holds a
milestone in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Milestone';

my %milestone = (
	url           => 'https://api.github.com/repos/octocat/Hello-World/milestones/1',
	html_url      => 'https://github.com/octocat/Hello-World/milestones/v1.0',
	labels_url    => 'https://api.github.com/repos/octocat/Hello-World/milestones/1/labels',
	id            => 1002604,
	node_id       => 'MDk6TWlsZXN0b25lMTAwMjYwNA==',
	number        => 1,
	state         => 'open',
	title         => 'v1.0',
	description   => 'Tracking milestone for version 1.0',
	open_issues   => 4,
	closed_issues => 8,
	);

my %timestamps = (
	created_at => '2011-04-10T20:09:31Z',
	updated_at => '2014-03-03T18:58:10Z',
	closed_at  => '2013-02-12T13:22:01Z',
	due_on     => '2012-10-09T23:39:01Z',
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

The object keeps every milestone field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %all = ( %milestone, %timestamps, creator => { login => 'octocat', id => 1 } );
	my $milestone = $class->new( { %all } );
	isa_ok $milestone, $class;
	is_deeply [ sort keys $milestone->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $milestone = $class->new( { %milestone } );
	foreach my $field ( sort keys %milestone ) {
		is $milestone->$field(), $milestone{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a milestone field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $milestone = $class->new( { title => 'v1.0', bogus => 1 } );
	is_deeply [ keys $milestone->%* ], [ 'title' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * creator

C<creator> is a L<Ghojo::Type::User> object.

=cut

subtest 'creator' => sub {
	my $milestone = $class->new( { %milestone, creator => { login => 'octocat', id => 1 } } );
	isa_ok $milestone->creator, 'Ghojo::Type::User', 'creator';
	is $milestone->creator->login, 'octocat', 'keeps the login';
	};

=item * timestamps

C<created_at>, C<updated_at>, C<closed_at>, and C<due_on> are
L<Ghojo::Type::Value::DateTime> objects, and an undefined one stays
undefined.

=cut

subtest 'timestamps' => sub {
	my $milestone = $class->new( { %milestone, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $milestone->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $milestone->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}

	my $open = $class->new( { %milestone, closed_at => undef, due_on => undef } );
	ok ! defined $open->closed_at, 'undefined closed_at stays undefined';
	ok ! defined $open->due_on, 'undefined due_on stays undefined';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Milestone>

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
