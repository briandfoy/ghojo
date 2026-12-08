package Ghojo::Type::Ruleset;
use v5.40;
use parent qw(Ghojo::Type::Base);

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

=encoding utf8

=head1 NAME

Ghojo::Type::Ruleset - a repository or organization ruleset

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<repository-ruleset>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object.

=item * bypass_actors

A list of object. The actors that can bypass the rules in this ruleset.

=item * conditions

An object.

=item * created_at

A timestamp.

=item * current_user_can_bypass

One of C<always>, C<pull_requests_only>, C<never>, C<exempt>. The bypass type of the user making the API request for this ruleset.

=item * enforcement

One of C<disabled>, C<active>, C<evaluate>. The enforcement level of the ruleset.

=item * id

An integer. The ID of the ruleset.

=item * name

A string. The name of the ruleset.

=item * node_id

A string.

=item * rules

A list of L<Ghojo::Type::Ruleset::Rule>.

=item * source

A string. The name of the source.

=item * source_type

One of C<Repository>, C<Organization>, C<Enterprise>. The type of the source of the ruleset.

=item * target

One of C<branch>, C<tag>, C<push>, C<repository>. The target of the ruleset.

=item * updated_at

A timestamp.

=back

=head2 Contains

These fields hold other types:

=over 4

=item * L<Ghojo::Type::Ruleset::Rule>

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
