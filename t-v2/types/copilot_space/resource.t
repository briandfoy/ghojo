#!perl

=encoding utf8

=head1 NAME

resource.t - test Ghojo::Type::CopilotSpace::Resource

=head1 DESCRIPTION

These tests check L<Ghojo::Type::CopilotSpace::Resource>, which holds
a resource attached to a Copilot Space.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::CopilotSpace::Resource';

my %required = (
	id            => 1,
	resource_type => 'free_text',
	metadata      => { name => 'notes.txt', text => 'Some helpful notes' },
	created_at    => '2025-01-01T00:00:00Z',
	updated_at    => '2025-01-02T00:00:00Z',
	);

my %full = (
	%required,
	copilot_chat_attachment_id => 37,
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
fields and with every field.

=cut

subtest 'new' => sub {
	foreach my $shape ( [ required => \%required ], [ full => \%full ] ) {
		my( $name, $hash ) = $shape->@*;
		my $resource = $class->new( { $hash->%* } );
		isa_ok $resource, $class, $name;
		is_deeply [ sort keys $resource->%* ], [ sort keys $hash->%* ], "$name keeps every field";
		}
	};

=item * fields

Each field is a method that returns its value, and C<created_at> and
C<updated_at> are L<Ghojo::Type::Value::DateTime> objects.

=cut

subtest 'fields' => sub {
	my $resource = $class->new( { %full } );
	is $resource->id, 1, 'id';
	is $resource->resource_type, 'free_text', 'resource_type';
	is $resource->copilot_chat_attachment_id, 37, 'copilot_chat_attachment_id';

	is $resource->metadata->{name}, 'notes.txt', 'metadata name';
	is $resource->metadata->{text}, 'Some helpful notes', 'metadata text';

	isa_ok $resource->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';
	is $resource->created_at->moment, '2025-01-01T00:00:00Z', 'created_at keeps the moment';
	isa_ok $resource->updated_at, 'Ghojo::Type::Value::DateTime', 'updated_at';
	is $resource->updated_at->moment, '2025-01-02T00:00:00Z', 'updated_at keeps the moment';

	my $no_attachment = $class->new( { %required, copilot_chat_attachment_id => undef } );
	isa_ok $no_attachment, $class, 'with undefined copilot_chat_attachment_id';
	ok ! defined $no_attachment->copilot_chat_attachment_id, 'undefined copilot_chat_attachment_id stays undefined';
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
		my $resource = $class->new( \%hash );
		ok ! defined $resource, "no object without $field";
		is scalar @warnings, 1, "warns once without $field";
		like $warnings[0], qr/missing required key <\Q$field\E>/, "warning names $field";
		}

	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	ok ! defined $class->new, 'no object with no argument';
	};

=item * unknown keys

A key that is not a resource field is left out, with a warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $resource = $class->new( { %required, bogus => 1 } );
	is_deeply [ sort keys $resource->%* ], [ sort keys %required ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::CopilotSpace::Resource>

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
