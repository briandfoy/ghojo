#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Get a list of a user's repositories with each one's latest commit.
#
# GitHub operations:
#   repos/list-for-user        GET /users/{username}/repos
#   repos/get-branch           GET /repos/{o}/{r}/branches/{branch}   (once per repo)
#
# The exact version is N+1 calls, so it's the case for planning first.
use v5.40;
use Ghojo;

my $login = shift // 'briandfoy';

my $gh   = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $user = $gh->user( $login );   # Owner identity; no call

# Cheap version: pushed_at is the time of the latest push to any
# branch, which is often enough. One call per 100 repos.
$user->list_repositories( sort => 'pushed' )
	->objects
	->head( 20 )
	->each( sub { printf "%-40s %s\n", $_->full_name, $_->pushed_at } );

# Exact version: the head commit of each default branch, as a prepared
# query that's planned before it runs. Each repo in the listing already
# has its default_branch, so that costs nothing; ->head is one call.
my $query = $gh->query
	->start( $user )
	->list_repositories
	->grep( sub { ! $_->archived->objects->first && ! $_->fork->objects->first } )
	->map(  sub { [ $_, $_->default_branch->objects->first->head ] } );

my $plan = $query->plan;
say $plan;   # ~1 call per 100 repos, then 1 per repo; budget left (a hint)

exit 0 unless $plan->fits;

my $r = $query->run;   # a Failure if it stops at a rate limit

$r->objects->each( sub {
	my( $repo, $head ) = @$_;
	my $commit = $head->objects->first;
	printf "%-40s %s\n", $repo->full_name,
		$head
			? join( ' ', substr( $commit->sha, 0, 7 ), $commit->author->date )
			: "no commit: " . $head->errors->first;
	} );

if( my $e = $r->errors->first( sub { $_->kind eq 'RateLimited' } ) ) {
	say "Stopped at the rate limit; try again after " . localtime $e->next_allowed;
	# or: $query->run( wait => 1 )
	}
