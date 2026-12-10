package Ghojo::Result::Base;
use v5.40;
use builtin qw(load_module);
no warnings qw(experimental::builtin);

=encoding utf8

=head1 NAME

Ghojo::Result::Base - the shared interface for Ghojo results

=head1 SYNOPSIS

	use Ghojo::Result::Base;

	my $result = Ghojo::Result::Base->new( objects => [ $user ] );
	my $result = Ghojo::Result::Base->new( errors  => [ $error ] );

	my $success = Ghojo::Result::Base->simple_success;
	my $failure = Ghojo::Result::Base->simple_failure( 'Not found' );

	$result
		->if(   sub { say "Got ", $_->objects->size, " objects" } )
		->else( sub { say "Failed: ", $_->errors->first } );

	say "It worked" if $result;

=head1 DESCRIPTION

A result is what Ghojo returns from anything that talks to GitHub.
It is always one of two subclasses, L<Ghojo::Result::Success> or
L<Ghojo::Result::Failure>, and both have the same interface. This
class supplies that interface and its defaults; the subclasses
override only what makes them different.

Use the methods to tell a success from a failure. A result is true
in boolean context when it is a success and false when it is a
failure.

=head2 Overloading

=over 4

=item * bool

True if the result C<is_success>, false otherwise.

=item * ""

A subclass specific stringification.

=back

=cut

use overload
	'bool'   => sub { $_[0]->is_success },
	fallback => 1;

# uncoverable subroutine
sub DESTROY {}

=head2 Make a result

=over 4

=item * new( ARGS )

Returns a L<Ghojo::Result::Failure> if the C<errors> argument is
a non-empty array reference, and a L<Ghojo::Result::Success>
otherwise. The arguments pass through to that class's C<new>:

=over 4

=item * errors

The errors, used by a failure.

=item * objects

Returns the collection instance for the return values wrapped by the
result. Typically, these will only be in the success class, and the
failure class will return an empty collection.

=item * extras

A hash reference of other things the answer had besides the objects,
used by a success.

=back

=cut

sub new ( $class, %args ) {
	my $method = ( exists $args{'errors'} and $args{'errors'}->@* )
		? 'failure_class' : 'success_class';

	$class->$method->new(%args);
	}

=item * simple_success

Returns a basic success class object.

=cut

sub simple_success ($class) {
	$class->success_class->new;
	}

=item * simple_failure( MESSAGES )

Returns a basic success class object using MESSAGES as the list of error
messages.

=cut

sub simple_failure ($class, @messages) {
	$class->failure_class->new( errors => \@messages );
	}

=back

=head2 Classes

These class methods name the classes this one uses, and load them
the first time they are called. A subclass may override them.

=over 4

=item * collection_class

The name of the class to use to construct failure objects. The base definition
uses L<Mojo::Collection>, and any override must supply the same interface.

=cut

sub collection_class {
	state $class = load_module('Mojo::Collection');
	return $class;
	}

=item * failure_class

The name of the class to use to construct failure objects. The base definition
uses L<Ghojo::Result::Failure>.

=cut

sub failure_class {
	state $class = load_module('Ghojo::Result::Failure');
	return $class;
	}

=item * success_class

The name of the class to use to construct failure objects. The base definition
uses L<Ghojo::Result::Success>
.
=cut

sub success_class {
	state $class = load_module('Ghojo::Result::Success');
	return $class;
	}

=back

=head2 Instance methods

=over 4

=item * errors

A L<Mojo::Collection> instance of the error messages.

=item * extras

A hash reference of the fields GitHub sent alongside the list of
objects, such as Search's C<total_count> and C<incomplete_results>.
It is empty when there are none, and always empty for a failure.

=item * has_errors

True if there is at least one error message.

=item * is_abstract

The opposite of C<is_concrete>. True means the class is not designed for
people to use and is internals only.

=item * is_concrete

False, unless a subclass overrides it. This signals if this is a true end class
or a abstract class. Classes designed for people to interact with directly should
return true.

=item * is_success

Always false, unless a subclass overrides it.

=item * is_failure

Always false, unless a subclass overrides it.

=cut

# uncoverable condition false
sub errors      ($self) { $self->{errors} // $self->collection_class->new }
sub extras      ($self) { $self->{extras} // {} }
sub has_errors  ($self) { $self->errors->size ? true : false }

sub is_abstract ($self) { ! $self->is_concrete }
sub is_concrete ($self) { false }
sub is_failure  ($self) { false }
sub is_success  ($self) { false }

=item * objects

A L<Mojo::Collection> of the return values for the thing that created the
result.

=item * has_objects

True if there is at least one object.

=cut

sub has_objects ($self) { $self->objects->size ? true : false }
# uncoverable condition false
sub objects     ($self) { $self->{objects} // $self->collection_class->new }

=back

=head2 Branch on the result

Each of these runs its callback with C<$_> set to the result, then
returns the result so the calls can chain. C<$_> is restored after
the callback.

=over 4

=item * if( CODE_REF )

Runs CODE_REF if the result is not a failure, in which case it returns the
invocant. This returns the last evaluated expression of CODE_REF.

The default CODE_REF is a subroutine which returns the invocant.

=cut

sub if ($self, $coderef = sub { $_ }) {
	return $self if $self->is_failure;
	$self->_run($coderef);
	};

=item * else( CODE_REF )

Runs CODE_REF if the result is not a success, in which case it returns the
invocant. The default CODE_REF is a subroutine which returns the invocant.

=cut

sub else ($self, $coderef) {
	return $self if $self->is_success;
	$self->_run($coderef);
	};

sub _run ($self, $coderef) {
	local $_;
	$_ = $self;
	$coderef->();
	}

=back

=head1 SEE ALSO

L<Ghojo::Result::Success>, L<Ghojo::Result::Failure>

=head1 SOURCE AVAILABILITY

This module is in Github:

	https://github.com/briandfoy/ghojo

=head1 AUTHOR

brian d foy, C<< <briandfoy@pobox.com> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2016-2026, brian d foy <briandfoy@pobox.com>. All rights reserved.

This program is free software; you can redistribute it and/or modify
it under the Artistic License 2. A F<LICENSE> file should have accompanied
this distribution.

=cut

__PACKAGE__;
