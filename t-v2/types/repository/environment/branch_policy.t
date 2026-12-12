#!perl

=encoding utf8

=head1 NAME

branch_policy.t - test Ghojo::Type::Repository::Environment::BranchPolicy

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Environment::BranchPolicy>,
which holds a rule for which branches or tags can deploy to an
environment.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Environment::BranchPolicy';

my %full = (
	id      => 361471,
	node_id => 'MDE2OkdhdGVCcmFuY2hQb2xpY3kzNjE0NzE=',
	name    => 'release/*',
	type    => 'branch',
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

The object keeps every field it is given, without warnings, and has no
fields when it is given nothing.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $policy = $class->new( { %full } );
	isa_ok $policy, $class;
	is_deeply [ sort keys $policy->%* ], [ sort keys %full ], 'keeps every field';
	is scalar @warnings, 0, 'does not warn';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, and a field that GitHub
did not send returns C<undef>.

=cut

subtest 'fields' => sub {
	my $policy = $class->new( { %full } );
	is $policy->id, 361471, 'id';
	is $policy->node_id, 'MDE2OkdhdGVCcmFuY2hQb2xpY3kzNjE0NzE=', 'node_id';
	is $policy->name, 'release/*', 'name';
	is $policy->type, 'branch', 'type';

	my $tag = $class->new( { name => 'v*', type => 'tag' } );
	is $tag->type, 'tag', 'type may be tag';
	ok ! defined $tag->id, 'id not sent is undef';
	};

=item * unknown keys

A key that is not a branch policy field is left out, with a warning
that names the class.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $policy = $class->new( { %full, bogus => 1 } );
	is_deeply [ sort keys $policy->%* ], [ sort keys %full ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Environment::BranchPolicy>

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
