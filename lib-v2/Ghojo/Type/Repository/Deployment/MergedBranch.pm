package Ghojo::Type::Repository::Deployment::MergedBranch;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		message
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Deployment::MergedBranch - what GitHub says when a deployment request merged a branch instead

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Deployment::MergedBranch;

	my $merged = Ghojo::Type::Repository::Deployment::MergedBranch->new( {
		message => 'Auto-merged master into topic-branch on deployment.',
		} );

	say $merged->message;

=head1 DESCRIPTION

This represents what GitHub says when a request to create a deployment
merged the repository's default branch into the requested ref instead
of creating a deployment. That happens when C<auto_merge> is on (it is
by default) and the ref is behind the default branch. No deployment
exists yet; make the request again to create one.

It comes from the 202 answer of
C<POST /repos/{owner}/{repo}/deployments>. When GitHub creates the
deployment, that endpoint answers 201 with a
L<Ghojo::Type::Repository::Deployment> instead.

It comes from these API schemas:

=over 4

=item * inline 202 response of C<repos/create-deployment>

=back

=over 4

=item * new( HASH_REF )

Create a new merged branch result from HASH_REF, the result as GitHub
sends it. It warns about each key that is not a result field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * message

A string. GitHub's message about the merge, such as
C<Auto-merged master into topic-branch on deployment.>

=back

=head1 SEE ALSO

=over 4

=item * Create a deployment

L<https://docs.github.com/en/rest/deployments/deployments?apiVersion=2026-03-10#create-a-deployment>

=item * GitHub's OpenAPI description of the REST API, which defines this response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
