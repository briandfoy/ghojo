package Ghojo::Type::Repository::Content::FileCommit;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Ghojo::Type::Repository::Commit;
use Ghojo::Type::Repository::Content;

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Content::FileCommit - the result of creating, changing or deleting a file

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Content::FileCommit;

	my $file_commit = Ghojo::Type::Repository::Content::FileCommit->new( {
		content => { type => 'file', name => 'hello.txt', path => 'notes/hello.txt' },
		commit  => { sha => '7638417db6d59f3c431d3e1f261cc637155684cd', message => 'my commit message' },
		} );

	say $file_commit->content->path;   # notes/hello.txt
	say $file_commit->commit->message; # my commit message

=head1 DESCRIPTION

This represents what GitHub sends after it creates, changes, or deletes
a file through the C</repos/{owner}/{repo}/contents/{path}> endpoints:
the file as it is now and the commit that made the change.

It comes from these API schemas:

=over 4

=item * C<file-commit>

=back

=over 4

=item * new( HASH_REF )

Create a new file commit from HASH_REF, a file commit as GitHub sends
it. C<content> becomes a L<Ghojo::Type::Repository::Content> object of
the kind its C<type> says, and C<commit> becomes a
L<Ghojo::Type::Repository::Commit>. It warns about each key that is not
a file commit field and leaves it out.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{content} = Ghojo::Type::Repository::Content->new( $data{content} )
		if defined $data{content};

	$data{commit} = Ghojo::Type::Repository::Commit->new( $data{commit} )
		if defined $data{commit};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		commit
		content
		);
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * commit

A L<Ghojo::Type::Repository::Commit>, the commit that made the change,
in the shape the git database endpoints send: C<sha>, C<message>,
C<author>, C<committer>, C<tree>, C<parents>, and C<verification>.

=item * content

A L<Ghojo::Type::Repository::Content::File>, the file as it is after
the change, without its contents. It is C<undef> after a delete.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Repository::Commit>

=item * L<Ghojo::Type::Repository::Content>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for repository contents

L<https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<file-commit> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
