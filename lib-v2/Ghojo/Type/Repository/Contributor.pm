package Ghojo::Type::Repository::Contributor;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		avatar_url
		contributions
		email
		events_url
		followers_url
		following_url
		gists_url
		gravatar_id
		html_url
		id
		login
		name
		node_id
		organizations_url
		received_events_url
		repos_url
		site_admin
		starred_url
		subscriptions_url
		type
		url
		user_view_type
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::Contributor - a contributor to a repository

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<contributor>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * avatar_url

A URL.

=item * contributions

An integer.

=item * email

A string.

=item * events_url

A string.

=item * followers_url

A URL.

=item * following_url

A string.

=item * gists_url

A string.

=item * gravatar_id

A string.

=item * html_url

A URL.

=item * id

An integer.

=item * login

A string.

=item * name

A string.

=item * node_id

A string.

=item * organizations_url

A URL.

=item * received_events_url

A URL.

=item * repos_url

A URL.

=item * site_admin

A boolean.

=item * starred_url

A string.

=item * subscriptions_url

A URL.

=item * type

A string.

=item * url

A URL.

=item * user_view_type

A string.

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
