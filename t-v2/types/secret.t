#!perl

=encoding utf8

=head1 NAME

secret.t - test Ghojo::Type::Secret

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Secret>, which holds an Actions,
Dependabot, or Codespaces secret.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Secret';

my %org_secret = (
	name                      => 'GH_TOKEN',
	created_at                => '2019-08-10T14:59:22Z',
	updated_at                => '2020-01-10T14:59:22Z',
	visibility                => 'selected',
	selected_repositories_url => 'https://api.github.com/orgs/octo-org/actions/secrets/GH_TOKEN/repositories',
	);

my %repo_secret = (
	name       => 'NPM_TOKEN',
	created_at => '2019-08-10T14:59:22Z',
	updated_at => '2020-01-10T14:59:22Z',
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

The object keeps every secret field it is given, and has no fields when
it is given nothing.

=cut

subtest 'new' => sub {
	my $secret = $class->new( { %org_secret } );
	isa_ok $secret, $class;
	is_deeply [ sort keys $secret->%* ], [ sort keys %org_secret ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

The string fields return their values.

=cut

subtest 'fields' => sub {
	my $secret = $class->new( { %org_secret } );
	is $secret->name,       'GH_TOKEN', 'name';
	is $secret->visibility, 'selected', 'visibility';
	is $secret->selected_repositories_url,
		'https://api.github.com/orgs/octo-org/actions/secrets/GH_TOKEN/repositories',
		'selected_repositories_url';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects that keep their moments.

=cut

subtest 'timestamps' => sub {
	my $secret = $class->new( { %org_secret } );

	isa_ok $secret->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $secret->created_at->moment, '2019-08-10T14:59:22Z', 'created_at keeps the moment';

	isa_ok $secret->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $secret->updated_at->moment, '2020-01-10T14:59:22Z', 'updated_at keeps the moment';
	};

=item * repository secret

A repository secret, which has no C<visibility> or
C<selected_repositories_url>, returns C<undef> for those fields.

=cut

subtest 'repository secret' => sub {
	my $secret = $class->new( { %repo_secret } );
	is $secret->name, 'NPM_TOKEN', 'name';
	ok ! defined $secret->visibility, 'no visibility';
	ok ! defined $secret->selected_repositories_url, 'no selected_repositories_url';
	};

=item * unknown keys

A key that is not a secret field is left out, with a warning. GitHub
never sends a secret's value, so C<value> is not a field.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $secret = $class->new( { name => 'GH_TOKEN', value => 'hunter2' } );
	is_deeply [ keys $secret->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <value>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Secret>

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
