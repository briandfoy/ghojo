#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Set a secret in a deployment environment.
#
# GitHub operations:
#   actions/get-environment-public-key            GET /repos/{o}/{r}/environments/{env}/secrets/public-key
#   actions/create-or-update-environment-secret   PUT /repos/{o}/{r}/environments/{env}/secrets/{name}
#
# GitHub wants the value sealed with the environment's public key
# (libsodium sealed box) and the key_id sent along with it.
use v5.40;
use Ghojo;

my( $owner, $name, $env_name, $secret_name ) = @ARGV;
chomp( my $value = <STDIN> );   # never on the command line

my $gh  = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } );
my $env = $gh->repository( $owner, $name )->environment( $env_name );   # identity; no call

# Porcelain: fetch the public key, seal the value, send it. That's more
# than one step, so it returns a task to plan and run.
my $task = $env->set_secret( $secret_name => $value );
say $task->plan;     # 2 calls (core budget), needs a token with repo scope

my $r = $task->run;
if( $r ) { say "Set $secret_name in $env_name" }   # its value is a Ghojo::Type::Secret
else     { say "Could not set $secret_name: $_" for $r->errors->each }

# The same thing by hand, in plumbing, to show what the porcelain hides.
# Single reads and writes run right away.
my $key = $env->get_public_key;
die $key->errors->first unless $key;
my $public_key = $key->objects->first;

my $put = $env->create_or_update_secret(
	secret_name     => $secret_name,
	encrypted_value => $public_key->seal( $value ),   # Ghojo::Sodium underneath
	key_id          => $public_key->key_id,
	);
