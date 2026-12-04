package Ghojo::Result::Base;
use v5.40;
use builtin qw(load_module);
no warnings qw(experimental::builtin);

use overload
	'bool'   => sub { $_[0]->is_success },
	'""'     => sub { overload::StrVal( $_[0] ) },  # the plain ref string, not the data
	'0+'     => sub { refaddr( $_[0] ) },
	fallback => 1;

sub DESTROY {}

sub new ( $class, %args ) {
	if( exists $args{'errors'} and $args{'errors'}->@* ) {
		return $class->failure_class->new(%args);
		}
	my $method = ( exists $args{'errors'} and $args{'errors'}->@* )
		? 'failure_class' : 'success_class';

	$class->$method->new(%args);
	}

sub simple_success ($class) {
	$class->success_class->new;
	}

sub simple_failure ($class, @messages) {
	$class->failure_class->simple( @messages );
	}

sub collection_class {
	state $class = load_module('Mojo::Collection');
	return $class;
	}

sub failure_class {
	state $class = load_module('Ghojo::Result::Failure');
	return $class;
	}

sub success_class {
	state $class = load_module('Ghojo::Result::Success');
	return $class;
	}

sub errors     ($self) { $self->{errors} // $self->collection_class->new }
sub has_errors ($self) { $self->errors->size ? true : false }
sub is_success ($self) { false }
sub is_failure ($self) { false }

sub objects     ($self) { $self->{objects} // $self->collection_class->new }
sub has_objects ($self) { $self->objects->size ? true : false }

sub if ($self, $coderef = sub {$_[0]}) {
	return $self if $self->is_failure;
	$self->_run($coderef);
	};
sub else ($self, $coderef) {
	return $self if $self->is_success;
	$self->_run($coderef);
	};
sub _run ($self, $coderef) {
	local $_;
	$_ = $self;
	$coderef->();
	return $self;
	}

__PACKAGE__;
