package Ghojo::Type::Repository::ConcurrencyGroup;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		group_members
		group_name
		group_url
		total_count
		);
	}

sub _required ( $class ) { $class->_accepts }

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

Ghojo::Type::Repository::ConcurrencyGroup - a concurrency group in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::ConcurrencyGroup;

	my $group = Ghojo::Type::Repository::ConcurrencyGroup->new( {
		group_name    => 'deploy-production',
		group_url     => 'https://api.github.com/repos/octocat/hello-world/actions/concurrency_groups/deploy-production',
		total_count   => 1,
		group_members => [
			{
			run_id       => 30433642,
			run_name     => 'Deploy',
			run_url      => 'https://api.github.com/repos/octocat/hello-world/actions/runs/30433642',
			run_html_url => 'https://github.com/octocat/hello-world/actions/runs/30433642',
			status       => 'in_progress',
			},
			],
		} );

	say $group->group_name;   # deploy-production
	say $group->total_count;  # 1

=head1 DESCRIPTION

This represents a GitHub Actions concurrency group in a repository,
with the workflow runs and jobs that hold the group's lease or wait
for it. Getting a concurrency group with
C</repos/{owner}/{repo}/actions/concurrency_groups/{concurrency_group_name}>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<concurrency-group>

=back

=over 4

=item * new( HASH_REF )

Create a new concurrency group from HASH_REF, a concurrency group as
GitHub sends it. It warns about each key that is not a concurrency
group field and leaves it out. If HASH_REF does not have one of
C<group_members>, C<group_name>, C<group_url>, or C<total_count>, it
warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * group_members

An array reference of hash references, one for each run or job that
holds the lease or waits for it. Each has the keys C<run_id>,
C<run_name>, C<run_url>, C<run_html_url>, and C<status> (C<in_progress>
for the holder, C<pending> for one that waits). A job-level lease also
has C<job_id>, C<job_name>, C<job_url>, and C<job_html_url>. The URLs
may be C<undef>.

=item * group_name

A string. The name of the concurrency group, such as
C<deploy-production>.

=item * group_url

A URL. The API URL of the concurrency group.

=item * total_count

An integer. The number of runs and jobs in the group.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for concurrency groups

L<https://docs.github.com/en/rest/actions/concurrency-groups?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<concurrency-group> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
