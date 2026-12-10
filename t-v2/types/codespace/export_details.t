#!perl

=encoding utf8

=head1 NAME

export_details.t - test Ghojo::Type::Codespace::ExportDetails

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Codespace::ExportDetails>, which holds
the details of a codespace export.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Codespace::ExportDetails';

my %started = (
	id           => 'latest',
	state        => 'in_progress',
	export_url   => 'https://api.github.com/user/codespaces/monalisa-octocat-hello-world-g4wpq6h95q/exports/latest',
	completed_at => undef,
	branch       => undef,
	sha          => undef,
	html_url     => undef,
	);

my %done = (
	%started,
	state        => 'succeeded',
	completed_at => '2021-01-01T19:01:12Z',
	branch       => 'codespace-monalisa-octocat-hello-world-g4wpq6h95q',
	sha          => 'fd95a81ca01e48ede9f39c799ecbcef817b8a3b2',
	html_url     => 'https://github.com/octocat/hello-world/tree/codespace-monalisa-octocat-hello-world-g4wpq6h95q',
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

The object keeps every field it is given, for an export in progress
and a finished one, and has no fields when it is given nothing. The
schema has no required fields.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ started => \%started ], [ done => \%done ] ) {
		my( $name, $hash ) = $shape->@*;
		my $export = $class->new( { $hash->%* } );
		isa_ok $export, $class, $name;
		is_deeply [ sort keys $export->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value, C<completed_at> is a
L<Ghojo::Type::Value::DateTime>, and the nullable fields of an export
in progress stay undefined.

=cut

subtest 'fields' => sub {
	my $done = $class->new( { %done } );
	is $done->id, 'latest', 'id';
	is $done->state, 'succeeded', 'state';
	is $done->export_url, 'https://api.github.com/user/codespaces/monalisa-octocat-hello-world-g4wpq6h95q/exports/latest', 'export_url';
	is $done->branch, 'codespace-monalisa-octocat-hello-world-g4wpq6h95q', 'branch';
	is $done->sha, 'fd95a81ca01e48ede9f39c799ecbcef817b8a3b2', 'sha';
	is $done->html_url, 'https://github.com/octocat/hello-world/tree/codespace-monalisa-octocat-hello-world-g4wpq6h95q', 'html_url';

	isa_ok $done->completed_at, 'Ghojo::Type::Value::DateTime', 'completed_at';
	is $done->completed_at->moment, '2021-01-01T19:01:12Z', 'completed_at keeps the moment';

	my $started = $class->new( { %started } );
	is $started->state, 'in_progress', 'started state';
	foreach my $field ( qw(completed_at branch sha html_url) ) {
		ok ! defined $started->$field(), "undefined $field stays undefined";
		}
	};

=item * unknown keys

A key that is not an export field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $export = $class->new( { id => 'latest', bogus => 1 } );
	is_deeply [ keys $export->%* ], [ 'id' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Codespace::ExportDetails>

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
