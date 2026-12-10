package Ghojo::Type::Repository::MergedUpstream;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		base_branch
		merge_type
		message
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::MergedUpstream - the result of syncing a fork branch with its upstream

=head1 SYNOPSIS

	use Ghojo::Type::Repository::MergedUpstream;

	my $merged = Ghojo::Type::Repository::MergedUpstream->new( {
		message     => 'Successfully fetched and fast-forwarded from upstream defunkt:main',
		merge_type  => 'fast-forward',
		base_branch => 'defunkt:main',
		} );

	say $merged->merge_type;   # fast-forward
	say $merged->base_branch;  # defunkt:main

=head1 DESCRIPTION

This represents the result of syncing a branch of a forked repository
with the upstream repository. Syncing with
C</repos/{owner}/{repo}/merge-upstream> returns one of these.

It comes from these API schemas:

=over 4

=item * C<merged-upstream>

=back

=over 4

=item * new( HASH_REF )

Create a new merge upstream result from HASH_REF, a merge upstream
result as GitHub sends it. It warns about each key that is not a merge
upstream result field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * base_branch

A string. The upstream branch the fork branch was synced with, such as
C<defunkt:main>.

=item * merge_type

One of C<merge>, C<fast-forward>, or C<none>. How the fork branch was
brought up to date, where C<none> means it already was.

=item * message

A string. GitHub's description of the sync, such as
C<Successfully fetched and fast-forwarded from upstream defunkt:main>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for branches

L<https://docs.github.com/en/rest/branches/branches?apiVersion=2026-03-10#sync-a-fork-branch-with-the-upstream-repository>

=item * GitHub's OpenAPI description of the REST API, which defines the C<merged-upstream> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
