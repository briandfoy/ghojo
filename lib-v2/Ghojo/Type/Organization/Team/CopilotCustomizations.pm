package Ghojo::Type::Organization::Team::CopilotCustomizations;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		extraKnownMarketplaces
		pluginAssignments
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Organization::Team::CopilotCustomizations - a team's Copilot customization document

=head1 SYNOPSIS

	use Ghojo::Type::Organization::Team::CopilotCustomizations;

	my $customizations = Ghojo::Type::Organization::Team::CopilotCustomizations->new( {
		pluginAssignments => {
			'code-review@acme-marketplace' => { state => 'defaultEnabled' },
			},
		} );

	say join "\n", keys $customizations->pluginAssignments->%*;

=head1 DESCRIPTION

This represents the GitHub-managed Copilot customization document for
an organization team: the plugins assigned to the team and the extra
plugin marketplaces it can use.

GitHub sends it from C</orgs/{org}/teams/{team_slug}/copilot/customizations>,
when you get the document or replace it. After a replacement, it is the
document you sent.

It comes from these API schemas:

=over 4

=item * inline response of C<copilot/get-copilot-team-customizations>

=item * inline response of C<copilot/set-copilot-team-customizations>

=back

=over 4

=item * new( HASH_REF )

Create a new customization document from HASH_REF, a customization
document as GitHub sends it. It warns about each key that is not a
customization document field and leaves it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * extraKnownMarketplaces

A hash reference. The additional plugin marketplaces available to the
team, keyed by marketplace name. Each value is a hash reference that
describes the marketplace, such as
C<< { source => { source => 'github', repo => 'acme/copilot-marketplace' } } >>.

=item * pluginAssignments

A hash reference. The plugins assigned to the team, keyed by
C<PLUGIN@MARKETPLACE>. Each value is a hash reference with a C<state>,
which is C<defaultEnabled>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for Copilot team customizations

L<https://docs.github.com/en/rest/copilot/copilot-team-customizations?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the inline responses of C<copilot/get-copilot-team-customizations> and C<copilot/set-copilot-team-customizations> in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
