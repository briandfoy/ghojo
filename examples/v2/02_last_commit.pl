#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Get the last commit in a repository, on its default branch or a
# named one.
#
# GitHub operations:
#   repos/get                  GET /repos/{owner}/{repo}                    (default_branch)
#   repos/get-branch           GET /repos/{owner}/{repo}/branches/{branch}  (its head commit)
#   repos/list-commits         GET /repos/{owner}/{repo}/commits            (recent commits)
use v5.40;
use Ghojo;

my( $owner, $name, $branch_name ) = @ARGV;

my $gh   = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $repo = $gh->repository( $owner, $name );   # a FullName; no call

# The default branch is data about the repo (one fetch); a named
# branch is just an address (no call). ->branch requires a name.
my $branch;
if( defined $branch_name ) {
	$branch = $repo->branch( $branch_name );
	}
else {
	my $default = $repo->default_branch;
	die "Could not get the default branch: " . $default->errors->first . "\n" unless $default;
	$branch = $default->objects->first;
	}

my $head = $branch->head;   # one call: the branch and its head commit

die "Could not get the last commit: " . $head->errors->first . "\n" unless $head;

my $last = $head->objects->first;

printf "%s %s <%s>\n%s\n%s\n",
	substr( $last->sha, 0, 7 ),
	$last->author->name,
	$last->author->email,
	$last->author->date,           # a Time::Piece
	$last->message;

# Who that is on GitHub, if GitHub matched them to an account.
my $account = $last->author->owner;
say $account ? "GitHub account: " . $account->login : "No GitHub account matched";

# The ten most recent commits on that branch.
my $commits = $branch->list_commits;
$commits->objects->head( 10 )->each( sub {
	say substr( $_->sha, 0, 7 ), ' ', ( split /\n/, $_->message )[0];
	} );

say "Could not list commits: ", $commits->errors->first unless $commits;
