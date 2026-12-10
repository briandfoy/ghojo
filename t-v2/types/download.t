#!perl

=encoding utf8

=head1 NAME

download.t - test Ghojo::Type::Download

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Download>, which holds a file and the
short-lived URL it came from.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Download';

my %download = (
	url          => 'https://codeload.github.com/octocat/Hello-World/legacy.tar.gz/refs/heads/master',
	content      => "\x1f\x8b\x08\x00",
	content_type => 'application/x-gzip',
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

=item * fields

Each field is a method that returns its value, and the content keeps
its bytes. A download without a media type has an undefined
C<content_type>.

=cut

subtest 'fields' => sub {
	my $download = $class->new( { %download } );
	isa_ok $download, $class;
	is $download->url, 'https://codeload.github.com/octocat/Hello-World/legacy.tar.gz/refs/heads/master', 'url';
	is $download->content, "\x1f\x8b\x08\x00", 'content keeps its bytes';
	is $download->content_type, 'application/x-gzip', 'content_type';

	my $untyped = $class->new( { url => $download{url}, content => '' } );
	ok ! defined $untyped->content_type, 'no content_type';
	is $untyped->content, '', 'empty content';
	};

=item * unknown keys

A key that is not a download field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $download = $class->new( { url => $download{url}, bogus => 1 } );
	is_deeply [ keys $download->%* ], [ 'url' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Download>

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
