#!perl

=encoding utf8

=head1 NAME

codeowners_errors.t - test Ghojo::Type::Repository::CodeownersErrors

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CodeownersErrors>, which
holds the errors in a repository's CODEOWNERS file.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CodeownersErrors';

my %codeowners = (
	errors => [
		{
		line       => 7,
		column     => 3,
		source     => '* user',
		kind       => 'Invalid owner',
		suggestion => undef,
		message    => "Invalid owner on line 7:\n\n  * user\n    ^",
		path       => '.github/CODEOWNERS',
		},
		],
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
	my $object = $class->new( { %codeowners } );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ 'errors' ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<errors>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <errors>/, 'warning names errors';

	@warnings = ();
	my $missing = $class->new( { } );
	ok ! defined $missing, 'missing errors returns nothing';
	is scalar @warnings, 1, 'missing errors warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

The errors are plain hash references, and a file with no errors has an
empty list.

=cut

subtest 'fields' => sub {
	my $object = $class->new( { %codeowners } );
	is ref $object->errors, 'ARRAY', 'errors is an array reference';
	is scalar $object->errors->@*, 1, 'one error';

	my $error = $object->errors->[0];
	is ref $error, 'HASH', 'an error is a plain hash';
	is $error->{line}, 7, 'line';
	is $error->{column}, 3, 'column';
	is $error->{source}, '* user', 'source';
	is $error->{kind}, 'Invalid owner', 'kind';
	ok ! defined $error->{suggestion}, 'suggestion is undef';
	is $error->{message}, "Invalid owner on line 7:\n\n  * user\n    ^", 'message';
	is $error->{path}, '.github/CODEOWNERS', 'path';

	my $clean = $class->new( { errors => [] } );
	isa_ok $clean, $class, 'no errors';
	is_deeply $clean->errors, [], 'errors can be empty';
	};

=item * unknown keys

A key that is not one of its fields is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { errors => [], bogus => 1 } );
	is_deeply [ keys $object->%* ], [ 'errors' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CodeownersErrors>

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
