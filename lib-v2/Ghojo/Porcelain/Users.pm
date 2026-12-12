package Ghojo::Porcelain::Users;
use v5.40;

use Ghojo::Porcelain;

Ghojo::Porcelain->install_plumbing( 'Ghojo::Plumbing::Users' );

=encoding utf8

=head1 NAME

Ghojo::Porcelain::Users - the friendly layer for users

=head1 SYNOPSIS

	use Ghojo;

=head1 DESCRIPTION

This holds the hand-written behaviors for users: the work that takes
several of the operations in L<Ghojo::Plumbing::Users>. L<Ghojo> loads
it. It gives Ghojo a method for each operation in
L<Ghojo::Plumbing::Users>, and has no other behaviors yet.

Each method has a twin whose name ends in C<_p>, such as
C<users_get_authenticated_p>. The twin takes the same arguments and
returns a L<Mojo::Promise> that resolves to the same result. Every
method returns a result; see L<Ghojo::Engine> for the errors a result
can have.

=head2 Methods

=over 4

=item * users_add_email_for_authenticated_user( emails => ARRAY_REF )

Add those email addresses to the token user's account, and get a
L<Ghojo::Type::User::Email> for each.

=item * users_add_social_account_for_authenticated_user( account_urls => ARRAY_REF )

Add the social accounts with those profile URLs to the token user's
profile, and get a L<Ghojo::Type::User::SocialAccount> for each.

=item * users_create_gpg_key_for_authenticated_user( armored_public_key => KEY [, name => NAME ] )

Add a GPG key to the token user's account, and get it as a
L<Ghojo::Type::User::GPGKey>.

=item * users_create_issue_field_for_authenticated_user( name => NAME, data_type => TYPE [, description => TEXT, visibility => VISIBILITY, options => ARRAY_REF ] )

Create an issue field for the token user, and get it as a
L<Ghojo::Type::User::IssueField>.

=item * users_create_issue_type_for_authenticated_user( name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

Create an issue type for the token user, and get it as a
L<Ghojo::Type::Organization::IssueType>.

=item * users_create_public_ssh_key_for_authenticated_user( key => KEY [, title => TITLE ] )

Add a public SSH key to the token user's account, and get it as a
L<Ghojo::Type::User::SSHKey>.

=item * users_create_ssh_signing_key_for_authenticated_user( key => KEY [, title => TITLE ] )

Add an SSH signing key to the token user's account, and get it as a
L<Ghojo::Type::User::SSHSigningKey>.

=item * users_get_authenticated

Get the user the token belongs to, as a L<Ghojo::Type::User>. Without
a token, this is a failure with L<Ghojo::Error::NeedsAuth>.

=item * users_get_by_id( account_id => ID )

Get the user with the numeric ID, as a L<Ghojo::Type::User>.

=item * users_get_by_username( username => USERNAME )

Get the user with login USERNAME, as a L<Ghojo::Type::User>.

=item * users_get_context_for_user( username => USERNAME [, subject_type => TYPE, subject_id => ID ] )

Get what GitHub shows on USERNAME's hovercard, as a
L<Ghojo::Type::User::Hovercard>. Give C<subject_type> and
C<subject_id> together, or neither, to add what the user has to do
with that organization, repository, issue or pull request.

=item * users_get_gpg_key_for_authenticated_user( gpg_key_id => ID )

Get one of the token user's GPG keys, as a
L<Ghojo::Type::User::GPGKey>.

=item * users_get_public_ssh_key_for_authenticated_user( key_id => ID )

Get one of the token user's public SSH keys, as a
L<Ghojo::Type::User::SSHKey>.

=item * users_get_ssh_signing_key_for_authenticated_user( ssh_signing_key_id => ID )

Get one of the token user's SSH signing keys, as a
L<Ghojo::Type::User::SSHSigningKey>.

=item * users_list_attestations_bulk( username => USERNAME, subject_digests => ARRAY_REF [, predicate_type => TYPE, per_page => N, before => CURSOR, after => CURSOR ] )

Get one page of a user's artifact attestations for several subject
digests, as a L<Ghojo::Type::Attestation::BulkList>.

=item * users_list_issue_fields_for_authenticated_user

Get the token user's issue fields, as a list of
L<Ghojo::Type::User::IssueField> objects.

=item * users_list_issue_types_for_authenticated_user

Get the token user's issue types, as a list of
L<Ghojo::Type::Organization::IssueType> objects.

=item * users_set_primary_email_visibility_for_authenticated_user( visibility => VISIBILITY )

Set the visibility of the token user's primary email address, and get
a L<Ghojo::Type::User::Email> for each of the token user's addresses.

=item * users_update_authenticated( name => NAME, bio => BIO, ... )

Update any of the token user's C<name>, C<email>, C<blog>,
C<twitter_username>, C<company>, C<location>, C<hireable>, and C<bio>,
and get the updated L<Ghojo::Type::User>.

=item * users_update_issue_field_for_authenticated_user( issue_field_id => ID [, name => NAME, description => TEXT, visibility => VISIBILITY, options => ARRAY_REF ] )

Update one of the token user's issue fields, and get it as a
L<Ghojo::Type::User::IssueField>.

=item * users_update_issue_type_for_authenticated_user( issue_type_id => ID, name => NAME, is_enabled => BOOLEAN [, description => TEXT, color => COLOR ] )

Update one of the token user's issue types, and get it as a
L<Ghojo::Type::Organization::IssueType>.

=back

Each of these answers with only a status.
This response returns no message body.

=over 4

=item * users_block( username => USERNAME )

The token user blocks USERNAME.

=item * users_delete_attestations_bulk( username => USERNAME, subject_digests => ARRAY_REF )

=item * users_delete_attestations_bulk( username => USERNAME, attestation_ids => ARRAY_REF )

Delete USERNAME's artifact attestations for those subject digests, or
with those IDs. Give one or the other, not both.

=item * users_delete_attestations_by_id( username => USERNAME, attestation_id => ID )

Delete USERNAME's artifact attestation with that ID.

=item * users_delete_attestations_by_subject_digest( username => USERNAME, subject_digest => DIGEST )

Delete USERNAME's artifact attestations for that subject digest.

=item * users_delete_email_for_authenticated_user( emails => ARRAY_REF )

Remove those email addresses from the token user's account.

=item * users_delete_gpg_key_for_authenticated_user( gpg_key_id => ID )

Delete one of the token user's GPG keys.

=item * users_delete_issue_field_for_authenticated_user( issue_field_id => ID )

Delete one of the token user's issue fields.

=item * users_delete_issue_type_for_authenticated_user( issue_type_id => ID )

Delete one of the token user's issue types.

=item * users_delete_public_ssh_key_for_authenticated_user( key_id => ID )

Delete one of the token user's public SSH keys.

=item * users_delete_social_account_for_authenticated_user( account_urls => ARRAY_REF )

Remove the social accounts with those profile URLs from the token
user's profile.

=item * users_delete_ssh_signing_key_for_authenticated_user( ssh_signing_key_id => ID )

Delete one of the token user's SSH signing keys.

=item * users_follow( username => USERNAME )

The token user follows USERNAME.

=item * users_unblock( username => USERNAME )

The token user unblocks USERNAME.

=item * users_unfollow( username => USERNAME )

The token user stops following USERNAME.

=back

Each of these answers yes or no with only a status.
This response returns no message body. A success holds true for yes
and false for no.

=over 4

=item * users_check_blocked( username => USERNAME )

Whether the token user has blocked USERNAME.

=item * users_check_following_for_user( username => USERNAME, target_user => TARGET )

Whether USERNAME follows TARGET.

=item * users_check_person_is_followed_by_authenticated( username => USERNAME )

Whether the token user follows USERNAME.

=back

=head2 Stubs

Ghojo doesn't implement these methods yet. Each returns a failure with
L<Ghojo::Error::NoMethod> and sends nothing.

=over 4

=item * users_list( [ since => ID, per_page => N ] )

List users.

=item * users_list_attestations( username => USERNAME, subject_digest => DIGEST [, predicate_type => TYPE, per_page => N, before => CURSOR, after => CURSOR ] )

List a user's artifact attestations for a subject digest.

=item * users_list_blocked_by_authenticated_user( [ per_page => N, page => N ] )

List the users the token user has blocked.

=item * users_list_emails_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's email addresses.

=item * users_list_followed_by_authenticated_user( [ per_page => N, page => N ] )

List the people the token user follows.

=item * users_list_followers_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's followers.

=item * users_list_followers_for_user( username => USERNAME [, per_page => N, page => N ] )

List a user's followers.

=item * users_list_following_for_user( username => USERNAME [, per_page => N, page => N ] )

List the people a user follows.

=item * users_list_gpg_keys_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's GPG keys.

=item * users_list_gpg_keys_for_user( username => USERNAME [, per_page => N, page => N ] )

List a user's GPG keys.

=item * users_list_public_emails_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's public email addresses.

=item * users_list_public_keys_for_user( username => USERNAME [, per_page => N, page => N ] )

List a user's public keys.

=item * users_list_public_ssh_keys_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's public SSH keys.

=item * users_list_social_accounts_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's social accounts.

=item * users_list_social_accounts_for_user( username => USERNAME [, per_page => N, page => N ] )

List a user's social accounts.

=item * users_list_ssh_signing_keys_for_authenticated_user( [ per_page => N, page => N ] )

List the token user's SSH signing keys.

=item * users_list_ssh_signing_keys_for_user( username => USERNAME [, per_page => N, page => N ] )

List a user's SSH signing keys.

=back

=head1 SEE ALSO

=over 4

=item * L<Ghojo::Plumbing::Users>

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
