package Ghojo::Error::MissingScope;
use v5.40;
use parent qw(Ghojo::Error::Base);

sub needed ( $self ) { $self->{needed} // [] }
sub has    ( $self ) { $self->{has}    // [] }

1;
