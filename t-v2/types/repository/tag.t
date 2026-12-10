#!perl

=encoding utf8

=head1 NAME

tag.t - test Ghojo::Type::Repository::Tag

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Tag>, a tag in a
repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Tag';

my %tag = (
	name        => 'v0.1',
	node_id     => 'MDQ6VXNlcjE=',
	zipball_url => 'https://github.com/octocat/Hello-World/zipball/v0.1',
	tarball_url => 'https://github.com/octocat/Hello-World/tarball/v0.1',
	commit      => {
		sha => 'c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
		url => 'https://api.github.com/repos/octocat/Hello-World/commits/c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc',
		},
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and
L<Hash::AsObject>, and has C<new>.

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

The object keeps every tag field it is given, and has no fields when it
is given nothing.

=cut

subtest 'new' => sub {
	my $tag = $class->new( { %tag } );
	isa_ok $tag, $class;
	is_deeply [ sort keys $tag->%* ], [ sort keys %tag ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $tag = $class->new( { %tag } );
	foreach my $field ( sort keys %tag ) {
		is_deeply $tag->$field(), $tag{$field}, "$field";
		}
	is $tag->commit->{sha}, 'c5b97d5ae6c19d5c5df71a34c7fbeeda2479ccbc', 'commit sha';
	};

=item * unknown keys

A key that is not a tag field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $tag = $class->new( { name => 'v0.1', bogus => 1 } );
	is_deeply [ keys $tag->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Tag>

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
