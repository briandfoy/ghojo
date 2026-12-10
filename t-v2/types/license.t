#!perl

=encoding utf8

=head1 NAME

license.t - test Ghojo::Type::License

=head1 DESCRIPTION

These tests check L<Ghojo::Type::License>, which holds an open source
license or a repository's license file.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::License';

my %simple = (
	key     => 'mit',
	name    => 'MIT License',
	spdx_id => 'MIT',
	url     => 'https://api.github.com/licenses/mit',
	node_id => 'MDc6TGljZW5zZW1pdA==',
	);

my %full = (
	%simple,
	html_url       => 'http://choosealicense.com/licenses/mit/',
	description    => 'A short and simple permissive license.',
	implementation => 'Create a text file named LICENSE.',
	permissions    => [ qw(commercial-use modifications distribution private-use) ],
	conditions     => [ qw(include-copyright) ],
	limitations    => [ qw(liability warranty) ],
	body           => "MIT License\n\nCopyright (c) [year] [fullname]\n",
	featured       => true,
	);

my %content = (
	name         => 'LICENSE',
	path         => 'LICENSE',
	sha          => '401c59dcc4570b954dd6d345e76199e1f4e76266',
	size         => 1077,
	url          => 'https://api.github.com/repos/benbalter/gman/contents/LICENSE?ref=master',
	html_url     => 'https://github.com/benbalter/gman/blob/master/LICENSE',
	git_url      => 'https://api.github.com/repos/benbalter/gman/git/blobs/401c59dcc4570b954dd6d345e76199e1f4e76266',
	download_url => 'https://raw.githubusercontent.com/benbalter/gman/master/LICENSE?lab=true',
	type         => 'file',
	content      => "VGhlIE1JVCBMaWNlbnNlIChNSVQpCg==\n",
	encoding     => 'base64',
	_links       => {
		self => 'https://api.github.com/repos/benbalter/gman/contents/LICENSE?ref=master',
		git  => 'https://api.github.com/repos/benbalter/gman/git/blobs/401c59dcc4570b954dd6d345e76199e1f4e76266',
		html => 'https://github.com/benbalter/gman/blob/master/LICENSE',
		},
	license      => { %simple },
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

The object keeps every field it is given, in each of the three shapes,
and has no fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ simple => \%simple ], [ full => \%full ], [ content => \%content ] ) {
		my( $name, $hash ) = $shape->@*;
		my $license = $class->new( { $hash->%* } );
		isa_ok $license, $class, $name;
		is_deeply [ sort keys $license->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $full = $class->new( { %full } );
	foreach my $field ( sort keys %full ) {
		is_deeply $full->$field(), $full{$field}, "full $field";
		}

	my $content = $class->new( { %content } );
	foreach my $field ( grep { $_ ne 'license' } sort keys %content ) {
		is_deeply $content->$field(), $content{$field}, "content $field";
		}
	};

=item * license

A license file's C<license> is a L<Ghojo::Type::License> with the short
license, and an undefined one stays undefined.

=cut

subtest 'license' => sub {
	my $content = $class->new( { %content } );
	isa_ok $content->license, $class, 'license';
	is $content->license->key, 'mit', 'keeps the key';
	is $content->license->spdx_id, 'MIT', 'keeps the spdx_id';

	my $none = $class->new( { %content, license => undef } );
	ok ! defined $none->license, 'undefined license stays undefined';
	};

=item * unknown keys

A key that is not a license field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $license = $class->new( { key => 'mit', bogus => 1 } );
	is_deeply [ keys $license->%* ], [ 'key' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::License>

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
