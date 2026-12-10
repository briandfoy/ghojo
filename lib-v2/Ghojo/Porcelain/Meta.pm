package Ghojo::Porcelain::Meta;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Meta' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Meta - the friendly layer for GitHub's meta information

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for GitHub's meta information:
the work that takes several of the operations in
L<Ghojo::Plumbing::Meta>. L<Ghojo> loads it. It gives Ghojo a method
for each operation in L<Ghojo::Plumbing::Meta>, and has no other
behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<meta_get_zen_p>. The twin takes the same arguments and returns a
L<Mojo::Promise> that resolves to the same result. Every method
returns a result; see L<Ghojo::Engine> for the errors a result can
have.

=head2 Methods

=over 4

=item * meta_get

Get GitHub's meta information, as a L<Ghojo::Type::Meta>.

=item * meta_get_octocat( [ s => TEXT ] )

Get the octocat as ASCII art, as a L<Ghojo::Type::Value::Raw>. With
C<s>, the octocat says TEXT.

=item * meta_get_zen

Get a random sentence from the Zen of GitHub, as a
L<Ghojo::Type::Value::Raw>.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * meta_get_all_versions

Get the REST API versions that GitHub supports, as a list of
L<Ghojo::Type::Value::Date>.

=item * meta_root

Get the URL templates at the root of the API, as a
L<Ghojo::Type::Meta::Root>.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Meta>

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
