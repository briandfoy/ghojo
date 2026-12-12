#!perl

=encoding utf8

=head1 NAME

workflow_access.t - test Ghojo::Type::Repository::WorkflowAccess

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::WorkflowAccess>, which
holds how workflows outside a repository may use its actions.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::WorkflowAccess';

my %access = (
	access_level => 'organization',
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
	my $access = $class->new( { %access } );
	isa_ok $access, $class;
	is_deeply [ sort keys $access->%* ], [ 'access_level' ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<access_level>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <access_level>/, 'warning names access_level';

	@warnings = ();
	my $missing = $class->new( { } );
	ok ! defined $missing, 'missing access_level returns nothing';
	is scalar @warnings, 1, 'missing access_level warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $access = $class->new( { %access } );
	is $access->access_level, 'organization', 'access_level';

	my $none = $class->new( { access_level => 'none' } );
	is $none->access_level, 'none', 'another access_level';
	};

=item * unknown keys

A key that is not a workflow access field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $access = $class->new( { %access, bogus => 1 } );
	is_deeply [ keys $access->%* ], [ 'access_level' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::WorkflowAccess>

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
