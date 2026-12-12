#!perl

=encoding utf8

=head1 NAME

hook.t - test Ghojo::Type::Hook

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Hook>, which holds a repository or
organization webhook.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Hook';

my %org_hook = (
	id             => 1,
	type           => 'Organization',
	name           => 'web',
	active         => true,
	events         => [ 'push', 'pull_request' ],
	config         => { url => 'http://example.com/2', content_type => 'form', insecure_ssl => '0' },
	url            => 'https://api.github.com/orgs/octocat/hooks/1',
	ping_url       => 'https://api.github.com/orgs/octocat/hooks/1/pings',
	deliveries_url => 'https://api.github.com/orgs/octocat/hooks/1/deliveries',
	created_at     => '2026-11-01T12:00:00Z',
	updated_at     => '2026-12-01T12:00:00Z',
	);

my %repo_hook = (
	%org_hook,
	type           => 'Repository',
	url            => 'https://api.github.com/repos/octocat/Hello-World/hooks/1',
	ping_url       => 'https://api.github.com/repos/octocat/Hello-World/hooks/1/pings',
	test_url       => 'https://api.github.com/repos/octocat/Hello-World/hooks/1/test',
	deliveries_url => 'https://api.github.com/repos/octocat/Hello-World/hooks/1/deliveries',
	last_response  => { code => 200, status => 'active', message => 'OK' },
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

The object keeps every field it is given, as an organization's webhook
and as a repository's webhook.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ org => \%org_hook ], [ repo => \%repo_hook ] ) {
		my( $name, $hash ) = $shape->@*;
		my $hook = $class->new( { $hash->%* } );
		isa_ok $hook, $class, $name;
		is_deeply [ sort keys $hook->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, C<config> is a
L<Ghojo::Type::Hook::Config>, the timestamps are
L<Ghojo::Type::Value::DateTime> objects, and an organization's webhook
has no C<test_url> or C<last_response>.

=cut

subtest 'fields' => sub {
	my $hook = $class->new( { %repo_hook } );
	is $hook->id, 1, 'id';
	is $hook->type, 'Repository', 'type';
	is $hook->name, 'web', 'name';
	ok $hook->active, 'active';
	is_deeply $hook->events, [ 'push', 'pull_request' ], 'events';
	is $hook->url, 'https://api.github.com/repos/octocat/Hello-World/hooks/1', 'url';
	is $hook->ping_url, 'https://api.github.com/repos/octocat/Hello-World/hooks/1/pings', 'ping_url';
	is $hook->test_url, 'https://api.github.com/repos/octocat/Hello-World/hooks/1/test', 'test_url';
	is $hook->deliveries_url, 'https://api.github.com/repos/octocat/Hello-World/hooks/1/deliveries', 'deliveries_url';
	is $hook->last_response->{code}, 200, 'last_response code';
	is $hook->last_response->{message}, 'OK', 'last_response message';

	isa_ok $hook->config, 'Ghojo::Type::Hook::Config', 'config';
	is $hook->config->url, 'http://example.com/2', 'config url';
	is $hook->config->content_type, 'form', 'config content_type';

	isa_ok $hook->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $hook->created_at->moment, Time::Moment->from_string( '2026-11-01T12:00:00Z' ), 'created_at time';
	isa_ok $hook->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $hook->updated_at->moment, Time::Moment->from_string( '2026-12-01T12:00:00Z' ), 'updated_at time';

	my $org = $class->new( { %org_hook } );
	ok ! defined $org->test_url, 'org hook has no test_url';
	ok ! defined $org->last_response, 'org hook has no last_response';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $hook = $class->new;
	ok ! defined $hook, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	foreach my $field ( qw(id url type name active events config ping_url created_at updated_at) ) {
		my %missing = %org_hook;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $hook = $class->new( { %missing } );
		ok ! defined $hook, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a webhook field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $hook = $class->new( { %org_hook, bogus => 1 } );
	is_deeply [ sort keys $hook->%* ], [ sort keys %org_hook ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Hook>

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
