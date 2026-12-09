package Ghojo::Type::Repository::Commit;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		author
		comments_url
		commit
		committer
		files
		html_url
		id
		message
		node_id
		parents
		sha
		stats
		timestamp
		tree
		tree_id
		url
		verification
		);
	}

sub _datetime_fields ( $class ) { qw(timestamp) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Commit - a commit: GitHub's and git's halves together

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Commit;

	my $commit = Ghojo::Type::Repository::Commit->new( {
		sha     => '7638417db6d59f3c431d3e1f261cc637155684cd',
		message => 'my commit message',
		} );

	say $commit->sha;      # 7638417db6d59f3c431d3e1f261cc637155684cd
	say $commit->message;  # my commit message

=head1 DESCRIPTION

This represents a commit in a repository. GitHub sends a commit in three
shapes, depending on where it comes from, and this type holds any of
them. Which fields have values depends on the shape:

=over 4

=item * From the commits endpoints

The C</repos/{owner}/{repo}/commits> endpoints list commits and get one
commit. That commit has C<sha>, C<node_id>, C<url>, C<html_url>,
C<comments_url>, C<parents>, and C<commit>, which holds git's half of
the record. Its C<author> and C<committer> are the GitHub accounts that
GitHub matched to the commit's author and committer. When it gets one
commit, it also has C<stats> and C<files>.

=item * From the git database endpoints

The C</repos/{owner}/{repo}/git/commits> endpoints get or create a
commit object. That commit has C<sha>, C<node_id>, C<url>, C<html_url>,
C<message>, C<tree>, C<parents>, and C<verification>. Its C<author> and
C<committer> are the identities recorded in the commit.

=item * Inside other records

Some records, such as a workflow run's C<head_commit>, hold a short
commit. That commit has C<id>, C<tree_id>, C<message>, and C<timestamp>.
Its C<author> and C<committer> are the identities recorded in the
commit, without dates.

=back

It comes from these API schemas:

=over 4

=item * C<commit>

=item * C<git-commit>

=item * C<simple-commit>

=item * C<nullable-simple-commit>

=back

=over 4

=item * new( HASH_REF )

Create a new commit from HASH_REF, a commit in any of the shapes GitHub
sends. It warns about each key that is not a commit field and leaves it
out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * author

From the commits endpoints, a L<Ghojo::Type::User>, the GitHub account
matched to the commit's author, or C<undef> if GitHub matched none.
Otherwise, an object with the author's C<name> and C<email>, and, from
the git database endpoints, the C<date> they wrote the commit.

=item * comments_url

A URL. The API URL for the commit's comments. Only from the commits
endpoints.

=item * commit

An object, git's half of the record: C<author> and C<committer> (each
with C<name>, C<email>, and C<date>), C<message>, C<tree>,
C<comment_count>, C<verification>, and C<url>. Only from the commits
endpoints.

=item * committer

From the commits endpoints, a L<Ghojo::Type::User>, the GitHub account
matched to the commit's committer, or C<undef> if GitHub matched none.
Otherwise, an object with the committer's C<name> and C<email>, and,
from the git database endpoints, the C<date> they committed.

=item * files

A list of L<Ghojo::Type::Repository::Commit::File>, the files the commit
changed. Only from the commits endpoint that gets one commit.

=item * html_url

A URL. The web page for the commit. Not in a short commit.

=item * id

A string. The commit's SHA. Only in a short commit; the other shapes
call it C<sha>.

=item * message

A string. The commit message. Not from the commits endpoints, which put
it in C<commit>.

=item * node_id

A string. GitHub's GraphQL identifier for the commit. Not in a short
commit.

=item * parents

A list of objects, one for each parent commit, each with the parent's
C<sha> and C<url>. Not in a short commit.

=item * sha

A string. The commit's SHA. Not in a short commit, which calls it C<id>.

=item * stats

An object with the number of lines the commit C<additions>,
C<deletions>, and their C<total>. Only from the commits endpoint that
gets one commit.

=item * timestamp

A L<Ghojo::Type::Value::DateTime>. When the commit was made. Only in a short commit.

=item * tree

An object with the C<sha> and C<url> of the commit's tree. Only from
the git database endpoints.

=item * tree_id

A string. The SHA of the commit's tree. Only in a short commit.

=item * url

A URL. The API URL for the commit. Not in a short commit.

=item * verification

A L<Ghojo::Type::Verification>, whether GitHub verified the commit's
signature and why. Only from the git database endpoints; the commits
endpoints put it in C<commit>.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Commit::File>

=item * L<Ghojo::Type::Repository::Commit::Identity>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Verification>

=back

=head1 SEE ALSO

=over 4

=item * About commits

L<https://docs.github.com/en/pull-requests/committing-changes-to-your-project/creating-and-editing-commits/about-commits>

=item * The REST endpoints for commits

L<https://docs.github.com/en/rest/commits/commits?apiVersion=2026-03-10>

=item * The REST endpoints for git commit objects

L<https://docs.github.com/en/rest/git/commits?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<commit>, C<git-commit>, and C<simple-commit> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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

__DATA__
{
  "sha": "7638417db6d59f3c431d3e1f261cc637155684cd",
  "node_id": "MDY6Q29tbWl0NzYzODQxN2RiNmQ1OWYzYzQzMWQzZTFmMjYxY2M2MzcxNTU2ODRjZA==",
  "url": "https://api.github.com/repos/octocat/Hello-World/git/commits/7638417db6d59f3c431d3e1f261cc637155684cd",
  "author": {
    "date": "2014-11-07T22:01:45Z",
    "name": "Monalisa Octocat",
    "email": "octocat@github.com"
  },
  "committer": {
    "date": "2014-11-07T22:01:45Z",
    "name": "Monalisa Octocat",
    "email": "octocat@github.com"
  },
  "message": "my commit message",
  "tree": {
    "url": "https://api.github.com/repos/octocat/Hello-World/git/trees/827efc6d56897b048c772eb4087f854f46256132",
    "sha": "827efc6d56897b048c772eb4087f854f46256132"
  },
  "parents": [
    {
      "url": "https://api.github.com/repos/octocat/Hello-World/git/commits/7d1b31e74ee336d15cbd21741bc88a537ed063a0",
      "sha": "7d1b31e74ee336d15cbd21741bc88a537ed063a0",
      "html_url": "https://github.com/octocat/Hello-World/commit/7d1b31e74ee336d15cbd21741bc88a537ed063a0"
    }
  ],
  "verification": {
    "verified": false,
    "reason": "unsigned",
    "signature": null,
    "payload": null,
    "verified_at": null
  },
  "html_url": "https://github.com/octocat/Hello-World/commit/7638417db6d59f3c431d3e1f261cc637155684cd"
}
