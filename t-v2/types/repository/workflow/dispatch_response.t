#!perl

=encoding utf8

=head1 NAME

dispatch_response.t - test Ghojo::Type::Repository::Workflow::DispatchResponse

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Repository::Workflow::DispatchResponse>,
which holds the workflow run that a workflow dispatch started.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Repository::Workflow::DispatchResponse';

my %response = (
	workflow_run_id => 1,
	run_url         => 'https://api.github.com/repos/octo-org/octo-repo/actions/runs/1',
	html_url        => 'https://github.com/octo-org/octo-repo/actions/runs/1',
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

The object keeps every field it is given.

=cut

subtest 'new' => sub {
	my $object = $class->new( { %response } );
	isa_ok $object, $class;
	is_deeply [ sort keys $object->%* ], [ qw(html_url run_url workflow_run_id) ], 'keeps every field';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $object = $class->new( { %response } );
	is $object->workflow_run_id, 1, 'workflow_run_id';
	is $object->run_url, 'https://api.github.com/repos/octo-org/octo-repo/actions/runs/1', 'run_url';
	is $object->html_url, 'https://github.com/octo-org/octo-repo/actions/runs/1', 'html_url';
	};

=item * missing fields

Without one of its required keys, C<new> warns and returns nothing. A
required key whose value is undefined is still there, so C<new> makes
the object.

=cut

subtest 'missing fields' => sub {
	foreach my $field ( qw(html_url run_url workflow_run_id) ) {
		my @warnings;
		local $SIG{__WARN__} = sub { push @warnings, @_ };
		my %hash = %response;
		delete $hash{$field};
		my $object = $class->new( \%hash );
		ok ! defined $object, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required field <$field>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';

	my $null = $class->new( { %response, workflow_run_id => undef } );
	isa_ok $null, $class, 'with an undefined required field';
	ok ! defined $null->workflow_run_id, 'undefined workflow_run_id stays undefined';
	};

=item * unknown keys

A key that is not a dispatch response field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $object = $class->new( { %response, bogus => 1 } );
	is_deeply [ sort keys $object->%* ], [ qw(html_url run_url workflow_run_id) ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Repository::Workflow::DispatchResponse>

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
