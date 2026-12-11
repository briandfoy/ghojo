#!perl

=encoding utf8

=head1 NAME

mark_as_read_result.t - test Ghojo::Type::User::Notification::MarkAsReadResult

=head1 DESCRIPTION

These tests check
L<Ghojo::Type::User::Notification::MarkAsReadResult>, which holds what
GitHub says when it marks notifications as read in the background.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::User::Notification::MarkAsReadResult';

my $message = "Unread notifications couldn't be marked in a single request. Notifications are being marked as read in the background.";

my %result = (
	message => $message,
	url     => 'https://api.github.com/repos/octocat/Hello-World/notifications',
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every result field it is given, and has no fields
when it is given nothing.

=cut

subtest 'new' => sub {
	my $result = $class->new( { %result } );
	isa_ok $result, $class;
	is_deeply [ sort keys $result->%* ], [ qw(message url) ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $result = $class->new( { %result } );
	is $result->message, $message, 'message';
	is $result->url,     'https://api.github.com/repos/octocat/Hello-World/notifications', 'url';
	};

=item * unknown keys

A key that is not a result field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $result = $class->new( { message => $message, bogus => 1 } );
	is_deeply [ keys $result->%* ], [ 'message' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::User::Notification::MarkAsReadResult>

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
