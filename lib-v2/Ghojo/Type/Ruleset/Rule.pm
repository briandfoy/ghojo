package Ghojo::Type::Ruleset::Rule;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		parameters
		ruleset_id
		ruleset_source
		ruleset_source_type
		type
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Ruleset::Rule - one rule in a ruleset

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<repository-rule>

=item * C<repository-rule-detailed>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * parameters

An object.

=item * ruleset_id

An integer. The ID of the ruleset that includes this rule. Only in C<repository-rule-detailed>.

=item * ruleset_source

A string. The name of the source of the ruleset that includes this rule. Only in C<repository-rule-detailed>.

=item * ruleset_source_type

One of C<Repository>, C<Organization>. The type of source for the ruleset that includes this rule. Only in C<repository-rule-detailed>.

=item * type

One of C<creation>.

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
