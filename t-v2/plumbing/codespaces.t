#!perl

=encoding utf8

=head1 NAME

codespaces.t - test Ghojo::Plumbing::Codespaces

=head1 DESCRIPTION

These tests check the endpoint table in L<Ghojo::Plumbing::Codespaces>.

They don't contact GitHub. The read-only secret operations need a
token with the C<codespace> scope or a repository admin, and the test
token may have neither, so there are no live tests yet.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Codespaces';

my $secret     = 'Ghojo::Type::Secret';  # nosecret
my $public_key = 'Ghojo::Type::Secret::PublicKey';

my %implemented = (
	'codespaces/add-repository-for-secret-for-authenticated-user'    => [ 'PUT /user/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/add-selected-repo-to-org-secret'                     => [ 'PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/create-or-update-org-secret'                         => [ 'PUT /orgs/{org}/codespaces/secrets/{secret_name}', undef, 201 ],
	'codespaces/create-or-update-repo-secret'                        => [ 'PUT /repos/{owner}/{repo}/codespaces/secrets/{secret_name}', undef, 201 ],
	'codespaces/create-or-update-secret-for-authenticated-user'      => [ 'PUT /user/codespaces/secrets/{secret_name}', undef, 201 ],
	'codespaces/delete-org-secret'                                   => [ 'DELETE /orgs/{org}/codespaces/secrets/{secret_name}', undef, 204 ],
	'codespaces/delete-repo-secret'                                  => [ 'DELETE /repos/{owner}/{repo}/codespaces/secrets/{secret_name}', undef, 204 ],
	'codespaces/delete-secret-for-authenticated-user'                => [ 'DELETE /user/codespaces/secrets/{secret_name}', undef, 204 ],
	'codespaces/get-org-public-key'                                  => [ 'GET /orgs/{org}/codespaces/secrets/public-key', $public_key, 200 ],
	'codespaces/get-org-secret'                                      => [ 'GET /orgs/{org}/codespaces/secrets/{secret_name}', $secret, 200 ],
	'codespaces/get-public-key-for-authenticated-user'               => [ 'GET /user/codespaces/secrets/public-key', $public_key, 200 ],
	'codespaces/get-repo-public-key'                                 => [ 'GET /repos/{owner}/{repo}/codespaces/secrets/public-key', $public_key, 200 ],
	'codespaces/get-repo-secret'                                     => [ 'GET /repos/{owner}/{repo}/codespaces/secrets/{secret_name}', $secret, 200 ],
	'codespaces/get-secret-for-authenticated-user'                   => [ 'GET /user/codespaces/secrets/{secret_name}', $secret, 200 ],
	'codespaces/list-org-secrets'                                    => [ 'GET /orgs/{org}/codespaces/secrets', $secret, 200 ],
	'codespaces/list-repo-secrets'                                   => [ 'GET /repos/{owner}/{repo}/codespaces/secrets', $secret, 200 ],
	'codespaces/list-secrets-for-authenticated-user'                 => [ 'GET /user/codespaces/secrets', $secret, 200 ],
	'codespaces/remove-repository-for-secret-for-authenticated-user' => [ 'DELETE /user/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/remove-selected-repo-from-org-secret'                => [ 'DELETE /orgs/{org}/codespaces/secrets/{secret_name}/repositories/{repository_id}', undef, 204 ],
	'codespaces/set-repositories-for-secret-for-authenticated-user'  => [ 'PUT /user/codespaces/secrets/{secret_name}/repositories', undef, 204 ],
	'codespaces/set-selected-repos-for-org-secret'                   => [ 'PUT /orgs/{org}/codespaces/secrets/{secret_name}/repositories', undef, 204 ],
	);

my @lists = qw(
	codespaces/list-org-secrets
	codespaces/list-repo-secrets
	codespaces/list-secrets-for-authenticated-user
	);

my @creates = qw(
	codespaces/create-or-update-org-secret
	codespaces/create-or-update-repo-secret
	codespaces/create-or-update-secret-for-authenticated-user
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

=item * sanity

The module loads.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * operations

The table has all 48 operations in GitHub's C<codespaces> category.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 48, 'has 48 operations';
	is scalar( grep { ! m{\Acodespaces/} } @operations ), 0, 'every one is a codespaces operation';
	};

=item * implemented

Each of the 21 implemented operations has its method and path, every
key of a full entry, what it returns, one of its success statuses, and
a C<codespaces> secrets doc link pinned to the API version. It lists
each placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns, $status ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns";
		ok scalar( grep { $_ == $status } $endpoint->{success}->@* ), "$id succeeds with $status";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/codespaces/[a-z-]*secrets\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * lists

Each operation that lists secrets comes in pages, keeps the list under
C<secrets>, and takes C<per_page> and C<page> as query parameters.

=cut

subtest 'lists' => sub {
	foreach my $id ( @lists ) {
		my $endpoint = $class->endpoints->{$id};
		ok $endpoint->{pages}, "$id comes in pages";
		is $endpoint->{list_key}, 'secrets', "$id list key";
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'query' } $endpoint->{parameters}->@* ],
			[ qw(per_page page) ],
			"$id query parameters";
		}
	};

=item * creates

Each operation that creates or updates a secret takes the encrypted
value and the key id as body parameters, and succeeds with 201 when it
creates and 204 when it updates. A user secret requires C<key_id>, and
an organization secret requires C<visibility>.

=cut

subtest 'creates' => sub {
	foreach my $id ( @creates ) {
		my $endpoint = $class->endpoints->{$id};
		my %body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
		ok exists $body{encrypted_value}, "$id takes encrypted_value";
		ok exists $body{key_id}, "$id takes key_id";
		is_deeply $endpoint->{success}, [ 201, 204 ], "$id success statuses";
		}

	my $user = $class->endpoints->{'codespaces/create-or-update-secret-for-authenticated-user'};
	my %user_body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $user->{parameters}->@*;
	ok $user_body{key_id}{required}, 'user secret requires key_id';

	my $org = $class->endpoints->{'codespaces/create-or-update-org-secret'};
	my %org_body = map { $_->{name} => $_ } grep { $_->{in} eq 'body' } $org->{parameters}->@*;
	ok $org_body{visibility}{required}, 'org secret requires visibility';
	};

=item * user scopes

The user secret operations need the C<codespace> scope.

=cut

subtest 'user scopes' => sub {
	foreach my $id ( grep { m/-authenticated-user\z/ } sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [ 'codespace' ], "$id scopes";
		}
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry
and C<stub>, and it lists each placeholder in its path as a required
path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 27, 'has 27 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation, and a stub
method returns a failure with L<Ghojo::Error::NoMethod>.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Codespaces';
	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( 'codespaces_list_for_authenticated_user' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Codespaces>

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
