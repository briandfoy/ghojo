package Ghojo::Error::RateLimited;
use v5.40;
use parent qw(Ghojo::Error::Base);

sub next_allowed ( $self ) { $self->{next_allowed} }

1;
