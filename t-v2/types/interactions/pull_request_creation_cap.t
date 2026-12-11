#!perl

=encoding utf8

=head1 NAME

pull_request_creation_cap.t - test Ghojo::Type::Interactions::PullRequestCreationCap

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Interactions::PullRequestCreationCap>,
which holds the cap on how many open pull requests a user may have in
an organization or a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Interactions::PullRequestCreationCap';

my %cap = (
	enabled                => true,
	max_open_pull_requests => 1,
	include_drafts         => true,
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $cap = $class->new( { %cap } );
	isa_ok $cap, $class;
	is_deeply [ sort keys $cap->%* ],
		[ qw(enabled include_drafts max_open_pull_requests) ],
		'keeps every field';
	};

=item * required fields

With no argument, or without any one of C<enabled>,
C<include_drafts>, or C<max_open_pull_requests>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';

	foreach my $field ( qw(enabled include_drafts max_open_pull_requests) ) {
		@warnings = ();
		my %partial = %cap;
		delete $partial{$field};
		my $missing = $class->new( { %partial } );
		ok ! defined $missing, "missing $field returns nothing";
		is scalar @warnings, 1, "missing $field warns once";
		like $warnings[0], qr/\QGhojo::Type::Interactions::PullRequestCreationCap\E/, 'warning names the class';
		like $warnings[0], qr/missing required key <$field>/, "warning names $field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $cap = $class->new( { %cap } );
	ok $cap->enabled, 'enabled';
	ok $cap->include_drafts, 'include_drafts';
	is $cap->max_open_pull_requests, 1, 'max_open_pull_requests';

	my $off = $class->new( {
		enabled                => false,
		max_open_pull_requests => 1000,
		include_drafts         => false,
		} );
	isa_ok $off, $class, 'a cap that is off';
	ok ! $off->enabled, 'enabled can be false';
	ok ! $off->include_drafts, 'include_drafts can be false';
	is $off->max_open_pull_requests, 1000, 'max_open_pull_requests can be 1000';
	};

=item * unknown keys

A key that is not a cap field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $cap = $class->new( { %cap, bogus => 1 } );
	ok ! exists $cap->{bogus}, 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Interactions::PullRequestCreationCap>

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
