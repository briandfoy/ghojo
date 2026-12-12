#!perl

=encoding utf8

=head1 NAME

status.t - test Ghojo::Type::Repository::Pages::Deployment::Status

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Pages::Deployment::Status>,
which holds the status of a GitHub Pages deployment.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Pages::Deployment::Status';

my %full = (
	status => 'succeed',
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $status = $class->new( { %full } );
	isa_ok $status, $class;
	is_deeply [ sort keys $status->%* ], [ sort keys %full ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and a field not sent is
undefined.

=cut

subtest 'fields' => sub {
	my $status = $class->new( { %full } );
	is $status->status, 'succeed', 'status';

	my $in_progress = $class->new( { status => 'deployment_in_progress' } );
	is $in_progress->status, 'deployment_in_progress', 'another status';

	my $empty = $class->new( {} );
	ok ! defined $empty->status, 'status not sent is undefined';
	};

=item * unknown keys

A key that is not a deployment status field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $status = $class->new( { status => 'succeed', bogus => 1 } );
	is_deeply [ keys $status->%* ], [ 'status' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Pages::Deployment::Status>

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
