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
use Mojo::Message::Response;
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
	media_types => { 200 => [ 'application/json' ], 304 => [] },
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
		media_types => { 204 => [], 304 => [] },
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

=item * empty json

For an endpoint whose C<returns> is C<empty_object>, an empty JSON
object is a success with no objects, and anything else, including no
body, a C<null>, or an object with fields, is a mismatch. For an
endpoint without a type, an empty JSON object is a mismatch.

=cut

subtest 'empty json' => sub {
	my %approve = (
		%rate_limit,
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/actions/runs/{run_id}/approve',
		success     => [ 201, 202 ],
		media_types => { 201 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'empty_object',
		);
	my @args = ( owner => 'octocat', repo => 'Hello-World', run_id => 42 );

	%response = ( code => 201, body => '{}' );
	my $result = engine()->request( \%approve, @args );
	ok $result->is_success, '{} is a success';
	ok ! $result->has_objects, '{} has no objects';

	my %bodies = (
		'no body'       => '',
		'a null'        => 'null',
		'a full object' => '{"a":1}',
		);
	foreach my $label ( sort keys %bodies ) {
		%response = ( code => 201, body => $bodies{$label} );
		my $error = error_of( engine()->request( \%approve, @args ) );
		isa_ok $error, 'Ghojo::Error::Mismatch', $label;
		is $error->expected, 'an empty JSON object', "$label expected an empty JSON object";
		is $error->got, $bodies{$label}, "$label got the body";
		}

	%response = ( code => 201, body => '{}' );
	my $error = error_of( engine()->request( { %approve, returns => undef }, @args ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', '{} without a type';
	is $error->expected, 'no body', 'without a type expected no body';
	is $error->got, '{}', 'without a type got the body';
	};

my %merge = (
	%rate_limit,
	method      => 'POST',
	path        => '/repos/{owner}/{repo}/merges',
	success     => [ 201, 204 ],
	media_types => { 201 => [ 'application/json' ], 204 => [] },
	);

=item * no content alternative

For an endpoint with a type whose other success is a 204, a 204 with
no body is a success with no objects and no errors.

=cut

subtest 'no content alternative' => sub {
	%response = ( code => 204 );
	my $result = engine()->request( \%merge, owner => 'octocat', repo => 'Hello-World' );
	ok $result->is_success, 'is a success';
	ok ! $result->has_objects, 'has no objects';
	ok ! $result->has_errors, 'has no errors';

	%response = ( code => 201, json => \%overview );
	$result = engine()->request( \%merge, owner => 'octocat', repo => 'Hello-World' );
	ok $result->is_success, '201 is a success';
	isa_ok $result->objects->first, 'Ghojo::Type::RateLimit';
	};

=item * no content with a body

For the same endpoint, a 204 with a body is a mismatch. Mojolicious
drops the body of a 204 on the wire, so this test hands the engine the
response itself.

=cut

subtest 'no content with a body' => sub {
	my $res = Mojo::Message::Response->new;
	$res->code( 204 );
	$res->body( 'surprise' );

	my $error = error_of( engine()->_result( \%merge, $res ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'a body';
	is $error->expected, 'no body', 'expected no body';
	is $error->got, 'surprise', 'got the body';
	};

=item * reset content

For an endpoint with a type whose other success is a 205, a 205 with
no body is a success with no objects, and a 205 with a body is a
mismatch. This test hands the engine the response itself.

=cut

subtest 'reset content' => sub {
	my %reset = (
		%merge,
		method      => 'PUT',
		path        => '/notifications',
		success     => [ 202, 205 ],
		media_types => { 202 => [ 'application/json' ], 205 => [] },
		);

	my $res = Mojo::Message::Response->new;
	$res->code( 205 );
	my $result = engine()->_result( \%reset, $res );
	ok $result->is_success, 'is a success';
	ok ! $result->has_objects, 'has no objects';
	ok ! $result->has_errors, 'has no errors';

	$res = Mojo::Message::Response->new;
	$res->code( 205 );
	$res->body( 'surprise' );
	my $error = error_of( engine()->_result( \%reset, $res ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'a body';
	is $error->expected, 'no body', 'expected no body';
	};

=item * returns by status

For an endpoint whose C<returns> maps each status to its type, the
success holds the type for the status GitHub answered with. A status
the hash doesn't name has no body.

=cut

subtest 'returns by status' => sub {
	my %by_status = (
		%rate_limit,
		method      => 'POST',
		path        => '/repos/octocat/Hello-World/deployments',
		success     => [ 200, 201, 202 ],
		media_types => { 200 => [], 201 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => {
			201 => 'Ghojo::Type::RateLimit',
			202 => 'Ghojo::Type::User::Notification::MarkAsReadResult',
			},
		);

	%response = ( code => 201, json => \%overview );
	my $result = engine()->request( \%by_status );
	ok $result->is_success, '201 is a success';
	isa_ok $result->objects->first, 'Ghojo::Type::RateLimit', '201';

	%response = ( code => 202, json => { message => 'Auto-merged main into topic' } );
	$result = engine()->request( \%by_status );
	ok $result->is_success, '202 is a success';
	isa_ok $result->objects->first, 'Ghojo::Type::User::Notification::MarkAsReadResult', '202';
	is $result->objects->first->message, 'Auto-merged main into topic', '202 message';

	%response = ( code => 200 );
	$result = engine()->request( \%by_status );
	ok $result->is_success, 'a status with no type is a success';
	ok ! $result->has_objects, 'a status with no type has no objects';

	%response = ( code => 200, json => { message => 'surprise' } );
	my $error = error_of( engine()->request( \%by_status ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'a body for a status with no type';
	is $error->expected, 'no body', 'expected no body';
	};

=item * not json

For an endpoint whose media type isn't JSON, the success holds one of
the endpoint's type made from the whole response. A response that isn't
the type is a mismatch.

=cut

subtest 'not json' => sub {
	my %render = (
		%rate_limit,
		method      => 'POST',
		path        => '/markdown',
		media_types => { 200 => [ 'text/html' ], 304 => [] },
		returns     => 'Ghojo::Type::Value::HTML',
		);

	%response = ( code => 200, body => '<p>Hello</p>', headers => { 'Content-Type' => 'text/html' } );
	my $result = engine()->request( \%render );
	ok $result->is_success, 'is a success';
	is $result->objects->size, 1, 'one object';
	isa_ok $result->objects->first, 'Ghojo::Type::Value::HTML';
	is $result->objects->first->content, '<p>Hello</p>', 'content is the body';

	no warnings qw(redefine);
	local *Ghojo::Type::Value::HTML::_validate = sub ( $self ) { false };
	my $error = error_of( engine()->request( \%render ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'not the type';
	is $error->expected, 'Ghojo::Type::Value::HTML', 'expected the type';
	is $error->got, '<p>Hello</p>', 'got the body';
	};

=item * media types list

An endpoint whose C<media_types> is one list, not a hash by status,
uses that list for every status. With a JSON type, the success holds
the endpoint's type made from the JSON; with C<text/html>, it holds one
of the endpoint's type made from the whole response.

=cut

subtest 'media types list' => sub {
	my %json = ( %rate_limit, media_types => [ 'application/json' ] );
	%response = ( code => 200, json => \%overview );
	my $result = engine()->request( \%json );
	ok $result->is_success, 'JSON list is a success';
	isa_ok $result->objects->first, 'Ghojo::Type::RateLimit';
	is $result->objects->first->resources->{core}->remaining, 4999, 'core remaining';

	my %html = (
		%rate_limit,
		method      => 'POST',
		path        => '/markdown',
		media_types => [ 'text/html' ],
		returns     => 'Ghojo::Type::Value::HTML',
		);
	%response = ( code => 200, body => '<p>Hello</p>', headers => { 'Content-Type' => 'text/html' } );
	$result = engine()->request( \%html );
	ok $result->is_success, 'HTML list is a success';
	is $result->objects->size, 1, 'one object';
	isa_ok $result->objects->first, 'Ghojo::Type::Value::HTML';
	is $result->objects->first->content, '<p>Hello</p>', 'content is the body';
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
		media_types => { 204 => [], 304 => [], 404 => [] },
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

=item * list of values

For an endpoint whose C<list> is true, the success holds one of the
endpoint's type for each value in the JSON array, in order, made from
the value, and has no extras. With a C<list_key>, the values come from
the array under that key, and C<extras> has the other fields. An empty
array is a success with no objects. A body that isn't an array, an
element that isn't a plain value, such as an object, a null, or a
boolean, and a value that isn't the type are mismatches.

=cut

subtest 'list of values' => sub {
	my %templates = (
		%rate_limit,
		path    => '/gitignore/templates',
		list    => true,
		returns => 'Ghojo::Type::Value::String',
		);

	%response = ( code => 200, json => [ 'Perl', 'C++', 'Actionscript' ] );
	my $result = engine()->request( \%templates );
	ok $result->is_success, 'is a success';
	is $result->objects->size, 3, 'one object for each value';
	isa_ok $result->objects->first, 'Ghojo::Type::Value::String';
	is_deeply [ $result->objects->map( 'string' )->each ], [ 'Perl', 'C++', 'Actionscript' ], 'values, in order';
	is_deeply $result->extras, {}, 'no extras';

	%response = ( code => 200, json => [] );
	$result = engine()->request( \%templates );
	ok $result->is_success, 'empty array is a success';
	ok ! $result->has_objects, 'empty array has no objects';

	my %platforms = ( %templates, path => '/orgs/{org}/actions/hosted-runners/platforms', list_key => 'platforms' );
	%response = ( code => 200, json => { total_count => 2, platforms => [ 'linux-x64', 'win-x64' ] } );
	$result = engine()->request( \%platforms, org => 'github' );
	ok $result->is_success, 'list key is a success';
	is_deeply [ $result->objects->map( 'string' )->each ], [ 'linux-x64', 'win-x64' ], 'list key values, in order';
	is_deeply $result->extras, { total_count => 2 }, 'list key extras has the other fields';

	%response = ( code => 200, json => { name => 'Perl' } );
	my $error = error_of( engine()->request( \%templates ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'a JSON object';
	is $error->expected, 'a JSON array', 'expected a JSON array';

	my %elements = (
		'an object' => { name => 'Perl' },
		'an array'  => [ 'Perl' ],
		'a null'    => undef,
		'a boolean' => true,
		);

	foreach my $label ( sort keys %elements ) {
		%response = ( code => 200, json => [ 'Perl', $elements{$label} ] );
		$error = error_of( engine()->request( \%templates ) );
		isa_ok $error, 'Ghojo::Error::Mismatch', $label;
		is $error->expected, 'a plain value', "$label expected a plain value";
		}

	my %versions = ( %templates, path => '/versions', returns => 'Ghojo::Type::Value::Date' );
	%response = ( code => 200, json => [ '2022-11-28', '2026-03-10' ] );
	$result = engine()->request( \%versions );
	ok $result->is_success, 'dates are a success';
	isa_ok $result->objects->first, 'Ghojo::Type::Value::Date';
	is_deeply [ $result->objects->map( 'as_string' )->each ], [ '2022-11-28', '2026-03-10' ], 'dates, in order';

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	%response = ( code => 200, json => [ '2022-11-28', 'Perl' ] );
	$error = error_of( engine()->request( \%versions ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'value not the type';
	is $error->expected, 'Ghojo::Type::Value::Date', 'expected the type';
	is $error->got, 'Perl', 'got the value';
	is scalar @warnings, 1, 'the type warns once';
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

=item * raw body

A C<raw> value is the whole body: a C<string> goes as UTF-8 and a
C<binary> goes byte for byte, with the endpoint's C<content_type>. A
C<header> value replaces that header. Without the raw value there is
no body.

=cut

subtest 'raw body' => sub {
	my %render = (
		%rate_limit,
		method       => 'POST',
		path         => '/markdown/raw',
		content_type => 'text/plain',
		parameters   => [
			{ name => 'text', in => 'raw', type => 'string', required => false },
			],
		);

	%response = ( code => 200, json => \%overview );
	engine()->request( \%render, text => "caf\x{e9} **\x{263a}**" );
	is $request->method, 'POST', 'method';
	is $request->headers->content_type, 'text/plain', 'Content-Type is the endpoint content type';
	is $request->body, "caf\xc3\xa9 **\xe2\x98\xba**", 'string goes as UTF-8';

	engine()->request( \%render );
	is $request->body, '', 'no body without the raw value';
	isnt $request->headers->content_type, 'text/plain', 'no content type without the raw value';

	my %upload = (
		%rate_limit,
		method       => 'POST',
		path         => '/assets',
		content_type => 'application/octet-stream',
		parameters   => [
			{ name => 'content',      in => 'raw',    type => 'binary', required => false },
			{ name => 'content_type', in => 'header', type => 'string', required => false, field => 'Content-Type' },
			],
		);

	engine()->request( \%upload, content => "PK\x03\x04\xff\x00" );
	is $request->body, "PK\x03\x04\xff\x00", 'binary goes byte for byte';
	is $request->headers->content_type, 'application/octet-stream', 'default content type';

	engine()->request( \%upload, content => "PK\x03\x04", content_type => 'application/zip' );
	is $request->headers->content_type, 'application/zip', 'header value replaces the content type';
	ok ! defined $request->headers->header( 'content_type' ), 'not under the argument name';
	};

=item * boolean body

Perl's C<true> and C<false> go to GitHub as the JSON booleans C<true>
and C<false>, not as C<1> and C<0>.

=cut

subtest 'boolean body' => sub {
	my %update = (
		%repo,
		method     => 'PATCH',
		parameters => [
			{ name => 'private',  in => 'body', type => 'boolean', required => false },
			{ name => 'has_wiki', in => 'body', type => 'boolean', required => false },
			],
		);

	%response = ( code => 200, json => \%overview );
	engine()->request( \%update, owner => 'octocat', repo => 'Hello-World', private => builtin::true, has_wiki => builtin::false );
	is $request->body, '{"has_wiki":false,"private":true}', 'JSON booleans';
	};

=item * field

A query or body parameter with a C<field> goes to GitHub under that
name, and the argument keeps the parameter's own name.

=cut

subtest 'field' => sub {
	my %update = (
		%rate_limit,
		method     => 'PATCH',
		path       => '/orgs/{org}/actions/variables/{current_name}',
		parameters => [
			{ name => 'org',          in => 'path',  type => 'string', required => true  },
			{ name => 'current_name', in => 'path',  type => 'string', required => true  },
			{ name => 'new_name',     in => 'body',  type => 'string', required => false, field => 'name' },
			{ name => 'value',        in => 'body',  type => 'string', required => false },
			{ name => 'new_page',     in => 'query', type => 'string', required => false, field => 'page' },
			],
		);

	%response = ( code => 200, json => \%overview );
	engine()->request( \%update, org => 'octo-org', current_name => 'OLD', new_name => 'NEW', value => 'x', new_page => 2 );
	is $request->url->path->to_string, '/orgs/octo-org/actions/variables/OLD', 'path has the current name';
	is_deeply $request->json, { name => 'NEW', value => 'x' }, 'body has the new name as name';
	is $request->url->query->param( 'page' ), 2, 'query value goes under its field';
	ok ! defined $request->url->query->param( 'new_page' ), 'not under the argument name';

	undef $request;
	my $result = engine()->request( \%update, org => 'octo-org', current_name => 'OLD', name => 'NEW' );
	ok $result->is_failure, 'the field name is not an argument';
	is_deeply
		[ map { $_->message } $result->errors->each ],
		[ 'Unknown argument <name>' ],
		'message names the argument';
	ok ! defined $request, 'sends nothing';
	};

=item * alternatives

An endpoint with C<any_of> needs every value of at least one set, and
one with C<one_of> needs every value of exactly one set. Otherwise it is
a validation failure that names the sets, and nothing is sent.

=cut

subtest 'alternatives' => sub {
	my @parameters = map { { name => $_, in => 'body', type => 'string', required => false } } qw(state resolution assignee);
	my $sets       = [ [ 'state', 'resolution' ], [ 'assignee' ] ];
	my %any        = ( %rate_limit, method => 'PATCH', parameters => \@parameters, any_of => $sets );
	my %one        = ( %rate_limit, method => 'PATCH', parameters => \@parameters, one_of => $sets );
	%response = ( code => 200, json => \%overview );

	my $messages = sub ( $result ) { [ map { $_->message } $result->errors->each ] };

	foreach my $args ( [ assignee => 'octocat' ], [ state => 'resolved', resolution => 'wont_fix' ] ) {
		undef $request;
		engine()->request( \%any, $args->@* );
		ok defined $request, "any_of sends with <$args->[0]>";
		undef $request;
		engine()->request( \%one, $args->@* );
		ok defined $request, "one_of sends with <$args->[0]>";
		}

	undef $request;
	ok engine()->request( \%any, state => 'resolved', resolution => 'wont_fix', assignee => 'octocat' )->is_success,
		'any_of allows more than one set';

	undef $request;
	my $result = engine()->request( \%any, state => 'resolved' );
	ok $result->is_failure, 'any_of with no complete set is a failure';
	is_deeply $messages->( $result ),
		[ 'Needs at least one of: <state> and <resolution>; <assignee>' ],
		'any_of message names the sets';
	ok ! defined $request, 'any_of sends nothing';

	my %one_of_failures = (
		'no set'   => [],
		'two sets' => [ state => 'resolved', resolution => 'wont_fix', assignee => 'octocat' ],
		);
	foreach my $label ( sort keys %one_of_failures ) {
		undef $request;
		$result = engine()->request( \%one, $one_of_failures{$label}->@* );
		ok $result->is_failure, "one_of with $label is a failure";
		is_deeply $messages->( $result ),
			[ 'Needs exactly one of: <state> and <resolution>; <assignee>' ],
			'one_of message names the sets';
		ok ! defined $request, 'one_of sends nothing';
		}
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

=item * download

For an endpoint whose success is a 302, the engine fetches the file
from the C<Location> URL without the token, and the success holds one
download with the URL, the file and its media type. A 302 with no
C<Location> is a mismatch; a file host that doesn't send the file gives
the error for its status, and one that can't be reached gives a server
error.

=cut

subtest 'download' => sub {
	my @requests;
	my $files = Mojolicious->new;
	$files->log->level( 'fatal' );
	$files->routes->get( '/redirect/:to' => sub ( $c ) {
		push @requests, $c->req;
		my $to = $c->param( 'to' );
		$c->res->headers->location( $to eq 'unreachable' ? 'http://127.0.0.1:1/file' : "/files/$to" ) unless $to eq 'nowhere';
		$c->rendered( 302 );
		} );
	$files->routes->get( '/files/hello' => sub ( $c ) {
		push @requests, $c->req;
		$c->res->headers->content_type( 'application/x-gzip' );
		$c->render( data => "\x1f\x8b\x08\x00" );
		} );

	my $files_ua = Mojo::UserAgent->new;
	$files_ua->server->app( $files );
	my $engine = engine( token => 'not-a-real-token', ua => $files_ua, base_url => $files_ua->server->nb_url );

	my %download = (
		%rate_limit,
		path        => '/redirect/{to}',
		success     => [ 302 ],
		media_types => { 302 => [] },
		returns     => 'Ghojo::Type::Download',
		);

	my $result = $engine->request( \%download, to => 'hello' );
	ok $result->is_success, 'is a success';
	my $file = $result->objects->first;
	isa_ok $file, 'Ghojo::Type::Download';
	like $file->url, qr{/files/hello\z}, 'url is the Location';
	is $file->content, "\x1f\x8b\x08\x00", 'content is the file';
	is $file->content_type, 'application/x-gzip', 'content_type';

	is scalar @requests, 2, 'two requests';
	is $requests[0]->headers->authorization, 'Bearer not-a-real-token', 'GitHub gets the token';
	ok ! defined $requests[1]->headers->authorization, 'the file host does not';

	my $error = error_of( $engine->request( \%download, to => 'nowhere' ) );
	isa_ok $error, 'Ghojo::Error::Mismatch', 'no Location';
	is $error->expected, 'a Location header', 'expected a Location';

	$error = error_of( $engine->request( \%download, to => 'missing' ) );
	isa_ok $error, 'Ghojo::Error::NotFound', 'file host answers 404';

	$error = error_of( $engine->request( \%download, to => 'unreachable' ) );
	isa_ok $error, 'Ghojo::Error::ServerError', 'file host unreachable';
	like $error->message, qr{\ACould not fetch <http://127\.0\.0\.1:1/file>: }, 'message names the URL';
	};

=item * endpoint base url

An endpoint with its own C<base_url> goes to that origin, with the
token, and not to the engine's. The same endpoint without a
C<base_url> goes to the engine's.

=cut

subtest 'endpoint base url' => sub {
	my $uploaded;
	my $uploads = Mojolicious->new;
	$uploads->log->level( 'fatal' );
	$uploads->routes->any( '/*anything' => sub ( $c ) {
		$uploaded = $c->req;
		$c->render( json => \%overview );
		} );

	my $uploads_ua = Mojo::UserAgent->new;
	$uploads_ua->server->app( $uploads );

	my %asset = ( %repo, method => 'POST', base_url => $uploads_ua->server->nb_url->to_string );
	%response = ( code => 200, json => \%overview );

	undef $request;
	my $result = engine( token => 'abc123' )->request( \%asset, owner => 'octocat', repo => 'Hello-World' );
	ok $result->is_success, 'is a success';
	ok defined $uploaded, 'reaches the endpoint base url';
	ok ! defined $request, 'does not reach the engine base url';
	is $uploaded->url->path->to_string, '/repos/octocat/Hello-World', 'path';
	is $uploaded->headers->authorization, 'Bearer abc123', 'sends the token';

	undef $uploaded;
	delete $asset{base_url};
	$result = engine()->request( \%asset, owner => 'octocat', repo => 'Hello-World' );
	ok $result->is_success, 'without a base url is a success';
	ok defined $request, 'without a base url reaches the engine base url';
	ok ! defined $uploaded, 'without a base url does not reach the endpoint base url';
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
