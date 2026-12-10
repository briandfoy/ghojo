package Ghojo;
use v5.40;

use Mojo::Loader qw(find_modules load_class);

use Ghojo::Engine;
use Ghojo::Error::NeedsAuth;
use Ghojo::Error::Validation;
use Ghojo::Plumbing;
use Ghojo::Result::Base;

=encoding utf8

=head1 NAME

Ghojo - a Mojolicious interface to the GitHub REST API

=head1 SYNOPSIS

	use Ghojo;

	my $gh = Ghojo->new( { token_file => "$ENV{HOME}/.github/ghojo.token" } );
	die "Could not start: $gh\n" unless $gh;

	my $result = $gh->rate_limit_get;
	say $result->objects->first->resources->{core}->remaining if $result;

=head1 DESCRIPTION

A Ghojo object makes the requests to GitHub. Make one with a token, or
without one for the requests that don't need it.

Ghojo gets its methods from the modules in its namespaces, which are
C<Ghojo::Porcelain::*> unless you say otherwise (see C<namespaces>).
Each one, such as L<Ghojo::Porcelain::Users>, gives Ghojo the methods
for one section of the API.

Each operation in the C<Ghojo::Plumbing::> tables is a method named for
its C<operationId>, with C</> and C<-> turned into C<_>, so
C<rate-limit/get> is C<rate_limit_get>. Each method also has a twin
that ends in C<_p> and returns a L<Mojo::Promise> that resolves to the
result. The arguments are the values for the placeholders in the
operation's path. Every method returns a result; see L<Ghojo::Engine>
for the errors a result can have.

=over 4

=item * new( HASH_REF )

Make a new Ghojo object. HASH_REF can have:

=over 4

=item * token

The token to send with each request.

=item * token_file

The name of a file whose first line is the token.

=item * base_url

The URL of the API. The default is C<https://api.github.com>.

=item * ua

The L<Mojo::UserAgent> to send requests with. The default is a new
one.

=item * namespaces

An array reference of the namespaces whose modules give Ghojo its
methods. The default is C<[ 'Ghojo::Porcelain' ]>.

=back

Without C<token> or C<token_file>, requests go without authentication.

C<new> asks GitHub for the rate limit, which works with or without a
token and doesn't count against it. If that request fails, C<new>
returns its L<Ghojo::Result::Failure>, so a false value means Ghojo
couldn't start; for example, a token that GitHub rejects gives a
L<Ghojo::Error::NeedsAuth>. C<new> also returns a failure with a
L<Ghojo::Error::NeedsAuth> if it can't read a token from C<token_file>,
and with a L<Ghojo::Error::Validation> if HASH_REF has both C<token>
and C<token_file>, a C<namespaces> that isn't an array reference, or a
key it doesn't know.

=cut

sub new ( $class, $hash = {} ) {
	my %args = $hash->%*;

	my @unknown = grep { ! /\A(?:base_url|namespaces|token|token_file|ua)\z/ } sort keys %args;
	return _failure( 'Validation', map { "Unknown key <$_>" } @unknown ) if @unknown;

	if( defined $args{namespaces} and ref $args{namespaces} ne ref [] ) {
		return _failure( 'Validation', 'namespaces must be an array reference' );
		}

	if( defined $args{token} and defined $args{token_file} ) {
		return _failure( 'Validation', 'Give token or token_file, not both' );
		}

	my $token = $args{token};
	if( defined $args{token_file} ) {
		$token = _read_token( $args{token_file} );
		return _failure( 'NeedsAuth', "Could not read a token from <$args{token_file}>" )
			unless defined $token;
		}

	my $self = bless {
		engine => Ghojo::Engine->new(
			api_version => Ghojo::Plumbing->api_version,
			base_url    => $args{base_url},
			token       => $token,
			ua          => $args{ua},
			),
		}, $class;

	$self->namespaces( $args{namespaces} // [ 'Ghojo::Porcelain' ] );

	my $result = $self->rate_limit_get;
	return $result unless $result;

	return $self;
	}

=item * api_version

Returns the version of GitHub's REST API that Ghojo asks for, such as
C<2026-03-10>.

=cut

sub api_version ( $self ) { Ghojo::Plumbing->api_version }

=item * namespaces

=item * namespaces( ARRAY_REF )

With no argument, returns this object's array reference of namespaces
whose modules give Ghojo its methods. Each object has its own setting.

With ARRAY_REF, loads every module directly under each namespace in it,
such as C<Ghojo::Porcelain::Users> for C<Ghojo::Porcelain>, makes
ARRAY_REF the namespaces, and returns it. A namespace with no modules
is fine. It dies if a module won't load. Methods that earlier
namespaces gave Ghojo stay.

=cut

sub namespaces ( $self, @args ) {
	if( @args ) {
		$self->{namespaces} = $args[0];

		foreach my $namespace ( $self->{namespaces}->@* ) {
			foreach my $module ( find_modules( $namespace ) ) {
				my $error = load_class( $module );
				die $error if ref $error;
				}
			}
		}

	return $self->{namespaces};
	}

=back

=head2 Plumbing methods

=over 4

=item * rate_limit_get

=item * rate_limit_get_p

Get the rate limit, as a L<Ghojo::Type::RateLimit>. See
L<Ghojo::Plumbing::RateLimit>.

=item * users_get_authenticated

=item * users_get_authenticated_p

Get the user the token belongs to, as a L<Ghojo::Type::User>. Without
a token, this is a failure with L<Ghojo::Error::NeedsAuth>. See
L<Ghojo::Plumbing::Users>.

=item * users_get_by_username( username => USERNAME )

=item * users_get_by_username_p( username => USERNAME )

Get the user with login USERNAME, as a L<Ghojo::Type::User>. See
L<Ghojo::Plumbing::Users>.

=item * users_get_by_id( account_id => ID )

=item * users_get_by_id_p( account_id => ID )

Get the user with the numeric ID, as a L<Ghojo::Type::User>. See
L<Ghojo::Plumbing::Users>.

=item * users_get_gpg_key_for_authenticated_user( gpg_key_id => ID )

=item * users_get_gpg_key_for_authenticated_user_p( gpg_key_id => ID )

Get one of the token user's GPG keys, as a
L<Ghojo::Type::User::GPGKey>. See L<Ghojo::Plumbing::Users>.

=item * users_get_public_ssh_key_for_authenticated_user( key_id => ID )

=item * users_get_public_ssh_key_for_authenticated_user_p( key_id => ID )

Get one of the token user's public SSH keys, as a
L<Ghojo::Type::User::SSHKey>. See L<Ghojo::Plumbing::Users>.

=item * users_get_ssh_signing_key_for_authenticated_user( ssh_signing_key_id => ID )

=item * users_get_ssh_signing_key_for_authenticated_user_p( ssh_signing_key_id => ID )

Get one of the token user's SSH signing keys, as a
L<Ghojo::Type::User::SSHSigningKey>. See L<Ghojo::Plumbing::Users>.

=item * users_update_authenticated( name => NAME, bio => BIO, ... )

=item * users_update_authenticated_p( name => NAME, bio => BIO, ... )

Update any of the token user's C<name>, C<email>, C<blog>,
C<twitter_username>, C<company>, C<location>, C<hireable>, and C<bio>,
and get the updated L<Ghojo::Type::User>.

=item * users_create_gpg_key_for_authenticated_user( armored_public_key => KEY [, name => NAME ] )

=item * users_create_gpg_key_for_authenticated_user_p( armored_public_key => KEY [, name => NAME ] )

Add a GPG key to the token user's account, and get it as a
L<Ghojo::Type::User::GPGKey>.

=item * users_create_public_ssh_key_for_authenticated_user( key => KEY [, title => TITLE ] )

=item * users_create_public_ssh_key_for_authenticated_user_p( key => KEY [, title => TITLE ] )

Add a public SSH key to the token user's account, and get it as a
L<Ghojo::Type::User::SSHKey>.

=item * users_create_ssh_signing_key_for_authenticated_user( key => KEY [, title => TITLE ] )

=item * users_create_ssh_signing_key_for_authenticated_user_p( key => KEY [, title => TITLE ] )

Add an SSH signing key to the token user's account, and get it as a
L<Ghojo::Type::User::SSHSigningKey>.

=item * users_create_issue_type_for_authenticated_user( name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

=item * users_create_issue_type_for_authenticated_user_p( name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

Create an issue type for the token user, and get it as a
L<Ghojo::Type::Organization::IssueType>.

=item * users_update_issue_type_for_authenticated_user( issue_type_id => ID, name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

=item * users_update_issue_type_for_authenticated_user_p( issue_type_id => ID, name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

Update one of the token user's issue types, and get it as a
L<Ghojo::Type::Organization::IssueType>.

=back

Each of these answers with no body, so a success holds no object. See
L<Ghojo::Plumbing::Users>.

=over 4

=item * users_block( username => USERNAME )

=item * users_block_p( username => USERNAME )

The token user blocks USERNAME.

=item * users_unblock( username => USERNAME )

=item * users_unblock_p( username => USERNAME )

The token user unblocks USERNAME.

=item * users_follow( username => USERNAME )

=item * users_follow_p( username => USERNAME )

The token user follows USERNAME.

=item * users_unfollow( username => USERNAME )

=item * users_unfollow_p( username => USERNAME )

The token user stops following USERNAME.

=item * users_delete_gpg_key_for_authenticated_user( gpg_key_id => ID )

=item * users_delete_gpg_key_for_authenticated_user_p( gpg_key_id => ID )

Delete one of the token user's GPG keys.

=item * users_delete_public_ssh_key_for_authenticated_user( key_id => ID )

=item * users_delete_public_ssh_key_for_authenticated_user_p( key_id => ID )

Delete one of the token user's public SSH keys.

=item * users_delete_ssh_signing_key_for_authenticated_user( ssh_signing_key_id => ID )

=item * users_delete_ssh_signing_key_for_authenticated_user_p( ssh_signing_key_id => ID )

Delete one of the token user's SSH signing keys.

=item * users_delete_issue_field_for_authenticated_user( issue_field_id => ID )

=item * users_delete_issue_field_for_authenticated_user_p( issue_field_id => ID )

Delete one of the token user's issue fields.

=item * users_delete_issue_type_for_authenticated_user( issue_type_id => ID )

=item * users_delete_issue_type_for_authenticated_user_p( issue_type_id => ID )

Delete one of the token user's issue types.

=item * users_delete_attestations_by_id( username => USERNAME, attestation_id => ID )

=item * users_delete_attestations_by_id_p( username => USERNAME, attestation_id => ID )

Delete USERNAME's artifact attestation with that ID.

=item * users_delete_attestations_by_subject_digest( username => USERNAME, subject_digest => DIGEST )

=item * users_delete_attestations_by_subject_digest_p( username => USERNAME, subject_digest => DIGEST )

Delete USERNAME's artifact attestations for that subject digest.

=item * users_delete_attestations_bulk( username => USERNAME, subject_digests => ARRAY_REF )

=item * users_delete_attestations_bulk( username => USERNAME, attestation_ids => ARRAY_REF )

=item * users_delete_attestations_bulk_p( username => USERNAME, subject_digests => ARRAY_REF )

=item * users_delete_attestations_bulk_p( username => USERNAME, attestation_ids => ARRAY_REF )

Delete USERNAME's artifact attestations for those subject digests, or
with those IDs. Give one or the other, not both.

=item * users_delete_email_for_authenticated_user( emails => ARRAY_REF )

=item * users_delete_email_for_authenticated_user_p( emails => ARRAY_REF )

Remove those email addresses from the token user's account.

=item * users_delete_social_account_for_authenticated_user( account_urls => ARRAY_REF )

=item * users_delete_social_account_for_authenticated_user_p( account_urls => ARRAY_REF )

Remove the social accounts with those profile URLs from the token
user's profile.

=back

Each of these answers yes or no. A success holds true for yes and false
for no. See L<Ghojo::Plumbing::Users>.

=over 4

=item * users_check_blocked( username => USERNAME )

=item * users_check_blocked_p( username => USERNAME )

Whether the token user has blocked USERNAME.

=item * users_check_following_for_user( username => USERNAME, target_user => TARGET )

=item * users_check_following_for_user_p( username => USERNAME, target_user => TARGET )

Whether USERNAME follows TARGET.

=item * users_check_person_is_followed_by_authenticated( username => USERNAME )

=item * users_check_person_is_followed_by_authenticated_p( username => USERNAME )

Whether the token user follows USERNAME.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing. See
L<Ghojo::Plumbing::Users> for what each will do.

=over 4

=item * users_add_email_for_authenticated_user

=item * users_add_email_for_authenticated_user_p

=item * users_add_social_account_for_authenticated_user

=item * users_add_social_account_for_authenticated_user_p

=item * users_create_issue_field_for_authenticated_user

=item * users_create_issue_field_for_authenticated_user_p

=item * users_get_context_for_user

=item * users_get_context_for_user_p

=item * users_list

=item * users_list_p

=item * users_list_attestations

=item * users_list_attestations_p

=item * users_list_attestations_bulk

=item * users_list_attestations_bulk_p

=item * users_list_blocked_by_authenticated_user

=item * users_list_blocked_by_authenticated_user_p

=item * users_list_emails_for_authenticated_user

=item * users_list_emails_for_authenticated_user_p

=item * users_list_followed_by_authenticated_user

=item * users_list_followed_by_authenticated_user_p

=item * users_list_followers_for_authenticated_user

=item * users_list_followers_for_authenticated_user_p

=item * users_list_followers_for_user

=item * users_list_followers_for_user_p

=item * users_list_following_for_user

=item * users_list_following_for_user_p

=item * users_list_gpg_keys_for_authenticated_user

=item * users_list_gpg_keys_for_authenticated_user_p

=item * users_list_gpg_keys_for_user

=item * users_list_gpg_keys_for_user_p

=item * users_list_issue_fields_for_authenticated_user

=item * users_list_issue_fields_for_authenticated_user_p

=item * users_list_issue_types_for_authenticated_user

=item * users_list_issue_types_for_authenticated_user_p

=item * users_list_public_emails_for_authenticated_user

=item * users_list_public_emails_for_authenticated_user_p

=item * users_list_public_keys_for_user

=item * users_list_public_keys_for_user_p

=item * users_list_public_ssh_keys_for_authenticated_user

=item * users_list_public_ssh_keys_for_authenticated_user_p

=item * users_list_social_accounts_for_authenticated_user

=item * users_list_social_accounts_for_authenticated_user_p

=item * users_list_social_accounts_for_user

=item * users_list_social_accounts_for_user_p

=item * users_list_ssh_signing_keys_for_authenticated_user

=item * users_list_ssh_signing_keys_for_authenticated_user_p

=item * users_list_ssh_signing_keys_for_user

=item * users_list_ssh_signing_keys_for_user_p

=item * users_set_primary_email_visibility_for_authenticated_user

=item * users_set_primary_email_visibility_for_authenticated_user_p

=item * users_update_issue_field_for_authenticated_user

=item * users_update_issue_field_for_authenticated_user_p

=back

=cut

sub _failure ( $kind, @messages ) {
	Ghojo::Result::Base->new(
		errors => [ map { "Ghojo::Error::$kind"->new( message => $_ ) } @messages ]
		);
	}

sub _read_token ( $file ) {
	open my $fh, '<:encoding(UTF-8)', $file or return;
	my $token = <$fh>;
	return unless defined $token;
	$token = trim( $token );
	return length $token ? $token : ();
	}

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Engine>

=item * L<Ghojo::Plumbing>

=back

=head1 SOURCE AVAILABILITY

This module is in Github:

	https://github.com/briandfoy/ghojo

=head1 AUTHOR

brian d foy, C<< <bdfoy@cpan.org> >>

=head1 COPYRIGHT AND LICENSE

Copyright © 2026, brian d foy <bdfoy@cpan.org>. All rights reserved.

This program is free software; you can redistribute it and/or modify
it under the Artistic License 2. A LICENSE file should have accompanied
this distribution.

=cut

__PACKAGE__
