#!perl

=encoding utf8

=head1 NAME

automation.t - test Ghojo::Type::Repository::Automation

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Automation>, which holds
a Copilot automation in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Automation';

my %required = (
	id         => 'a1b2c3d4-e5f6-7890-abcd-ef1234567890',
	name       => 'Issue triage',
	prompt     => 'Inspect the new issue and suggest labels.',
	created_at => '2026-05-01T12:00:00Z',
	updated_at => '2026-05-02T08:30:00Z',
	created_by => { id => 123 },
	);

my %full = (
	%required,
	continuous_history             => false,
	enabled                        => true,
	model                          => 'gpt-6-sol',
	reasoning_effort               => 'high',
	require_actor_write_permission => false,
	tag_ids                        => [ 'tag-1', 'tag-2' ],
	tag_membership_version         => 'v7',
	tools                          => [ 'github/get_file_contents', 'github/issue_read' ],
	triggers                       => { issue_opened => { query => 'is:open' } },
	type                           => 'personal',
	unavailable_tag_ids            => [ 'tag-9' ],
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

The object keeps every field it is given, with only the required
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $automation = $class->new( { $hash->%* } );
		isa_ok $automation, $class, $name;
		is_deeply [ sort keys $automation->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * missing required fields

C<new> warns and returns nothing when one of the required fields is
missing, and when it is given nothing.

=cut

subtest 'missing required fields' => sub {
	my @empty_warnings;
	local $SIG{__WARN__} = sub { push @empty_warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	like $empty_warnings[0], qr/missing required key/, 'warns with no argument';


	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $automation = $class->new( \%hash );
		ok ! defined $automation, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $automation = $class->new( { %full } );
	is $automation->id, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', 'id';
	is $automation->name, 'Issue triage', 'name';
	is $automation->prompt, 'Inspect the new issue and suggest labels.', 'prompt';
	ok ! $automation->continuous_history, 'continuous_history';
	ok $automation->enabled, 'enabled';
	is $automation->model, 'gpt-6-sol', 'model';
	is $automation->reasoning_effort, 'high', 'reasoning_effort';
	ok ! $automation->require_actor_write_permission, 'require_actor_write_permission';
	is_deeply $automation->tag_ids, [ 'tag-1', 'tag-2' ], 'tag_ids';
	is $automation->tag_membership_version, 'v7', 'tag_membership_version';
	is_deeply $automation->tools, [ 'github/get_file_contents', 'github/issue_read' ], 'tools';
	is_deeply $automation->triggers, { issue_opened => { query => 'is:open' } }, 'triggers';
	is $automation->type, 'personal', 'type';
	is_deeply $automation->unavailable_tag_ids, [ 'tag-9' ], 'unavailable_tag_ids';

	my $short = $class->new( { %required } );
	ok ! defined $short->model, 'model not sent stays undefined';
	};

=item * created_by

C<created_by> is a L<Ghojo::Type::User> with the user's ID.

=cut

subtest 'created_by' => sub {
	my $automation = $class->new( { %required } );
	isa_ok $automation->created_by, 'Ghojo::Type::User';
	is $automation->created_by->id, 123, 'created_by id';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $automation = $class->new( { %required } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok $automation->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $automation->created_at->as_utc_string, '2026-05-01T12:00:00Z', 'created_at keeps the time';
	is $automation->updated_at->as_utc_string, '2026-05-02T08:30:00Z', 'updated_at keeps the time';
	};

=item * unknown keys

A key that is not an automation field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $automation = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $automation->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Automation>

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
