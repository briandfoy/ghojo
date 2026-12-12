package Ghojo::Type::Ruleset;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Ruleset::Rule;

=encoding utf8

=head1 NAME

Ghojo::Type::Ruleset - a repository or organization ruleset

=head1 SYNOPSIS

	use Ghojo::Type::Ruleset;

	my $ruleset = Ghojo::Type::Ruleset->new( {
		id          => 42,
		name        => 'Main branch',
		source_type => 'Repository',
		source      => 'octocat/Hello-World',
		enforcement => 'active',
		target      => 'branch',
		rules       => [ { type => 'deletion' } ],
		} );

	say $ruleset->name;            # Main branch
	say $ruleset->rules->[0]->type; # deletion

=head1 DESCRIPTION

This represents a ruleset: a named set of rules that GitHub applies to
the branches, tags, or pushes that its conditions pick out. A ruleset
belongs to a repository or to an organization, and C<source_type> and
C<source> say which. Getting, creating, or updating a ruleset, with
C</repos/{owner}/{repo}/rulesets/{ruleset_id}> or
C</orgs/{org}/rulesets/{ruleset_id}>, returns one of these, and
listing the rulesets returns a list of them.

It comes from these API schemas:

=over 4

=item * C<repository-ruleset>

=back

=over 4

=item * new( HASH_REF )

Create a new ruleset from HASH_REF, a ruleset as GitHub sends it. Each
of C<rules> becomes a L<Ghojo::Type::Ruleset::Rule>. It warns about
each key that is not a ruleset field and leaves it out. If HASH_REF
does not have one of C<enforcement>, C<id>, C<name>, or C<source>, it
warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{rules} = [ map { Ghojo::Type::Ruleset::Rule->new( $_ ) } $data{rules}->@* ]
		if defined $data{rules};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		_links
		bypass_actors
		conditions
		created_at
		current_user_can_bypass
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

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference with the keys C<self> and C<html>, each a hash
reference with C<href>: the API URL and the web page of the ruleset.
C<html> may be C<undef>.

=item * bypass_actors

An array reference of hash references, one for each actor that may
bypass the rules, with the keys C<actor_id> (or C<undef>),
C<actor_type> (one of C<Integration>, C<OrganizationAdmin>,
C<RepositoryRole>, C<Team>, C<DeployKey>, or C<User>), and
C<bypass_mode> (one of C<always>, C<pull_request>, or C<exempt>).

=item * conditions

A hash reference, or C<undef>. Which refs, and for an organization
ruleset which repositories, the ruleset applies to, such as
C<< { ref_name => { include => [ '~DEFAULT_BRANCH' ], exclude => [] } } >>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the ruleset was created.

=item * current_user_can_bypass

One of C<always>, C<pull_requests_only>, C<never>, or C<exempt>. Whether
the token user may bypass the ruleset. Only for a repository's
rulesets.

=item * enforcement

One of C<disabled>, C<active>, or C<evaluate>. Whether GitHub enforces
the ruleset, or only reports what it would do (C<evaluate>).

=item * id

An integer. The ID of the ruleset.

=item * name

A string. The name of the ruleset.

=item * node_id

A string. The GraphQL ID of the ruleset.

=item * rules

An array reference of L<Ghojo::Type::Ruleset::Rule> objects, the rules
in the ruleset.

=item * source

A string. The name of the repository, organization, or enterprise the
ruleset belongs to.

=item * source_type

One of C<Repository>, C<Organization>, or C<Enterprise>. What kind of
thing the ruleset belongs to.

=item * target

One of C<branch>, C<tag>, C<push>, or C<repository>. What the ruleset
applies to.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the ruleset last changed.

=back

=head1 SEE ALSO

=over 4

=item * About rulesets

L<https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets>

=item * The REST endpoints for repository rules

L<https://docs.github.com/en/rest/repos/rules?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<repository-ruleset> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
