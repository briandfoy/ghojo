#!perl

=encoding utf8

=head1 NAME

release.t - test Ghojo::Type::Repository::Release

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Release>, which holds a
release.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Release';

my $api = 'https://api.github.com/repos/octocat/Hello-World';
my $web = 'https://github.com/octocat/Hello-World';

my %asset = (
	url                  => "$api/releases/assets/1",
	browser_download_url => "$web/releases/download/v1.0.0/example.zip",
	id                   => 1,
	node_id              => 'MDEyOlJlbGVhc2VBc3NldDE=',
	name                 => 'example.zip',
	label                => 'short description',
	state                => 'uploaded',
	content_type         => 'application/zip',
	size                 => 1024,
	digest               => undef,
	download_count       => 42,
	created_at           => '2013-02-27T19:35:32Z',
	updated_at           => '2013-02-27T19:35:32Z',
	uploader             => { login => 'octocat', id => 1, type => 'User' },
	);

my %required = (
	url              => "$api/releases/1",
	html_url         => "$web/releases/v1.0.0",
	assets_url       => "$api/releases/1/assets",
	upload_url       => 'https://uploads.github.com/repos/octocat/Hello-World/releases/1/assets{?name,label}',
	tarball_url      => "$api/tarball/v1.0.0",
	zipball_url      => "$api/zipball/v1.0.0",
	id               => 1,
	node_id          => 'MDc6UmVsZWFzZTE=',
	tag_name         => 'v1.0.0',
	target_commitish => 'master',
	name             => 'v1.0.0',
	draft            => false,
	prerelease       => false,
	created_at       => '2013-02-27T19:35:32Z',
	published_at     => '2013-02-27T19:35:32Z',
	author           => { login => 'octocat', id => 1, type => 'User' },
	assets           => [ { %asset } ],
	);

my %full = (
	%required,
	body           => 'Description of the release',
	body_html      => '<p>Description of the release</p>',
	body_text      => 'Description of the release',
	immutable      => false,
	updated_at     => '2013-02-27T19:35:32Z',
	mentions_count => 2,
	discussion_url => "$web/discussions/90",
	reactions      => { url => "$api/releases/1/reactions", total_count => 5, '+1' => 3, heart => 2 },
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
fields and with every field, without warnings.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $release = $class->new( { $hash->%* } );
		isa_ok $release, $class, $name;
		is_deeply [ sort keys $release->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		is scalar @warnings, 0, "$name does not warn";
		}
	};

=item * fields

Each field that holds a plain value is a method that returns it.

=cut

subtest 'fields' => sub {
	my $release = $class->new( { %full } );
	is $release->url, "$api/releases/1", 'url';
	is $release->html_url, "$web/releases/v1.0.0", 'html_url';
	is $release->assets_url, "$api/releases/1/assets", 'assets_url';
	is $release->upload_url, 'https://uploads.github.com/repos/octocat/Hello-World/releases/1/assets{?name,label}', 'upload_url';
	is $release->tarball_url, "$api/tarball/v1.0.0", 'tarball_url';
	is $release->zipball_url, "$api/zipball/v1.0.0", 'zipball_url';
	is $release->id, 1, 'id';
	is $release->node_id, 'MDc6UmVsZWFzZTE=', 'node_id';
	is $release->tag_name, 'v1.0.0', 'tag_name';
	is $release->target_commitish, 'master', 'target_commitish';
	is $release->name, 'v1.0.0', 'name';
	is $release->body, 'Description of the release', 'body';
	is $release->body_html, '<p>Description of the release</p>', 'body_html';
	is $release->body_text, 'Description of the release', 'body_text';
	ok ! $release->draft, 'draft';
	ok ! $release->prerelease, 'prerelease';
	ok ! $release->immutable, 'immutable';
	is $release->mentions_count, 2, 'mentions_count';
	is $release->discussion_url, "$web/discussions/90", 'discussion_url';
	};

=item * sub-types

C<author> is a L<Ghojo::Type::User>, each asset is a
L<Ghojo::Type::Repository::Release::Asset>, C<reactions> is a
L<Ghojo::Type::ReactionRollup>, the timestamps are
L<Ghojo::Type::Value::DateTime> objects, and the hash given to C<new>
is not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %full;
	my $release = $class->new( \%given );

	isa_ok $release->author, 'Ghojo::Type::User', 'author';
	is $release->author->login, 'octocat', 'author keeps its fields';

	is ref $release->assets, 'ARRAY', 'assets is an array';
	is scalar $release->assets->@*, 1, 'one asset';
	isa_ok $release->assets->[0], 'Ghojo::Type::Repository::Release::Asset', 'asset';
	is $release->assets->[0]->name, 'example.zip', 'asset keeps its fields';

	isa_ok $release->reactions, 'Ghojo::Type::ReactionRollup', 'reactions';
	is $release->reactions->total_count, 5, 'reactions keeps its fields';

	foreach my $field ( qw(created_at published_at updated_at) ) {
		isa_ok $release->$field(), 'Ghojo::Type::Value::DateTime', $field;
		}
	is $release->created_at->moment, '2013-02-27T19:35:32Z', 'created_at keeps the moment';

	is ref $given{author},         'HASH', 'given author is still a hash';
	is ref $given{reactions},      'HASH', 'given reactions is still a hash';
	is ref $given{assets}->[0],    'HASH', 'given asset is still a hash';
	};

=item * undefined fields

A nullable required field that is C<undef> stays C<undef>, and the
object is still made. A release with no assets has an empty array.

=cut

subtest 'undefined fields' => sub {
	my $draft = $class->new( { %required, name => undef, published_at => undef, tarball_url => undef, zipball_url => undef, assets => [] } );
	isa_ok $draft, $class;
	ok ! defined $draft->name,         'undef name stays undef';
	ok ! defined $draft->published_at, 'undef published_at stays undef';
	ok ! defined $draft->tarball_url,  'undef tarball_url stays undef';
	ok ! defined $draft->zipball_url,  'undef zipball_url stays undef';
	is_deeply $draft->assets, [], 'no assets is an empty array';

	my $plain = $class->new( { %required, body => undef, updated_at => undef } );
	ok ! defined $plain->body,       'undef body stays undef';
	ok ! defined $plain->updated_at, 'undef updated_at stays undef';
	ok ! defined $plain->reactions,  'reactions not sent is undefined';
	};

=item * missing required fields

Without one of its required fields, C<new> warns and returns nothing.

=cut

subtest 'missing required fields' => sub {
	foreach my $field ( sort keys %required ) {
		my %hash = %required;
		delete $hash{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $release = $class->new( \%hash );
		ok ! defined $release, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a release field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $release = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $release->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Release>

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
