package Ghojo::Type::Project::Field;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		configuration
		created_at
		data_type
		id
		issue_field_id
		name
		node_id
		options
		project_url
		updated_at
		);
	}

=encoding utf8

=head1 NAME

Ghojo::Type::Project::Field - a field in a project

=head1 SYNOPSIS

=head1 DESCRIPTION

This is a stub.

It comes from these API schemas:

=over 4

=item * C<projects-v2-field>

=back

=head2 Fields

Each field is a method that returns its value.

=over 4

=item * configuration

An object. Configuration for iteration fields.

=item * created_at

A timestamp. The time when the field was created.

=item * data_type

One of C<assignees>, C<linked_pull_requests>, C<reviewers>, C<labels>, C<milestone>, C<repository>, C<title>, C<text>, C<single_select>, C<number>, C<date>, C<iteration>, C<issue_type>, C<parent_issue>, C<sub_issues_progress>. The field's data type.

=item * id

An integer. The unique identifier of the field.

=item * issue_field_id

An integer. The ID of the issue field.

=item * name

A string. The name of the field.

=item * node_id

A string. The node ID of the field.

=item * options

A list of object. The options available for single select fields.

=item * project_url

A string. The API URL of the project that contains the field.

=item * updated_at

A timestamp. The time when the field was last updated.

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
