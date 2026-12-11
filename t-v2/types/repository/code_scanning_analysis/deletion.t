#!perl

=encoding utf8

=head1 NAME

deletion.t - test Ghojo::Type::Repository::CodeScanningAnalysis::Deletion

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CodeScanningAnalysis::Deletion>,
which holds the answer to deleting a code scanning analysis.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CodeScanningAnalysis::Deletion';

my %deletion = (
	next_analysis_url  => 'https://api.github.com/repos/octocat/hello-world/code-scanning/analyses/41',
	confirm_delete_url => 'https://api.github.com/repos/octocat/hello-world/code-scanning/analyses/41?confirm_delete',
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
	my $deletion = $class->new( { %deletion } );
	isa_ok $deletion, $class;
	is_deeply [ sort keys $deletion->%* ], [ qw(confirm_delete_url next_analysis_url) ], 'keeps every field';
	};

=item * required fields

With no argument, or without C<next_analysis_url> or
C<confirm_delete_url>, C<new> warns and returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key/, 'warning says a key is missing';

	foreach my $field ( qw(next_analysis_url confirm_delete_url) ) {
		@warnings = ();
		my %hash = %deletion;
		delete $hash{$field};
		my $missing = $class->new( { %hash } );
		ok ! defined $missing, "missing $field returns nothing";
		is scalar @warnings, 1, "missing $field warns once";
		like $warnings[0], qr/\QGhojo::Type::Repository::CodeScanningAnalysis::Deletion\E/, 'warning names the class';
		like $warnings[0], qr/missing required key <$field>/, "warning names $field";
		}
	};

=item * fields

Each field is a method that returns its value, and both are C<undef>
after deleting the last analysis in a set.

=cut

subtest 'fields' => sub {
	my $deletion = $class->new( { %deletion } );
	is $deletion->next_analysis_url, 'https://api.github.com/repos/octocat/hello-world/code-scanning/analyses/41', 'next_analysis_url';
	is $deletion->confirm_delete_url, 'https://api.github.com/repos/octocat/hello-world/code-scanning/analyses/41?confirm_delete', 'confirm_delete_url';

	my $last = $class->new( { next_analysis_url => undef, confirm_delete_url => undef } );
	isa_ok $last, $class, 'last in the set';
	ok ! defined $last->next_analysis_url, 'next_analysis_url can be undef';
	ok ! defined $last->confirm_delete_url, 'confirm_delete_url can be undef';
	};

=item * unknown keys

A key that is not an analysis deletion field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $deletion = $class->new( { %deletion, bogus => 1 } );
	is_deeply [ sort keys $deletion->%* ], [ qw(confirm_delete_url next_analysis_url) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CodeScanningAnalysis::Deletion>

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
