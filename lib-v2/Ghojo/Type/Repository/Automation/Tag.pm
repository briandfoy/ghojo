package Ghojo::Type::Repository::Automation::Tag;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		created_at
		description
		id
		name
		updated_at
		version
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		description
		id
		name
		updated_at
		version
		);
	}

sub _datetime_fields ( $class ) { qw(created_at updated_at) }

sub _validate ( $self ) {
	my @missing = grep { ! exists $self->{$_} } $self->_required;
	return true unless @missing;
	carp ref( $self ) . ' is missing required key ' . join ' ', map { "<$_>" } @missing;
	return false;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Automation::Tag - an automation tag in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Automation::Tag;

	my $tag = Ghojo::Type::Repository::Automation::Tag->new( {
		id          => 'tag-maintenance',
		name        => 'Maintenance',
		description => 'Repository maintenance automations.',
		version     => 'catalog-version-1',
		created_at  => '2026-09-17T12:00:00Z',
		updated_at  => '2026-09-17T12:00:00Z',
		} );

	say $tag->name;  # Maintenance
	say $tag->id;    # tag-maintenance

=head1 DESCRIPTION

This represents a tag that groups agent automations in a repository.
Creating one with C</agents/repos/{owner}/{repo}/automation-tags>
returns one of these. A new tag has no automations yet.

The C<id> stays the same for the life of the tag, but the C<name> can
change and need not be unique, so use the C<id> to refer to a tag.

It comes from these API schemas:

=over 4

=item * the unnamed tag schema in the responses of
C</agents/repos/{owner}/{repo}/automation-tags> and
C</agents/repos/{owner}/{repo}/automation-tags/{tag_id}>

=back

=over 4

=item * new( HASH_REF )

Create a new automation tag from HASH_REF, a tag as GitHub sends it.
It warns about each key that is not a tag field and leaves it out. If
HASH_REF does not have one of C<created_at>, C<description>, C<id>,
C<name>, C<updated_at>, or C<version>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the tag was created.

=item * description

A string. The description of the tag, which may be empty.

=item * id

A string. The tag's ID, such as C<tag-maintenance>. It does not change
when the tag is renamed. Give it as C<tag_id> to get, change, or
delete the tag.

=item * name

A string. The tag's display name, such as C<Maintenance>. It can
change, and other tags can have the same name.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the tag last changed.

=item * version

A string. The version of the tag, such as C<catalog-version-1>. Give it
back when you change or delete the tag.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for agent automations

L<https://docs.github.com/en/rest/agent-automations/agent-automations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the tag schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
