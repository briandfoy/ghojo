#!perl

=encoding utf8

=head1 NAME

app.t - test Ghojo::Type::App

=head1 DESCRIPTION

These tests check L<Ghojo::Type::App>, which holds a GitHub App.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::App';

my %required = (
	id           => 37,
	node_id      => 'MDExOkludGVncmF0aW9uMQ==',
	owner        => { login => 'github', id => 1, type => 'Organization' },
	name         => 'Probot Owners',
	description  => 'The description of the app.',
	external_url => 'https://example.com',
	html_url     => 'https://github.com/apps/super-ci',
	created_at   => '2017-07-08T16:18:44-04:00',
	updated_at   => '2017-07-08T16:18:44-04:00',
	permissions  => { issues => 'read', deployments => 'write' },
	events       => [ 'label', 'deployment' ],
	);

my %full = (
	%required,
	slug                => 'probot-owners',
	client_id           => 'Iv1.25b5d1e65ffc4022',
	installations_count => 5,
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
		my $app = $class->new( { $hash->%* } );
		isa_ok $app, $class, $name;
		is_deeply [ sort keys $app->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $app = $class->new( { %full } );
	is $app->id, 37, 'id';
	is $app->slug, 'probot-owners', 'slug';
	is $app->node_id, 'MDExOkludGVncmF0aW9uMQ==', 'node_id';
	is $app->client_id, 'Iv1.25b5d1e65ffc4022', 'client_id';
	is $app->name, 'Probot Owners', 'name';
	is $app->description, 'The description of the app.', 'description';
	is $app->external_url, 'https://example.com', 'external_url';
	is $app->html_url, 'https://github.com/apps/super-ci', 'html_url';
	is $app->created_at, '2017-07-08T16:18:44-04:00', 'created_at';
	is $app->updated_at, '2017-07-08T16:18:44-04:00', 'updated_at';
	is $app->permissions->{issues}, 'read', 'permissions issues';
	is $app->permissions->{deployments}, 'write', 'permissions deployments';
	is_deeply $app->events, [ 'label', 'deployment' ], 'events';
	is $app->installations_count, 5, 'installations_count';

	my $no_description = $class->new( { %required, description => undef } );
	isa_ok $no_description, $class, 'with undefined description';
	ok ! defined $no_description->description, 'undefined description stays undefined';
	};

=item * owner

An owner with a C<login> is a L<Ghojo::Type::User>, and an owner
without one is a L<Ghojo::Type::Enterprise>.

=cut

subtest 'owner' => sub {
	my $app = $class->new( { %required } );
	isa_ok $app->owner, 'Ghojo::Type::User', 'user owner';
	is $app->owner->login, 'github', 'user owner login';

	my $enterprise = {
		id         => 42,
		slug       => 'octo-business',
		name       => 'Octo Business',
		node_id    => 'MDEwOlJlcG9zaXRvcnkxMjk2MjY5',
		html_url   => 'https://github.com/enterprises/octo-business',
		avatar_url => 'https://github.com/images/error/octocat_happy.gif',
		created_at => '2019-05-14T19:31:12Z',
		updated_at => '2019-05-14T19:31:12Z',
		};
	my $owned = $class->new( { %required, owner => $enterprise } );
	isa_ok $owned->owner, 'Ghojo::Type::Enterprise', 'enterprise owner';
	is $owned->owner->slug, 'octo-business', 'enterprise owner slug';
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
		my $app = $class->new( \%hash );
		ok ! defined $app, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E is missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an app field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $app = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $app->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::App>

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
