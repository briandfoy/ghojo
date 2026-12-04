#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Enable or disable a workflow.
#
# GitHub operations:
#   actions/get-workflow       GET /repos/{o}/{r}/actions/workflows/{workflow_id}
#   actions/enable-workflow    PUT /repos/{o}/{r}/actions/workflows/{workflow_id}/enable
#   actions/disable-workflow   PUT /repos/{o}/{r}/actions/workflows/{workflow_id}/disable
#
# workflow_id can be the numeric id or the file name, e.g. "linux.yml".
use v5.40;
use Ghojo;

my( $owner, $name, $file, $action ) = @ARGV;   # $action: enable | disable

my $gh       = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $workflow = $gh->repository( $owner, $name )->workflow( $file );   # identity; no call

my $state = $workflow->state;   # data field: one fetch, cached
die "Could not get $file: " . $state->errors->first . "\n" unless $state;
say "$file is ", $state->objects->first;

# A single write runs right away. Both return 204 with no body, which
# is what the endpoint table expects, so success is a true result.
my $r = $action eq 'disable' ? $workflow->disable
      : $action eq 'enable'  ? $workflow->enable
      :                        die "Action must be enable or disable\n";

say $r ? "${action}d $file" : "Could not $action $file: " . $r->errors->first;

# The cached data still has the old state; ask for a fresh copy.
my $fresh = $workflow->state( fresh => 1 );
say $fresh
	? "$file is now " . $fresh->objects->first
	: "Could not get $file again: " . $fresh->errors->first;
