#!perl

=encoding utf8

=head1 NAME

engine.t - test Ghojo::Engine

=head1 DESCRIPTION

These tests check L<Ghojo::Engine> against a fake GitHub, so they never
contact GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Mojolicious;
use Mojo::UserAgent;

my $class = 'Ghojo::Engine';

my %overview = (
	resources => {
		core   => { limit => 5000, used => 1,  remaining => 4999, reset => 1691591363 },
		search => { limit => 30,   used => 12, remaining => 18,   reset => 1691591091 },
		},
	);

# The fake GitHub answers with whatever %response says, and remembers
# the request it got.
my %response;
my $request;

my $app = Mojolicious->new;
$app->log->level( 'fatal' );
$app->routes->any( '/*anything' => sub ( $c ) {
	$request = $c->req;
	$c->res->headers->header( $_ => $response{headers}{$_} ) for keys( ( $response{headers} // {} )->%* );
	return $c->render( data => $response{body}, status => $response{code} ) if exists $response{body};
	return $c->render( json => $response{json}, status => $response{code} ) if exists $response{json};
	$c->rendered( $response{code} );
	} );

my $ua = Mojo::UserAgent->new;
$ua->server->app( $app );

my %rate_limit = (
	method      => 'GET',
	path        => '/rate_limit',
	parameters  => [],
	success     => [ 200, 304 ],
	pages       => false,
	list_key    => undef,
	media_types => [ 'application/json' ],
	returns     => 'Ghojo::Type::RateLimit',
	scopes      => [],
	);

my %repo = ( %rate_limit, path => '/repos/{owner}/{repo}' );

sub engine ( %args ) {
	$class->new( api_version => '2026-03-10', ua => $ua, base_url => $ua->server->nb_url, %args );
	}

sub error_of ( $result ) { $result->errors->first }

=item * sanity

The module loads and has its methods.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	can_ok( $class, qw(new request request_p) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * success

A 200 with a rate-limit overview comes back as a success holding a
L<Ghojo::Type::RateLimit>, and the request has the version, media type,
user agent, and token headers.

=cut

subtest 'success' => sub {
	%response = ( code => 200, json => \%overview );

	my $result = engine( token => 'abc123' )->request( \%rate_limit );
	ok( $result->is_success, 'is a success' );

	my $rate_limit = $result->objects->first;
	isa_ok( $rate_limit, 'Ghojo::Type::RateLimit' );
	is( $rate_limit->resources->{core}->remaining, 4999, 'core remaining' );

	is( $request->url->path, '/rate_limit', 'path' );
	is( $request->method, 'GET', 'method' );
	is( $request->headers->header( 'X-GitHub-Api-Version' ), '2026-03-10', 'version header' );
	is( $request->headers->header( 'Accept' ), 'application/vnd.github+json', 'Accept header' );
	is( $request->headers->header( 'User-Agent' ), 'Ghojo', 'User-Agent header' );
	is( $request->headers->header( 'Authorization' ), 'Bearer abc123', 'Authorization header' );
	};

=item * no token

Without a token, the request has no C<Authorization> header.

=cut

subtest 'no token' => sub {
	%response = ( code => 200, json => \%overview );

	ok( engine()->request( \%rate_limit )->is_success, 'is a success' );
	ok( ! defined $request->headers->header( 'Authorization' ), 'no Authorization header' );
	};

=item * promise

C<request_p> returns a promise that resolves to the result.

=cut

subtest 'promise' => sub {
	%response = ( code => 200, json => \%overview );

	my $promise = engine()->request_p( \%rate_limit );
	isa_ok( $promise, 'Mojo::Promise' );

	my $result;
	$promise->then( sub ( $r ) { $result = $r } )->wait;
	ok( $result->is_success, 'resolves to a success' );
	};

=item * not modified

A 304 is a success with no objects.

=cut

subtest 'not modified' => sub {
	%response = ( code => 304 );

	my $result = engine()->request( \%rate_limit );
	ok( $result->is_success, 'is a success' );
	ok( ! $result->has_objects, 'has no objects' );
	};

=item * no body

For an endpoint that answers with no body, a 204 is a success with no
objects. A 200 with a body is a mismatch.

=cut

subtest 'no body' => sub {
	my %follow = (
		%rate_limit,
		method      => 'PUT',
		path        => '/user/following/{username}',
		success     => [ 204, 304 ],
		media_types => [],
		returns     => undef,
		);

	%response = ( code => 204 );
	my $result = engine()->request( \%follow, username => 'octocat' );
	ok $result->is_success, 'is a success';
	ok ! $result->has_objects, 'has no objects';
	is $request->method, 'PUT', 'method';
	is $request->url->path->to_string, '/user/following/octocat', 'path';

	%response = ( code => 200, body => 'surprise' );
	my $error = error_of( engine()->request( { %follow, success => [ 200, 204 ] }, username => 'octocat' ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'a body';
	is $error->expected, 'no body', 'expected no body';
	is $error->got, 'surprise', 'got the body';
	};

=item * yes or no

For an endpoint that answers yes or no, a 204 is a success holding
true, and a 404 is a success holding false.

=cut

subtest 'yes or no' => sub {
	my %check = (
		%rate_limit,
		path        => '/user/following/{username}',
		success     => [ 204, 304, 404 ],
		media_types => [],
		returns     => 'boolean',
		);

	%response = ( code => 204 );
	my $result = engine()->request( \%check, username => 'octocat' );
	ok $result->is_success, '204 is a success';
	is_deeply [ $result->objects->each ], [ true ], '204 holds true';

	%response = ( code => 404, json => { message => 'Not Found' } );
	$result = engine()->request( \%check, username => 'octocat' );
	ok $result->is_success, '404 is a success';
	is_deeply [ $result->objects->each ], [ false ], '404 holds false';
	};

=item * map

For an endpoint whose C<map> is true, the success holds one of the
endpoint's type for each name in the response, sorted by name, made
from C<key> and C<value>. An empty object is a success with no
objects. A pair that isn't the type is a mismatch.

=cut

subtest 'map' => sub {
	my %emojis = (
		%rate_limit,
		path    => '/emojis',
		map     => true,
		returns => 'Ghojo::Type::Emoji',
		);

	my %json = (
		smile => 'https://github.githubassets.com/images/icons/emoji/unicode/1f604.png?v8',
		'+1'  => 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8',
		);

	%response = ( code => 200, json => \%json );
	my $result = engine()->request( \%emojis );
	ok $result->is_success, 'is a success';
	is $result->objects->size, 2, 'one object for each name';
	isa_ok $result->objects->first, 'Ghojo::Type::Emoji';
	is_deeply [ $result->objects->map( 'key' )->each ], [ qw(+1 smile) ], 'keys, sorted';
	is $result->objects->first->value, 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8', 'value';

	%response = ( code => 200, json => {} );
	$result = engine()->request( \%emojis );
	ok $result->is_success, 'empty object is a success';
	ok ! $result->has_objects, 'empty object has no objects';

	no warnings qw(redefine);
	local *Ghojo::Type::Emoji::_validate = sub ( $self ) { false };
	%response = ( code => 200, json => \%json );
	my $error = error_of( engine()->request( \%emojis ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'not the type';
	is $error->expected, 'Ghojo::Type::Emoji', 'expected the type';
	is_deeply $error->got,
		{ key => '+1', value => 'https://github.githubassets.com/images/icons/emoji/unicode/1f44d.png?v8' },
		'got the pair';
	};

=item * list

When the response is a JSON array, the success holds one of the
endpoint's type for each element, in order, and has no extras. An empty
array is a success with no objects. An element that isn't a JSON object,
such as a plain string, is a mismatch, and so is one that isn't the
type.

=cut

subtest 'list' => sub {
	my %second = (
		resources => {
			core   => { limit => 5000, used => 2,  remaining => 4998, reset => 1691591363 },
			search => { limit => 30,   used => 12, remaining => 18,   reset => 1691591091 },
			},
		);

	%response = ( code => 200, json => [ \%overview, \%second ] );
	my $result = engine()->request( \%rate_limit );
	ok $result->is_success, 'is a success';
	is $result->objects->size, 2, 'one object for each element';
	isa_ok $result->objects->first, 'Ghojo::Type::RateLimit';
	is_deeply [ $result->objects->map( sub { $_->resources->{core}->remaining } )->each ], [ 4999, 4998 ], 'in order';
	is_deeply $result->extras, {}, 'no extras';

	%response = ( code => 200, json => [] );
	$result = engine()->request( \%rate_limit );
	ok $result->is_success, 'empty array is a success';
	ok ! $result->has_objects, 'empty array has no objects';

	%response = ( code => 200, json => [ 'MIT', 'GPL' ] );
	my $error = error_of( engine()->request( \%rate_limit ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'array of strings';
	is $error->expected, 'a JSON object', 'expected a JSON object';
	is $error->got, 'MIT', 'got the first element';

	no warnings qw(redefine);
	local *Ghojo::Type::RateLimit::_validate = sub ( $self ) { false };
	%response = ( code => 200, json => [ \%overview ] );
	$error = error_of( engine()->request( \%rate_limit ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'element not the type';
	is $error->expected, 'Ghojo::Type::RateLimit', 'expected the type';
	};

=item * list key

For an endpoint with a C<list_key>, the success holds one of the
endpoint's type for each element of the array under that key, and its
C<extras> has the response's other fields. An empty array is a success
with no objects that still has its extras. A response without an array
under the key is a mismatch.

=cut

subtest 'list key' => sub {
	my %search = ( %rate_limit, path => '/search/things', list_key => 'items' );

	%response = ( code => 200, json => { total_count => 40, incomplete_results => false, items => [ \%overview, \%overview ] } );
	my $result = engine()->request( \%search );
	ok $result->is_success, 'is a success';
	is $result->objects->size, 2, 'one object for each item';
	isa_ok $result->objects->first, 'Ghojo::Type::RateLimit';
	is_deeply [ sort keys $result->extras->%* ], [ qw(incomplete_results total_count) ], 'extras has the other fields';
	is $result->extras->{total_count}, 40, 'total_count';
	ok ! $result->extras->{incomplete_results}, 'incomplete_results';

	%response = ( code => 200, json => { total_count => 0, incomplete_results => false, items => [] } );
	$result = engine()->request( \%search );
	ok $result->is_success, 'no items is a success';
	ok ! $result->has_objects, 'no items has no objects';
	is $result->extras->{total_count}, 0, 'no items still has total_count';

	foreach my $json ( [ \%overview ], { total_count => 1 }, { items => \%overview } ) {
		%response = ( code => 200, json => $json );
		my $error = error_of( engine()->request( \%search ) );
		isa_ok $error, 'Ghojo::Error::Mismatch', 'no array under the key';
		is $error->expected, 'a JSON object with an array in <items>', 'expected the wrapper';
		}

	%response = ( code => 200, json => { total_count => 1, items => [ 'MIT' ] } );
	my $error = error_of( engine()->request( \%search ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'item not an object';
	is $error->got, 'MIT', 'got the item';
	};

=item * body

The engine sends body values as a JSON object, with Perl's C<true> as a
JSON boolean. A missing required body value is a validation failure,
and nothing is sent. An endpoint without body parameters sends no body.

=cut

subtest 'body' => sub {
	my %create = (
		%rate_limit,
		method     => 'POST',
		path       => '/user/issue-types',
		parameters => [
			{ name => 'name',        in => 'body', type => 'string',  required => true },
			{ name => 'is_enabled',  in => 'body', type => 'boolean', required => true },
			{ name => 'description', in => 'body', type => 'string',  required => false },
			],
		);

	%response = ( code => 200, json => \%overview );
	engine()->request( \%create, name => 'Bug', is_enabled => true );
	is $request->method, 'POST', 'method';
	is $request->headers->content_type, 'application/json', 'Content-Type header';
	is_deeply $request->json, { name => 'Bug', is_enabled => Mojo::JSON::true }, 'body';
	is $request->body, '{"is_enabled":true,"name":"Bug"}', 'true is a JSON boolean';

	undef $request;
	my $result = engine()->request( \%create, is_enabled => false );
	ok $result->is_failure, 'missing body value is a failure';
	is_deeply
		[ map { $_->message } $result->errors->each ],
		[ 'Missing body value <name>' ],
		'message names the missing value';
	ok ! defined $request, 'sends nothing';

	engine()->request( \%rate_limit );
	is $request->body, '', 'no body without body parameters';
	};

=item * path values

The engine fills the path's placeholders from the arguments and escapes
them. A missing value or an unknown argument is a validation failure,
and nothing is sent.

=cut

subtest 'path values' => sub {
	%response = ( code => 200, json => \%overview );

	engine()->request( \%repo, owner => 'octo cat', repo => 'Hello-World' );
	is( $request->url->path->to_string, '/repos/octo%20cat/Hello-World', 'fills the path' );

	undef $request;
	my $result = engine()->request( \%repo, owner => 'octocat', extra => 1 );
	ok( $result->is_failure, 'is a failure' );
	is_deeply(
		[ map { ref } $result->errors->each ],
		[ ( 'Ghojo::Error::Validation' ) x 2 ],
		'two validation errors',
		);
	is_deeply(
		[ map { $_->message } $result->errors->each ],
		[ 'Missing path value <repo>', 'Unknown argument <extra>' ],
		'messages name the problems',
		);
	ok( ! defined $request, 'sends nothing' );
	};

=item * stub

A stub endpoint is a failure with L<Ghojo::Error::NoMethod>, and
nothing is sent.

=cut

subtest 'stub' => sub {
	undef $request;
	my %stub = ( method => 'PUT', path => '/user/blocks/{username}', stub => true );

	my $result = engine()->request( \%stub, username => 'octocat' );
	ok( $result->is_failure, 'is a failure' );
	isa_ok( error_of( $result ), 'Ghojo::Error::NoMethod' );
	is( error_of( $result )->message, 'PUT /user/blocks/{username} is not implemented yet', 'message' );
	ok( ! defined $request, 'sends nothing' );
	};

=item * error statuses

Each error status becomes the right kind of error, with GitHub's
message and the status code.

=cut

subtest 'error statuses' => sub {
	my %cases = (
		401 => 'NeedsAuth',
		404 => 'NotFound',
		418 => 'Unclassified',
		422 => 'Validation',
		500 => 'ServerError',
		503 => 'ServerError',
		);

	foreach my $code ( sort keys %cases ) {
		%response = ( code => $code, json => { message => "Message $code" } );

		my $result = engine()->request( \%rate_limit );
		ok( $result->is_failure, "$code is a failure" );

		my $error = error_of( $result );
		isa_ok( $error, "Ghojo::Error::$cases{$code}", $code );
		is( $error->code, $code, "$code code" );
		is( $error->message, "Message $code", "$code message" );
		}

	%response = ( code => 404, body => 'not json' );
	is( error_of( engine()->request( \%rate_limit ) )->message, 'Not Found', 'HTTP message without a JSON one' );
	};

=item * rate limited

A 403 or 429 with no requests remaining is a rate-limit error that says
when to try again, from C<X-RateLimit-Reset> or C<Retry-After>.

=cut

subtest 'rate limited' => sub {
	foreach my $code ( 403, 429 ) {
		%response = (
			code    => $code,
			json    => { message => 'API rate limit exceeded' },
			headers => { 'X-RateLimit-Remaining' => 0, 'X-RateLimit-Reset' => 1691591363 },
			);

		my $error = error_of( engine()->request( \%rate_limit ) );
		isa_ok( $error, 'Ghojo::Error::RateLimited', "$code with no remaining" );
		is( $error->next_allowed, 1691591363, "$code next_allowed is the reset" );
		}

	%response = (
		code    => 429,
		json    => { message => 'You have exceeded a secondary rate limit' },
		headers => { 'Retry-After' => 60 },
		);

	my $before = time;
	my $error  = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::RateLimited', 'with Retry-After' );
	ok( $error->next_allowed >= $before + 60 && $error->next_allowed <= time + 60, 'next_allowed is after Retry-After' );
	};

=item * missing scope

Any other 403 is a missing-scope error with the scopes GitHub says the
request needs and the token has.

=cut

subtest 'missing scope' => sub {
	%response = (
		code    => 403,
		json    => { message => 'Resource not accessible' },
		headers => { 'X-Accepted-OAuth-Scopes' => 'repo, read:org', 'X-OAuth-Scopes' => 'gist' },
		);

	my $error = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::MissingScope' );
	is_deeply( $error->needed, [ 'repo', 'read:org' ], 'needed' );
	is_deeply( $error->has, [ 'gist' ], 'has' );

	%response = ( code => 403, json => { message => 'Forbidden' } );
	$error = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::MissingScope', 'without scope headers' );
	is_deeply( $error->needed, [], 'needed is empty' );
	is_deeply( $error->has, [], 'has is empty' );
	};

=item * mismatch

An unexpected success status, a body that isn't a JSON object or
array, an array element that isn't a JSON object, or an object that
isn't the endpoint's type is a mismatch. A success for a single object
has no extras.

=cut

subtest 'mismatch' => sub {
	%response = ( code => 201, json => \%overview );
	my $error = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::Mismatch', 'unexpected status' );
	is_deeply( $error->expected, [ 200, 304 ], 'expected statuses' );
	is( $error->got, 201, 'got status' );

	%response = ( code => 200, json => [ 1, 2, 3 ] );
	$error = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::Mismatch', 'JSON array of numbers' );
	is( $error->expected, 'a JSON object', 'expected a JSON object' );
	is( $error->got, 1, 'got the first element' );

	%response = ( code => 200, body => 'not json' );
	$error = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::Mismatch', 'not JSON' );
	is( $error->expected, 'a JSON object or array', 'expected a JSON object or array' );
	is( $error->got, 'not json', 'got the body' );

	%response = ( code => 200, json => \%overview );
	is_deeply( engine()->request( \%rate_limit )->extras, {}, 'single object has no extras' );

	no warnings qw(redefine);
	local *Ghojo::Type::RateLimit::_validate = sub ( $self ) { false };
	%response = ( code => 200, json => \%overview );
	$error = error_of( engine()->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::Mismatch', 'not the type' );
	is( $error->expected, 'Ghojo::Type::RateLimit', 'expected the type' );
	};

=item * unreachable

If GitHub can't be reached, the result is a server error.

=cut

subtest 'unreachable' => sub {
	my $engine = $class->new( api_version => '2026-03-10', base_url => 'http://127.0.0.1:1' );
	my $error  = error_of( $engine->request( \%rate_limit ) );
	isa_ok( $error, 'Ghojo::Error::ServerError' );
	like( $error->message, qr/\ACould not reach GitHub: /, 'message' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Engine>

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
