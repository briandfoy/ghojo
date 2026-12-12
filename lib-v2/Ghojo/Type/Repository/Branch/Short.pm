package Ghojo::Type::Repository::Branch::Short;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		commit
		name
		protected
		);
	}

sub _required ( $class ) {
	qw(
		commit
		name
		protected
		);
	}

sub _validate ( $self ) {
	foreach my $field ( $self->_required ) {
		next if exists $self->{$field};
		carp ref( $self ) . " is missing required key <$field>";
		return false;
		}
	return true;
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch::Short - a branch with only its name and head commit

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch::Short;

	my $branch = Ghojo::Type::Repository::Branch::Short->new( {
		name      => 'main',
		commit    => {
			sha => 'c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
			url => 'https://api.github.com/repos/octocat/Hello-World/commits/c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
			},
		protected => true,
		} );

	say $branch->name;           # main
	say $branch->commit->{sha};  # c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc

=head1 DESCRIPTION

This represents a branch in its smallest form: its name, the commit
at its head, and whether it is protected. Listing the branches whose
head is a commit, with
C</repos/{owner}/{repo}/commits/{commit_sha}/branches-where-head>,
returns these. L<Ghojo::Type::Repository::Branch> is the larger form.

It comes from these API schemas:

=over 4

=item * C<branch-short>

=back

=over 4

=item * new( HASH_REF )

Create a new short branch from HASH_REF, a short branch as GitHub
sends it. It warns about each key that is not a short branch field and
leaves it out. If HASH_REF does not have one of C<commit>, C<name>, or
C<protected>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * commit

A hash reference with the keys C<sha> and C<url>, the API URL of the
commit at the head of the branch.

=item * name

A string. The name of the branch, such as C<main>.

=item * protected

A boolean. Whether the branch is protected.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for commits

L<https://docs.github.com/en/rest/commits/commits?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<branch-short> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
