#!perl

=encoding utf8

=head1 NAME

topic.t - test Ghojo::Type::Repository::Topic

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Topic>, a repository's
topics.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Topic';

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

=item * names

The object keeps C<names>, an empty list stays empty, and it has no
fields when it is given nothing.

=cut

subtest 'names' => sub {
	my $topics = $class->new( { names => [ qw(octocat atom) ] } );
	isa_ok $topics, $class;
	is_deeply $topics->names, [ qw(octocat atom) ], 'names';

	my $none = $class->new( { names => [] } );
	is_deeply $none->names, [], 'no names';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * unknown keys

A key that is not a topic field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $topics = $class->new( { names => [], bogus => 1 } );
	is_deeply [ keys $topics->%* ], [ 'names' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Topic>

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
