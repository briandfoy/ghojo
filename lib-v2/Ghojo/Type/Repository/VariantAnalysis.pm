package Ghojo::Type::Repository::VariantAnalysis;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		actions_workflow_run_id
		actor
		completed_at
		controller_repo
		created_at
		failure_reason
		id
		query_language
		query_pack_url
		scanned_repositories
		skipped_repositories
		status
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		actor
		controller_repo
		id
		query_language
		query_pack_url
		status
		);
	}

sub _user_fields ( $class ) { qw(actor) }

sub _repository_fields ( $class ) { qw(controller_repo) }

sub _datetime_fields ( $class ) { qw(completed_at created_at updated_at) }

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

Ghojo::Type::Repository::VariantAnalysis - a CodeQL variant analysis run

=head1 SYNOPSIS

	use Ghojo::Type::Repository::VariantAnalysis;

	my $analysis = Ghojo::Type::Repository::VariantAnalysis->new( {
		id              => 1,
		controller_repo => { id => 1296269, full_name => 'octocat/Hello-World' },
		actor           => { id => 1, login => 'octocat' },
		query_language  => 'python',
		query_pack_url  => 'https://www.example.com',
		status          => 'in_progress',
		} );

	say $analysis->query_language;  # python
	say $analysis->status;          # in_progress

=head1 DESCRIPTION

This represents a run of a CodeQL query against one or more
repositories, which GitHub calls a variant analysis. Starting one with
C</repos/{owner}/{repo}/code-scanning/codeql/variant-analyses> returns
one of these.

It comes from these API schemas:

=over 4

=item * C<code-scanning-variant-analysis>

=back

=over 4

=item * new( HASH_REF )

Create a new variant analysis from HASH_REF, a variant analysis as
GitHub sends it. It warns about each key that is not a variant
analysis field and leaves it out. If HASH_REF does not have one of
C<id>, C<controller_repo>, C<actor>, C<query_language>,
C<query_pack_url>, or C<status>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actions_workflow_run_id

An integer. The GitHub Actions workflow run that runs the analysis.
Only once that run has started.

=item * actor

A L<Ghojo::Type::User>. The user who started the analysis.

=item * completed_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the analysis
finished, or C<undef> if it has not finished.

=item * controller_repo

A L<Ghojo::Type::Repository>. The repository that runs the analysis.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the analysis was created.

=item * failure_reason

One of C<no_repos_queried>, C<actions_workflow_run_failed>, or
C<internal_error>. Why the analysis failed. Only when it failed.

=item * id

An integer. The variant analysis's ID.

=item * query_language

One of C<actions>, C<cpp>, C<csharp>, C<go>, C<java>, C<javascript>,
C<python>, C<ruby>, C<rust>, or C<swift>. The language of the query.

=item * query_pack_url

A URL. Where to download the query pack.

=item * scanned_repositories

An array reference of hash references, one for each repository the
analysis looked at. Each has the keys C<repository> (a hash reference
with C<id>, C<name>, C<full_name>, C<private>, C<stargazers_count>, and
C<updated_at>), C<analysis_status> (one of C<pending>, C<in_progress>,
C<succeeded>, C<failed>, C<canceled>, or C<timed_out>), and, for a
successful analysis, C<result_count> and C<artifact_size_in_bytes>, or,
for a failed one, C<failure_message>.

=item * skipped_repositories

A hash reference of the repositories the analysis skipped, sorted by
why. Only for the user who started the analysis. Its keys are
C<access_mismatch_repos>, C<no_codeql_db_repos>, and
C<over_limit_repos>, each a hash reference with C<repository_count> and
C<repositories> (an array reference of repositories shaped like the
ones in C<scanned_repositories>), and C<not_found_repos>, a hash
reference with C<repository_count> and C<repository_full_names> (an
array reference of names such as C<octo-org/octo-repo4>). A list may
not hold every skipped repository.

=item * status

One of C<in_progress>, C<succeeded>, C<failed>, or C<cancelled>. The
state of the analysis.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>. When the analysis last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for CodeQL variant analyses

L<https://docs.github.com/en/rest/code-scanning/code-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning-variant-analysis> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
