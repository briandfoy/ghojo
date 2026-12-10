#!perl

=encoding utf8

=head1 NAME

tag.t - test Ghojo::Type::Repository::Automation::Tag

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Automation::Tag>, which
holds an automation tag in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::Automation::Tag';

my %tag = (
	id          => 'tag-maintenance',
	name        => 'Maintenance',
	description => 'Repository maintenance automations.',
	version     => 'catalog-version-1',
	created_at  => '2026-09-17T12:00:00Z',
	updated_at  => '2026-09-17T12:30:00Z',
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
	my $tag = $class->new( { %tag } );
	isa_ok $tag, $class;
	is_deeply [ sort keys $tag->%* ], [ sort keys %tag ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and the timestamps are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $tag = $class->new( { %tag } );
	is $tag->id, 'tag-maintenance', 'id';
	is $tag->name, 'Maintenance', 'name';
	is $tag->description, 'Repository maintenance automations.', 'description';
	is $tag->version, 'catalog-version-1', 'version';

	isa_ok $tag->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $tag->created_at->moment, Time::Moment->from_string( '2026-09-17T12:00:00Z' ), 'created_at time';

	isa_ok $tag->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $tag->updated_at->moment, Time::Moment->from_string( '2026-09-17T12:30:00Z' ), 'updated_at time';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing. A required field that is C<undef> is still
there.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $tag = $class->new;
	ok ! defined $tag, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $tag = $class->new( { %tag, description => undef } );
	isa_ok $tag, $class, 'with an undef required field';
	is scalar @warnings, 0, 'no warning for an undef required field';
	}

	foreach my $field ( qw(id name description version created_at updated_at) ) {
		my %missing = %tag;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $tag = $class->new( { %missing } );
		ok ! defined $tag, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a tag field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $tag = $class->new( { %tag, bogus => 1 } );
	is_deeply [ sort keys $tag->%* ], [ sort keys %tag ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Automation::Tag>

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
