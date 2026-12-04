use v5.40;

package Ghojo::Result::Success;
use parent qw(Ghojo::Result::Base);

sub new ($class, %args ) {
	unless( exists $args{'objects'} and $args{'objects'}->@* ) {
		$args{'objects'} = [];
		}

	my $hash = {
		errors      => $class->collection_class->new(),
		objects     => $class->collection_class->new($args{'objects'}->@*),
		passthrough => 0,
		};

	bless $hash, $class;
	}

sub is_success ( $self ) { true }

__PACKAGE__;
