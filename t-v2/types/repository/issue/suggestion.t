#!perl

=encoding utf8

=head1 NAME

suggestion.t - test Ghojo::Type::Repository::Issue::Suggestion

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue::Suggestion>, which
holds a change an agent proposes for an issue.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue::Suggestion';

my %required = (
	id             => 12,
	issue_id       => 4567,
	action         => 'add_label',
	state          => 'approved',
	target_id      => 208045946,
	target_value   => undef,
	rationale      => 'This looks like a bug report.',
	confidence     => 'HIGH',
	actor_id       => 41898282,
	issue_event_id => 6430295168,
	resolved_by    => 583231,
	created_at     => '2026-06-01T14:20:00Z',
	updated_at     => '2026-06-01T15:05:00Z',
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
	my $suggestion = $class->new( { %required } );
	isa_ok $suggestion, $class;
	is_deeply [ sort keys $suggestion->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects, and the
fields that may be null stay undefined.

=cut

subtest 'fields' => sub {
	my $suggestion = $class->new( { %required } );
	is $suggestion->id, 12, 'id';
	is $suggestion->issue_id, 4567, 'issue_id';
	is $suggestion->action, 'add_label', 'action';
	is $suggestion->state, 'approved', 'state';
	is $suggestion->target_id, 208045946, 'target_id';
	ok ! defined $suggestion->target_value, 'target_value';
	is $suggestion->rationale, 'This looks like a bug report.', 'rationale';
	is $suggestion->confidence, 'HIGH', 'confidence';
	is $suggestion->actor_id, 41898282, 'actor_id';
	is $suggestion->issue_event_id, 6430295168, 'issue_event_id';
	is $suggestion->resolved_by, 583231, 'resolved_by';

	isa_ok $suggestion->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $suggestion->created_at->moment, '2026-06-01T14:20:00Z', 'created_at keeps the moment';
	isa_ok $suggestion->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $suggestion->updated_at->moment, '2026-06-01T15:05:00Z', 'updated_at keeps the moment';

	my $multi = $class->new( { %required, action => 'add_field', target_value => [ 'one', 'two' ] } );
	is_deeply $multi->target_value, [ 'one', 'two' ], 'target_value as an array';

	my $pending = $class->new( {
		%required,
		state          => 'pending',
		target_id      => undef,
		rationale      => undef,
		confidence     => undef,
		actor_id       => undef,
		issue_event_id => undef,
		resolved_by    => undef,
		} );
	isa_ok $pending, $class, 'with undefined nullable fields';
	foreach my $field ( qw(target_id rationale confidence actor_id issue_event_id resolved_by) ) {
		ok ! defined $pending->$field(), "undefined $field stays undefined";
		}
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
		my $suggestion = $class->new( \%hash );
		ok ! defined $suggestion, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a suggestion field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $suggestion = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $suggestion->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue::Suggestion>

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
