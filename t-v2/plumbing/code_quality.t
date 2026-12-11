#!perl

=encoding utf8

=head1 NAME

code_quality.t - test Ghojo::Plumbing::CodeQuality

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::CodeQuality>, then send the implemented operation
to a repository that doesn't exist.

The authenticated tests use the token from
L<Local::TestUtils/api_token>, and fail if there is no token. They
change nothing on GitHub: every request goes to a missing repository,
and GitHub answers 404.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::CodeQuality';

my $owner        = 'briandfoy';
my $missing_repo = 'ghojo-no-such-repo';

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %implemented = (
	'code-quality/update-setup' => [ 'PATCH /repos/{owner}/{repo}/code-quality/setup', 'Ghojo::Type::Repository::CodeQualitySetup::UpdateResponse' ],
	);

my %writes = (
	'code-quality/update-setup' => {
		success     => [ 200, 202 ],
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		body        => [ qw(state runner_type runner_label languages ai_findings_option) ],
		required    => [],
		scopes      => [ 'repo' ],
		},
	);

my %any_of = (
	'code-quality/update-setup' => [ [ 'state' ], [ 'runner_type' ], [ 'runner_label' ], [ 'languages' ], [ 'ai_findings_option' ] ],
	);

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

The table has all 4 operations whose C<operationId> starts with
C<code-quality/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 4, 'has 4 operations';
	is scalar( grep { ! m{\Acode-quality/} } @operations ), 0, 'every one is a code-quality operation';
	};

=item * implemented

The implemented operation, updating the setup, has its method and
path, every key of a full entry and C<any_of>, the type it returns, and
a C<code-quality> doc link pinned to the API version. It lists each
placeholder in its path as a required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $route, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $any_of{$id} ? 'any_of' : () ) ], "$id has every key";
		is_deeply $endpoint->{any_of}, $any_of{$id}, "$id any_of";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		is $endpoint->{list_key}, undef, "$id has no list_key";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-quality/code-quality\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Updating the setup succeeds with a 200 when nothing needs to run, and
with a 202 when it starts an analysis run that happens later. Both
have a JSON body.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %writes ) {
		is_deeply $class->endpoints->{$id}{success}, $writes{$id}{success}, "$id success";
		is_deeply $class->endpoints->{$id}{media_types}, $writes{$id}{media_types}, "$id media types";
		}
	};

=item * body parameters

Each implemented operation lists what goes in its body, in GitHub's
order, and which of those values it requires.

=cut

subtest 'body parameters' => sub {
	foreach my $id ( sort keys %writes ) {
		my @body = grep { $_->{in} eq 'body' } $class->endpoints->{$id}{parameters}->@*;
		is_deeply [ map { $_->{name} } @body ], $writes{$id}{body}, "$id body parameters";
		is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], $writes{$id}{required}, "$id required body parameters";
		}
	};

=item * scopes

Updating the setup needs C<repo>.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %writes ) {
		is_deeply $class->endpoints->{$id}{scopes}, $writes{$id}{scopes}, "$id scopes";
		}
	};

=item * validation

Without a token or the network, updating the setup without any of its
body values fails with L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'validation' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->call_ok( code_quality_update_setup => owner => $owner, repo => $missing_repo )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<code-quality> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 3, 'has 3 stubs';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/code-quality/code-quality\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::CodeQuality';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( code_quality_get_finding => owner => 'briandfoy', repo => 'ghojo', finding_number => 1 )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
	};

=item * authenticated

With the token, updating the setup of a repository that doesn't exist
gets a 404, so it can't change a real repository's setup.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->call_ok( code_quality_update_setup => owner => $owner, repo => $missing_repo, state => 'not-configured' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::CodeQuality>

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
