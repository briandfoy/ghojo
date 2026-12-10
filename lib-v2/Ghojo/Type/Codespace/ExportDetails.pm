package Ghojo::Type::Codespace::ExportDetails;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		branch
		completed_at
		export_url
		html_url
		id
		sha
		state
		);
	}

sub _datetime_fields ( $class ) { qw(completed_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Codespace::ExportDetails - the details of a codespace export

=head1 SYNOPSIS

	use Ghojo::Type::Codespace::ExportDetails;

	my $export = Ghojo::Type::Codespace::ExportDetails->new( {
		id         => 'latest',
		state      => 'succeeded',
		export_url => 'https://api.github.com/user/codespaces/monalisa-octocat-hello-world-g4wpq6h95q/exports/latest',
		} );

	say $export->id;     # latest
	say $export->state;  # succeeded

=head1 DESCRIPTION

This represents an export of one of the token user's codespaces, which
pushes the codespace's changes to a branch. Starting an export with
C<POST /user/codespaces/{codespace_name}/exports> returns one of these,
and so does C</user/codespaces/{codespace_name}/exports/{export_id}>,
which gets the export later. Give C<latest> as the export ID to get the
latest export.

It comes from these API schemas:

=over 4

=item * C<codespace-export-details>

=back

=over 4

=item * new( HASH_REF )

Create a new export from HASH_REF, the export details as GitHub sends
them. It warns about each key that is not an export field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * branch

A string, or C<undef>. The name of the branch the export pushed to,
such as C<codespace-monalisa-octocat-hello-world-g4wpq6h95q>.

=item * completed_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the export
finished.

=item * export_url

A URL. The API URL that gets these export details, such as
C<https://api.github.com/user/codespaces/monalisa-octocat-hello-world-g4wpq6h95q/exports/latest>.

=item * html_url

A URL, or C<undef>. The web page of the exported branch, such as
C<https://github.com/octocat/hello-world/tree/codespace-monalisa-octocat-hello-world-g4wpq6h95q>.

=item * id

A string. The ID of the export, such as C<latest>. Give it to
C</user/codespaces/{codespace_name}/exports/{export_id}> to get the
export.

=item * sha

A string, or C<undef>. The SHA of the commit at the tip of the
exported branch.

=item * state

A string, or C<undef>. The state of the export, such as C<succeeded>,
C<failed>, or C<in_progress>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for codespaces

L<https://docs.github.com/en/rest/codespaces/codespaces?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<codespace-export-details> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
