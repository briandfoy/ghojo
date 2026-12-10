#!perl

=encoding utf8

=head1 NAME

from_manifest.t - test Ghojo::Type::App::FromManifest

=head1 DESCRIPTION

These tests check L<Ghojo::Type::App::FromManifest>, which holds a
GitHub App just made from a manifest, with its secrets.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::App::FromManifest';

my %app = (
	id             => 37,
	slug           => 'octoapp',
	node_id        => 'MDxOkludGVncmF0aW9uMQ==',
	owner          => { login => 'github', id => 1, type => 'Organization' },
	name           => 'Octocat App',
	description    => 'An app made from a manifest',
	external_url   => 'https://example.com',
	html_url       => 'https://github.com/apps/octoapp',
	created_at     => '2017-07-08T16:18:44-04:00',
	updated_at     => '2017-07-08T16:18:44-04:00',
	permissions    => { metadata => 'read', contents => 'read' },
	events         => [ 'push', 'pull_request' ],
	client_id      => 'Iv1.8a61f9b3a7aba766',
	client_secret  => '1726be1638095a19edd134c77bde3aa2ece1e5d8',
	webhook_secret => 'e340154128314309424b7c8e90325147d99fdafa',
	pem            => "PEM-PLACEHOLDER\n",
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::App>,
L<Ghojo::Type::Base> and L<Hash::AsObject>, and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::App';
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
	my $app = $class->new( { %app } );
	isa_ok $app, $class;
	is_deeply [ sort keys $app->%* ], [ sort keys %app ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, the app's fields and
the secrets.

=cut

subtest 'fields' => sub {
	my $app = $class->new( { %app } );
	is $app->id, 37, 'id';
	is $app->slug, 'octoapp', 'slug';
	is $app->node_id, 'MDxOkludGVncmF0aW9uMQ==', 'node_id';
	is $app->owner->{login}, 'github', 'owner';
	is $app->name, 'Octocat App', 'name';
	is $app->description, 'An app made from a manifest', 'description';
	is $app->external_url, 'https://example.com', 'external_url';
	is $app->html_url, 'https://github.com/apps/octoapp', 'html_url';
	is $app->created_at, '2017-07-08T16:18:44-04:00', 'created_at';
	is $app->updated_at, '2017-07-08T16:18:44-04:00', 'updated_at';
	is $app->permissions->{metadata}, 'read', 'permissions';
	is_deeply $app->events, [ 'push', 'pull_request' ], 'events';
	is $app->client_id, 'Iv1.8a61f9b3a7aba766', 'client_id';
	is $app->client_secret, '1726be1638095a19edd134c77bde3aa2ece1e5d8', 'client_secret';
	is $app->webhook_secret, 'e340154128314309424b7c8e90325147d99fdafa', 'webhook_secret';
	is $app->pem, "PEM-PLACEHOLDER\n", 'pem';
	};

=item * no webhook secret

A C<webhook_secret> of C<undef> is allowed, and stays undefined.

=cut

subtest 'no webhook secret' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $app = $class->new( { %app, webhook_secret => undef } );
	isa_ok $app, $class;
	ok ! defined $app->webhook_secret, 'webhook_secret is undefined';
	is scalar @warnings, 0, 'no warnings';
	};

=item * required fields

Without any of the fields GitHub always sends, C<new> warns and returns
nothing. C<slug> is not one of them. With no argument, C<new> returns
nothing.

=cut

subtest 'required fields' => sub {
	my @required = qw(
		client_id client_secret created_at description events
		external_url html_url id name node_id owner pem permissions
		updated_at webhook_secret
		);

	foreach my $field ( @required ) {
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my %hash = %app;
		delete $hash{$field};
		my $app = $class->new( \%hash );
		ok ! defined $app, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my %no_slug = %app;
	delete $no_slug{slug};
	isa_ok $class->new( \%no_slug ), $class, 'without slug';

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	};

=item * unknown keys

A key that is not a field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $app = $class->new( { %app, bogus => 1 } );
	isa_ok $app, $class;
	ok ! exists $app->{bogus}, 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::App::FromManifest>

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
