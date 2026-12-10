use v5.40;

package Ghojo::Result::Success;
use parent qw(Ghojo::Result::Base);

=encoding utf8

=head1 NAME

Ghojo::Result::Success - a result for something that worked

=head1 SYNOPSIS

	use Ghojo::Result::Success;

	my $result = Ghojo::Result::Success->new( objects => [ $user ] );

	$result->objects->each( sub { say $_->login } ) if $result;

=head1 DESCRIPTION

A success is a L<Ghojo::Result::Base> for something that worked. It
is true in boolean context. See L<Ghojo::Result::Base> for the rest
of the interface.

=over 4

=item * new( ARGS )

Makes a success instance. Use the c<objects> key in the hash to set the
return values for the operation, and the C<extras> key for a hash
reference of other things the answer had.

=cut

sub new ($class, %args ) {
	unless( exists $args{'objects'} and $args{'objects'}->@* ) {
		$args{'objects'} = [];
		}

	my $hash = {
		errors      => $class->collection_class->new(),
		extras      => $args{'extras'} // {},
		objects     => $class->collection_class->new($args{'objects'}->@*),
		passthrough => 0,
		};

	bless $hash, $class;
	}

=item * is_concrete

Returns true.

=cut

sub is_concrete { true }

=item * is_success

Always true.

=cut

sub is_success ( $self ) { true }

=back

=head1 SEE ALSO

L<Ghojo::Result::Base>, L<Ghojo::Result::Failure>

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
