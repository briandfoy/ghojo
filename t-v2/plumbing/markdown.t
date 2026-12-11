#!perl

=encoding utf8

=head1 NAME

markdown.t - test Ghojo::Plumbing::Markdown

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Markdown>, then ask GitHub to render a short piece
of Markdown.

The tests that ask GitHub change nothing. The authenticated ones use
the token from L<Local::TestUtils/api_token>, and fail if there is no
token.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::TestUtils qw(api_token);
use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Markdown';

my $html = 'Ghojo::Type::Value::HTML';

my %implemented = (
	'markdown/render'     => [ 'POST /markdown',     $html ],
	'markdown/render-raw' => [ 'POST /markdown/raw', $html ],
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

The table has both operations whose C<operationId> starts with
C<markdown/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 2, 'has 2 operations';
	is scalar( grep { ! m{\Amarkdown/} } @operations ), 0, 'every one is a markdown operation';
	};

=item * implemented

Each operation has its method and path, every key of a full entry,
what it returns, and a C<markdown> doc link pinned to the API version.
None comes in pages, none has path parameters, and none is a stub.
Rendering in raw mode also has a C<content_type>.

=cut

subtest 'implemented' => sub {
	is_deeply [ sort keys %implemented ], [ sort keys $class->endpoints->%* ], 'every operation is implemented';

	foreach my $id ( sort keys %implemented ) {
		my( $route, $returns ) = $implemented{$id}->@*;
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $route, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, grep { exists $endpoint->{$_} } qw(content_type) ], "$id has every key";
		ok ! $endpoint->{stub}, "$id is not a stub";
		is $endpoint->{returns}, $returns, "$id returns";
		ok ! $endpoint->{pages}, "$id doesn't come in pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/markdown/markdown\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * success

Rendering Markdown, either way, succeeds with a 200 that holds
C<text/html>, or a 304 with no body.

=cut

subtest 'success' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply $endpoint->{success}, [ 200, 304 ], "$id success statuses";
		is_deeply $endpoint->{media_types}{200}, [ 'text/html' ], "$id 200 is text/html";
		is_deeply $endpoint->{media_types}{304}, [], "$id 304 has no media type";
		}
	};

=item * body parameters

Rendering Markdown sends C<text>, C<mode> and C<context> in the body,
and requires only C<text>. Rendering in raw mode sends the optional
C<text> as the whole body, as C<text/plain>.

=cut

subtest 'body parameters' => sub {
	my @body = grep { $_->{in} eq 'body' } $class->endpoints->{'markdown/render'}{parameters}->@*;
	is_deeply [ map { $_->{name} } @body ], [ qw(text mode context) ], 'markdown/render body parameters';
	is_deeply [ map { $_->{name} } grep { $_->{required} } @body ], [ qw(text) ], 'markdown/render required body parameters';

	my $raw = $class->endpoints->{'markdown/render-raw'};
	is_deeply $raw->{parameters}, [ { name => 'text', in => 'raw', type => 'string', required => false } ], 'markdown/render-raw parameters';
	is $raw->{content_type}, 'text/plain', 'markdown/render-raw content type';
	};

=item * scopes

GitHub names no scope for rendering Markdown.

=cut

subtest 'scopes' => sub {
	foreach my $id ( sort keys %implemented ) {
		is_deeply $class->endpoints->{$id}{scopes}, [], "$id scopes";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Markdown';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * missing values

Rendering Markdown without C<text> returns a
L<Ghojo::Error::Validation> and sends nothing.

=cut

subtest 'missing values' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( markdown_render => mode => 'gfm', context => 'briandfoy/ghojo' )
		->error_isa_ok( 'Ghojo::Error::Validation' );
	};

=item * authenticated

With the token, GitHub renders C<Hello **world**> as HTML that has
C<< <strong>world</strong> >>, both from JSON and in raw mode.

=cut

subtest 'authenticated' => sub {
	my $token = api_token;
	ok defined $token, 'has an API token' or return;

	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'markdown_render' )
		->call_ok( markdown_render => text => 'Hello **world**' )
		->success_isa_ok( $html )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->size == 1;
			}, 'the success holds one object' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->content =~ m{<strong>world</strong>};
			}, 'the HTML has <strong>world</strong>' )

		->can_call_ok( 'markdown_render_raw' )
		->call_ok( markdown_render_raw => text => 'Hello **world**' )
		->success_isa_ok( $html )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->size == 1;
			}, 'the raw success holds one object' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first->content =~ m{<strong>world</strong>};
			}, 'the raw HTML has <strong>world</strong>' );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Markdown>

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
