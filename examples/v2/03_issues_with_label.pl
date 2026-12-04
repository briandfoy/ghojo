#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Get all open issues with a particular label.
#
# GitHub operations:
#   issues/list-for-repo       GET /repos/{owner}/{repo}/issues?labels=...
#
# GitHub returns pull requests from this endpoint too.
use v5.40;
use Ghojo;

my( $owner, $name, $label_name ) = @ARGV;

my $gh    = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $repo  = $gh->repository( $owner, $name );
my $label = $repo->label( $label_name );   # a Label identity; no call

# "issues/list-for-repo" on a repo would curry to "list", so the
# rename table calls it list_issues. Its objects are the issues.
my $issues = $repo->list_issues(
	labels => [ $label ],        # Label objects or strings
	state  => 'open',
	cap    => undef,             # every match, not the default 1000
	);

$issues->objects
	->grep( sub { ! $_->is_pull_request->objects->first } )
	->each( sub {
		printf "#%-6d %s\n", $_->number, $_->title;
		} );

say "Could not list issues: ", $issues->errors->first unless $issues;

# Porcelain version: issues only, no pull requests.
$label->list_issues->objects->each( sub { say $_->title } );
