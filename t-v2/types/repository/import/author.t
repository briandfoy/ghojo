#!perl

=encoding utf8

=head1 NAME

author.t - test Ghojo::Type::Repository::Import::Author

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Import::Author>, which
holds a commit author in a source import.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Import::Author';

my %required = (
	id          => 2268557,
	remote_id   => 'nobody@fc7da526-431c-80fe-3c8c-c148ff18d7ef',
	remote_name => 'nobody',
	email       => 'hubot@github.com',
	name        => 'Hubot',
	url         => 'https://api.github.com/repos/octocat/socm/import/authors/2268557',
	import_url  => 'https://api.github.com/repos/octocat/socm/import',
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
	my $author = $class->new( { %required } );
	isa_ok $author, $class;
	is_deeply [ sort keys $author->%* ], [ sort keys %required ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $author = $class->new( { %required } );
	is $author->id, 2268557, 'id';
	is $author->remote_id, 'nobody@fc7da526-431c-80fe-3c8c-c148ff18d7ef', 'remote_id';
	is $author->remote_name, 'nobody', 'remote_name';
	is $author->email, 'hubot@github.com', 'email';
	is $author->name, 'Hubot', 'name';
	is $author->url, 'https://api.github.com/repos/octocat/socm/import/authors/2268557', 'url';
	is $author->import_url, 'https://api.github.com/repos/octocat/socm/import', 'import_url';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $author = $class->new( \%hash );
		ok ! defined $author, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a commit author field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $author = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $author->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Import::Author>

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
