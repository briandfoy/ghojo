#!perl

=encoding utf8

=head1 NAME

merge_async_result.t - test Ghojo::Type::Repository::PullRequest::MergeAsyncResult

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::PullRequest::MergeAsyncResult>,
which holds the state of an asynchronous pull request merge.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::PullRequest::MergeAsyncResult';

my %pending = (
	status  => 'pending',
	details => {
		message           => 'Merge request enqueued.',
		uuid              => '630b9d5e-3f2a-4f7e-8b0c-2d5f9a8c1e42',
		merge_method      => 'squash',
		merge_action      => 'direct_merge',
		expected_head_sha => '6358cd125586d9def8c3e5943f23506202da81cc',
		},
	);

my %merged = (
	status  => 'merged',
	details => {
		message => 'Pull request is already merged.',
		sha     => '6dcb09b5b57875f334f61aebed695e2e4193db5e',
		},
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

The object keeps every field it is given, for a pending merge and for
a finished one.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ pending => \%pending ], [ merged => \%merged ] ) {
		my( $name, $hash ) = $shape->@*;
		my $result = $class->new( { $hash->%* } );
		isa_ok $result, $class, $name;
		is_deeply [ sort keys $result->%* ], [ qw(details status) ], "$name keeps every field";
		}
	};

=item * required fields

With no argument, or without C<status> or C<details>, C<new> warns and
returns nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key/, 'warning says a key is missing';

	@warnings = ();
	my $no_details = $class->new( { status => 'failed' } );
	ok ! defined $no_details, 'missing details returns nothing';
	is scalar @warnings, 1, 'missing details warns once';
	like $warnings[0], qr/\QGhojo::Type::Repository::PullRequest::MergeAsyncResult\E/, 'warning names the class';
	like $warnings[0], qr/missing required key <details>/, 'warning names details';

	@warnings = ();
	my $no_status = $class->new( { details => { message => 'Pull request is closed.' } } );
	ok ! defined $no_status, 'missing status returns nothing';
	is scalar @warnings, 1, 'missing status warns once';
	like $warnings[0], qr/missing required key <status>/, 'warning names status';
	};

=item * fields

Each field is a method that returns its value, and C<details> is a
hash reference.

=cut

subtest 'fields' => sub {
	my $pending = $class->new( { %pending } );
	is $pending->status, 'pending', 'pending status';
	is ref $pending->details, 'HASH', 'details is a hash reference';
	is $pending->details->{message}, 'Merge request enqueued.', 'details message';
	is $pending->details->{uuid}, '630b9d5e-3f2a-4f7e-8b0c-2d5f9a8c1e42', 'details uuid';
	is $pending->details->{merge_method}, 'squash', 'details merge_method';
	is $pending->details->{merge_action}, 'direct_merge', 'details merge_action';
	is $pending->details->{expected_head_sha}, '6358cd125586d9def8c3e5943f23506202da81cc', 'details expected_head_sha';

	my $merged = $class->new( { %merged } );
	is $merged->status, 'merged', 'merged status';
	is $merged->details->{sha}, '6dcb09b5b57875f334f61aebed695e2e4193db5e', 'details sha';
	ok ! exists $merged->details->{uuid}, 'merged has no uuid';

	my $failed = $class->new( { status => 'failed', details => { message => 'Pull request is closed.' } } );
	is $failed->status, 'failed', 'failed status';
	is $failed->details->{message}, 'Pull request is closed.', 'failed message';
	};

=item * unknown keys

A key that is not a merge result field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $result = $class->new( { %merged, bogus => 1 } );
	is_deeply [ sort keys $result->%* ], [ qw(details status) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::PullRequest::MergeAsyncResult>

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
