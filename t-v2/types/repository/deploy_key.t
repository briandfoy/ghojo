#!perl

=encoding utf8

=head1 NAME

deploy_key.t - test Ghojo::Type::Repository::DeployKey

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::DeployKey>, which holds
an SSH key with access to one repository.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::DeployKey';

my %required = (
	id         => 1,
	key        => 'ssh-rsa AAA...',
	url        => 'https://api.github.com/repos/octocat/Hello-World/keys/1',
	title      => 'octocat@octomac',
	verified   => true,
	created_at => '2014-12-10T15:53:42Z',
	read_only  => true,
	);

my %full = (
	%required,
	added_by  => 'octocat',
	last_used => '2022-01-10T15:53:42Z',
	enabled   => true,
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

The object keeps every field it is given, with only the required
fields and with all of them, without warnings.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $deploy_key = $class->new( { $hash->%* } );
		isa_ok $deploy_key, $class, $name;
		is_deeply [ sort keys $deploy_key->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		is scalar @warnings, 0, "$name does not warn";
		}
	};

=item * fields

Each field that holds a plain value is a method that returns it, and
a field that GitHub did not send returns C<undef>.

=cut

subtest 'fields' => sub {
	my $deploy_key = $class->new( { %full } );
	is $deploy_key->id, 1, 'id';
	is $deploy_key->key, 'ssh-rsa AAA...', 'key';
	is $deploy_key->url, 'https://api.github.com/repos/octocat/Hello-World/keys/1', 'url';
	is $deploy_key->title, 'octocat@octomac', 'title';
	ok $deploy_key->verified, 'verified';
	ok $deploy_key->read_only, 'read_only';
	is $deploy_key->added_by, 'octocat', 'added_by';
	ok $deploy_key->enabled, 'enabled';

	my $short = $class->new( { %required } );
	ok ! defined $short->enabled, 'enabled not sent is undef';
	};

=item * sub-types

The timestamps are L<Ghojo::Type::Value::DateTime> objects, and the
hash given to C<new> is not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %full;
	my $deploy_key = $class->new( \%given );

	isa_ok $deploy_key->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $deploy_key->last_used, 'Ghojo::Type::Value::DateTime', 'last_used';
	is $deploy_key->created_at->moment, '2014-12-10T15:53:42Z', 'created_at keeps the moment';
	is $deploy_key->last_used->moment, '2022-01-10T15:53:42Z', 'last_used keeps the moment';

	is $given{created_at}, '2014-12-10T15:53:42Z', 'given created_at is still a string';
	};

=item * undefined fields

A nullable field that is C<undef> stays C<undef>, and the object is
still made.

=cut

subtest 'undefined fields' => sub {
	my $deploy_key = $class->new( { %required, added_by => undef, last_used => undef } );
	isa_ok $deploy_key, $class;
	ok ! defined $deploy_key->added_by,  'undef added_by stays undef';
	ok ! defined $deploy_key->last_used, 'undef last_used stays undef';
	};

=item * missing required fields

Without one of its required fields, C<new> warns, naming the class and
the field, and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $deploy_key = $class->new( \%hash );
		ok ! defined $deploy_key, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E/, "warning names the class without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a deploy key field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $deploy_key = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $deploy_key->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::DeployKey>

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
