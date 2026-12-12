#!perl

=encoding utf8

=head1 NAME

limits.t - test Ghojo::Type::Organization::HostedRunner::Limits

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::HostedRunner::Limits>,
which holds an organization's limits for GitHub-hosted runners.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::HostedRunner::Limits';

my %required = (
	public_ips => { maximum => 50, current_usage => 17 },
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $limits = $class->new( { %required } );
	isa_ok $limits, $class;
	is_deeply [ sort keys $limits->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value, and C<public_ips> is a
hash reference.

=cut

subtest 'fields' => sub {
	my $limits = $class->new( { %required } );
	is ref $limits->public_ips, ref {}, 'public_ips is a hash reference';
	is $limits->public_ips->{maximum}, 50, 'public_ips maximum';
	is $limits->public_ips->{current_usage}, 17, 'public_ips current_usage';
	};

=item * missing required fields

Without C<public_ips>, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new( {} ), 'no object without public_ips';
	is scalar @warnings, 1, 'warns once without public_ips';
	like $warnings[0], qr/missing required key <public_ips>/, 'warning names public_ips';

	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a limits field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $limits = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $limits->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::HostedRunner::Limits>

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
