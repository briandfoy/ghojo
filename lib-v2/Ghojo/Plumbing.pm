package Ghojo::Plumbing;
use v5.40;

=encoding utf8

=head1 NAME

Ghojo::Plumbing - the GitHub API version and the plumbing sections

=head1 SYNOPSIS

	use Ghojo::Plumbing;

	say Ghojo::Plumbing->api_version;  # 2026-03-10

	foreach my $section ( Ghojo::Plumbing->sections ) {
		say "Ghojo::Plumbing::$section";
		}

=head1 DESCRIPTION

This says which version of GitHub's REST API the plumbing describes, and
which C<Ghojo::Plumbing::> modules there are.

=head2 Methods

=over 4

=item * api_version

Returns the version of GitHub's REST API, such as C<2026-03-10>. Ghojo
sends it in the C<X-GitHub-Api-Version> header.

=cut

sub api_version ( $class ) { '2026-03-10' }

=item * sections

Returns the name of each plumbing module, without C<Ghojo::Plumbing::>.
Each one has an C<endpoints> method that returns its endpoint table.

=cut

sub sections ( $class ) {
	qw(
		Actions
		Activity
		AgentAutomations
		AgentMerge
		AgentTasks
		Agents
		ApiInsights
		Apps
		Billing
		Campaigns
		Checks
		Classroom
		CodeQuality
		CodeScanning
		CodeSecurity
		CodesOfConduct
		Codespaces
		Copilot
		CopilotSpaces
		Credentials
		Dependabot
		DependencyGraph
		Emojis
		Gists
		Git
		Gitignore
		HostedCompute
		Interactions
		Issues
		Licenses
		Markdown
		Meta
		Migrations
		Oidc
		Orgs
		Packages
		PrivateRegistries
		Projects
		PullRequestStacks
		Pulls
		RateLimit
		Reactions
		Repos
		Search
		SecretScanning
		SecurityAdvisories
		Teams
		Users
		);
	}

=back

=head1 SEE ALSO

=over 4

=item * API versions

L<https://docs.github.com/en/rest/about-the-rest-api/api-versions?apiVersion=2026-03-10>

=item * L<Ghojo::Plumbing::Actions>

=item * L<Ghojo::Plumbing::Activity>

=item * L<Ghojo::Plumbing::AgentAutomations>

=item * L<Ghojo::Plumbing::AgentMerge>

=item * L<Ghojo::Plumbing::AgentTasks>

=item * L<Ghojo::Plumbing::Agents>

=item * L<Ghojo::Plumbing::ApiInsights>

=item * L<Ghojo::Plumbing::Apps>

=item * L<Ghojo::Plumbing::Billing>

=item * L<Ghojo::Plumbing::Campaigns>

=item * L<Ghojo::Plumbing::Checks>

=item * L<Ghojo::Plumbing::Classroom>

=item * L<Ghojo::Plumbing::CodeQuality>

=item * L<Ghojo::Plumbing::CodeScanning>

=item * L<Ghojo::Plumbing::CodeSecurity>

=item * L<Ghojo::Plumbing::CodesOfConduct>

=item * L<Ghojo::Plumbing::Codespaces>

=item * L<Ghojo::Plumbing::Copilot>

=item * L<Ghojo::Plumbing::CopilotSpaces>

=item * L<Ghojo::Plumbing::Credentials>

=item * L<Ghojo::Plumbing::Dependabot>

=item * L<Ghojo::Plumbing::DependencyGraph>

=item * L<Ghojo::Plumbing::Emojis>

=item * L<Ghojo::Plumbing::Gists>

=item * L<Ghojo::Plumbing::Git>

=item * L<Ghojo::Plumbing::Gitignore>

=item * L<Ghojo::Plumbing::HostedCompute>

=item * L<Ghojo::Plumbing::Interactions>

=item * L<Ghojo::Plumbing::Issues>

=item * L<Ghojo::Plumbing::Licenses>

=item * L<Ghojo::Plumbing::Markdown>

=item * L<Ghojo::Plumbing::Meta>

=item * L<Ghojo::Plumbing::Migrations>

=item * L<Ghojo::Plumbing::Oidc>

=item * L<Ghojo::Plumbing::Orgs>

=item * L<Ghojo::Plumbing::Packages>

=item * L<Ghojo::Plumbing::PrivateRegistries>

=item * L<Ghojo::Plumbing::Projects>

=item * L<Ghojo::Plumbing::PullRequestStacks>

=item * L<Ghojo::Plumbing::Pulls>

=item * L<Ghojo::Plumbing::RateLimit>

=item * L<Ghojo::Plumbing::Reactions>

=item * L<Ghojo::Plumbing::Repos>

=item * L<Ghojo::Plumbing::Search>

=item * L<Ghojo::Plumbing::SecretScanning>

=item * L<Ghojo::Plumbing::SecurityAdvisories>

=item * L<Ghojo::Plumbing::Teams>

=item * L<Ghojo::Plumbing::Users>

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
