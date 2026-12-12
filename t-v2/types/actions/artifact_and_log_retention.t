#!perl

=encoding utf8

=head1 NAME

artifact_and_log_retention.t - test Ghojo::Type::Actions::ArtifactAndLogRetention

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Actions::ArtifactAndLogRetention>,
which holds how long GitHub Actions keeps artifacts and logs.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Actions::ArtifactAndLogRetention';

my %retention = (
	days                 => 60,
	maximum_allowed_days => 90,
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
	my $retention = $class->new( { %retention } );
	isa_ok $retention, $class;
	is_deeply [ sort keys $retention->%* ], [ qw(days maximum_allowed_days) ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<maximum_allowed_days>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <days>/, 'warning names days';

	@warnings = ();
	my $missing = $class->new( { days => 60 } );
	ok ! defined $missing, 'missing maximum_allowed_days returns nothing';
	is scalar @warnings, 1, 'missing maximum_allowed_days warns once';
	like $warnings[0], qr/missing required key <maximum_allowed_days>/, 'warning names maximum_allowed_days';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $retention = $class->new( { %retention } );
	is $retention->days, 60, 'days';
	is $retention->maximum_allowed_days, 90, 'maximum_allowed_days';
	};

=item * unknown keys

A key that is not a retention field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $retention = $class->new( { %retention, bogus => 1 } );
	is_deeply [ sort keys $retention->%* ], [ qw(days maximum_allowed_days) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Actions::ArtifactAndLogRetention>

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
