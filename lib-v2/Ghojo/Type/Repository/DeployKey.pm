package Ghojo::Type::Repository::DeployKey;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		added_by
		created_at
		enabled
		id
		key
		last_used
		read_only
		title
		url
		verified
		);
	}

sub _required ( $class ) {
	qw(
		created_at
		id
		key
		read_only
		title
		url
		verified
		);
	}

sub _datetime_fields ( $class ) { qw(created_at last_used) }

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

Ghojo::Type::Repository::DeployKey - an SSH key with access to one repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::DeployKey;

	my $deploy_key = Ghojo::Type::Repository::DeployKey->new( $hash_from_json );

	say $deploy_key->title;      # octocat@octomac
	say $deploy_key->read_only;  # 1

=head1 DESCRIPTION

This represents a deploy key, an SSH key that can read, and perhaps
write, one repository. Getting or adding a key under
C</repos/{owner}/{repo}/keys> returns one of these, and listing a
repository's deploy keys returns a list of them.

It comes from these API schemas:

=over 4

=item * C<deploy-key>

=back

=over 4

=item * new( HASH_REF )

Create a new deploy key from HASH_REF, a deploy key as GitHub sends
it. It warns about each key that is not a deploy key field and leaves
it out. The timestamps come back as L<Ghojo::Type::Value::DateTime>
objects. If HASH_REF does not have one of C<created_at>, C<id>,
C<key>, C<read_only>, C<title>, C<url>, or C<verified>, it warns and
returns nothing. A field that is C<undef> stays C<undef>.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * added_by

A string, or C<undef>. The login of the user who added the key, such
as C<octocat>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the key was added.

=item * enabled

A boolean. Whether the key can be used.

=item * id

An integer. The ID of the key.

=item * key

A string. The public key, such as C<ssh-rsa AAA...>.

=item * last_used

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the key was last
used.

=item * read_only

A boolean. Whether the key can only read the repository.

=item * title

A string. The name of the key, such as C<octocat@octomac>.

=item * url

A URL. The API address of the key.

=item * verified

A boolean. Whether GitHub verified the key.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for deploy keys

L<https://docs.github.com/en/rest/deploy-keys/deploy-keys?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<deploy-key> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
