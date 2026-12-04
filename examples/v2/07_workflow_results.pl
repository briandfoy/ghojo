#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Get the workflow results for the latest commit on the default branch,
# or for a particular commit.
#
# GitHub operations:
#   repos/get, repos/get-branch          (latest commit on the default branch)
#   actions/list-workflow-runs-for-repo  GET /repos/{o}/{r}/actions/runs?head_sha=...
use v5.40;
use Ghojo;

my( $owner, $name, $sha ) = @ARGV;

my $gh   = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $repo = $gh->repository( $owner, $name );

my $commit;
if( defined $sha ) {
	$commit = $repo->commit( $sha );         # a Commit identity; no call
	}
else {                                       # two calls, cached
	my $branch = $repo->default_branch;
	die "No default branch: " . $branch->errors->first . "\n" unless $branch;

	my $head = $branch->objects->first->head;
	die "No commit: " . $head->errors->first . "\n" unless $head;

	$commit = $head->objects->first;
	}

# A Commit stands in for the head_sha string. Its objects are the runs.
my $runs = $repo->list_workflow_runs( head_sha => $commit );

$runs->objects->each( sub {
	printf "%-30s %-12s %-10s %s\n",
		$_->name,
		$_->status,                              # queued, in_progress, completed
		$_->conclusion->objects->first // '-',    # undef until completed
		$_->html_url;
	} );

say "Could not list runs: ", $runs->errors->first unless $runs;

# Porcelain version: the newest run of each workflow for this commit.
$commit->workflow_summary->objects->each( sub {
	say join "\t", $_->workflow->name, $_->conclusion->objects->first // $_->status;
	} );
