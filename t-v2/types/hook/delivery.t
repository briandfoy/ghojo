#!perl

=encoding utf8

=head1 NAME

delivery.t - test Ghojo::Type::Hook::Delivery

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Hook::Delivery>, which holds one
delivery of a webhook.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

use Time::Moment;

my $class = 'Ghojo::Type::Hook::Delivery';

my %listed = (
	id              => 12345678,
	guid            => '0b989ba4-242f-11e5-81e1-c7b6966d2516',
	delivered_at    => '2026-12-01T12:00:00Z',
	redelivery      => false,
	duration        => 0.27,
	status          => 'OK',
	status_code     => 200,
	event           => 'issues',
	action          => 'opened',
	installation_id => 123,
	repository_id   => 456,
	throttled_at    => '2026-12-01T12:05:00Z',
	);

my %full = (
	%listed,
	url      => 'https://www.example.com',
	request  => {
		headers => { 'X-GitHub-Event' => 'issues' },
		payload => { action => 'opened' },
		},
	response => {
		headers => { 'Content-Type' => 'text/html;charset=utf-8' },
		payload => 'ok',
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

The object keeps every field it is given, as a delivery in a list and
as one delivery.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ listed => \%listed ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $delivery = $class->new( { $hash->%* } );
		isa_ok $delivery, $class, $name;
		is_deeply [ sort keys $delivery->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, the timestamps are
L<Ghojo::Type::Value::DateTime> objects, and a delivery in a list has
no request or response.

=cut

subtest 'fields' => sub {
	my $delivery = $class->new( { %full } );
	is $delivery->id, 12345678, 'id';
	is $delivery->guid, '0b989ba4-242f-11e5-81e1-c7b6966d2516', 'guid';
	ok ! $delivery->redelivery, 'redelivery';
	is $delivery->duration, 0.27, 'duration';
	is $delivery->status, 'OK', 'status';
	is $delivery->status_code, 200, 'status_code';
	is $delivery->event, 'issues', 'event';
	is $delivery->action, 'opened', 'action';
	is $delivery->installation_id, 123, 'installation_id';
	is $delivery->repository_id, 456, 'repository_id';
	is $delivery->url, 'https://www.example.com', 'url';
	is $delivery->request->{headers}{'X-GitHub-Event'}, 'issues', 'request header';
	is $delivery->request->{payload}{action}, 'opened', 'request payload';
	is $delivery->response->{payload}, 'ok', 'response payload';

	isa_ok $delivery->delivered_at, 'Ghojo::Type::Value::DateTime', 'delivered_at';
	is $delivery->delivered_at->moment, Time::Moment->from_string( '2026-12-01T12:00:00Z' ), 'delivered_at time';
	isa_ok $delivery->throttled_at, 'Ghojo::Type::Value::DateTime', 'throttled_at';
	is $delivery->throttled_at->moment, Time::Moment->from_string( '2026-12-01T12:05:00Z' ), 'throttled_at time';

	my $listed = $class->new( { %listed } );
	ok ! defined $listed->request, 'listed has no request';
	ok ! defined $listed->response, 'listed has no response';
	ok ! defined $listed->url, 'listed has no url';
	};

=item * required fields

Without one of the required fields, or with no argument at all, C<new>
warns and returns nothing. A required field that is C<undef> is still
there.

=cut

subtest 'required fields' => sub {
	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $delivery = $class->new;
	ok ! defined $delivery, 'no object with no argument';
	is scalar @warnings, 1, 'warns once with no argument';
	like $warnings[0], qr/\Q$class\E is missing required key/, 'warning names the class';
	}

	{
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $delivery = $class->new( { %listed, action => undef, installation_id => undef, repository_id => undef } );
	isa_ok $delivery, $class, 'with undef required fields';
	is scalar @warnings, 0, 'no warning for undef required fields';
	}

	foreach my $field ( qw(id guid delivered_at redelivery duration status status_code event action installation_id repository_id) ) {
		my %missing = %listed;
		delete $missing{$field};

		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my $delivery = $class->new( { %missing } );
		ok ! defined $delivery, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}
	};

=item * unknown keys

A key that is not a delivery field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $delivery = $class->new( { %listed, bogus => 1 } );
	is_deeply [ sort keys $delivery->%* ], [ sort keys %listed ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Hook::Delivery>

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
