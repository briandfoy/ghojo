package Ghojo::Type::GitignoreTemplate;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		name
		source
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::GitignoreTemplate - a .gitignore template

=head1 SYNOPSIS

	use Ghojo::Type::GitignoreTemplate;

	my $template = Ghojo::Type::GitignoreTemplate->new( {
		name   => 'C',
		source => "# Object files\n*.o\n",
		} );

	say $template->name;    # C
	print $template->source;

=head1 DESCRIPTION

This represents a F<.gitignore> template that GitHub offers when it
creates a repository, such as the one for C. The
C</gitignore/templates/{name}> endpoint gets one template, with its name
and its contents.

It comes from these API schemas:

=over 4

=item * C<gitignore-template>

=back

=over 4

=item * new( HASH_REF )

Create a new template from HASH_REF, a template as GitHub sends it. It
warns about each key that is not a template field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * name

A string. The name of the template, such as C<C> or C<Perl>. It is the
same name that C</gitignore/templates/{name}> takes.

=item * source

A string. The contents of the template, ready to save as a
F<.gitignore> file.

=back

=head1 SEE ALSO

=over 4

=item * GitHub's collection of F<.gitignore> templates

L<https://github.com/github/gitignore>

=item * The REST endpoints for gitignore templates

L<https://docs.github.com/en/rest/gitignore/gitignore?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<gitignore-template> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
