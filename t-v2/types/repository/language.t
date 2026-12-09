#!perl

=encoding utf8

=head1 NAME

language.t - test Ghojo::Type::Repository::Language

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Language>, which holds the
languages GitHub detected in a repository and their byte counts.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Language';

my %counts = ( C => 78769, Python => 7769 );

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has its methods.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new count_for has_language languages) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every language it is given, and has no languages when
it is given nothing.

=cut

subtest 'new' => sub {
	my $languages = $class->new( { %counts } );
	isa_ok( $languages, $class );
	is_deeply( [ sort keys $languages->%* ], [ qw(C Python) ], 'keeps every language' );

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ $empty->languages ], [], 'no argument has no languages' );
	};

=item * count_for

C<count_for> finds a language's count in any case, and returns C<undef>
without a warning for a missing language.

=cut

subtest 'count_for' => sub {
	my $languages = $class->new( { %counts } );
	is( $languages->count_for( 'Python' ), 7769, 'same case' );
	is( $languages->count_for( 'python' ), 7769, 'lower case' );
	is( $languages->count_for( 'PYTHON' ), 7769, 'upper case' );

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok( ! defined $languages->count_for( 'Perl' ), 'missing language is undef' );
	is( scalar @warnings, 0, 'missing language does not warn' );
	};

=item * has_language

C<has_language> reports whether the object has a language, in any case.

=cut

subtest 'has_language' => sub {
	my $languages = $class->new( { %counts } );
	ok( $languages->has_language( 'Python' ), 'same case' );
	ok( $languages->has_language( 'python' ), 'lower case' );
	ok( $languages->has_language( 'c' ),      'single letter, lower case' );
	ok( ! $languages->has_language( 'Perl' ), 'missing language' );
	};

=item * languages

C<languages> lists the languages sorted without regard to case.

=cut

subtest 'languages' => sub {
	my $languages = $class->new( { Perl => 3, awk => 2, C => 1 } );
	is_deeply( [ $languages->languages ], [ qw(awk C Perl) ], 'sorted without regard to case' );
	};

=item * no fixed fields

The language names are the keys, so there is no fixed list of fields.

=cut

subtest 'no fixed fields' => sub {
	is_deeply( [ $class->_accepts ], [], 'accepts no fixed fields' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Language>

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
