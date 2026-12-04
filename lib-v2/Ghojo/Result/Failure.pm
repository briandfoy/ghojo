use v5.40;

package Ghojo::Result::Failure;
use parent qw(Ghojo::Result::Base);

sub AUTOLOAD { $_[0] }
sub DESTROY {};

sub new ($class, %args ) {
	unless( exists $args{'errors'} and $args{'errors'}->@* ) {
		$args{'errors'} = [ 'Unspecified error' ];
		}

	my $hash = {
		errors      => $class->collection_class->new($args{'errors'}->@*),
		};

	bless $hash, $class;
	}

sub is_failure ( $self ) { true }

__PACKAGE__;
