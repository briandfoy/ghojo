package Ghojo::Type::Value::String;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) { qw(string) }

=encoding utf8

=head1 NAME

Ghojo::Type::Value::String - one string from a list of strings

=head1 SYNOPSIS

	use Ghojo::Type::Value::String;

	my $name = Ghojo::Type::Value::String->new( 'Perl' );
	say $name->string;  # Perl

=head1 DESCRIPTION

This represents one plain string from a response that is a list of
strings, such as the names of the F<.gitignore> templates
(C<gitignore/get-all-templates>) or the status checks a protected
branch requires (C<repos/get-all-status-check-contexts>). Each string
in the list becomes one of these.

=head2 Class methods

=over 4

=item * new( STRING )

Create a new string from STRING. If STRING is missing, C<undef>, or a
reference, C<new> warns and returns the empty list. A number is kept
as a string.

=cut

sub new ( $class, $string = undef ) {
	unless( defined $string ) {
		carp "String value is undefined";
		return;
		}

	if( ref $string ) {
		carp "String value is a reference, not a string";
		return;
		}

	$class->SUPER::new( { string => $string } );
	}

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * string

A string. The value, as GitHub sent it.

=back

=head1 SEE ALSO

=over 4

=item * Get all gitignore templates

L<https://docs.github.com/rest/gitignore/gitignore?apiVersion=2026-03-10#get-all-gitignore-templates>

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
