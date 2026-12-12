#!perl

=encoding utf8

=head1 NAME

asset.t - test Ghojo::Type::Repository::Release::Asset

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Release::Asset>, which
holds a file attached to a release.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Release::Asset';

my %required = (
	url                  => 'https://api.github.com/repos/octocat/Hello-World/releases/assets/1',
	browser_download_url => 'https://github.com/octocat/Hello-World/releases/download/v1.0.0/example.zip',
	id                   => 1,
	node_id              => 'MDEyOlJlbGVhc2VBc3NldDE=',
	name                 => 'example.zip',
	label                => 'short description',
	state                => 'uploaded',
	content_type         => 'application/zip',
	size                 => 1024,
	digest               => 'sha256:2151b604e3429bff440b9fbc03eb3617bc2603cda96c95b9bb05277f9ddba255',
	download_count       => 42,
	created_at           => '2013-02-27T19:35:32Z',
	updated_at           => '2013-02-27T19:35:32Z',
	uploader             => { login => 'octocat', id => 1, type => 'User' },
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

The object keeps every field it is given, without warnings.

=cut

subtest 'new' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $asset = $class->new( { %required } );
	isa_ok $asset, $class;
	is_deeply [ sort keys $asset->%* ], [ sort keys %required ], 'keeps every field';
	is scalar @warnings, 0, 'does not warn';
	};

=item * fields

Each field that holds a plain value is a method that returns it.

=cut

subtest 'fields' => sub {
	my $asset = $class->new( { %required } );
	is $asset->url, 'https://api.github.com/repos/octocat/Hello-World/releases/assets/1', 'url';
	is $asset->browser_download_url, 'https://github.com/octocat/Hello-World/releases/download/v1.0.0/example.zip', 'browser_download_url';
	is $asset->id, 1, 'id';
	is $asset->node_id, 'MDEyOlJlbGVhc2VBc3NldDE=', 'node_id';
	is $asset->name, 'example.zip', 'name';
	is $asset->label, 'short description', 'label';
	is $asset->state, 'uploaded', 'state';
	is $asset->content_type, 'application/zip', 'content_type';
	is $asset->size, 1024, 'size';
	is $asset->digest, 'sha256:2151b604e3429bff440b9fbc03eb3617bc2603cda96c95b9bb05277f9ddba255', 'digest';
	is $asset->download_count, 42, 'download_count';
	};

=item * sub-types

C<uploader> is a L<Ghojo::Type::User>, the timestamps are
L<Ghojo::Type::Value::DateTime> objects, and the hash given to C<new>
is not changed.

=cut

subtest 'sub-types' => sub {
	my %given = %required;
	my $asset = $class->new( \%given );

	isa_ok $asset->uploader, 'Ghojo::Type::User', 'uploader';
	is $asset->uploader->login, 'octocat', 'uploader keeps its fields';
	isa_ok $asset->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	isa_ok $asset->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $asset->created_at->moment, '2013-02-27T19:35:32Z', 'created_at keeps the moment';

	is ref $given{uploader}, 'HASH', 'given uploader is still a hash';
	};

=item * undefined fields

A nullable required field that is C<undef> stays C<undef>, and the
object is still made.

=cut

subtest 'undefined fields' => sub {
	my $asset = $class->new( { %required, uploader => undef, label => undef, digest => undef } );
	isa_ok $asset, $class;
	ok ! defined $asset->uploader, 'undef uploader stays undef';
	ok ! defined $asset->label,    'undef label stays undef';
	ok ! defined $asset->digest,   'undef digest stays undef';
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
		my $asset = $class->new( \%hash );
		ok ! defined $asset, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a release asset field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $asset = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $asset->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Release::Asset>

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
