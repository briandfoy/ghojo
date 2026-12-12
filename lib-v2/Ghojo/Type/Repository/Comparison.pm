package Ghojo::Type::Repository::Comparison;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Repository::Commit;
use Ghojo::Type::Repository::Commit::File;

sub _accepts ( $class ) {
	qw(
		ahead_by
		base_commit
		behind_by
		commits
		diff_url
		files
		html_url
		merge_base_commit
		patch_url
		permalink_url
		status
		total_commits
		url
		);
	}

sub _required ( $class ) {
	qw(
		ahead_by
		base_commit
		behind_by
		commits
		diff_url
		html_url
		merge_base_commit
		patch_url
		permalink_url
		status
		total_commits
		url
		);
	}

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	foreach my $field ( qw(base_commit merge_base_commit) ) {
		$data{$field} = Ghojo::Type::Repository::Commit->new( $data{$field} )
			if defined $data{$field};
		}

	$data{commits} = [ map { Ghojo::Type::Repository::Commit->new( $_ ) } $data{commits}->@* ]
		if defined $data{commits};

	$data{files} = [ map { Ghojo::Type::Repository::Commit::File->new( $_ ) } $data{files}->@* ]
		if defined $data{files};

	$class->SUPER::new( \%data );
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

Ghojo::Type::Repository::Comparison - the comparison of two commits

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Comparison;

	my $comparison = Ghojo::Type::Repository::Comparison->new( $hash_from_json );

	say $comparison->status;    # ahead
	say $comparison->ahead_by;  # 4

	foreach my $commit ( $comparison->commits->@* ) {
		say $commit->sha;
		}

=head1 DESCRIPTION

This represents the comparison of two commits: how far apart they are,
the commits between them, and the files that changed. Comparing two
commits with C</repos/{owner}/{repo}/compare/{basehead}> returns one
of these.

It comes from these API schemas:

=over 4

=item * C<commit-comparison>

=back

=over 4

=item * new( HASH_REF )

Create a new comparison from HASH_REF, a comparison as GitHub sends it.
It warns about each key that is not a comparison field and leaves it
out. C<base_commit>, C<merge_base_commit>, and each of C<commits> come
back as L<Ghojo::Type::Repository::Commit> objects, and each of
C<files> as a L<Ghojo::Type::Repository::Commit::File>. A field that
is C<undef> stays C<undef>. HASH_REF itself is not changed.

If HASH_REF does not have one of C<ahead_by>, C<base_commit>,
C<behind_by>, C<commits>, C<diff_url>, C<html_url>,
C<merge_base_commit>, C<patch_url>, C<permalink_url>, C<status>,
C<total_commits>, or C<url>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * ahead_by

An integer. The number of commits the head has that the base does not.

=item * base_commit

A L<Ghojo::Type::Repository::Commit>. The base commit.

=item * behind_by

An integer. The number of commits the base has that the head does not.

=item * commits

An array reference of L<Ghojo::Type::Repository::Commit> objects. The
commits in the comparison.

=item * diff_url

A URL. The comparison as a diff.

=item * files

An array reference of L<Ghojo::Type::Repository::Commit::File>
objects. The files that changed.

=item * html_url

A URL. The comparison's page on GitHub.

=item * merge_base_commit

A L<Ghojo::Type::Repository::Commit>. The best common ancestor of the
two commits.

=item * patch_url

A URL. The comparison as a patch.

=item * permalink_url

A URL. The comparison's page on GitHub, with the commits named by SHA.

=item * status

One of C<diverged>, C<ahead>, C<behind>, or C<identical>. How the head
relates to the base.

=item * total_commits

An integer. The number of commits in the comparison.

=item * url

A URL. The comparison's API URL.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for commits

L<https://docs.github.com/en/rest/commits/commits?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<commit-comparison> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
