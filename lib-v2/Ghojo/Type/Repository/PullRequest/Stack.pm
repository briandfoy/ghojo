package Ghojo::Type::Repository::PullRequest::Stack;
use v5.40;
use parent qw(Ghojo::Type::Base);

use Carp qw(carp);

use Ghojo::Type::Repository::PullRequest;

sub new ( $class, $hash = {} ) {
	my %data = $hash->%*;

	$data{pull_requests} = [ map { Ghojo::Type::Repository::PullRequest->new( $_ ) } $data{pull_requests}->@* ]
		if defined $data{pull_requests};

	$class->SUPER::new( \%data );
	}

sub _accepts ( $class ) {
	qw(
		base
		created_at
		id
		node_id
		number
		open
		pull_requests
		url
		);
	}

sub _required ( $class ) {
	qw(
		base
		created_at
		id
		node_id
		number
		open
		pull_requests
		url
		);
	}

sub _datetime_fields ( $class ) { qw(created_at) }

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

Ghojo::Type::Repository::PullRequest::Stack - a stack of pull requests

=head1 SYNOPSIS

	use Ghojo::Type::Repository::PullRequest::Stack;

	my $stack = Ghojo::Type::Repository::PullRequest::Stack->new( {
		id            => 9876543,
		number        => 42,
		node_id       => 'S_kwDOABCDEF4AAAAA',
		url           => 'https://api.github.com/repos/octocat/hello-world/stacks/42',
		base          => { ref => 'main' },
		open          => true,
		created_at    => '2026-04-15T10:00:00Z',
		pull_requests => [ { number => 101, title => 'Add user model' } ],
		} );

	say $stack->number;                    # 42
	say $stack->pull_requests->[0]->title; # Add user model

=head1 DESCRIPTION

This represents a pull request stack, an ordered list of pull requests
in one repository where each one's base branch is the head branch of
the one below it. The bottom pull request's base is the stack's base.

Creating a stack with C</repos/{owner}/{repo}/stacks>, and adding pull
requests to one or removing pull requests from one under
C</repos/{owner}/{repo}/stacks/{stack_number}>, returns one of these.

It comes from these API schemas:

=over 4

=item * The unnamed response of C<pull-request-stacks/create>,
C<pull-request-stacks/add>, and C<pull-request-stacks/unstack>, which
has the same fields as C<pull-request-stack-minimal> but full pull
requests

=back

=over 4

=item * new( HASH_REF )

Create a new pull request stack from HASH_REF, a stack as GitHub sends
it. It warns about each key that is not a stack field and leaves it
out. If HASH_REF does not have one of C<base>, C<created_at>, C<id>,
C<node_id>, C<number>, C<open>, C<pull_requests>, or C<url>, it warns
and returns nothing.

Each of C<pull_requests> is a L<Ghojo::Type::Repository::PullRequest>,
and C<created_at> is a L<Ghojo::Type::Value::DateTime>. HASH_REF
itself is not changed.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * base

A hash reference with the key C<ref>, the name of the branch the
bottom pull request merges into, such as C<main>.

=item * created_at

A L<Ghojo::Type::Value::DateTime>. When the stack was made.

=item * id

An integer. The stack's ID.

=item * node_id

A string. The stack's GraphQL node ID.

=item * number

An integer. The number that identifies the stack in its repository,
which is the C<stack_number> in the stack endpoints.

=item * open

A boolean. Whether any pull request in the stack is open. It is false
when every one is merged or closed.

=item * pull_requests

An array reference of L<Ghojo::Type::Repository::PullRequest> objects,
from the bottom of the stack to the top. Each has C<id>, C<node_id>,
C<number>, C<title>, C<state>, C<draft>, C<merged_at>, C<url>,
C<html_url>, C<user>, C<head>, and C<base>.

=item * url

A string. The API URL of the stack.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for pull request stacks

L<https://docs.github.com/en/rest/pulls/stacks?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<pull-request-stacks/create> response in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
