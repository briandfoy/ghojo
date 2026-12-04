use v5.40;

package Ghojo::Result::Null;

sub AUTOLOAD { $_[0] }
sub DESTROY  {}

sub new ($class, $result) { bless [$result], $class }

sub can ($self, @methods) { $self->result->can(@methods) }
sub isa ($self, $class)   { $self->result isa $class }

sub errors     { $self->result->errors }
sub has_errors { $self->result->has_errors }
sub is_success { false }

sub result     { $self->[0] }
