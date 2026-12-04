#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Get the contents of a file.
#
# GitHub operations:
#   repos/get-content          GET /repos/{owner}/{repo}/contents/{path}?ref=...
use v5.40;
use Ghojo;

my( $owner, $name, $path, $branch_name ) = @ARGV;
$path //= 'README.pod';

my $gh   = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $repo = $gh->repository( $owner, $name );

# A single read runs right away. The ref is a Branch (or Commit, or
# Tag); leaving it out means the repo's default branch, GitHub's own
# default for this endpoint.
my $content = $repo->get_content(
	path => $path,
	( defined $branch_name ? ( ref => $repo->branch( $branch_name ) ) : () ),
	);

if( ! $content ) {
	my $not_found = $content->errors->first( sub { $_->kind eq 'NotFound' } );
	if( $not_found ) { say "No $path in $owner/$name" }
	else             { say $content->errors->first }
	exit 1;
	}

# The path might be a file, a directory, a symlink, or a submodule. The
# value is one of the Ghojo::Type::Content::* types.
my $item = $content->objects->first;
if( $item->is_file ) {
	print $item->decoded_content;     # base64 decoded once, on demand
	}
elsif( $item->is_directory ) {
	say "$path is a directory:";
	$item->entries->each( sub { say "\t", $_->name } );
	}
else {
	say "$path is a ", $item->kind;
	}
