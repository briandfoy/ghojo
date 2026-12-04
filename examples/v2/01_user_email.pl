#!perl
# SKETCH: imagined Ghojo v2 interface, not implemented.
#
# Look up a user's email.
#
# GitHub operations:
#   users/get-by-username                     GET /users/{username}
#   users/get-authenticated                   GET /user         (whose token is this?)
#   users/list-emails-for-authenticated-user  GET /user/emails  (the token's account only)
#
# Results branch: ->if runs its sub on success, ->else runs its sub on
# failure. Neither sub gets arguments, so each uses the Result itself.
# A Success holds what you asked for in ->objects; a Failure holds its
# ->errors.
use v5.40;
use Ghojo;

my $login = shift // 'briandfoy';

my $gh = Ghojo->new( { token => $ENV{GITHUB_TOKEN} } )->or( sub {
	die "Could not set up Ghojo: " . $_->errors->join( "\n" ) . "\n"
});

my $email = $gh->user( $account )
	->else( sub { $_ } )
	->objects->first->email;

my $emails = $gh->token_user
	->if( sub {
		$emails->objects->each( sub {
			printf "%-40s %s%s\n", $_->email,
				( $_->primary  ? 'primary ' : '' ),
				( $_->verified ? 'verified' : 'unverified' );
			} );
		} )
	->else( sub {
		say "Could not list your emails: ", $emails->errors->first;
		()
		} );
