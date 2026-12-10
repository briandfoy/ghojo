#!perl

=encoding utf8

=head1 NAME

patch.t - test Ghojo::Type::Value::Patch

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Value::Patch>, which holds a patch
body from GitHub.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Value::Patch';

my $patch = <<'PATCH';
From 6dcb09b5b57875f334f61aebed695e2e4193db5e Mon Sep 17 00:00:00 2001
From: Monalisa Octocat <octocat@example.com>
Date: Tue, 8 Dec 2026 10:00:00 -0800
Subject: [PATCH] Say hello to Ghojo

---
 README | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/README b/README
index 980a0d5..d0bd4fa 100644
--- a/README
+++ b/README
@@ -1 +1 @@
-Hello World!
+Hello Ghojo!
PATCH

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new> and C<new_from_string>.

=cut

subtest 'sanity' => sub {
	use_ok $class;
	isa_ok $class, 'Ghojo::Type::Base';
	isa_ok $class, 'Hash::AsObject';
	can_ok $class, qw(new new_from_string);
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

C<new> keeps the patch in C<content>, without warnings.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new( { content => $patch } );
	isa_ok $value, $class;
	is_deeply [ keys $value->%* ], [ 'content' ], 'has only content';
	is $value->content, $patch, 'content';
	is scalar @warnings, 0, 'does not warn';
	};

=item * new_from_string

C<new_from_string> keeps the patch in C<content>, without warnings.

=cut

subtest 'new_from_string' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new_from_string( $patch );
	isa_ok $value, $class;
	is $value->content, $patch, 'content';
	is scalar @warnings, 0, 'does not warn';
	};

=item * empty

An empty string is a patch.

=cut

subtest 'empty' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new_from_string( '' );
	isa_ok $value, $class;
	is $value->content, '', 'content is empty';
	is scalar @warnings, 0, 'does not warn';
	};

=item * no content

Missing, C<undef>, or reference content makes C<new> and
C<new_from_string> return nothing, with one warning.

=cut

subtest 'no content' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my %bad = (
		'no argument'     => sub { $class->new },
		'empty hash'      => sub { $class->new( {} ) },
		'undef content'   => sub { $class->new( { content => undef } ) },
		'array content'   => sub { $class->new( { content => [ $patch ] } ) },
		'no string'       => sub { $class->new_from_string },
		'undef string'    => sub { $class->new_from_string( undef ) },
		);

	foreach my $label ( sort keys %bad ) {
		@warnings = ();
		my @got = $bad{$label}->();
		is scalar @got, 0, "$label returns nothing";
		is scalar @warnings, 1, "$label warns once";
		}
	};

=item * unknown keys

A key that is not C<content> is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $value = $class->new( { content => $patch, bogus => 1 } );
	is_deeply [ keys $value->%* ], [ 'content' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Value::Patch>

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
