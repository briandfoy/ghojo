package Ghojo::Type::Download;
use v5.40;
use parent qw(Ghojo::Type::Base);

=encoding utf8

=head1 NAME

Ghojo::Type::Download - a file GitHub sends from a short-lived URL

=head1 SYNOPSIS

	use Ghojo::Type::Download;

	my $download = Ghojo::Type::Download->new( {
		url          => 'https://codeload.github.com/octocat/Hello-World/legacy.tar.gz/refs/heads/master',
		content      => $bytes,
		content_type => 'application/x-gzip',
		} );

	say $download->url;
	say $download->content_type;   # application/x-gzip
	say length $download->content;

=head1 DESCRIPTION

This represents a file that GitHub doesn't send in its answer, such as
a repository tarball, a workflow run's logs, or an Actions artifact.
GitHub answers with a short-lived URL instead, and Ghojo fetches the
file from it. The object holds that URL and the file.

The URL stops working soon after GitHub makes it: about a minute for
logs and artifacts. Fetch it again through the operation, not the URL,
to get a fresh copy.

=over 4

=item * new( HASH_REF )

Create a new download from HASH_REF, which has the C<url> the file came
from, its C<content>, and its C<content_type>.

=cut

sub _accepts ( $class ) { qw(url content content_type) }

=item * url

Returns the short-lived URL the file came from.

=item * content

Returns the file's bytes.

=item * content_type

Returns the file's media type, such as C<application/zip>, as the URL's
host reported it. It is C<undef> if the host didn't say.

=back

=head1 SEE ALSO

=over 4

=item * Ghojo::Type::Base

L<Ghojo::Type::Base>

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
