package Ghojo::Type::CopilotSpace::Resource;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		copilot_chat_attachment_id
		created_at
		id
		metadata
		resource_type
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		id
		metadata
		resource_type
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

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

Ghojo::Type::CopilotSpace::Resource - a resource attached to a Copilot Space

=head1 SYNOPSIS

	use Ghojo::Type::CopilotSpace::Resource;

	my $resource = Ghojo::Type::CopilotSpace::Resource->new( {
		id            => 1,
		resource_type => 'free_text',
		metadata      => { name => 'notes.txt', text => 'Some helpful notes' },
		created_at    => '2025-01-01T00:00:00Z',
		updated_at    => '2025-01-01T00:00:00Z',
		} );

	say $resource->resource_type;      # free_text
	say $resource->metadata->{name};   # notes.txt

=head1 DESCRIPTION

This represents one resource attached to a Copilot Space, such as a
repository, a file in a repository, an issue, a pull request, or some
free text. Creating a resource with
C</orgs/{org}/copilot-spaces/{space_number}/resources> or
C</users/{username}/copilot-spaces/{space_number}/resources> returns
one of these.

It comes from these API schemas:

=over 4

=item * C<copilot-space-resource>

=back

=over 4

=item * new( HASH_REF )

Create a new Copilot Space resource from HASH_REF, a resource as
GitHub sends it. It warns about each key that is not a resource field
and leaves it out. If HASH_REF does not have one of C<id>,
C<resource_type>, C<metadata>, C<created_at>, or C<updated_at>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * copilot_chat_attachment_id

An integer, or C<undef>. The ID of the chat attachment that goes with
the resource, if there is one.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the resource was created.

=item * id

An integer. The resource's ID.

=item * metadata

A hash reference. What GitHub knows about the resource. Its keys
depend on C<resource_type>: a C<free_text> resource has C<name> and
C<text>, a C<repository> resource has C<repository_id>, and a
C<github_file> resource has C<repository_id>, C<file_path>, and
C<sha>.

=item * resource_type

One of C<repository>, C<github_file>, C<free_text>, C<github_issue>,
C<github_pull_request>, C<media_content>, or C<uploaded_text_file>.
The kind of resource.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the resource last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot Space resources

L<https://docs.github.com/en/rest/copilot-spaces/resources?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<copilot-space-resource> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
