#!perl

=encoding utf8

=head1 NAME

gitignore.t - test Ghojo::Plumbing::Gitignore

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Gitignore>, then fetch the names of the gitignore
templates and a gitignore template from GitHub.

The tests that fetch contact GitHub without a token. They look for the
C<Perl> template.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2 t-v2/lib);

use Local::Test::Ghojo;

my $class = 'Ghojo::Plumbing::Gitignore';

my %implemented = (
	'gitignore/get-all-templates' => [ 'GET /gitignore/templates',        'Ghojo::Type::Value::String' ],
	'gitignore/get-template'      => [ 'GET /gitignore/templates/{name}', 'Ghojo::Type::GitignoreTemplate' ],
	);

my @entry_keys = qw(docs list_key media_types method pages parameters path returns scopes success summary);

my %listed = map { $_ => 1 } qw(
	gitignore/get-all-templates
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

The table has both operations whose C<operationId> starts with
C<gitignore/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 2, 'has 2 operations';
	is scalar( grep { ! m{\Agitignore/} } @operations ), 0, 'every one is a gitignore operation';
	};

=item * implemented

Both operations are implemented. Each has its method and path, every
key of a full entry, its type, and a C<gitignore> doc link pinned to
the API version. It succeeds with a 200, needs no scopes, has no pages,
and lists each placeholder in its path as a required path parameter.
Only the list of template names is a C<list>, which adds that key to
the entry.

=cut

subtest 'implemented' => sub {
	is_deeply [ sort keys $class->endpoints->%* ], [ sort keys %implemented ], 'every operation is implemented';

	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};
		my( $method_path, $returns ) = $implemented{$id}->@*;

		is "$endpoint->{method} $endpoint->{path}", $method_path, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, ( $listed{$id} ? 'list' : () ) ], "$id has every key";
		is $endpoint->{returns}, $returns, "$id returns a $returns";
		is !! $endpoint->{list}, !! $listed{$id}, "$id list";
		ok scalar( grep { $_ == 200 } $endpoint->{success}->@* ), "$id succeeds with 200";
		is_deeply $endpoint->{scopes}, [], "$id needs no scopes";
		ok ! $endpoint->{pages}, "$id has no pages";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/gitignore/gitignore\?apiVersion=2026-03-10#}, "$id docs";

		my @placeholders = $endpoint->{path} =~ m/\{(\w+)\}/ag;
		is_deeply
			[ map { $_->{name} } grep { $_->{in} eq 'path' and $_->{required} } $endpoint->{parameters}->@* ],
			\@placeholders,
			"$id lists its path parameters";
		}
	};

=item * Ghojo methods

L<Ghojo> has a method and a C<_p> twin for every operation.

=cut

subtest 'Ghojo methods' => sub {
	require_ok 'Ghojo::Porcelain::Gitignore';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}
	};

=item * get all templates

Without a token, Ghojo gets the names of the gitignore templates, one
L<Ghojo::Type::Value::String> for each, and C<Perl> is one of them.

=cut

subtest 'get all templates' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'gitignore_get_all_templates' )
		->call_ok( 'gitignore_get_all_templates' )
		->success_isa_ok( 'Ghojo::Type::Value::String' )
		->interstitial( sub ( $ghojo, $result ) {
			$result->objects->first( sub { $_->string eq 'Perl' } );
			}, 'the list includes Perl' );
	};

=item * get a template

Without a token, Ghojo gets the C<Perl> template with its contents, and
can't find a template that doesn't exist.

=cut

subtest 'get a template' => sub {
	Local::Test::Ghojo->new
		->ghojo_ok

		->can_call_ok( 'gitignore_get_template' )
		->call_ok( gitignore_get_template => name => 'Perl' )
		->success_isa_ok( 'Ghojo::Type::GitignoreTemplate' )
		->interstitial( sub ( $ghojo, $result ) {
			my $template = $result->objects->first;
			$template->name eq 'Perl' and $template->source =~ m/\S/;
			}, 'got the Perl template' )

		->call_ok( gitignore_get_template => name => 'ghojo-no-such-template' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 );
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Plumbing::Gitignore>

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
