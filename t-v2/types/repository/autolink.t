#!perl

=encoding utf8

=head1 NAME

autolink.t - test Ghojo::Type::Repository::Autolink

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Autolink>, which holds an
autolink reference in a repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::Autolink';

my %autolink = (
	id              => 3,
	key_prefix      => 'TICKET-',
	url_template    => 'https://example.com/TICKET?query=<num>',
	is_alphanumeric => true,
	updated_at      => '2026-12-01T12:00:00Z',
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
	my $autolink = $class->new( { %autolink } );
	isa_ok $autolink, $class;
	is_deeply [ sort keys $autolink->%* ], [ sort keys %autolink ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<updated_at> is a
L<Ghojo::Type::Value::DateTime>, or C<undef>.

=cut

subtest 'fields' => sub {
	my $autolink = $class->new( { %autolink } );
	is $autolink->id, 3, 'id';
	is $autolink->key_prefix, 'TICKET-', 'key_prefix';
	is $autolink->url_template, 'https://example.com/TICKET?query=<num>', 'url_template';
	ok $autolink->is_alphanumeric, 'is_alphanumeric';

	isa_ok $autolink->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $autolink->updated_at->moment, Time::Moment->from_string( '2026-12-01T12:00:00Z' ), 'updated_at time';

	my $never = $class->new( { %autolink, updated_at => undef } );
	ok ! defined $never->updated_at, 'undefined updated_at stays undefined';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing. C<updated_at> is not required.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $autolink = $class->new;
	ok ! defined $autolink, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	{
	my %no_time = %autolink;
	delete $no_time{updated_at};
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $autolink = $class->new( { %no_time } );
	isa_ok $autolink, $class, 'without updated_at';
	is scalar @warnings, 0, 'no warning without updated_at';
	}

	foreach my $field ( qw(id key_prefix url_template is_alphanumeric) ) {
		my %missing = %autolink;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $autolink = $class->new( { %missing } );
		ok ! defined $autolink, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not an autolink field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $autolink = $class->new( { %autolink, bogus => 1 } );
	is_deeply [ sort keys $autolink->%* ], [ sort keys %autolink ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Autolink>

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
