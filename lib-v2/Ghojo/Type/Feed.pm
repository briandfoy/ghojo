package Ghojo::Type::Feed;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		_links
		current_user_actor_url
		current_user_organization_url
		current_user_organization_urls
		current_user_public_url
		current_user_url
		repository_discussions_category_url
		repository_discussions_url
		security_advisories_url
		timeline_url
		user_url
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Feed - the Atom feeds available to the user

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<feed>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * _links

An object.

=item * current_user_actor_url

A string.

=item * current_user_organization_url

A string.

=item * current_user_organization_urls

A list of URL.

=item * current_user_public_url

A string.

=item * current_user_url

A string.

=item * repository_discussions_category_url

A string. A feed of discussions for a given repository and category.

=item * repository_discussions_url

A string. A feed of discussions for a given repository.

=item * security_advisories_url

A string.

=item * timeline_url

A string.

=item * user_url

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
