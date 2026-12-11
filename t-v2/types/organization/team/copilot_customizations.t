#!perl

=encoding utf8

=head1 NAME

copilot_customizations.t - test Ghojo::Type::Organization::Team::CopilotCustomizations

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Organization::Team::CopilotCustomizations>,
which holds a team's Copilot customization document.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Organization::Team::CopilotCustomizations';

my %full = (
	pluginAssignments => {
		'code-review@acme-marketplace' => { state => 'defaultEnabled' },
		},
	extraKnownMarketplaces => {
		'acme-marketplace' => {
			source => { source => 'github', repo => 'acme/copilot-marketplace' },
			},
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

The object keeps every field it is given, and has no fields when it is
given nothing.

=cut

subtest 'new' => sub {
	my $customizations = $class->new( { %full } );
	isa_ok $customizations, $class;
	is_deeply [ sort keys $customizations->%* ], [ qw(extraKnownMarketplaces pluginAssignments) ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $customizations = $class->new( { %full } );

	my $plugins = $customizations->pluginAssignments;
	is_deeply [ keys $plugins->%* ], [ 'code-review@acme-marketplace' ], 'pluginAssignments keys';
	is $plugins->{'code-review@acme-marketplace'}{state}, 'defaultEnabled', 'plugin state';

	my $marketplaces = $customizations->extraKnownMarketplaces;
	is_deeply [ keys $marketplaces->%* ], [ 'acme-marketplace' ], 'extraKnownMarketplaces keys';
	is $marketplaces->{'acme-marketplace'}{source}{source}, 'github', 'marketplace source';
	is $marketplaces->{'acme-marketplace'}{source}{repo}, 'acme/copilot-marketplace', 'marketplace repo';

	my $partial = $class->new( { pluginAssignments => {} } );
	ok ! defined $partial->extraKnownMarketplaces, 'missing field is undef';
	};

=item * unknown keys

A key that is not a customization document field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $customizations = $class->new( { pluginAssignments => {}, bogus => 1 } );
	is_deeply [ keys $customizations->%* ], [ 'pluginAssignments' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Organization::Team::CopilotCustomizations>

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
