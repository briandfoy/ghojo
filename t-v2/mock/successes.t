#!perl

=encoding utf8

=head1 NAME

successes.t - test how the engine handles each response shape, with the mock

=head1 DESCRIPTION

These tests send the mock GitHub app's success scenarios, and the
surprises that look like successes, through the test-only Shapes
methods, and check what the engine makes of each. They check what the
engine does today, including the cases the to-do list leaves open; a
comment names the to-do item for each of those.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

my $class = 'Local::Mock::GitHub';

my @methods = qw(
	shapes_object
	shapes_list_key
	shapes_strings
	shapes_map
	shapes_raw
	shapes_empty_object
	shapes_no_content
	shapes_not_modified
	shapes_boolean
	shapes_download
	shapes_redirect
	);

sub message_is ( $message ) {
	return "message is $message" => sub ( $ghojo, $result ) {
		is $result->errors->first->message, $message, 'message';
		};
	}

sub logins_are ( @logins ) {
	return "logins are @logins" => sub ( $ghojo, $result ) {
		is_deeply [ map { $_->login } $result->objects->@* ], \@logins, 'logins';
		};
	}

=item * sanity

The helper and the Shapes modules load.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	use_ok 'Local::Mock::Plumbing::Shapes';
	use_ok 'Local::Mock::Porcelain::Shapes';
	can_ok $class, qw(app ua tester);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

my $tester = $class->tester;

=item * starts

The tester has a Ghojo object with every Shapes method.

=cut

subtest 'starts' => sub {
	$tester->ghojo_ok;
	$tester->can_call_ok( $_ ) foreach @methods;
	};

=item * real entry

A real Plumbing entry works with the mock too.

=cut

subtest 'real entry' => sub {
	$tester->call_ok( users_get_by_username => username => 'mock-user' )
		->user_is( 'mock-user' );
	};

=item * object

An entry that returns one type takes an object or a list of them, and
nothing else.

=cut

subtest 'object' => sub {
	$tester->call_ok( shapes_object => scenario => 'mock-user' )
		->success_isa_ok( 'Ghojo::Type::User' )
		->subtest( logins_are( 'mock-user' ) );

	$tester->call_ok( shapes_object => scenario => 'mock-users' )
		->success_isa_ok( 'Ghojo::Type::User' )
		->subtest( logins_are( 'mock-user', 'mock-user-2' ) );

	foreach my $scenario ( qw(mock-201 mock-202) ) {
		$tester->call_ok( shapes_object => scenario => $scenario )
			->success_isa_ok( 'Ghojo::Type::User' )
			->subtest( logins_are( 'mock-user' ) );
		}

	# items 14 and 15: the Link header isn't followed
	$tester->call_ok( shapes_object => scenario => 'mock-paged' )
		->success_isa_ok( 'Ghojo::Type::User' )
		->subtest( logins_are( 'mock-user', 'mock-user-2' ) );

	$tester->call_ok( shapes_object => scenario => 'mock-strings' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->subtest( message_is( 'An element of the response is not a JSON object' ) );

	foreach my $scenario ( qw(mock-null mock-not-json) ) {
		$tester->call_ok( shapes_object => scenario => $scenario )
			->error_isa_ok( 'Ghojo::Error::Mismatch' )
			->subtest( message_is( 'The response is not a JSON object or array' ) );
		}

	$tester->call_ok( shapes_object => scenario => 'mock-204' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->http_status_is( 204 );

	# item 108: a 301 the entry doesn't list
	$tester->call_ok( shapes_object => scenario => 'mock-301' )
		->error_isa_ok( 'Ghojo::Error::Unclassified' )
		->http_status_is( 301 );
	};

=item * list key

An entry with a C<list_key> takes the list under that key, and keeps
the wrapper's other fields as extras.

=cut

subtest 'list key' => sub {
	$tester->call_ok( shapes_list_key => scenario => 'mock-wrapped-users' )
		->success_isa_ok( 'Ghojo::Type::User' )
		->subtest( logins_are( 'mock-user', 'mock-user-2' ) )
		->subtest( 'extras' => sub ( $ghojo, $result ) {
			is_deeply [ sort keys $result->extras->%* ], [ qw(incomplete_results total_count) ], 'keys';
			is $result->extras->{total_count}, 2, 'total_count';
			ok ! $result->extras->{incomplete_results}, 'incomplete_results';
			} );

	$tester->call_ok( shapes_list_key => scenario => 'mock-users' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->subtest( message_is( 'The response is not a JSON object with an array in <items>' ) );
	};

=item * strings

An entry with C<list> takes a list of plain values and nothing else.

=cut

subtest 'strings' => sub {
	$tester->call_ok( shapes_strings => scenario => 'mock-strings' )
		->success_isa_ok( 'Ghojo::Type::Value::String' )
		->subtest( 'values' => sub ( $ghojo, $result ) {
			is_deeply [ map { $_->string } $result->objects->@* ], [ qw(alpha beta) ], 'strings';
			} );

	$tester->call_ok( shapes_strings => scenario => 'mock-mixed-list' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->subtest( message_is( 'An element of the response is not a plain value' ) );

	$tester->call_ok( shapes_strings => scenario => 'mock-user' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->subtest( message_is( 'The response is not a JSON array' ) );
	};

=item * map

An entry with C<map> makes one object for each name, in name order.

=cut

subtest 'map' => sub {
	$tester->call_ok( shapes_map => scenario => 'mock-emojis' )
		->success_isa_ok( 'Ghojo::Type::Emoji' )
		->subtest( 'keys' => sub ( $ghojo, $result ) {
			is_deeply [ map { $_->key } $result->objects->@* ], [ '+1', '-1' ], 'keys';
			} );
	};

=item * raw

An entry whose media type isn't JSON takes the body as it is.

=cut

subtest 'raw' => sub {
	$tester->call_ok( shapes_raw => scenario => 'mock-text' )
		->success_isa_ok( 'Ghojo::Type::Value::Raw' )
		->subtest( 'content' => sub ( $ghojo, $result ) {
			is $result->objects->first->content, 'mock text', 'content';
			} );
	};

=item * empty object

An C<empty_object> entry takes only C<{}>.

=cut

subtest 'empty object' => sub {
	$tester->call_ok( shapes_empty_object => scenario => 'mock-empty-object' )
		->success_ok
		->no_objects_ok;

	# items 91, 110, 118 and 136: GitHub may send null or no body
	foreach my $scenario ( qw(mock-object-with-fields mock-null mock-no-body) ) {
		$tester->call_ok( shapes_empty_object => scenario => $scenario )
			->error_isa_ok( 'Ghojo::Error::Mismatch' )
			->subtest( message_is( 'The response is not an empty JSON object' ) );
		}
	};

=item * no content

An entry with no C<returns> takes no body, and a 204 or 205 never has
one.

=cut

subtest 'no content' => sub {
	foreach my $scenario ( qw(mock-204 mock-205 mock-no-body) ) {
		$tester->call_ok( shapes_no_content => scenario => $scenario )
			->success_ok
			->no_objects_ok;
		}

	$tester->call_ok( shapes_no_content => scenario => 'mock-user' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->subtest( message_is( 'The response has a body, but should not' ) );
	};

=item * not modified

A 304 is a success with no objects.

=cut

subtest 'not modified' => sub {
	$tester->call_ok( shapes_not_modified => scenario => 'mock-304' )
		->success_ok
		->no_objects_ok;
	};

=item * boolean

A C<boolean> entry answers true for its success and false for a 404.

=cut

subtest 'boolean' => sub {
	$tester->call_ok( shapes_boolean => scenario => 'mock-204' )
		->success_ok
		->subtest( 'true' => sub ( $ghojo, $result ) {
			is $result->objects->size, 1, 'one answer';
			ok $result->objects->first, 'true';
			} );

	$tester->call_ok( shapes_boolean => scenario => '404' )
		->success_ok
		->subtest( 'false' => sub ( $ghojo, $result ) {
			is $result->objects->size, 1, 'one answer';
			ok ! $result->objects->first, 'false';
			} );
	};

=item * download

A 302 download fetches its C<Location>, and the fetch's errors are the
result's.

=cut

subtest 'download' => sub {
	$tester->call_ok( shapes_download => scenario => 'mock-302' )
		->success_isa_ok( 'Ghojo::Type::Download' )
		->subtest( 'file' => sub ( $ghojo, $result ) {
			my $download = $result->objects->first;
			is   $download->content,      "mock file contents\n",     'content';
			is   $download->content_type, 'application/octet-stream', 'content type';
			like $download->url,          qr{/downloads/mock-file\z},      'url';
			} );

	$tester->call_ok( shapes_download => scenario => 'mock-302-no-location' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->http_status_is( 302 )
		->subtest( message_is( 'The redirect has no Location header' ) );

	$tester->call_ok( shapes_download => scenario => 'mock-302-to-404' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );

	$tester->call_ok( shapes_download => scenario => 'mock-302-to-500' )
		->error_isa_ok( 'Ghojo::Error::ServerError' )
		->http_status_is( 500 );
	};

=item * redirect

A 301 that the entry lists as a success has no JSON body.

=cut

subtest 'redirect' => sub {
	# item 108: what a 301 should give is undecided
	$tester->call_ok( shapes_redirect => scenario => 'mock-301' )
		->error_isa_ok( 'Ghojo::Error::Mismatch' )
		->subtest( message_is( 'The response is not a JSON object or array' ) );
	};

=item * membership redirect

The real membership check lists 302 as a success, and the engine
treats every 302 success as a download.

=cut

subtest 'membership redirect' => sub {
	# item 104: the 302 isn't a download; what this gives is undecided
	$tester->call_ok( orgs_check_membership_for_user => org => 'mock-302', username => 'octocat' )
		->failure_ok;
	};

=back

=cut

done_testing;
