use v5.40;

package Ghojo::Result::Failure;
use parent qw(Ghojo::Result::Base);

use overload
	'""'   => sub { join "\n", $_[0]->errors->to_array->@* },
	fallback => 1;

=encoding utf8

=head1 NAME

Ghojo::Result::Failure - a result for something that did not work

=head1 SYNOPSIS

	use Ghojo::Result::Failure;

	my $result = Ghojo::Result::Failure->new( errors => [ $error ] );

	say "Failed: ", $result->errors->first unless $result;

	# a failure accepts any method and returns itself
	my $same = $result->login->name;

=head1 DESCRIPTION


A C<Failure> overloads L<Ghojo::Result::Base> for something that did not
work.

=cut

sub AUTOLOAD { $_[0] }

sub DESTROY {};

=over 4

=item * new( ARGS )

Makes a failure. It ignores any C<objects> argument, so its objects
are always empty.

=cut

sub new ($class, %args ) {
	unless( exists $args{'errors'} and $args{'errors'}->@* ) {
		$args{'errors'} = [ 'Unspecified error' ];
		}

	my $hash = {
		errors      => $class->collection_class->new($args{'errors'}->@*),
		};

	bless $hash, $class;
	}

=item * is_concrete

Returns true.

=cut

sub is_concrete { true }

=item * is_failure

Overloads the base method to return C<true>.

=cut

sub is_failure ( $self ) { true }

=back

=head1 SEE ALSO

L<Ghojo::Result::Base>, L<Ghojo::Result::Success>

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
