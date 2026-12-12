#!perl

=encoding utf8

=head1 NAME

pages.t - test Ghojo::Type::Repository::Pages

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Pages>, which holds a
GitHub Pages site.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Pages';

my %required = (
	url        => 'https://api.github.com/repos/github/developer.github.com/pages',
	status     => 'built',
	cname      => 'developer.github.com',
	custom_404 => false,
	public     => true,
	);

my %full = (
	%required,
	html_url                     => 'https://developer.github.com',
	build_type                   => 'legacy',
	source                       => { branch => 'master', path => '/' },
	pending_domain_unverified_at => '2024-04-30T19:33:31Z',
	protected_domain_state       => 'verified',
	https_certificate            => {
		state       => 'approved',
		description => 'Certificate is approved',
		domains     => [ 'developer.github.com' ],
		expires_at  => '2021-05-22',
		},
	https_enforced               => true,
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
		my $pages = $class->new( { $hash->%* } );
		isa_ok $pages, $class, $name;
		is_deeply [ sort keys $pages->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		is scalar @warnings, 0, "$name does not warn";
		}
	};

=item * fields

Each field is a method that returns its value, C<source> and
C<https_certificate> are plain hashes, and C<pending_domain_unverified_at>
is a L<Ghojo::Type::Value::DateTime>.

=cut

subtest 'fields' => sub {
	my $pages = $class->new( { %full } );
	is $pages->url, 'https://api.github.com/repos/github/developer.github.com/pages', 'url';
	is $pages->status, 'built', 'status';
	is $pages->cname, 'developer.github.com', 'cname';
	ok ! $pages->custom_404, 'custom_404';
	ok $pages->public, 'public';
	is $pages->html_url, 'https://developer.github.com', 'html_url';
	is $pages->build_type, 'legacy', 'build_type';
	is $pages->protected_domain_state, 'verified', 'protected_domain_state';
	ok $pages->https_enforced, 'https_enforced';

	is ref $pages->source, 'HASH', 'source is a plain hash';
	is $pages->source->{branch}, 'master', 'source branch';
	is $pages->source->{path}, '/', 'source path';

	is ref $pages->https_certificate, 'HASH', 'https_certificate is a plain hash';
	is $pages->https_certificate->{state}, 'approved', 'https_certificate state';
	is_deeply $pages->https_certificate->{domains}, [ 'developer.github.com' ], 'https_certificate domains';
	is $pages->https_certificate->{expires_at}, '2021-05-22', 'https_certificate expires_at';

	isa_ok $pages->pending_domain_unverified_at, 'Ghojo::Type::Value::DateTime', 'pending_domain_unverified_at';
	is $pages->pending_domain_unverified_at->moment, '2024-04-30T19:33:31Z', 'pending_domain_unverified_at keeps the moment';
	};

=item * undefined fields

A nullable required field that is C<undef> stays C<undef>, and the
object is still made.

=cut

subtest 'undefined fields' => sub {
	my $pages = $class->new( { %required, status => undef, cname => undef, build_type => undef, pending_domain_unverified_at => undef } );
	isa_ok $pages, $class;
	ok ! defined $pages->status,                       'undef status stays undef';
	ok ! defined $pages->cname,                        'undef cname stays undef';
	ok ! defined $pages->build_type,                   'undef build_type stays undef';
	ok ! defined $pages->pending_domain_unverified_at, 'undef pending_domain_unverified_at stays undef';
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
		my $pages = $class->new( \%hash );
		ok ! defined $pages, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a Pages site field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $pages = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $pages->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Pages>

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
