package Ghojo::Type::Owner;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		login
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Owner - an unresolved login: a user or an organization

=head1 SYNOPSIS

	use Ghojo::Type::Owner;

	my $owner = Ghojo::Type::Owner->new( { login => 'octocat' } );

	say $owner->login;   # octocat

=head1 DESCRIPTION

This represents an account that can own repositories, known only by
its login: a user or an organization, before anything has asked GitHub
which one it is. The path of many endpoints starts with an
C<{owner}>, as in C</repos/{owner}/{repo}>, and that login is all
GitHub needs there, whichever kind of account it names.

L<Ghojo::Type::User> is a subclass, so a user is also an owner. There
is no API schema for an owner by itself; the C<login> field is the one
that users and organizations share.

=over 4

=item * new( HASH_REF )

Create a new owner from HASH_REF, which has the owner's C<login>. It
warns about each key that is not an owner field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * login

A string. The login name of the user or organization, such as
C<octocat> or C<github>.

=back

=head1 SEE ALSO

=over 4

=item * A user, which is an owner

L<Ghojo::Type::User>

=item * Types of GitHub accounts

L<https://docs.github.com/en/get-started/learning-about-github/types-of-github-accounts>

=item * The REST endpoints for repositories, whose paths name an owner

L<https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10>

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
