package Ghojo::Type::Repository::Branch;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Repository::Branch::Protection;
use Ghojo::Type::Repository::Commit;

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Branch - a branch in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Branch;

	my $branch = Ghojo::Type::Repository::Branch->new( {
		name           => 'main',
		commit         => { sha => '7fd1a60b01f91b314f59955a4e4d4e80d8edf11d' },
		protected      => true,
		protection     => { enabled => true },
		protection_url => 'https://api.github.com/repos/octocat/Hello-World/branches/main/protection',
		} );

	say $branch->name;          # main
	say $branch->commit->sha;   # 7fd1a60b01f91b314f59955a4e4d4e80d8edf11d

=head1 DESCRIPTION

This represents a branch in a repository, with the commit at its head
and its protection. Getting a branch with
C</repos/{owner}/{repo}/branches/{branch}>, or renaming one, returns
the full branch: a whole commit, C<_links>, and the protection
settings. Listing the branches with C</repos/{owner}/{repo}/branches>
returns smaller ones, whose C<commit> has only C<sha> and C<url>.

L<Ghojo::Type::Repository::Branch::Short> is the smallest form, which
listing the branches whose head is a commit returns.

It comes from these API schemas:

=over 4

=item * C<branch-with-protection>

=item * C<short-branch>

=back

=over 4

=item * new( HASH_REF )

Create a new branch from HASH_REF, a branch as GitHub sends it.
C<commit> becomes a L<Ghojo::Type::Repository::Commit>, and
C<protection> becomes a L<Ghojo::Type::Repository::Branch::Protection>.
It warns about each key that is not a branch field and leaves it out.
If HASH_REF does not have one of C<commit>, C<name>, or C<protected>,
it warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{commit} = Ghojo::Type::Repository::Commit->new( $data{commit} )
		if defined $data{commit};

	$data{protection} = Ghojo::Type::Repository::Branch::Protection->new( $data{protection} )
		if defined $data{protection};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		_links
		commit
		name
		pattern
		protected
		protection
		protection_url
		required_approving_review_count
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

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * _links

A hash reference with the keys C<self>, the API URL of the branch, and
C<html>, its web page. Only in one branch, not in a list.

=item * commit

A L<Ghojo::Type::Repository::Commit>, the commit at the head of the
branch. In a list of branches it has only C<sha> and C<url>.

=item * name

A string. The name of the branch, such as C<main>.

=item * pattern

A string. The branch name pattern of the protection rule that applies
to the branch, such as C<mas*>.

=item * protected

A boolean. Whether the branch is protected.

=item * protection

A L<Ghojo::Type::Repository::Branch::Protection>, the protection
settings of the branch.

=item * protection_url

A URL. The API URL of the branch's protection settings.

=item * required_approving_review_count

An integer. How many approving reviews a pull request needs before it
can merge into the branch.

=back

=head1 SEE ALSO

=over 4

=item * About branches

L<https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-branches>

=item * The REST endpoints for branches

L<https://docs.github.com/en/rest/branches/branches?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<branch-with-protection> and C<short-branch> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
