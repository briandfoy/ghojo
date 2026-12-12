package Ghojo::Type::Repository::Autolink;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

sub _accepts ( $class ) {
	qw(
		id
		is_alphanumeric
		key_prefix
		updated_at
		url_template
		);
	}

sub _required ( $class ) {
	qw(
		id
		is_alphanumeric
		key_prefix
		url_template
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

Ghojo::Type::Repository::Autolink - an autolink reference in a repository

=head1 SYNOPSIS

	use Ghojo::Type::Repository::Autolink;

	my $autolink = Ghojo::Type::Repository::Autolink->new( {
		id              => 3,
		key_prefix      => 'TICKET-',
		url_template    => 'https://example.com/TICKET?query=<num>',
		is_alphanumeric => true,
		} );

	say $autolink->key_prefix;    # TICKET-
	say $autolink->url_template;  # https://example.com/TICKET?query=<num>

=head1 DESCRIPTION

This represents an autolink reference: a rule that turns text such as
C<TICKET-123> in a repository's issues, pull requests, and commit
messages into a link to another site. Getting or creating an autolink
with C</repos/{owner}/{repo}/autolinks/{autolink_id}> or
C</repos/{owner}/{repo}/autolinks> returns one of these, and listing a
repository's autolinks returns a list of them.

It comes from these API schemas:

=over 4

=item * C<autolink>

=back

=over 4

=item * new( HASH_REF )

Create a new autolink from HASH_REF, an autolink as GitHub sends it.
It warns about each key that is not an autolink field and leaves it
out. If HASH_REF does not have one of C<id>, C<is_alphanumeric>,
C<key_prefix>, or C<url_template>, it warns and returns nothing.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * id

An integer. The ID of the autolink.

=item * is_alphanumeric

A boolean. Whether the part of the reference after C<key_prefix> may
have letters as well as digits. If false, it matches only digits.

=item * key_prefix

A string. The text that starts a reference, such as C<TICKET->.

=item * updated_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the autolink last
changed.

=item * url_template

A string. The URL a reference links to, with C<< <num> >> where the
part of the reference after C<key_prefix> goes, such as
C<< https://example.com/TICKET?query=<num> >>.

=back

=head1 SEE ALSO

=over 4

=item * Configuring autolinks to reference external resources

L<https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/managing-repository-settings/configuring-autolinks-to-reference-external-resources>

=item * The REST endpoints for autolinks

L<https://docs.github.com/en/rest/repos/autolinks?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<autolink> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
