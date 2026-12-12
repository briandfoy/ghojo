package Ghojo::Type::App;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Enterprise;
use Ghojo::Type::User;

sub _accepts ( $class ) {
	qw(
		client_id
		created_at
		description
		events
		external_url
		html_url
		id
		installations_count
		name
		node_id
		owner
		permissions
		slug
		updated_at
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		description
		events
		external_url
		html_url
		id
		name
		node_id
		owner
		permissions
		updated_at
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

Ghojo::Type::App - a GitHub App

=head1 SYNOPSIS

	use Ghojo::Type::App;

	my $app = Ghojo::Type::App->new( {
		id           => 37,
		slug         => 'probot-owners',
		node_id      => 'MDExOkludGVncmF0aW9uMQ==',
		owner        => { login => 'github', id => 1, type => 'Organization' },
		name         => 'Probot Owners',
		description  => 'The description of the app.',
		external_url => 'https://example.com',
		html_url     => 'https://github.com/apps/super-ci',
		created_at   => '2017-07-08T16:18:44-04:00',
		updated_at   => '2017-07-08T16:18:44-04:00',
		permissions  => { issues => 'read', deployments => 'write' },
		events       => [ 'label', 'deployment' ],
		} );

	say $app->name;          # Probot Owners
	say $app->owner->login;  # github

=head1 DESCRIPTION

This represents a GitHub App. Getting the app the token authenticates
as with C</app>, or any app with C</apps/{app_slug}>, returns one of
these. Getting, adding, setting, or removing the apps that may push to
a protected branch with
C</repos/{owner}/{repo}/branches/{branch}/protection/restrictions/apps>
returns a list of these.

It comes from these API schemas:

=over 4

=item * C<integration>

=item * C<nullable-integration>

=back

=over 4

=item * new( HASH_REF )

Create a new app from HASH_REF, an app as GitHub sends it. The
C<owner> becomes a L<Ghojo::Type::User> if it has a C<login>, and a
L<Ghojo::Type::Enterprise> if it does not. It warns about each key that
is not an app field and leaves it out. If HASH_REF does not have one
of C<created_at>, C<description>, C<events>, C<external_url>,
C<html_url>, C<id>, C<name>, C<node_id>, C<owner>, C<permissions>, or
C<updated_at>, it warns and returns nothing.

=cut

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	if( defined $data{owner} ) {
		$data{owner} = exists $data{owner}{login}
			? Ghojo::Type::User->new( $data{owner} )
			: Ghojo::Type::Enterprise->new( $data{owner} );
		}

	$class->SUPER::new( \%data );
	}

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * client_id

A string. The app's OAuth client ID, such as C<Iv1.25b5d1e65ffc4022>.

=item * created_at

A timestamp string. When the app was made.

=item * description

A string, or C<undef>. What the app does.

=item * events

An array reference of strings. The webhook events the app gets, such
as C<label> and C<deployment>. It leaves out the global events
C<installation_target>, C<security_advisory>, and C<meta>.

=item * external_url

A URL. The app's home page.

=item * html_url

A URL. The app's page on GitHub, such as
C<https://github.com/apps/super-ci>.

=item * id

An integer. The app's ID.

=item * installations_count

An integer. The number of installations of the app. GitHub sends it
only when the app asks about itself.

=item * name

A string. The app's name, such as C<Probot Owners>.

=item * node_id

A string. The app's GraphQL node ID.

=item * owner

A L<Ghojo::Type::User> or a L<Ghojo::Type::Enterprise>. The account
that owns the app.

=item * permissions

A hash reference. The app's permissions, with a key for each
permission (such as C<issues> or C<contents>) and a value such as
C<read> or C<write>.

=item * slug

A string. The app's slug name, such as C<probot-owners>.

=item * updated_at

A timestamp string. When the app last changed.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for GitHub Apps

L<https://docs.github.com/en/rest/apps/apps?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<integration> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
