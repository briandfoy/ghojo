#!perl

=encoding utf8

=head1 NAME

variable.t - test Ghojo::Type::Variable

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Variable>, which holds an Actions
variable for an organization, a repository, or an environment.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Variable';

my %repo = (
	name       => 'USERNAME',
	value      => 'octocat',
	created_at => '2019-01-24T22:45:36Z',
	updated_at => '2019-01-25T08:01:02Z',
	);

my %org = (
	%repo,
	visibility                => 'selected',
	selected_repositories_url => 'https://api.github.com/organizations/org/variables/USERNAME/repositories',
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

The object keeps every field it is given, as a repository variable
and as an organization variable.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ repo => \%repo ], [ org => \%org ] ) {
		my( $name, $hash ) = $shape->@*;
		my $variable = $class->new( { $hash->%* } );
		isa_ok $variable, $class, $name;
		is_deeply [ sort keys $variable->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and a repository
variable has no visibility.

=cut

subtest 'fields' => sub {
	my $org = $class->new( { %org } );
	is $org->name, 'USERNAME', 'name';
	is $org->value, 'octocat', 'value';
	is $org->visibility, 'selected', 'visibility';
	is $org->selected_repositories_url, 'https://api.github.com/organizations/org/variables/USERNAME/repositories', 'selected_repositories_url';

	my $repo = $class->new( { %repo } );
	ok ! defined $repo->visibility, 'repo variable has no visibility';
	ok ! defined $repo->selected_repositories_url, 'repo variable has no selected_repositories_url';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $variable = $class->new( { %repo } );
	foreach my $field ( qw(created_at updated_at) ) {
		isa_ok $variable->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $variable->created_at->as_utc_string, '2019-01-24T22:45:36Z', 'created_at keeps the time';
	is $variable->updated_at->as_utc_string, '2019-01-25T08:01:02Z', 'updated_at keeps the time';
	};

=item * missing required fields

Without C<name>, C<value>, C<created_at>, or C<updated_at>, C<new>
warns and returns nothing. With no argument, it does the same.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( qw(name value created_at updated_at) ) {
		my %hash = %repo;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $variable = $class->new( \%hash );
		ok ! defined $variable, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'no argument warns once';
	};

=item * unknown keys

A key that is not a variable field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $variable = $class->new( { %repo, bogus => 1 } );
	is_deeply [ sort keys $variable->%* ], [ sort keys %repo ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Variable>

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
