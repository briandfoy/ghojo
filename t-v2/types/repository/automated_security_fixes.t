#!perl

=encoding utf8

=head1 NAME

automated_security_fixes.t - test Ghojo::Type::Repository::AutomatedSecurityFixes

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::AutomatedSecurityFixes>,
which says whether a repository has Dependabot security updates.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::AutomatedSecurityFixes';

my %fixes = (
	enabled => true,
	paused  => false,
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
	my $object = $class->new( { %fixes } );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ qw(enabled paused) ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<paused>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <enabled>/, 'warning names enabled';

	@warnings = ();
	my $missing = $class->new( { enabled => true } );
	ok ! defined $missing, 'missing paused returns nothing';
	is scalar @warnings, 1, 'missing paused warns once';
	like $warnings[0], qr/\Q$class\E is missing required key <paused>/, 'warning names the class and paused';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $object = $class->new( { %fixes } );
	ok $object->enabled, 'enabled';
	ok ! $object->paused, 'paused';
	};

=item * unknown keys

A key that is not one of its fields is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { %fixes, bogus => 1 } );
	is_deeply [ sort keys $object->%* ], [ qw(enabled paused) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::AutomatedSecurityFixes>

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
