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

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<deployment-branch-policy>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * id

An integer. The unique identifier of the branch or tag policy.

=item * name

A string. The name pattern that branches or tags must match in order to deploy to the environment.

=item * node_id

A string.

=item * type

One of C<branch>, C<tag>. Whether this rule targets a branch or tag.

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
