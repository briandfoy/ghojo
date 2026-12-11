package Ghojo::Type::Repository::Automation::TagMembership;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		automation_id
		tag_ids
		unavailable_tag_ids
		version
		);
	}

sub _required ( $class ) {
	qw(
		automation_id
		tag_ids
		unavailable_tag_ids
		version
		);
	}

sub _validate ( $self ) {
	my @missing = grep { ! exists $self->{$_} } $self->_required;
	return true unless @missing;
	carp ref( $self ) . ' is missing required key ' . join ' ', map { "<$_>" } @missing;
	return false;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Automation::TagMembership - the tags an automation belongs to

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Automation::TagMembership;

	my $membership = Ghojo::Type::Repository::Automation::TagMembership->new( {
		automation_id       => 'automation-1',
		tag_ids             => [ 'tag-1' ],
		unavailable_tag_ids => [],
		version             => '1',
		} );

	say $membership->automation_id;   # automation-1
	say $membership->tag_ids->@*;     # tag-1
	say $membership->version;         # 1

=head1 DESCRIPTION

This represents the tags that an agent automation in a repository
belongs to, after a tag was attached to it or detached from it.
Attaching a tag with a C<PUT> or detaching one with a C<DELETE> to
C</agents/repos/{owner}/{repo}/automations/{automation_id}/tags/{tag_id}>
returns one of these.

The C<version> is the membership version, not a tag's version. Give it
back the next time you attach or detach a tag.

It comes from these API schemas:

=over 4

=item * inline response of C<agent-automations/attach-automation-tag>

=item * inline response of C<agent-automations/detach-automation-tag>

=back

=over 4

=item * new( HASH_REF )

Create a new tag membership from HASH_REF, the membership as GitHub
sends it. It warns about each key that is not a tag membership field
and leaves it out. If HASH_REF does not have one of C<automation_id>,
C<tag_ids>, C<unavailable_tag_ids>, or C<version>, it warns and
returns nothing.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * automation_id

A string. The automation's ID, such as C<automation-1>.

=item * tag_ids

An array reference of strings. The IDs of the active tags the
automation belongs to. It may be empty even when
C<unavailable_tag_ids> is not.

=item * unavailable_tag_ids

An array reference of strings. The IDs of tags the automation still
refers to but that are no longer active, such as deleted tags. These
still count toward the automation's one-tag limit, and you can detach
them. It may be empty.

=item * version

A string. The membership version, such as C<1>. Give it as
C<expected_tag_membership_version> the next time you attach or detach
a tag.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for agent automations

L<https://docs.github.com/en/rest/agent-automations/agent-automations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines these responses in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
