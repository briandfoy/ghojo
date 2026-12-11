package Ghojo::Type::Copilot::ContentExclusionMessage;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		message
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Copilot::ContentExclusionMessage - the message after setting Copilot content exclusion rules

=head1 SYNOPSIS

	use Ghojo::Type::Copilot::ContentExclusionMessage;

	my $answer = Ghojo::Type::Copilot::ContentExclusionMessage->new( {
		message => 'Content exclusion rules updated successfully.',
		} );

	say $answer->message;  # Content exclusion rules updated successfully.

=head1 DESCRIPTION

This represents the answer GitHub gives when an organization sets its
Copilot content exclusion rules with
C</orgs/{org}/copilot/content_exclusion>: a message that says how it
went.

It comes from these API schemas:

=over 4

=item * the inline C<200> response of C<copilot/set-copilot-content-exclusion-for-organization>

=back

=over 4

=item * new( HASH_REF )

Create a new content exclusion message from HASH_REF, the answer as
GitHub sends it. It warns about each key that is not a content
exclusion message field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * message

A string. What GitHub says about the update, such as
C<Content exclusion rules updated successfully.>

=back

=head1 SEE ALSO

=over 4

=item * Excluding content from GitHub Copilot

L<https://docs.github.com/copilot/managing-copilot/configuring-and-auditing-content-exclusion/excluding-content-from-github-copilot>

=item * The REST endpoints for Copilot content exclusion management

L<https://docs.github.com/en/rest/copilot/copilot-content-exclusion-management?apiVersion=2026-03-10>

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
