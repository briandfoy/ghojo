package Ghojo::Type::Repository::Environment;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		created_at
		deployment_branch_policy
		html_url
		id
		name
		node_id
		protection_rules
		updated_at
		url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Environment - a deployment environment

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<environment>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * created_at

A timestamp. The time that the environment was created, in ISO 8601 format.

=item * deployment_branch_policy

An object. The type of deployment branch policy for this environment.

=item * html_url

A string.

=item * id

An integer. The id of the environment.

=item * name

A string. The name of the environment.

=item * node_id

A string.

=item * protection_rules

A list of object. Built-in deployment protection rules for the environment.

=item * updated_at

A timestamp. The time that the environment was last updated, in ISO 8601 format.

=item * url

A string.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Organization::Team>

=item * L<Ghojo::Type::User>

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
