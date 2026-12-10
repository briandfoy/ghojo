#!perl

=encoding utf8

=head1 NAME

label_result_item.t - test Ghojo::Type::Search::LabelResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::LabelResultItem>, which holds
a label that matched a label search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::LabelResultItem';

my %item = (
	id          => 418327088,
	node_id     => 'MDU6TGFiZWw0MTgzMjcwODg=',
	url         => 'https://api.github.com/repos/octocat/linguist/labels/enhancement',
	name        => 'enhancement',
	color       => '84b6eb',
	default     => true,
	description => 'New feature or request.',
	score       => 1,
	archived_at => undef,
	archived_by => undef,
	);

my %archived = (
	archived_at => '2024-05-01T12:00:00Z',
	archived_by => { login => 'octocat', id => 1 },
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $label = $class->new( { %item } );
	isa_ok $label, $class;
	is_deeply [ sort keys $label->%* ], [ sort keys %item ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $label = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $label->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a label search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $label = $class->new( { name => 'bug', bogus => 1 } );
	is_deeply [ keys $label->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * archived

An archived label's C<archived_at> is a L<Ghojo::Type::Value::DateTime>
object and its C<archived_by> is a L<Ghojo::Type::User> object.

=cut

subtest 'archived' => sub {
	my $label = $class->new( { %item, %archived } );
	isa_ok $label->archived_at, 'Ghojo::Type::Value::DateTime', 'archived_at';
	is $label->archived_at->moment, '2024-05-01T12:00:00Z', 'keeps the moment';
	isa_ok $label->archived_by, 'Ghojo::Type::User', 'archived_by';
	is $label->archived_by->login, 'octocat', 'keeps the login';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::LabelResultItem>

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
