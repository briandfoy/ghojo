#!perl

=encoding utf8

=head1 NAME

oidc_custom_sub.t - test Ghojo::Type::Repository::OidcCustomSub

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::OidcCustomSub>, which
holds a repository's template for the OIDC subject claim.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::OidcCustomSub';

my %template = (
	use_default           => false,
	include_claim_keys    => [ 'repo', 'context' ],
	use_immutable_subject => true,
	sub_claim_prefix      => 'repo:octocat/Hello-World',
	);

my @fields = qw(
	include_claim_keys
	sub_claim_prefix
	use_default
	use_immutable_subject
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

The object keeps every field it is given, and needs only
C<use_default>.

=cut

subtest 'new' => sub {
	my $template = $class->new( { %template } );
	isa_ok $template, $class;
	is_deeply [ sort keys $template->%* ], [ @fields ], 'keeps every field';

	my $default = $class->new( { use_default => true } );
	isa_ok $default, $class, 'only the required field';
	is_deeply [ keys $default->%* ], [ 'use_default' ], 'minimal has one field';
	};

=item * required fields

With no argument, or without C<use_default>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key <use_default>/, 'warning names use_default';

	@warnings = ();
	my %missing = %template;
	delete $missing{use_default};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing use_default returns nothing';
	is scalar @warnings, 1, 'missing use_default warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $template = $class->new( { %template } );
	ok ! $template->use_default, 'use_default';
	is_deeply $template->include_claim_keys, [ 'repo', 'context' ], 'include_claim_keys';
	ok $template->use_immutable_subject, 'use_immutable_subject';
	is $template->sub_claim_prefix, 'repo:octocat/Hello-World', 'sub_claim_prefix';

	my $default = $class->new( { use_default => true } );
	ok $default->use_default, 'use_default can be true';
	ok ! defined $default->include_claim_keys, 'missing include_claim_keys is undef';
	};

=item * unknown keys

A key that is not a template field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $template = $class->new( { use_default => true, bogus => 1 } );
	is_deeply [ keys $template->%* ], [ 'use_default' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::OidcCustomSub>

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
