package Ghojo::Type::Repository::CommunityProfile;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		content_reports_enabled
		description
		documentation
		files
		health_percentage
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		description
		documentation
		files
		health_percentage
		updated_at
		);
	}

sub _datetime_fields ( $class ) { qw(updated_at) }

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

Ghojo::Type::Repository::CommunityProfile - a repository's community health metrics

=head1 SYNOPSIS

	use Ghojo::Type::Repository::CommunityProfile;

	my $profile = Ghojo::Type::Repository::CommunityProfile->new( $hash_from_json );

	say $profile->health_percentage;               # 100
	say $profile->files->{readme}{html_url} // 'no README';

=head1 DESCRIPTION

This represents a repository's community profile: a health percentage
and which of the recommended community files, such as a README, a
license, and a code of conduct, the repository has. Getting the
profile with C</repos/{owner}/{repo}/community/profile> returns one of
these.

It comes from these API schemas:

=over 4

=item * C<community-profile>

=back

=over 4

=item * new( HASH_REF )

Create a new community profile from HASH_REF, a community profile as
GitHub sends it. It warns about each key that is not a community
profile field and leaves it out. C<updated_at> comes back as a
L<Ghojo::Type::Value::DateTime>. A field that is C<undef> stays
C<undef>. HASH_REF itself is not changed.

If HASH_REF does not have one of C<description>, C<documentation>,
C<files>, C<health_percentage>, or C<updated_at>, it warns and returns
nothing. Those keys may be C<undef> where GitHub allows it.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * content_reports_enabled

A boolean. Whether people can report content in the repository.

=item * description

A string, or C<undef>. The repository's description.

=item * documentation

A string, or C<undef>. The URL of the repository's documentation.

=item * files

A hash reference of the community files, with the keys
C<code_of_conduct>, C<code_of_conduct_file>, C<license>,
C<contributing>, C<readme>, C<issue_template>, and
C<pull_request_template>. Each value is C<undef> when the repository
does not have that file, and otherwise a plain hash reference:

=over 4

=item * C<code_of_conduct> has the keys C<url>, C<key>, C<name>, and C<html_url>

=item * C<license> has the keys C<key>, C<name>, C<url>, C<spdx_id>, C<node_id>, and C<html_url>

=item * each of the others has the keys C<url> and C<html_url>

=back

=item * health_percentage

An integer. The percentage of the recommended community files the
repository has.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the profile last
changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for community metrics

L<https://docs.github.com/en/rest/metrics/community?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<community-profile> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
