#!perl

=encoding utf8

=head1 NAME

gitignore.t - test Ghojo::Plumbing::Gitignore

=head1 DESCRIPTION

These tests check the endpoint table in
L<Ghojo::Plumbing::Gitignore>, then fetch a gitignore template from
GitHub.

The test that fetches contacts GitHub without a token. It gets the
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
	'gitignore/get-template' => 'GET /gitignore/templates/{name}',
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
C<gitignore/>.

=cut

subtest 'operations' => sub {
	my @operations = keys $class->endpoints->%*;
	is scalar @operations, 2, 'has 2 operations';
	is scalar( grep { ! m{\Agitignore/} } @operations ), 0, 'every one is a gitignore operation';
	};

=item * implemented

Each implemented operation has its method and path, every key of a
full entry, and a C<gitignore> doc link pinned to the API version. It
returns a L<Ghojo::Type::GitignoreTemplate>, succeeds with a 200, needs
no scopes, has no pages, and lists each placeholder in its path as a
required path parameter.

=cut

subtest 'implemented' => sub {
	foreach my $id ( sort keys %implemented ) {
		my $endpoint = $class->endpoints->{$id};

		is "$endpoint->{method} $endpoint->{path}", $implemented{$id}, "$id method and path";
		is_deeply [ sort keys $endpoint->%* ], \@entry_keys, "$id has every key";
		is $endpoint->{returns}, 'Ghojo::Type::GitignoreTemplate', "$id returns a gitignore template";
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

=item * stubs

Every other operation is a stub. It has every key of a full entry and
C<stub>, a C<gitignore> doc link pinned to the API version, and it
lists each placeholder in its path as a required path parameter.

=cut

subtest 'stubs' => sub {
	my @stubs = grep { ! exists $implemented{$_} } sort keys $class->endpoints->%*;
	is scalar @stubs, 1, 'has 1 stub';

	foreach my $id ( @stubs ) {
		my $endpoint = $class->endpoints->{$id};
		is_deeply [ sort keys $endpoint->%* ], [ sort @entry_keys, 'stub' ], "$id has every key and stub";
		ok $endpoint->{stub}, "$id is a stub";
		like $endpoint->{docs}, qr{\Ahttps://docs\.github\.com/rest/gitignore/gitignore\?apiVersion=2026-03-10#}, "$id docs";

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
	require_ok 'Ghojo::Porcelain::Gitignore';

	foreach my $id ( sort keys $class->endpoints->%* ) {
		my $name = $id =~ tr{/-}{__}r;
		can_ok 'Ghojo', $name, "${name}_p";
		}

	Local::Test::Ghojo->new
		->ghojo_ok
		->call_ok( 'gitignore_get_all_templates' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' );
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
