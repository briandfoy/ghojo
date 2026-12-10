#!perl

=encoding utf8

=head1 NAME

code_result_item.t - test Ghojo::Type::Search::CodeResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::CodeResultItem>, which holds a
file that matched a code search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::CodeResultItem';

my %item = (
	name         => 'classes.js',
	path         => 'src/attributes/classes.js',
	sha          => 'd7212f9dee2dcc18f084d7df8f417b80846ded5a',
	url          => 'https://api.github.com/repositories/167174/contents/src/attributes/classes.js?ref=825ac3773694e0cd23ee74895fd5aeb535b27da4',
	git_url      => 'https://api.github.com/repositories/167174/git/blobs/d7212f9dee2dcc18f084d7df8f417b80846ded5a',
	html_url     => 'https://github.com/jquery/jquery/blob/825ac3773694e0cd23ee74895fd5aeb535b27da4/src/attributes/classes.js',
	score        => 1,
	file_size    => 4211,
	language     => 'JavaScript',
	line_numbers => [ '73..77', '77..78' ],
	text_matches => [ { property => 'content', fragment => 'addClass', matches => [ { text => 'addClass', indices => [ 0, 8 ] } ] } ],
	);

my %repository = ( id => 167174, name => 'jquery', full_name => 'jquery/jquery' );

my $last_modified_at = '2024-03-01T10:00:00Z';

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
	my %all = ( %item, repository => { %repository }, last_modified_at => $last_modified_at );
	my $code = $class->new( { %all } );
	isa_ok $code, $class;
	is_deeply [ sort keys $code->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $code = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $code->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a code search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $code = $class->new( { name => 'classes.js', bogus => 1 } );
	is_deeply [ keys $code->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * repository

C<repository> is a L<Ghojo::Type::Repository> object.

=cut

subtest 'repository' => sub {
	my $code = $class->new( { %item, repository => { %repository } } );
	isa_ok $code->repository, 'Ghojo::Type::Repository', 'repository';
	is $code->repository->full_name, 'jquery/jquery', 'keeps the full name';
	};

=item * last_modified_at

C<last_modified_at> is a L<Ghojo::Type::Value::DateTime> object.

=cut

subtest 'last_modified_at' => sub {
	my $code = $class->new( { %item, last_modified_at => $last_modified_at } );
	isa_ok $code->last_modified_at, 'Ghojo::Type::Value::DateTime', 'last_modified_at';
	is $code->last_modified_at->moment, $last_modified_at, 'keeps the moment';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::CodeResultItem>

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
