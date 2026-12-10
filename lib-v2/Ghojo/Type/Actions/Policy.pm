package Ghojo::Type::Actions::Policy;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		_links
		conditions
		created_at
		enforcement
		id
		name
		node_id
		rules
		source
		source_type
		target
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		enforcement
		id
		name
		source
		source_type
		target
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

Ghojo::Type::Actions::Policy - an Actions policy

=head1 SYNOPSIS

	use Ghojo::Type::Actions::Policy;

	my $policy = Ghojo::Type::Actions::Policy->new( {
		id          => 1,
		name        => 'Require approved actors',
		target      => 'actions',
		source_type => 'Organization',
		source      => 'octo-org',
		enforcement => 'active',
		} );

	say $policy->name;         # Require approved actors
	say $policy->enforcement;  # active

=head1 DESCRIPTION

This represents an Actions policy, a set of rules that say who and what
may run workflows in an organization's or a repository's repositories.
An enterprise, an organization or a repository owns the policy.

It comes from these API schemas:

=over 4

=item * C<actions-policy>

=back

=over 4

=item * new( HASH_REF )

Create a new Actions policy from HASH_REF, a policy as GitHub sends
it. It warns about each key that is not a policy field and leaves it
out. If HASH_REF lacks C<enforcement>, C<id>, C<name>, C<source>,
C<source_type> or C<target>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference with C<self> and C<html>, each a hash reference whose
C<href> is the API URL or the web page of the policy. Call it as
C<< $policy->{_links} >>.

=item * conditions

A hash reference, or C<undef>. Which repositories and workflows the
policy covers. Its keys depend on who owns the policy, and may be
C<organization_name>, C<repository_name>, C<repository_id>,
C<repository_property> and C<workflow_path>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the policy was made.

=item * enforcement

A string. How GitHub applies the policy: C<active>, C<disabled>, or
C<evaluate> (try the rules without enforcing them, only in GitHub
Enterprise).

=item * id

An integer. The ID of the policy.

=item * name

A string. The name of the policy.

=item * node_id

A string. The GraphQL ID of the policy.

=item * rules

An array reference of hash references, each a rule with a C<type>,
such as C<restrict_actions_actors>, C<restrict_action_events> or
C<require_lockfile>, and the C<parameters> for that type.

=item * source

A string. The name of the enterprise, organization or repository that
owns the policy.

=item * source_type

A string. What owns the policy: C<Enterprise>, C<Organization> or
C<Repository>.

=item * target

A string. What the policy covers. It is always C<actions>.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the policy last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Actions policies

L<https://docs.github.com/en/rest/actions/policies?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-policy> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
