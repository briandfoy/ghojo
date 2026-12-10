#!perl

=encoding utf8

=head1 NAME

artifact.t - test Ghojo::Type::Repository::Issue::Artifact

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Issue::Artifact>, which
holds a named piece of content attached to an issue.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Issue::Artifact';

my %required = (
	id               => 42,
	number           => 1,
	type             => 'generic',
	name             => 'Research notes',
	body             => "## Findings\n\nThe API supports issue artifacts.",
	body_html        => "<h2>Findings</h2>\n<p>The API supports issue artifacts.</p>",
	description      => 'The API supports issue artifacts.',
	creator          => { login => 'octocat', id => 1 },
	updated_by_actor => { login => 'monalisa', id => 2 },
	created_at       => '2026-09-21T15:00:00Z',
	updated_at       => '2026-09-21T15:30:00Z',
	);

my %full = (
	%required,
	html_url => 'https://github.com/octocat/Hello-World/issues/1347/artifacts/1',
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
		my $artifact = $class->new( { $hash->%* } );
		isa_ok $artifact, $class, $name;
		is_deeply [ sort keys $artifact->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<creator> and
C<updated_by_actor> are L<Ghojo::Type::User> objects, and C<created_at>
and C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $artifact = $class->new( { %full } );
	is $artifact->id, 42, 'id';
	is $artifact->number, 1, 'number';
	is $artifact->type, 'generic', 'type';
	is $artifact->name, 'Research notes', 'name';
	is $artifact->body, "## Findings\n\nThe API supports issue artifacts.", 'body';
	is $artifact->body_html, "<h2>Findings</h2>\n<p>The API supports issue artifacts.</p>", 'body_html';
	is $artifact->description, 'The API supports issue artifacts.', 'description';
	is $artifact->html_url, 'https://github.com/octocat/Hello-World/issues/1347/artifacts/1', 'html_url';

	isa_ok $artifact->creator, 'Ghojo::Type::User', 'creator';
	is $artifact->creator->login, 'octocat', 'creator login';
	is $artifact->creator->id, 1, 'creator id';
	isa_ok $artifact->updated_by_actor, 'Ghojo::Type::User', 'updated_by_actor';
	is $artifact->updated_by_actor->login, 'monalisa', 'updated_by_actor login';
	is $artifact->updated_by_actor->id, 2, 'updated_by_actor id';

	isa_ok $artifact->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $artifact->created_at->moment, '2026-09-21T15:00:00Z', 'created_at keeps the moment';
	isa_ok $artifact->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $artifact->updated_at->moment, '2026-09-21T15:30:00Z', 'updated_at keeps the moment';

	my $listed = $class->new( { %required } );
	ok ! defined $listed->html_url, 'no html_url when GitHub did not send it';

	my $nulls = $class->new( {
		%required,
		body_html        => undef,
		creator          => undef,
		updated_by_actor => undef,
		created_at       => undef,
		updated_at       => undef,
		} );
	isa_ok $nulls, $class, 'with undefined nullable fields';
	ok ! defined $nulls->body_html, 'undefined body_html stays undefined';
	ok ! defined $nulls->creator, 'undefined creator stays undefined';
	ok ! defined $nulls->updated_by_actor, 'undefined updated_by_actor stays undefined';
	ok ! defined $nulls->created_at, 'undefined created_at stays undefined';
	ok ! defined $nulls->updated_at, 'undefined updated_at stays undefined';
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
		my $artifact = $class->new( \%hash );
		ok ! defined $artifact, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an issue artifact field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $artifact = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $artifact->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Issue::Artifact>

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
