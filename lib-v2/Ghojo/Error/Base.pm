package Ghojo::Error::Base;
use v5.40;

use overload '""' => sub { $_[0]->message }, fallback => 1;

sub new ( $class, %args ) {
	# uncoverable condition false
	$args{message} //= ( $class =~ s/\AGhojo::Error:://r ) . ' error';
	bless { %args }, $class;
	}

sub message ( $self ) { $self->{message} }
sub code    ( $self ) { $self->{code} }
sub kind    ( $self ) { ref( $self ) =~ s/\AGhojo::Error:://r }

1;
