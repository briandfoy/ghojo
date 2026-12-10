# Secrets: questions and hand-over

This covers the work in the `secrets-07d46c` worktree: the Secret and
Secret::PublicKey types, and the Actions, Dependabot, and Codespaces
plumbing tables. Nothing is committed, and no tests were run.

## 1. Open questions, and the call made meanwhile

1. **Encryption.** GitHub wants a secret's value encrypted with
   libsodium's sealed box, using the public key from the
   `get-*-public-key` operation. Ghojo has no sodium dependency.
   *Call:* I didn't add Sodium::FFI. The create-or-update operations
   take `encrypted_value` and `key_id` from the caller as body
   parameters. Should Ghojo encrypt for the caller later, and with
   which module (Sodium::FFI, Crypt::Sodium, Crypt::NaCl::Sodium)?
   Should that be a porcelain method instead of plumbing?

2. **The engine can't send these yet.** The Engine in this worktree
   sends only path parameters. Any other argument is an "Unknown
   argument" validation error. It also needs a JSON object response,
   and it calls `load_module` on `returns`. So:
   - lists fail on `per_page` and `page` (query parameters);
   - creates and set-selected-repos fail on their body parameters;
   - deletes, set, add, and remove return 204 with no body, and the
     creates return 201 `{}` or 204, all with `returns => undef`;
   - list responses are `{ total_count, secrets => [...] }`, and
     the engine would bless the outer object as a Secret.

   *Call:* I wrote the tables as the API describes them, with
   `in => 'query'` and `in => 'body'` parameters, `list_key =>
   'secrets'`, and `returns => undef` for no-content operations. Only
   the single-object GETs (get secret, get public key) work through
   the engine now. Is `returns => undef` the right marker for "no
   object comes back", or do you want a sentinel such as `'none'`?

3. **Create returns 201 with `{}`.** The body carries nothing.
   *Call:* `returns => undef`, `success => [201, 204]`, and
   `media_types => ['application/json']`. The 201/204 split tells the
   caller whether it created or updated. Should the result say which?

4. **Conditional scopes.** The docs say the Actions public-key and
   secret operations need `repo` only for private repositories, and
   some org operations also need `repo` when the org has private
   repositories. *Call:* org operations list `admin:org`, repo and
   environment operations list `repo`. The table has no way to say
   "only if private". Do you want that?

5. **`codespace` vs `codespace:secrets`.** The user-level Codespaces
   secret operations accept either scope. *Call:* `scopes =>
   [ 'codespace' ]`, and the module POD names `codespace:secrets` as
   the narrower choice. Should `scopes` hold alternatives?

6. **PublicKey `created_at`.** In actions-public-key and
   codespaces-public-key, `created_at` is a plain string with no
   `date-time` format. *Call:* treated it as a datetime anyway, like
   every other `created_at`. If GitHub sends something that doesn't
   parse, the type will complain.

7. **Required flags.** *Call:* copied from the schema as is. The
   Actions creates require `encrypted_value` and `key_id`; the org
   creates also require `visibility`; the Codespaces user create
   requires `key_id`; the Dependabot and Codespaces repo creates
   require nothing. That looks odd but it's what the schema says.

8. **oidc/ operations.** The 8 `oidc/` operations carry the
   `actions` x-github category. *Call:* they sit in
   Ghojo::Plumbing::Actions, as stubs, with the oidc operationId.
   Would you rather have a separate Ghojo::Plumbing::Oidc?
   *Answer (2026-12-10):* yes. A module holds the operations whose
   operationId starts with its prefix, so these move to Oidc (item
   57 in `2026-12-10-todo.md`).

9. **Success lists.** *Call:* `success` holds only the 2xx statuses
   the schema gives for each operation.

## 2. What I skipped, and why

| Skipped                                       | Why                                                                                                   |
|-----------------------------------------------|-------------------------------------------------------------------------------------------------------|
| list-selected-repos operations (4)            | They return minimal-repository objects, and there is no repository type yet. Stubs.                   |
| Variables, runners, workflows, caches, etc.   | Not secrets. Every one is a stub with method, path, summary, and docs.                                |
| Codespaces live tests                         | The test token may lack `codespace` and repo admin; a wrong scope would fail for the wrong reason.    |
| Live tests for lists, creates, deletes        | Lists can't run through the engine yet (query params), and the task allows only read-only live tests. |
| Encryption                                    | Told not to add Sodium::FFI. See question 1.                                                          |
| Running the tests                             | Told not to. podchecker passed on all 5 modules.                                                      |

Counts:

| Module                      | Operations | Implemented | Stubs |
|-----------------------------|------------|-------------|-------|
| Ghojo::Plumbing::Actions    | 208        | 19          | 189   |
| Ghojo::Plumbing::Dependabot | 27         | 13          | 14    |
| Ghojo::Plumbing::Codespaces | 48         | 21          | 27    |

## 3. Changes wanted in the shared files

- **lib-v2/Ghojo/Plumbing.pm**: add `Actions`, `Codespaces`, and
  `Dependabot` to the list `Ghojo::Plumbing->sections` returns, and
  add their SEE ALSO items (see part 4).
- **Ghojo::Porcelain** comes from the license-meta merge. The new
  `Ghojo::Porcelain::Actions`, `::Codespaces`, and `::Dependabot`
  modules here call its `install_plumbing`, so until that merge they
  don't load, and the "Ghojo methods" and live subtests in
  `t-v2/plumbing/actions.t`, `dependabot.t`, and `codespaces.t` fail.
- **lib-v2/Ghojo/Engine.pm**:
  - send `in => 'query'` parameters as the query string;
  - send `in => 'body'` parameters as a JSON object body;
  - accept 204 and empty bodies, and skip `load_module` and blessing
    when `returns` is undef;
  - for `list_key`, bless each element of that key, and handle paging
    with `pages => true`.
- **lib-v2/Ghojo.pm**: the POD lines in part 4.
- **A repository type** (minimal-repository) would let the four
  list-selected-repos stubs become real.

## 4. POD to add

### Ghojo::Plumbing

Add `Actions`, `Codespaces`, and `Dependabot` to the sections that
`Ghojo::Plumbing->sections` returns, keeping them sorted.

Add to SEE ALSO:

```pod
=item * L<Ghojo::Plumbing::Actions>

=item * L<Ghojo::Plumbing::Codespaces>

=item * L<Ghojo::Plumbing::Dependabot>
```

### Ghojo.pm, under "Plumbing methods"

Each create-or-update also takes the body parameters its table lists:
`encrypted_value`, `key_id`, and for organization secrets
`visibility` and `selected_repository_ids`. Each list also takes
`per_page` and `page`.

```pod
=item * actions_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

=item * actions_add_selected_repo_to_org_secret_p( org => ORG, secret_name => NAME, repository_id => ID )

Give the repository with ID access to the organization's Actions
secret NAME. See L<Ghojo::Plumbing::Actions>.

=item * actions_create_or_update_environment_secret( owner => OWNER, repo => REPO, environment_name => ENV, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

=item * actions_create_or_update_environment_secret_p( owner => OWNER, repo => REPO, environment_name => ENV, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update the environment's Actions secret NAME. VALUE must
already be encrypted with the environment's public key. See
L<Ghojo::Plumbing::Actions>.

=item * actions_create_or_update_org_secret( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY )

=item * actions_create_or_update_org_secret_p( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY )

Create or update the organization's Actions secret NAME. VALUE must
already be encrypted with the organization's public key. See
L<Ghojo::Plumbing::Actions>.

=item * actions_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

=item * actions_create_or_update_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update the repository's Actions secret NAME. VALUE must
already be encrypted with the repository's public key. See
L<Ghojo::Plumbing::Actions>.

=item * actions_delete_environment_secret( owner => OWNER, repo => REPO, environment_name => ENV, secret_name => NAME )

=item * actions_delete_environment_secret_p( owner => OWNER, repo => REPO, environment_name => ENV, secret_name => NAME )

Delete the environment's Actions secret NAME. See
L<Ghojo::Plumbing::Actions>.

=item * actions_delete_org_secret( org => ORG, secret_name => NAME )

=item * actions_delete_org_secret_p( org => ORG, secret_name => NAME )

Delete the organization's Actions secret NAME. See
L<Ghojo::Plumbing::Actions>.

=item * actions_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

=item * actions_delete_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Actions secret NAME. See
L<Ghojo::Plumbing::Actions>.

=item * actions_get_environment_public_key( owner => OWNER, repo => REPO, environment_name => ENV )

=item * actions_get_environment_public_key_p( owner => OWNER, repo => REPO, environment_name => ENV )

Get the key that encrypts the environment's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See L<Ghojo::Plumbing::Actions>.

=item * actions_get_environment_secret( owner => OWNER, repo => REPO, environment_name => ENV, secret_name => NAME )

=item * actions_get_environment_secret_p( owner => OWNER, repo => REPO, environment_name => ENV, secret_name => NAME )

Get the environment's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Actions>.

=item * actions_get_org_public_key( org => ORG )

=item * actions_get_org_public_key_p( org => ORG )

Get the key that encrypts the organization's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See L<Ghojo::Plumbing::Actions>.

=item * actions_get_org_secret( org => ORG, secret_name => NAME )

=item * actions_get_org_secret_p( org => ORG, secret_name => NAME )

Get the organization's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Actions>.

=item * actions_get_repo_public_key( owner => OWNER, repo => REPO )

=item * actions_get_repo_public_key_p( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Actions secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See L<Ghojo::Plumbing::Actions>.

=item * actions_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

=item * actions_get_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Actions secret NAME, without its value, as a
L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Actions>.

=item * actions_list_environment_secrets( owner => OWNER, repo => REPO, environment_name => ENV )

=item * actions_list_environment_secrets_p( owner => OWNER, repo => REPO, environment_name => ENV )

List the environment's Actions secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Actions>.

=item * actions_list_org_secrets( org => ORG )

=item * actions_list_org_secrets_p( org => ORG )

List the organization's Actions secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Actions>.

=item * actions_list_repo_organization_secrets( owner => OWNER, repo => REPO )

=item * actions_list_repo_organization_secrets_p( owner => OWNER, repo => REPO )

List the organization Actions secrets the repository can use, as
L<Ghojo::Type::Secret> objects. See L<Ghojo::Plumbing::Actions>.

=item * actions_list_repo_secrets( owner => OWNER, repo => REPO )

=item * actions_list_repo_secrets_p( owner => OWNER, repo => REPO )

List the repository's Actions secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Actions>.

=item * actions_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

=item * actions_remove_selected_repo_from_org_secret_p( org => ORG, secret_name => NAME, repository_id => ID )

Take away the repository's access to the organization's Actions
secret NAME. See L<Ghojo::Plumbing::Actions>.

=item * actions_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => IDS )

=item * actions_set_selected_repos_for_org_secret_p( org => ORG, secret_name => NAME, selected_repository_ids => IDS )

Replace the list of repositories that can use the organization's
Actions secret NAME. See L<Ghojo::Plumbing::Actions>.

=item * codespaces_add_repository_for_secret_for_authenticated_user( secret_name => NAME, repository_id => ID )

=item * codespaces_add_repository_for_secret_for_authenticated_user_p( secret_name => NAME, repository_id => ID )

Give the repository with ID access to your Codespaces secret NAME.
See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

=item * codespaces_add_selected_repo_to_org_secret_p( org => ORG, secret_name => NAME, repository_id => ID )

Give the repository with ID access to the organization's Codespaces
secret NAME. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_create_or_update_org_secret( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY )

=item * codespaces_create_or_update_org_secret_p( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY )

Create or update the organization's Codespaces secret NAME. VALUE
must already be encrypted with the organization's public key. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

=item * codespaces_create_or_update_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update the repository's Codespaces secret NAME. VALUE must
already be encrypted with the repository's public key. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_create_or_update_secret_for_authenticated_user( secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

=item * codespaces_create_or_update_secret_for_authenticated_user_p( secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update your Codespaces secret NAME. VALUE must already be
encrypted with your public key. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_delete_org_secret( org => ORG, secret_name => NAME )

=item * codespaces_delete_org_secret_p( org => ORG, secret_name => NAME )

Delete the organization's Codespaces secret NAME. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

=item * codespaces_delete_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Codespaces secret NAME. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_delete_secret_for_authenticated_user( secret_name => NAME )

=item * codespaces_delete_secret_for_authenticated_user_p( secret_name => NAME )

Delete your Codespaces secret NAME. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_get_org_public_key( org => ORG )

=item * codespaces_get_org_public_key_p( org => ORG )

Get the key that encrypts the organization's Codespaces secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_get_org_secret( org => ORG, secret_name => NAME )

=item * codespaces_get_org_secret_p( org => ORG, secret_name => NAME )

Get the organization's Codespaces secret NAME, without its value, as
a L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_get_public_key_for_authenticated_user

=item * codespaces_get_public_key_for_authenticated_user_p

Get the key that encrypts your Codespaces secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_get_repo_public_key( owner => OWNER, repo => REPO )

=item * codespaces_get_repo_public_key_p( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Codespaces secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

=item * codespaces_get_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Codespaces secret NAME, without its value, as a
L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_get_secret_for_authenticated_user( secret_name => NAME )

=item * codespaces_get_secret_for_authenticated_user_p( secret_name => NAME )

Get your Codespaces secret NAME, without its value, as a
L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_list_org_secrets( org => ORG )

=item * codespaces_list_org_secrets_p( org => ORG )

List the organization's Codespaces secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_list_repo_secrets( owner => OWNER, repo => REPO )

=item * codespaces_list_repo_secrets_p( owner => OWNER, repo => REPO )

List the repository's Codespaces secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_list_secrets_for_authenticated_user

=item * codespaces_list_secrets_for_authenticated_user_p

List your Codespaces secrets, as L<Ghojo::Type::Secret> objects. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_remove_repository_for_secret_for_authenticated_user( secret_name => NAME, repository_id => ID )

=item * codespaces_remove_repository_for_secret_for_authenticated_user_p( secret_name => NAME, repository_id => ID )

Take away the repository's access to your Codespaces secret NAME. See
L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

=item * codespaces_remove_selected_repo_from_org_secret_p( org => ORG, secret_name => NAME, repository_id => ID )

Take away the repository's access to the organization's Codespaces
secret NAME. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_set_repositories_for_secret_for_authenticated_user( secret_name => NAME, selected_repository_ids => IDS )

=item * codespaces_set_repositories_for_secret_for_authenticated_user_p( secret_name => NAME, selected_repository_ids => IDS )

Replace the list of repositories that can use your Codespaces secret
NAME. See L<Ghojo::Plumbing::Codespaces>.

=item * codespaces_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => IDS )

=item * codespaces_set_selected_repos_for_org_secret_p( org => ORG, secret_name => NAME, selected_repository_ids => IDS )

Replace the list of repositories that can use the organization's
Codespaces secret NAME. See L<Ghojo::Plumbing::Codespaces>.

=item * dependabot_add_selected_repo_to_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

=item * dependabot_add_selected_repo_to_org_secret_p( org => ORG, secret_name => NAME, repository_id => ID )

Give the repository with ID access to the organization's Dependabot
secret NAME. See L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_create_or_update_org_secret( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY )

=item * dependabot_create_or_update_org_secret_p( org => ORG, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID, visibility => VISIBILITY )

Create or update the organization's Dependabot secret NAME. VALUE
must already be encrypted with the organization's public key. See
L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_create_or_update_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

=item * dependabot_create_or_update_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME, encrypted_value => VALUE, key_id => KEY_ID )

Create or update the repository's Dependabot secret NAME. VALUE must
already be encrypted with the repository's public key. See
L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_delete_org_secret( org => ORG, secret_name => NAME )

=item * dependabot_delete_org_secret_p( org => ORG, secret_name => NAME )

Delete the organization's Dependabot secret NAME. See
L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_delete_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

=item * dependabot_delete_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME )

Delete the repository's Dependabot secret NAME. See
L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_get_org_public_key( org => ORG )

=item * dependabot_get_org_public_key_p( org => ORG )

Get the key that encrypts the organization's Dependabot secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See
L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_get_org_secret( org => ORG, secret_name => NAME )

=item * dependabot_get_org_secret_p( org => ORG, secret_name => NAME )

Get the organization's Dependabot secret NAME, without its value, as
a L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_get_repo_public_key( owner => OWNER, repo => REPO )

=item * dependabot_get_repo_public_key_p( owner => OWNER, repo => REPO )

Get the key that encrypts the repository's Dependabot secrets, as a
L<Ghojo::Type::Secret::PublicKey>. See
L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_get_repo_secret( owner => OWNER, repo => REPO, secret_name => NAME )

=item * dependabot_get_repo_secret_p( owner => OWNER, repo => REPO, secret_name => NAME )

Get the repository's Dependabot secret NAME, without its value, as a
L<Ghojo::Type::Secret>. See L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_list_org_secrets( org => ORG )

=item * dependabot_list_org_secrets_p( org => ORG )

List the organization's Dependabot secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_list_repo_secrets( owner => OWNER, repo => REPO )

=item * dependabot_list_repo_secrets_p( owner => OWNER, repo => REPO )

List the repository's Dependabot secrets, as L<Ghojo::Type::Secret>
objects. See L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_remove_selected_repo_from_org_secret( org => ORG, secret_name => NAME, repository_id => ID )

=item * dependabot_remove_selected_repo_from_org_secret_p( org => ORG, secret_name => NAME, repository_id => ID )

Take away the repository's access to the organization's Dependabot
secret NAME. See L<Ghojo::Plumbing::Dependabot>.

=item * dependabot_set_selected_repos_for_org_secret( org => ORG, secret_name => NAME, selected_repository_ids => IDS )

=item * dependabot_set_selected_repos_for_org_secret_p( org => ORG, secret_name => NAME, selected_repository_ids => IDS )

Replace the list of repositories that can use the organization's
Dependabot secret NAME. See L<Ghojo::Plumbing::Dependabot>.
```

The stubs in the three modules belong under Ghojo.pm's "Stubs" list,
which points at the module that describes them. There are 230 of
them; generate those lines from the `stub => true` entries rather
than by hand.

## 5. Files created or changed

| File                                     | Status  |
|------------------------------------------|---------|
| lib-v2/Ghojo/Type/Secret.pm              | changed |
| lib-v2/Ghojo/Type/Secret/PublicKey.pm    | changed |
| lib-v2/Ghojo/Plumbing/Actions.pm         | new     |
| lib-v2/Ghojo/Plumbing/Codespaces.pm      | new     |
| lib-v2/Ghojo/Plumbing/Dependabot.pm      | new     |
| lib-v2/Ghojo/Porcelain/Actions.pm        | new     |
| lib-v2/Ghojo/Porcelain/Codespaces.pm     | new     |
| lib-v2/Ghojo/Porcelain/Dependabot.pm     | new     |
| t-v2/types/secret.t                      | new     |
| t-v2/types/secret/public_key.t           | new     |
| t-v2/plumbing/actions.t                  | new     |
| t-v2/plumbing/codespaces.t               | new     |
| t-v2/plumbing/dependabot.t               | new     |
| docs/superpowers/questions/secrets.md    | new     |
