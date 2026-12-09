#!perl

=encoding utf8

=head1 NAME

commit.t - test Ghojo::Type::Repository::Commit

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Commit>, which holds a commit
in any of the three shapes GitHub sends.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Repository::Commit';

my $sha       = '6dcb09b5b57875f334f61aebed695e2e4193db5e';
my %identity  = ( name => 'Monalisa Octocat', email => 'mona@github.com', date => '2011-04-14T16:00:49Z' );
my %user      = ( login => 'octocat', id => 1, type => 'User', site_admin => false );
my %unsigned  = ( verified => false, reason => 'unsigned', signature => undef, payload => undef, verified_at => undef );

my %shapes = (
	'commits endpoint' => {
		url          => "https://api.github.com/repos/octocat/Hello-World/commits/$sha",
		sha          => $sha,
		node_id      => 'MDY6Q29tbWl0NmRjYjA5YjViNTc4NzVmMzM0ZjYxYWViZWQ2OTVlMmU0MTkzZGI1ZQ==',
		html_url     => "https://github.com/octocat/Hello-World/commit/$sha",
		comments_url => "https://api.github.com/repos/octocat/Hello-World/commits/$sha/comments",
		commit       => {
			url           => "https://api.github.com/repos/octocat/Hello-World/git/commits/$sha",
			author        => { %identity },
			committer     => { %identity },
			message       => 'Fix all the bugs',
			tree          => { url => "https://api.github.com/repos/octocat/Hello-World/tree/$sha", sha => $sha },
			comment_count => 0,
			verification  => { %unsigned },
			},
		author    => { %user },
		committer => { %user },
		parents   => [ { url => "https://api.github.com/repos/octocat/Hello-World/commits/$sha", sha => $sha } ],
		stats     => { additions => 104, deletions => 4, total => 108 },
		files     => [ { filename => 'file1.txt', additions => 10, deletions => 2, changes => 12, status => 'modified' } ],
		},

	'git database endpoint' => {
		sha          => '7638417db6d59f3c431d3e1f261cc637155684cd',
		node_id      => 'MDY6Q29tbWl0NzYzODQxN2RiNmQ1OWYzYzQzMWQzZTFmMjYxY2M2MzcxNTU2ODRjZA==',
		url          => 'https://api.github.com/repos/octocat/Hello-World/git/commits/7638417db6d59f3c431d3e1f261cc637155684cd',
		html_url     => 'https://github.com/octocat/Hello-World/commit/7638417db6d59f3c431d3e1f261cc637155684cd',
		author       => { %identity },
		committer    => { %identity },
		message      => 'my commit message',
		tree         => { url => 'https://api.github.com/repos/octocat/Hello-World/git/trees/827efc6d56897b048c772eb4087f854f46256132', sha => '827efc6d56897b048c772eb4087f854f46256132' },
		parents      => [ { url => 'https://api.github.com/repos/octocat/Hello-World/git/commits/7d1b31e74ee336d15cbd21741bc88a537ed063a0', sha => '7d1b31e74ee336d15cbd21741bc88a537ed063a0' } ],
		verification => { %unsigned },
		},

	'short commit' => {
		id        => '7638417db6d59f3c431d3e1f261cc637155684cd',
		tree_id   => '827efc6d56897b048c772eb4087f854f46256132',
		message   => 'Fix #42',
		timestamp => '2014-08-09T08:02:04+12:00',
		author    => { name => 'Monalisa Octocat', email => 'monalisa.octocat@example.com' },
		committer => { name => 'Monalisa Octocat', email => 'monalisa.octocat@example.com' },
		},
	);

=item * sanity

The module loads, inherits from L<Ghojo::Type::Base> and L<Hash::AsObject>,
and has C<new>.

=cut

subtest 'sanity' => sub {
	use_ok( $class );
	isa_ok( $class, 'Ghojo::Type::Base' );
	isa_ok( $class, 'Hash::AsObject' );
	can_ok( $class, qw(new) );
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 1;
		};

=item * new

The object keeps every field of each shape, without warnings, and has no
fields when it is given nothing.

=cut

subtest 'new' => sub {
	foreach my $shape ( sort keys %shapes ) {
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $commit = $class->new( { $shapes{$shape}->%* } );
		isa_ok( $commit, $class, $shape );
		is_deeply( [ sort keys $commit->%* ], [ sort keys $shapes{$shape}->%* ], "$shape keeps every field" );
		is( scalar @warnings, 0, "$shape does not warn" );
		}

	my $empty = $class->new;
	isa_ok( $empty, $class, 'with no argument' );
	is_deeply( [ keys $empty->%* ], [], 'no argument has no fields' );
	};

=item * fields

Each field is a method that returns its value, in each shape.

=cut

subtest 'fields' => sub {
	foreach my $shape ( sort keys %shapes ) {
		my $commit = $class->new( { $shapes{$shape}->%* } );
		my %datetime = map { $_ => 1 } $class->_datetime_fields;
		foreach my $field ( sort keys $shapes{$shape}->%* ) {
			if( $datetime{$field} and defined $shapes{$shape}{$field} ) {
				is( $commit->$field()->moment, Time::Moment->from_string( $shapes{$shape}{$field} ), "$shape: $field" );
				next;
				}
			is_deeply( $commit->$field(), $shapes{$shape}{$field}, "$shape: $field" );
			}
		}
	};

=item * unknown keys

A key that is not a commit field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $commit = $class->new( { sha => $sha, bogus => 1 } );
	is_deeply( [ keys $commit->%* ], [ 'sha' ], 'leaves out the unknown key' );
	is( scalar @warnings, 1, 'warns once' );
	like( $warnings[0], qr/does not accept key <bogus>/, 'warning names the key' );
	};

=item * timestamp

The timestamp field is a L<Ghojo::Type::Value::DateTime> object.

=cut

subtest 'timestamp' => sub {
	my $commit = $class->new( { $shapes{'short commit'}->%* } );
	isa_ok( $commit->timestamp, 'Ghojo::Type::Value::DateTime', 'timestamp' );
	};

done_testing();

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Commit>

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
