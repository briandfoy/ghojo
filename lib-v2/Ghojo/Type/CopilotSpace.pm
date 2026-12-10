package Ghojo::Type::CopilotSpace;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Organization;
use Ghojo::Type::User;

sub _accepts ( $class ) {
	qw(
		api_url
		base_role
		created_at
		creator
		description
		general_instructions
		html_url
		id
		name
		number
		owner
		resources_attributes
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		api_url
		base_role
		created_at
		creator
		html_url
		id
		name
		number
		owner
		updated_at
		);
	}

sub _user_fields ( $class ) { qw(creator) }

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

Ghojo::Type::CopilotSpace - a GitHub Copilot Space

=head1 SYNOPSIS

	use Ghojo::Type::CopilotSpace;

	my $space = Ghojo::Type::CopilotSpace->new( {
		id         => 84,
		number     => 3,
		name       => 'Team Planning Space',
		base_role  => 'no_access',
		owner      => { login => 'octo-org', id => 1, type => 'Organization' },
		creator    => { login => 'defunkt', id => 2, type => 'User' },
		created_at => '2023-02-15T08:30:00Z',
		updated_at => '2023-02-15T14:45:00Z',
		html_url   => 'https://github.com/copilot/spaces/octo-org/3',
		api_url    => 'https://api.github.com/organizations/1/copilot-spaces/3',
		} );

	say $space->name;            # Team Planning Space
	say $space->owner->login;    # octo-org
	say $space->creator->login;  # defunkt

=head1 DESCRIPTION

This represents a Copilot Space, a place where people ask Copilot
questions with a set of instructions and attached resources. A user
or an organization owns it. Creating one with
C</orgs/{org}/copilot-spaces> or C</users/{username}/copilot-spaces>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<copilot-space>

=back

=over 4

=item * new( HASH_REF )

Create a new Copilot Space from HASH_REF, a space as GitHub sends it.
It warns about each key that is not a space field and leaves it out.
If HASH_REF does not have one of C<api_url>, C<base_role>,
C<created_at>, C<creator>, C<html_url>, C<id>, C<name>, C<number>,
C<owner>, or C<updated_at>, it warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	if( defined $data{owner} ) {
		my $type = $data{owner}{type};
		$data{owner} = ( ! defined $type or $type eq 'Organization' )
			? Ghojo::Type::Organization->new( $data{owner} )
			: Ghojo::Type::User->new( $data{owner} );
		}

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * api_url

A URL. The space's API URL, such as
C<https://api.github.com/organizations/1/copilot-spaces/3>.

=item * base_role

One of C<no_access>, C<reader>, C<writer>, or C<admin>. The access
everyone gets by default: for an organization's space, its members.
Only an organization's space can have C<writer> or C<admin>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the space was created.

=item * creator

A L<Ghojo::Type::User>. The user who created the space.

=item * description

A string, or C<undef>. What the space is for.

=item * general_instructions

A string, or C<undef>. The instructions Copilot follows in the space,
up to 4000 characters.

=item * html_url

A URL. The space's web page, such as
C<https://github.com/copilot/spaces/octo-org/3>.

=item * id

An integer. The space's ID.

=item * name

A string. The space's name, such as C<Team Planning Space>.

=item * number

An integer. The number of the space among its owner's spaces.

=item * owner

A L<Ghojo::Type::Organization> when an organization owns the space,
or a L<Ghojo::Type::User> when a user does.

=item * resources_attributes

An array reference of hash references, one for each resource attached
to the space, with the keys C<id>, C<resource_type> (one of
C<repository>, C<github_file>, C<free_text>, C<github_issue>,
C<github_pull_request>, C<media_content>, or C<uploaded_text_file>),
C<copilot_chat_attachment_id>, C<created_at>, C<updated_at>, and
C<metadata>. The C<metadata> hash has the keys that suit the resource
type, such as C<repository_id> and C<file_path> for a file, or
C<name> and C<text> for free text.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the space last changed.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization>

=item * L<Ghojo::Type::User>

=item * L<Ghojo::Type::Value::DateTime>

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot Spaces

L<https://docs.github.com/en/rest/copilot-spaces/copilot-spaces?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<copilot-space> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
