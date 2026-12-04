#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Get a list of contributors.
#
# GitHub operations:
#   repos/list-contributors    GET /repos/{owner}/{repo}/contributors?anon=...
#
# GitHub sorts by number of contributions already. With anon => 1 it
# also returns committers who aren't GitHub users (no login, just a
# name and email).
use v5.40;
use Ghojo;

my( $owner, $name ) = @ARGV;

my $gh   = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $repo = $gh->repository( $owner, $name );

my $contributors = $repo->list_contributors( anon => 1 );

$contributors->objects->each( sub {
	# A Ghojo::Type::Contributor. Anonymous ones have a name and email
	# but no account; the rest have an Owner.
	my $who = $_->is_anonymous->objects->first ? $_->name : $_->owner->login;
	printf "%5d %s\n", $_->contributions, $who;
	} );

say "Could not list contributors: ", $contributors->errors->first unless $contributors;

# Top five accounts with their display names (->name fetches each
# account once).
$contributors->objects
	->grep( sub { ! $_->is_anonymous->objects->first } )
	->head( 5 )
	->map( sub { $_->owner } )
	->each( sub { say $_->login, "\t", $_->name->objects->first // '' } );
