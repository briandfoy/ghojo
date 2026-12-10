#!perl

=encoding utf8

=head1 NAME

topic_result_item.t - test Ghojo::Type::Search::TopicResultItem

=head1 DESCRIPTION

These tests check L<Ghojo::Type::Search::TopicResultItem>, which holds
a topic that matched a topic search.

=head1 TESTS

=over 4

=cut

use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $class = 'Ghojo::Type::Search::TopicResultItem';

my %item = (
	name              => 'ruby',
	display_name      => 'Ruby',
	short_description => 'Ruby is a scripting language designed for simplified object-oriented programming.',
	description       => 'Ruby was developed by Yukihiro "Matz" Matsumoto in 1995.',
	created_by        => 'Yukihiro Matsumoto',
	released          => 'December 21, 1995',
	featured          => true,
	curated           => true,
	score             => 1,
	repository_count  => 1000,
	logo_url          => undef,
	related           => [ { topic_relation => { id => 1, name => 'rails', topic_id => 2, relation_type => 'related' } } ],
	aliases           => undef,
	);

my %timestamps = (
	created_at => '2016-11-28T22:03:59Z',
	updated_at => '2017-10-30T18:16:32Z',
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
	my %all = ( %item, %timestamps );
	my $topic = $class->new( { %all } );
	isa_ok $topic, $class;
	is_deeply [ sort keys $topic->%* ], [ sort keys %all ], 'keeps every field';

	my $empty = $class->new;
	isa_ok $empty, $class, 'with no argument';
	is_deeply [ keys $empty->%* ], [], 'no argument has no fields';
	};

=item * fields

Each field is a method that returns its value.

=cut

subtest 'fields' => sub {
	my $topic = $class->new( { %item } );
	foreach my $field ( sort keys %item ) {
		is_deeply $topic->$field(), $item{$field}, $field;
		}
	};

=item * unknown keys

A key that is not a topic search result field is left out, with a
warning.

=cut

subtest 'unknown keys' => sub {
	my @warnings;
	local $SIG{__WARN__} = sub { push @warnings, @_ };
	my $topic = $class->new( { name => 'ruby', bogus => 1 } );
	is_deeply [ keys $topic->%* ], [ 'name' ], 'leaves out the unknown key';
	is scalar @warnings, 1, 'warns once';
	like $warnings[0], qr/does not accept key <bogus>/, 'warning names the key';
	};

=item * timestamps

C<created_at> and C<updated_at> are L<Ghojo::Type::Value::DateTime>
objects.

=cut

subtest 'timestamps' => sub {
	my $topic = $class->new( { %item, %timestamps } );
	foreach my $field ( sort keys %timestamps ) {
		isa_ok $topic->$field(), 'Ghojo::Type::Value::DateTime', $field;
		is $topic->$field()->moment, $timestamps{$field}, "$field keeps the moment";
		}
	};

done_testing;

=back

=head1 SEE ALSO

L<Ghojo::Type::Search::TopicResultItem>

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
