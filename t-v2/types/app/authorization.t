#!perl

=encoding utf8

=head1 NAME

authorization.t - test Ghojo::Type::App::Authorization

=head1 DESCRIPTION

These tests check L<Ghojo::Type::App::Authorization>, which holds an
app's authorization for a user's token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::App::Authorization';

my %required = (
	id               => 1,
	url              => 'https://api.github.com/authorizations/1',
	scopes           => [ 'public_repo', 'user' ],
	token            => 'not-a-real-token',
	token_last_eight => 'Ae178B4a',
	hashed_token     => '25f94a2a5c7fbaf499c665bc73d67c1c87e496da8985131633ee0a95819db2e8',
	app              => {
		client_id => 'Iv1.8a61f9b3a7aba766',
		name      => 'my github app',
		url       => 'https://example.com',
		},
	note             => 'optional note',
	note_url         => 'https://example.com/optional/note/url',
	fingerprint      => 'jklmnop12345678',
	created_at       => '2011-09-06T17:26:27Z',
	updated_at       => '2011-09-06T20:39:23Z',
	expires_at       => '2011-09-08T17:26:27Z',
	);

my %full = (
	%required,
	user         => { login => 'octocat', id => 1 },
	installation => {
		permissions          => { metadata => 'read', issues => 'write' },
		repository_selection => 'selected',
		single_file_name     => '.github/workflow.yml',
		repositories_url     => 'https://api.github.com/user/repos',
		},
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
		my $authorization = $class->new( { $hash->%* } );
		isa_ok $authorization, $class, $name;
		is_deeply [ sort keys $authorization->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<user> is a
L<Ghojo::Type::User>, and the timestamps are
L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $authorization = $class->new( { %full } );
	is $authorization->id, 1, 'id';
	is $authorization->url, 'https://api.github.com/authorizations/1', 'url';
	is_deeply $authorization->scopes, [ 'public_repo', 'user' ], 'scopes';
	is $authorization->token, 'not-a-real-token', 'token';
	is $authorization->token_last_eight, 'Ae178B4a', 'token_last_eight';
	is $authorization->hashed_token, '25f94a2a5c7fbaf499c665bc73d67c1c87e496da8985131633ee0a95819db2e8', 'hashed_token';
	is $authorization->note, 'optional note', 'note';
	is $authorization->note_url, 'https://example.com/optional/note/url', 'note_url';
	is $authorization->fingerprint, 'jklmnop12345678', 'fingerprint';

	is $authorization->app->{client_id}, 'Iv1.8a61f9b3a7aba766', 'app client_id';
	is $authorization->app->{name}, 'my github app', 'app name';
	is $authorization->app->{url}, 'https://example.com', 'app url';

	is $authorization->installation->{repository_selection}, 'selected', 'installation repository_selection';
	is $authorization->installation->{permissions}{issues}, 'write', 'installation permissions';

	isa_ok $authorization->user, 'Ghojo::Type::User', 'user';
	is $authorization->user->login, 'octocat', 'user login';

	isa_ok $authorization->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $authorization->created_at->moment, '2011-09-06T17:26:27Z', 'created_at keeps the moment';
	isa_ok $authorization->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $authorization->updated_at->moment, '2011-09-06T20:39:23Z', 'updated_at keeps the moment';
	isa_ok $authorization->expires_at, 'Ghojo::Type::Value::DateTime', 'expires_at';
	is $authorization->expires_at->moment, '2011-09-08T17:26:27Z', 'expires_at keeps the moment';

	my %nulls = map { $_ => undef } qw(
		scopes token_last_eight hashed_token note note_url
		fingerprint expires_at user installation
		);
	my $bare = $class->new( { %required, %nulls } );
	isa_ok $bare, $class, 'with undefined nullable fields';
	foreach my $field ( sort keys %nulls ) {
		ok ! defined $bare->$field(), "undefined $field stays undefined";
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
		my $authorization = $class->new( \%hash );
		ok ! defined $authorization, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not an authorization field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $authorization = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $authorization->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::App::Authorization>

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
