package Ghojo::Type::Gist;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Gist::Commit;
use Ghojo::Type::User;

=encoding utf8

=head1 NAME

Ghojo::Type::Gist - a gist

=head1 SYNOPSIS

	use Ghojo::Type::Gist;

	my $gist = Ghojo::Type::Gist->new( {
		id          => 'aa5a315d61ae9438b18d',
		description => 'Hello World Examples',
		public      => true,
		files       => {
			'hello_world.rb' => { filename => 'hello_world.rb', language => 'Ruby', size => 167 },
			},
		} );

	say $gist->id;                                  # aa5a315d61ae9438b18d
	say $gist->files->{'hello_world.rb'}{language};  # Ruby

=head1 DESCRIPTION

This represents a gist, a small git repository of one or more files
that GitHub hosts at C<gist.github.com>. A gist is public or secret.
Anyone can see a public gist, and anyone with its URL can see a secret
one. Each change to a gist's files is a new revision in its history.

GitHub sends a gist in two shapes, and this type holds either one:

=over 4

=item * The short gist

The endpoints that list gists (C</gists>, C</gists/public>,
C</gists/starred>, and C</users/{username}/gists>) and the one that
forks a gist (C</gists/{gist_id}/forks>) send the short gist. Its
C<files> don't have their C<content>, and it has no C<forks>,
C<history>, or C<fork_of>.

=item * The full gist

The endpoints that get, create, or update one gist
(C</gists/{gist_id}>, C</gists/{gist_id}/{sha}>, and C</gists>), and
the one that lists a gist's forks, send the full gist. Its C<files>
can have their C<content>, and it can have its C<forks>, its
C<history>, and, if it is a fork, the gist it was forked from in
C<fork_of>.

=back

It comes from these API schemas:

=over 4

=item * C<base-gist>

=item * C<gist-simple>

=back

=over 4

=item * new( HASH_REF )

Create a new gist from HASH_REF, a gist in either shape GitHub sends.
It warns about each key that is not a gist field and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{fork_of} = $class->new( $data{fork_of} ) if defined $data{fork_of};
	$data{history} = [ map { Ghojo::Type::Gist::Commit->new( $_ ) } $data{history}->@* ] if defined $data{history};
	$data{user}    = Ghojo::Type::User->new( $data{user} ) if ref $data{user} eq ref {};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		comments
		comments_enabled
		comments_url
		commits_url
		created_at
		description
		files
		fork_of
		forks
		forks_url
		git_pull_url
		git_push_url
		history
		html_url
		id
		node_id
		owner
		public
		truncated
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(owner) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * comments

An integer. The number of comments on the gist.

=item * comments_enabled

A boolean. Whether people can comment on the gist.

=item * comments_url

A URL. The API URL for the gist's comments.

=item * commits_url

A URL. The API URL for the gist's revisions.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the gist was created.

=item * description

A string. The gist's description, or C<undef> if it has none.

=item * files

A hash of the gist's files, keyed by file name, or C<undef> if a change
left the gist with no files. Each file is a hash with its C<filename>,
its media C<type>, its C<language>, its C<raw_url>, and its C<size> in
bytes. In the full gist, each file also has its C<content>, the
C<encoding> of that content (C<utf-8> or C<base64>), and C<truncated>,
which is true if the content is cut short; get the whole file from its
C<raw_url>.

=item * fork_of

A L<Ghojo::Type::Gist>. The gist this one was forked from, or C<undef>
if it is not a fork. Only in the full gist.

=item * forks

A list of the gist's forks. Each is a hash with the fork's C<id>,
C<url>, C<user>, C<created_at>, and C<updated_at>. Only in the full
gist.

=item * forks_url

A URL. The API URL for the gist's forks.

=item * git_pull_url

A URL. The URL to clone the gist's repository from.

=item * git_push_url

A URL. The URL to push changes to the gist's repository.

=item * history

A list of L<Ghojo::Type::Gist::Commit>, the gist's revisions, newest
first. Only in the full gist.

=item * html_url

A URL. The web page for the gist.

=item * id

A string. GitHub's unique identifier for the gist, the hex string in
its URLs.

=item * node_id

A string. GitHub's GraphQL identifier for the gist.

=item * owner

A L<Ghojo::Type::User>. The account that owns the gist, or C<undef>
for an anonymous gist.

=item * public

A boolean. True if the gist is public, false if it is secret.

=item * truncated

A boolean. True if the gist has too many files for GitHub to send them
all.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the gist last changed.

=item * url

A URL. The API URL for the gist.

=item * user

Usually C<undef>. In the gist that C<fork_of> holds, a
L<Ghojo::Type::User>, the account that owns that gist. GitHub's schema
says the full gist's own C<user> is a string, and a string stays a
string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Gist>

=item * L<Ghojo::Type::Gist::Commit>

=item * L<Ghojo::Type::User>

=back

=head1 SEE ALSO

=over 4

=item * Creating gists

L<https://docs.github.com/en/get-started/writing-on-github/editing-and-sharing-content-with-gists/creating-gists>

=item * The REST endpoints for gists

L<https://docs.github.com/en/rest/gists/gists?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<base-gist> and C<gist-simple> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

=back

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

__PACKAGE__
