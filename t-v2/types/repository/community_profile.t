#!perl

=encoding utf8

=head1 NAME

community_profile.t - test Ghojo::Type::Repository::CommunityProfile

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::CommunityProfile>, which
holds a repository's community health metrics.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::CommunityProfile';

my %files = (
	code_of_conduct => {
		name     => 'Contributor Covenant',
		key      => 'contributor_covenant',
		url      => 'https://api.github.com/codes_of_conduct/contributor_covenant',
		html_url => 'https://github.com/octocat/Hello-World/blob/master/CODE_OF_CONDUCT.md',
		},
	code_of_conduct_file => {
		url      => 'https://api.github.com/repos/octocat/Hello-World/contents/CODE_OF_CONDUCT.md',
		html_url => 'https://github.com/octocat/Hello-World/blob/master/CODE_OF_CONDUCT.md',
		},
	contributing => {
		url      => 'https://api.github.com/repos/octocat/Hello-World/contents/CONTRIBUTING',
		html_url => 'https://github.com/octocat/Hello-World/blob/master/CONTRIBUTING',
		},
	issue_template => {
		url      => 'https://api.github.com/repos/octocat/Hello-World/contents/ISSUE_TEMPLATE',
		html_url => 'https://github.com/octocat/Hello-World/blob/master/ISSUE_TEMPLATE',
		},
	pull_request_template => {
		url      => 'https://api.github.com/repos/octocat/Hello-World/contents/PULL_REQUEST_TEMPLATE',
		html_url => 'https://github.com/octocat/Hello-World/blob/master/PULL_REQUEST_TEMPLATE',
		},
	license => {
		name     => 'MIT License',
		key      => 'mit',
		spdx_id  => 'MIT',
		url      => 'https://api.github.com/licenses/mit',
		html_url => 'https://github.com/octocat/Hello-World/blob/master/LICENSE',
		node_id  => 'MDc6TGljZW5zZW1pdA==',
		},
	readme => undef,
	);

my %profile = (
	health_percentage       => 100,
	description             => 'My first repository on GitHub!',
	documentation           => undef,
	files                   => \%files,
	updated_at              => '2017-02-28T19:09:29Z',
	content_reports_enabled => true,
	);

my @fields = qw(
	content_reports_enabled
	description
	documentation
	files
	health_percentage
	updated_at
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

The object keeps every field it is given, and does not need
C<content_reports_enabled>.

=cut

subtest 'new' => sub {
	my $profile = $class->new( { %profile } );
	isa_ok $profile, $class;
	is_deeply [ sort keys $profile->%* ], [ @fields ], 'keeps every field';

	my %no_reports = %profile;
	delete $no_reports{content_reports_enabled};
	my $no_reports = $class->new( { %no_reports } );
	isa_ok $no_reports, $class, 'without content_reports_enabled';
	is scalar keys $no_reports->%*, 5, 'has the other five fields';
	};

=item * required fields

With no argument, or without C<files>, C<new> warns and returns
nothing.

=cut

subtest 'required fields' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };

	my $empty = $class->new;
	ok ! defined $empty, 'no argument returns nothing';
	is scalar @warnings, 1, 'no argument warns once';
	like $warnings[0], qr/missing required key </, 'warning names a key';

	@warnings = ();
	my %missing = %profile;
	delete $missing{files};
	my $missing = $class->new( { %missing } );
	ok ! defined $missing, 'missing files returns nothing';
	is scalar @warnings, 1, 'missing files warns once';
	like $warnings[0], qr/\Q$class\E/, 'warning names the class';
	like $warnings[0], qr/missing required key <files>/, 'warning names files';
	};

=item * fields

Each field is a method that returns its value, C<updated_at> is a
timestamp object, and C<files> is a plain hash.

=cut

subtest 'fields' => sub {
	my $profile = $class->new( { %profile } );
	is $profile->health_percentage, 100, 'health_percentage';
	is $profile->description, 'My first repository on GitHub!', 'description';
	ok ! defined $profile->documentation, 'undef documentation stays undef';
	ok $profile->content_reports_enabled, 'content_reports_enabled';
	isa_ok $profile->updated_at, 'Ghojo::Type::Value::DateTime';

	is $profile->files->{license}{spdx_id}, 'MIT', 'files license spdx_id';
	is $profile->files->{code_of_conduct}{key}, 'contributor_covenant', 'files code_of_conduct key';
	is $profile->files->{contributing}{html_url}, 'https://github.com/octocat/Hello-World/blob/master/CONTRIBUTING', 'files contributing html_url';
	ok ! defined $profile->files->{readme}, 'missing readme is undef';

	my $never = $class->new( { %profile, updated_at => undef } );
	ok ! defined $never->updated_at, 'undef updated_at stays undef';
	};

=item * unknown keys

A key that is not a community profile field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $profile = $class->new( { %profile, bogus => 1 } );
	is_deeply [ sort keys $profile->%* ], [ @fields ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::CommunityProfile>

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
