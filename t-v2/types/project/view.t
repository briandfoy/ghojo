#!perl

=encoding utf8

=head1 NAME

view.t - test Ghojo::Type::Project::View

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Project::View>, which holds a view in
a project.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Project::View';

my %required = (
	id                => 1,
	number            => 2,
	name              => 'Sprint Board',
	layout            => 'board',
	node_id           => 'PVTV_lADOANN5s84ACbL0zgBueEI',
	project_url       => 'https://api.github.com/orgs/octocat/projectsV2/1',
	html_url          => 'https://github.com/orgs/octocat/projects/1/views/2',
	creator           => { login => 'octocat', id => 7, type => 'User' },
	created_at        => '2022-04-28T12:00:00Z',
	updated_at        => '2022-04-29T13:00:00Z',
	visible_fields    => [ 123, 456, 789 ],
	sort_by           => [ [ 123, 'asc' ], [ 456, 'desc' ] ],
	group_by          => [ 123 ],
	vertical_group_by => [ 456 ],
	);

my %full = (
	%required,
	filter => 'is:issue is:open',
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
		my $view = $class->new( { $hash->%* } );
		isa_ok $view, $class, $name;
		is_deeply [ sort keys $view->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<creator> is a
L<Ghojo::Type::User>, and the timestamps are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $view = $class->new( { %full } );
	is $view->id, 1, 'id';
	is $view->number, 2, 'number';
	is $view->name, 'Sprint Board', 'name';
	is $view->layout, 'board', 'layout';
	is $view->node_id, 'PVTV_lADOANN5s84ACbL0zgBueEI', 'node_id';
	is $view->project_url, 'https://api.github.com/orgs/octocat/projectsV2/1', 'project_url';
	is $view->html_url, 'https://github.com/orgs/octocat/projects/1/views/2', 'html_url';
	is $view->filter, 'is:issue is:open', 'filter';

	isa_ok $view->creator, 'Ghojo::Type::User', 'creator';
	is $view->creator->login, 'octocat', 'creator login';
	is $view->creator->id, 7, 'creator id';

	isa_ok $view->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $view->created_at->moment, '2022-04-28T12:00:00Z', 'created_at keeps the moment';
	isa_ok $view->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $view->updated_at->moment, '2022-04-29T13:00:00Z', 'updated_at keeps the moment';

	is_deeply $view->visible_fields, [ 123, 456, 789 ], 'visible_fields';
	is scalar $view->sort_by->@*, 2, 'two sort criteria';
	is $view->sort_by->[0][0], 123, 'first sort field';
	is $view->sort_by->[0][1], 'asc', 'first sort direction';
	is $view->sort_by->[1][0], 456, 'second sort field';
	is $view->sort_by->[1][1], 'desc', 'second sort direction';
	is_deeply $view->group_by, [ 123 ], 'group_by';
	is_deeply $view->vertical_group_by, [ 456 ], 'vertical_group_by';

	my $required = $class->new( { %required } );
	ok ! defined $required->filter, 'no filter without filter';

	my $no_filter = $class->new( { %required, filter => undef } );
	isa_ok $no_filter, $class, 'with an undefined filter';
	ok ! defined $no_filter->filter, 'undefined filter stays undefined';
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
		my $view = $class->new( \%hash );
		ok ! defined $view, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a view field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $view = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $view->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Project::View>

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
