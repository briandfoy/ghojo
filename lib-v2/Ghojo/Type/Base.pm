package Ghojo::Type::Base;
use v5.40;
use parent qw( Hash::AsObject );

use Carp qw(carp);
use List::Util qw(any);
use overload ();

use Ghojo::Type::Repository;
use Ghojo::Type::User;
use Ghojo::Type::Value::DateTime;

sub new ( $class, $hash = {} ) {
	my %accepts = map { $_ => 1 } $class->_accepts;

	my %data;
	foreach my $key ( sort keys $hash->%* ) {
		if( exists $accepts{$key} ) {
			$data{$key} = $hash->{$key};
			}
		else {
			carp "$class does not accept key <$key>";
			}
		}

	foreach my $field ( $class->_user_fields ) {
		$data{$field} = Ghojo::Type::User->new( $data{$field} ) if defined $data{$field};
		}

	foreach my $field ( $class->_repository_fields ) {
		$data{$field} = Ghojo::Type::Repository->new( $data{$field} ) if defined $data{$field};
		}

	foreach my $field ( $class->_datetime_fields ) {
		next unless defined $data{$field};
		my $time = Ghojo::Type::Value::DateTime->new( $data{$field} );
		$data{$field} = $time if defined $time;
		}

	my $self = $class->SUPER::new( \%data );
	return unless $self->_validate;
	return $self;
	}

sub can ( $invocant, $method ) {
	return $invocant->SUPER::can( $method ) if any { $_ eq $method } $invocant->_accepts;
	return UNIVERSAL::can( $invocant, $method );
	}

sub _accepts ( $class ) { () }

sub _user_fields ( $class ) { () }

sub _repository_fields ( $class ) { () }

sub _datetime_fields ( $class ) { () }

sub _validate ( $self ) { true }

# Hash::AsObject answers every method, so Carp would get undef here
sub CARP_TRACE ( $self, @ ) { overload::StrVal( $self ) }

=encoding utf8

=head1 NAME

Ghojo::Type::Base - the base class for every Ghojo type

=head1 SYNOPSIS

	use Ghojo::Type::Label;

	my $label = Ghojo::Type::Label->new( $hash_from_json );
	say $label->name;

=head1 DESCRIPTION

Every type in C<Ghojo::Type::> inherits from this class. A type is
the JSON object from a GitHub response, blessed into the class for
the thing it represents. For now it's all L<Hash::AsObject>, so each
key in the object is also a method.

=over 4

=item * new( HASH_REF )

Makes a new object from the keys in HASH_REF that the class accepts
(see C<_accepts>). It warns about each key it does not accept and
leaves it out. The fields that C<_user_fields> names come back as
L<Ghojo::Type::User> objects, and the fields that C<_repository_fields>
names come back as L<Ghojo::Type::Repository> objects, and the fields
that C<_datetime_fields> names come back as
L<Ghojo::Type::Value::DateTime> objects. A timestamp field that is not
a timestamp keeps its value, and L<Ghojo::Type::Value::DateTime> warns
about it. A field that is C<undef>
stays C<undef>, and HASH_REF itself is not changed. If C<_validate>
returns false, C<new> returns nothing.

=item * can( METHOD )

Returns a code reference for METHOD if the type has it, and undef if
it doesn't. A type has a method for each field it accepts (see
C<_accepts>), and for each method its class defines.

L<Hash::AsObject>'s own C<can> says yes to every name, so this version
answers from the fields and the real methods instead.

=back

=head2 Subclassing

=over 4

=item * _accepts

Returns the list of keys the constructor accepts. The base version
accepts no keys.

=item * _user_fields

Returns the list of fields that hold a user. C<new> makes each one a
L<Ghojo::Type::User>. The base version returns no fields.

=item * _repository_fields

Returns the list of fields that hold a repository. C<new> makes each
one a L<Ghojo::Type::Repository>. The base version returns no fields.

=item * _datetime_fields

Returns the list of fields that hold a timestamp. C<new> makes each
one a L<Ghojo::Type::Value::DateTime>. The base version returns no
fields.

=item * _validate

Adjusts and checks the new object. Returns true if the object is
good and false if it is not. The base version always returns true.

=back

=head1 SOURCE AVAILABILITY

This module is in Github:

	https://github.com/briandfoy/ghojo

=head1 AUTHOR

brian d foy, C<< <briandfoy@pobox.com> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2016-2026, brian d foy <briandfoy@pobox.com>. All rights reserved.

This program is free software; you can redistribute it and/or modify
it under the Artistic License 2. A LICENSE file should have accompanied
this distribution.

=cut

__PACKAGE__
