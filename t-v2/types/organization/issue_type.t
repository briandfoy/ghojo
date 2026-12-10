#!perl

=encoding utf8

=head1 NAME

issue_type.t - test Ghojo::Type::Organization::IssueType

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::IssueType>, which holds
an organization's issue type.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::IssueType';

my %type = (
	id          => 410,
	node_id     => 'IT_kwDNAd3NAZo',
	name        => 'Task',
	description => 'A specific piece of work',
	color       => 'yellow',
	is_enabled  => true,
	);

my %timestamps = (
	created_at => '2024-11-19T16:13:41Z',
	updated_at => '2024-11-20T10:01:02Z',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every issue type field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my %hash = ( %type, %timestamps );
	my $type = $class->new( { %hash } );
	isa_ok $type, $class;
	is_deeply [ sort keys $type->%* ], [ sort keys %hash ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $type = $class->new( { %type } );
	foreach my $field ( sort keys %type ) {
		is $type->$field(), $type{$field}, "$field";
		}
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects, and an undefined one stays undefined.

=cut

subtest 'timestamps' => sub {
	my $type = $class->new( { %type, %timestamps } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok $type->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $type->created_at->as_utc_string, '2024-11-19T16:13:41Z', 'created_at keeps the time';

	my $undefined = $class->new( { %type, updated_at => undef } );
	ok ! defined $undefined->updated_at, 'undefined updated_at stays undefined';
	};

=item * unknown keys

A key that is not an issue type field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $type = $class->new( { name => 'Bug', bogus => 1 } );
	is_deeply [ keys $type->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::IssueType>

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
