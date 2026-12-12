package Ghojo::Type::Repository::Commit::Comment;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::ReactionRollup;

sub _accepts ( $class ) {
	qw(
		author_association
		body
		commit_id
		created_at
		html_url
		id
		line
		node_id
		path
		position
		reactions
		updated_at
		url
		user
		);
	}

sub _required ( $class ) {
	qw(
		author_association
		body
		commit_id
		created_at
		html_url
		id
		line
		node_id
		path
		position
		updated_at
		url
		user
		);
	}

sub _user_fields ( $class ) { qw(user) }

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{reactions} = Ghojo::Type::ReactionRollup->new( $data{reactions} )
		if defined $data{reactions};

	$class->SUPER::new( \%data );
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit::Comment - a comment on a commit

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Commit::Comment;

	my $comment = Ghojo::Type::Repository::Commit::Comment->new( $hash_from_json );

	say $comment->commit_id;    # 6dcb09b5b57875f334f61aebed695e2e4193db5e
	say $comment->body;         # Great stuff
	say $comment->user->login;  # octocat

=head1 DESCRIPTION

This represents a comment on a commit. A comment can be on the commit
as a whole, or on a line of the commit's diff, in which case it has a
C<path> and a C<position> or C<line>.

Commit comments come from the C</repos/{owner}/{repo}/comments>
endpoints, which list a repository's commit comments and get, update,
and delete one, and from
C</repos/{owner}/{repo}/commits/{commit_sha}/comments>, which lists
and creates the comments on one commit.

It comes from these API schemas:

=over 4

=item * C<commit-comment>

=back

=over 4

=item * new( HASH_REF )

Create a new commit comment from HASH_REF, a commit comment as GitHub
sends it. It warns about each key that is not a commit comment field
and leaves it out. C<user> comes back as a L<Ghojo::Type::User>,
C<reactions> as a L<Ghojo::Type::ReactionRollup>, and the timestamps
as L<Ghojo::Type::Value::DateTime> objects. A field that is C<undef>
stays C<undef>. HASH_REF itself is not changed.

If HASH_REF does not have one of C<author_association>, C<body>,
C<commit_id>, C<created_at>, C<html_url>, C<id>, C<line>, C<node_id>,
C<path>, C<position>, C<updated_at>, C<url>, or C<user>, it warns and
returns nothing. Those keys may be C<undef> where GitHub allows it.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * author_association

One of C<COLLABORATOR>, C<CONTRIBUTOR>, C<FIRST_TIMER>,
C<FIRST_TIME_CONTRIBUTOR>, C<MANNEQUIN>, C<MEMBER>, C<NONE>, or
C<OWNER>. How the author is associated with the repository.

=item * body

A string. The text of the comment.

=item * commit_id

A string. The SHA of the commit the comment is on.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the comment was made.

=item * html_url

A URL. The comment's page on GitHub.

=item * id

An integer. The comment's ID.

=item * line

An integer, or C<undef>. The line of the file the comment is on.

=item * node_id

A string. The comment's GraphQL node ID.

=item * path

A string, or C<undef>. The path of the file the comment is on.

=item * position

An integer, or C<undef>. The line of the diff the comment is on.

=item * reactions

A L<Ghojo::Type::ReactionRollup>. The counts of each reaction to the
comment.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the comment was last changed.

=item * url

A URL. The comment's API URL.

=item * user

A L<Ghojo::Type::User>, or C<undef>. The user who made the comment.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for commit comments

L<https://docs.github.com/en/rest/commits/comments?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<commit-comment> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
