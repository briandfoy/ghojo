package Ghojo::Type::Repository::Environment::BranchPolicy;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		id
		name
		node_id
		type
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Environment::BranchPolicy - a rule for which branches can deploy to an environment

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Environment::BranchPolicy;

	my $policy = Ghojo::Type::Repository::Environment::BranchPolicy->new( {
		id      => 361471,
		node_id => 'MDE2OkdhdGVCcmFuY2hQb2xpY3kzNjE0NzE=',
		name    => 'release/*',
		type    => 'branch',
		} );

	say $policy->name;  # release/*
	say $policy->type;  # branch

=head1 DESCRIPTION

This represents a deployment branch policy, a name pattern that a
branch or tag must match to deploy to an environment. Getting,
creating, or updating a policy under
C</repos/{owner}/{repo}/environments/{environment_name}/deployment-branch-policies>
returns one of these, and listing an environment's policies returns a
list of them.

It comes from these API schemas:

=over 4

=item * C<deployment-branch-policy>

=back

=over 4

=item * new( HASH_REF )

Create a new deployment branch policy from HASH_REF, a policy as
GitHub sends it. It warns about each key that is not a policy field
and leaves it out. No field is required.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer. The ID of the policy.

=item * name

A string. The name pattern that a branch or tag must match to deploy
to the environment, such as C<release/*>.

=item * node_id

A string. The GraphQL ID of the policy.

=item * type

One of C<branch> or C<tag>. Whether the pattern matches branches or
tags.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for deployment branch policies

L<https://docs.github.com/en/rest/deployments/branch-policies?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<deployment-branch-policy> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
