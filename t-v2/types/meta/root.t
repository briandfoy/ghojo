#!perl

=encoding utf8

=head1 NAME

root.t - test Ghojo::Type::Meta::Root

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Meta::Root>, which holds the URL
templates at the root of the API.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Meta::Root';

my %root = (
	current_user_url => 'https://api.github.com/user',
	following_url    => 'https://api.github.com/user/following{/target}',
	repository_url   => 'https://api.github.com/repos/{owner}/{repo}',
	topic_search_url => 'https://api.github.com/search/topics?q={query}{&page,per_page}',
	user_url         => 'https://api.github.com/users/{user}',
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $root = $class->new( { %root } );
	isa_ok $root, $class;
	is_deeply [ sort keys $root->%* ], [ sort keys %root ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its URL template.

=cut

subtest 'fields' => sub {
	my $root = $class->new( { %root } );
	is $root->current_user_url, 'https://api.github.com/user', 'current_user_url';
	is $root->following_url, 'https://api.github.com/user/following{/target}', 'following_url';
	is $root->repository_url, 'https://api.github.com/repos/{owner}/{repo}', 'repository_url';
	is $root->topic_search_url, 'https://api.github.com/search/topics?q={query}{&page,per_page}', 'topic_search_url';
	is $root->user_url, 'https://api.github.com/users/{user}', 'user_url';

	ok defined $root->can( 'organization_url' ), 'has organization_url';
	ok ! defined $root->organization_url, 'a field it was not given is undef';
	};

=item * unknown keys

A key that is not an API root field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $root = $class->new( { user_url => 'https://api.github.com/users/{user}', bogus => 1 } );
	is_deeply [ keys $root->%* ], [ 'user_url' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Meta::Root>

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
