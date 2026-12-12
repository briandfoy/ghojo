package Ghojo::Type::Actions::ForkPrContributorApproval;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		approval_policy
		);
	}

sub _required ( $class ) {
	qw(
		approval_policy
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

Ghojo::Type::Actions::ForkPrContributorApproval - when workflows from fork pull requests need approval

=head1 SYNOPSIS

	use Ghojo::Type::Actions::ForkPrContributorApproval;

	my $approval = Ghojo::Type::Actions::ForkPrContributorApproval->new( {
		approval_policy => 'first_time_contributors',
		} );

	say $approval->approval_policy;  # first_time_contributors

=head1 DESCRIPTION

This represents which contributors need a maintainer's approval before
workflows run for their pull requests from forks, in an organization or
a repository. Getting the setting with
C</orgs/{org}/actions/permissions/fork-pr-contributor-approval> or
C</repos/{owner}/{repo}/actions/permissions/fork-pr-contributor-approval>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<actions-fork-pr-contributor-approval>

=back

=over 4

=item * new( HASH_REF )

Create a new approval setting from HASH_REF, the setting as GitHub
sends it. It warns about each key that is not an approval-setting
field and leaves it out. If HASH_REF does not have C<approval_policy>,
it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * approval_policy

One of C<first_time_contributors_new_to_github>,
C<first_time_contributors>, or C<all_external_contributors>. Whose
pull requests from forks need approval before their workflows run.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Actions permissions

L<https://docs.github.com/en/rest/actions/permissions?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<actions-fork-pr-contributor-approval> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
