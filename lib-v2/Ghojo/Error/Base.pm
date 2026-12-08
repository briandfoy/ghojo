package Ghojo::Error::Base;
use v5.40;

=encoding utf8

=head1 NAME

Ghojo::Error::Base - the shared interface for Ghojo errors

=head1 SYNOPSIS

	use Ghojo::Error::NotFound;

	my $error = Ghojo::Error::NotFound->new(
		message => 'Not Found',
		code    => 404,
		);

	say $error->kind;     # NotFound
	say $error->message;  # Not Found
	say $error->code;     # 404
	say "Failed: $error"; # Failed: Not Found

=head1 DESCRIPTION

An error describes one thing that went wrong when Ghojo talked to
GitHub. A L<Ghojo::Result::Failure> holds its errors, and each one is
an instance of a subclass of this class, one for each kind of error:

=over 4

=item * L<Ghojo::Error::Mismatch>

=item * L<Ghojo::Error::MissingScope>

=item * L<Ghojo::Error::NeedsAuth>

=item * L<Ghojo::Error::NoMethod>

=item * L<Ghojo::Error::NotFound>

=item * L<Ghojo::Error::NotLoaded>

=item * L<Ghojo::Error::RateLimited>

=item * L<Ghojo::Error::ServerError>

=item * L<Ghojo::Error::Unclassified>

=item * L<Ghojo::Error::Validation>

=back

Every error has a message and a code. Some kinds carry more, such as
the time L<Ghojo::Error::RateLimited> says you can try again.

=head2 Overloading

=over 4

=item * ""

The error turns into its message wherever it is used as a string.

=back

=cut

use overload '""' => sub { $_[0]->message }, fallback => 1;

=head2 Class methods

=over 4

=item * new( ARGS )

Create a new error from the key-value pairs in ARGS:

=over 4

=item * message

A string that says what went wrong. Without one, the message is the
kind followed by C<error>, such as C<NotFound error>. An empty message
stays empty.

=item * code

The code for the error, such as an HTTP status, or nothing.

=back

A subclass may take more keys for what its kind carries.

=cut

sub new ( $class, %args ) {
	# uncoverable condition false
	$args{message} //= ( $class =~ s/\AGhojo::Error:://r ) . ' error';
	bless { %args }, $class;
	}

=back

=head2 Instance methods

=over 4

=item * message

Returns the message.

=cut

sub message ( $self ) { $self->{message} }

=item * code

Returns the code, or C<undef> if the error has none.

=cut

sub code    ( $self ) { $self->{code} }

=item * kind

Returns the kind of error, the last part of its class name, such as
C<NotFound> for L<Ghojo::Error::NotFound>.

=cut

sub kind    ( $self ) { ref( $self ) =~ s/\AGhojo::Error:://r }

=back

=head1 SEE ALSO

=over 4

=item * Ghojo::Result::Failure

L<Ghojo::Result::Failure>

=back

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

1;
