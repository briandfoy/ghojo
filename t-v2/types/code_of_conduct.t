#!perl

=encoding utf8

=head1 NAME

code_of_conduct.t - test Ghojo::Type::CodeOfConduct

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CodeOfConduct>, which holds a code of
conduct.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CodeOfConduct';

my %listed = (
	key      => 'contributor_covenant',
	name     => 'Contributor Covenant',
	url      => 'https://api.github.com/codes_of_conduct/contributor_covenant',
	html_url => 'https://www.contributor-covenant.org/version/2/0/code_of_conduct/',
	);

my %full = (
	%listed,
	body => "# Contributor Covenant Code of Conduct\n\n## Our Pledge\n",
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

The object keeps every field it is given, as a code of conduct in a
list and as one code of conduct, and has no fields when it is given
nothing.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ listed => \%listed ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $code = $class->new( { $hash->%* } );
		isa_ok $code, $class, $name;
		is_deeply [ sort keys $code->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and a code of conduct in
a list has no body.

=cut

subtest 'fields' => sub {
	my $full = $class->new( { %full } );
	is $full->key, 'contributor_covenant', 'key';
	is $full->name, 'Contributor Covenant', 'name';
	is $full->url, 'https://api.github.com/codes_of_conduct/contributor_covenant', 'url';
	is $full->html_url, 'https://www.contributor-covenant.org/version/2/0/code_of_conduct/', 'html_url';
	is $full->body, "# Contributor Covenant Code of Conduct\n\n## Our Pledge\n", 'body';

	my $listed = $class->new( { %listed } );
	ok ! defined $listed->body, 'listed has no body';

	my $no_page = $class->new( { %listed, html_url => undef } );
	ok ! defined $no_page->html_url, 'undefined html_url stays undefined';
	};

=item * unknown keys

A key that is not a code of conduct field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $code = $class->new( { key => 'contributor_covenant', bogus => 1 } );
	is_deeply [ keys $code->%* ], [ 'key' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CodeOfConduct>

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
