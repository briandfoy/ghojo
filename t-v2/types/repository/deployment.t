#!perl

=encoding utf8

=head1 NAME

deployment.t - test Ghojo::Type::Repository::Deployment

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Deployment>, which holds
a deployment.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Deployment';

my %required = (
	url            => 'https://api.github.com/repos/octocat/example/deployments/1',
	id             => 1,
	node_id        => 'MDEwOkRlcGxveW1lbnQx',
	sha            => 'a84d88e7554fc1fa21bcbc4efae3c782a70d2b9d',
	ref            => 'topic-branch',
	task           => 'deploy',
	payload        => {},
	environment    => 'production',
	description    => 'Deploy request from hubot',
	creator        => { login => 'octocat', id => 1, type => 'User' },
	created_at     => '2012-07-20T01:19:13Z',
	updated_at     => '2012-07-20T01:19:13Z',
	statuses_url   => 'https://api.github.com/repos/octocat/example/deployments/1/statuses',
	repository_url => 'https://api.github.com/repos/octocat/example',
	);

my %full = (
	%required,
	original_environment     => 'staging',
	transient_environment    => false,
	production_environment   => true,
	performed_via_github_app => {
		id           => 1,
		slug         => 'octoapp',
		node_id      => 'MDExOkludGVncmF0aW9uMQ==',
		name         => 'Octo App',
		description  => 'An app for the tests',
		owner        => { login => 'octocat', id => 1, type => 'User', site_admin => false },
		external_url => 'https://example.com',
		html_url     => 'https://github.com/apps/octoapp',
		permissions  => { deployments => 'write' },
		events       => [ 'deployment' ],
		created_at   => '2017-07-08T16:18:44-04:00',
		updated_at   => '2017-07-08T16:18:44-04:00',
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

The object keeps every field it is given, with only the required
fields and with all of them, without warnings.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $deployment = $class->new( { $hash->%* } );
		isa_ok $deployment, $class, $name;
		is_deeply [ sort keys $deployment->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		is scalar @warnings, 0, "$name does not warn";
		}
	};

=item * fields

Each field that holds a plain value is a method that returns it, and
a field that GitHub did not send returns C<undef>.

=cut

subtest 'fields' => sub {
	my $deployment = $class->new( { %full } );
	is $deployment->url, 'https://api.github.com/repos/octocat/example/deployments/1', 'url';
	is $deployment->id, 1, 'id';
	is $deployment->node_id, 'MDEwOkRlcGxveW1lbnQx', 'node_id';
	is $deployment->sha, 'a84d88e7554fc1fa21bcbc4efae3c782a70d2b9d', 'sha';
	is $deployment->ref, 'topic-branch', 'ref';
	is $deployment->task, 'deploy', 'task';
	is_deeply $deployment->payload, {}, 'payload';
	is $deployment->environment, 'production', 'environment';
	is $deployment->original_environment, 'staging', 'original_environment';
	is $deployment->description, 'Deploy request from hubot', 'description';
	is $deployment->statuses_url, 'https://api.github.com/repos/octocat/example/deployments/1/statuses', 'statuses_url';
	is $deployment->repository_url, 'https://api.github.com/repos/octocat/example', 'repository_url';
	ok ! $deployment->transient_environment, 'transient_environment';
	ok $deployment->production_environment, 'production_environment';

	my $string = $class->new( { %required, payload => 'some data' } );
	is $string->payload, 'some data', 'payload may be a string';

	my $short = $class->new( { %required } );
	ok ! defined $short->original_environment, 'original_environment not sent is undef';
	};

=item * sub-types

C<creator> is a L<Ghojo::Type::User>, C<performed_via_github_app> is a
L<Ghojo::Type::App>, the timestamps are L<Ghojo::Type::Value::DateTime>
objects, and the hash given to C<new> is not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %full;
	my $deployment = $class->new( \%given );

	isa_ok $deployment->creator, 'Ghojo::Type::User', 'creator';
	is $deployment->creator->login, 'octocat', 'creator keeps its fields';
	isa_ok $deployment->performed_via_github_app, 'Ghojo::Type::App', 'performed_via_github_app';
	is $deployment->performed_via_github_app->slug, 'octoapp', 'performed_via_github_app keeps its fields';
	isa_ok $deployment->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $deployment->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $deployment->created_at->moment, '2012-07-20T01:19:13Z', 'created_at keeps the moment';

	is ref $given{creator}, 'HASH', 'given creator is still a hash';
	is ref $given{performed_via_github_app}, 'HASH', 'given performed_via_github_app is still a hash';
	};

=item * undefined fields

A nullable field that is C<undef> stays C<undef>, and the object is
still made.

=cut

subtest 'undefined fields' => sub {
	my $deployment = $class->new( { %required, creator => undef, description => undef, performed_via_github_app => undef } );
	isa_ok $deployment, $class;
	ok ! defined $deployment->creator,                  'undef creator stays undef';
	ok ! defined $deployment->description,              'undef description stays undef';
	ok ! defined $deployment->performed_via_github_app, 'undef performed_via_github_app stays undef';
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
		my $deployment = $class->new( \%hash );
		ok ! defined $deployment, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/\Q$class\E/, "warning names the class without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a deployment field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $deployment = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $deployment->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Deployment>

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
