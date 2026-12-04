package Ghojo::Error::Mismatch;
use v5.40;
use parent qw(Ghojo::Error::Base);

sub expected ( $self ) { $self->{expected} }
sub got      ( $self ) { $self->{got} }

1;
