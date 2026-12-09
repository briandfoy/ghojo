package Ghojo::Type::Repository::Workflow::Reference;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		path
		ref
		sha
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Workflow::Reference - a reusable workflow that a workflow run called

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Workflow::Reference;

	my $reference = Ghojo::Type::Repository::Workflow::Reference->new( {
		path => 'octocat/Hello-World/.github/workflows/deploy.yml@main',
		sha  => '86e8bc9ecf7d38b1ed2d2cfb8eb87ba9b35b01db',
		ref  => 'refs/heads/main',
		} );

	say $reference->path;  # octocat/Hello-World/.github/workflows/deploy.yml@main

=head1 DESCRIPTION

This represents a reusable workflow that a workflow run called. A
workflow can call another workflow, in the same repository or another
one, instead of repeating its jobs. A workflow run lists each workflow
it called in its C<referenced_workflows>, with the commit that GitHub
used for it.

It comes from these API schemas:

=over 4

=item * C<referenced-workflow>

=back

=over 4

=item * new( HASH_REF )

Create a new reference from HASH_REF, a referenced workflow as GitHub
sends it. It warns about each key that is not a reference field and
leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * path

A string. The called workflow's repository, the path of its workflow
file, and the ref the caller named, such as
C<octocat/Hello-World/.github/workflows/deploy.yml@main>.

=item * ref

A string. The full name of the branch or tag the caller named, such as
C<refs/heads/main>, or C<undef> if the caller named a commit SHA.

=item * sha

A string. The SHA of the commit GitHub used for the called workflow.

=back

=head1 SEE ALSO

=over 4

=item * Reusing workflows

L<https://docs.github.com/en/actions/sharing-automations/reusing-workflows>

=item * L<Ghojo::Type::Repository::Workflow::Run>

=item * GitHub's OpenAPI description of the REST API, which defines the C<referenced-workflow> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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

__DATA__
{
  "path": "octocat/Hello-World/.github/workflows/deploy.yml@main",
  "sha": "86e8bc9ecf7d38b1ed2d2cfb8eb87ba9b35b01db",
  "ref": "refs/heads/main"
}
