package Ghojo::Type::Repository::RuleSuite;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		actor_id
		actor_name
		after_sha
		before_sha
		evaluation_result
		id
		pushed_at
		ref
		repository_id
		repository_name
		result
		rule_evaluations
		);
	}

sub _datetime_fields ( $class ) { qw(pushed_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::RuleSuite - how the rules judged one push

=head1 SYNOPSIS

	use Ghojo::Type::Repository::RuleSuite;

	my $suite = Ghojo::Type::Repository::RuleSuite->new( {
		id         => 21,
		actor_name => 'octocat',
		ref        => 'refs/heads/main',
		result     => 'bypass',
		} );

	say $suite->actor_name;  # octocat
	say $suite->result;      # bypass

=head1 DESCRIPTION

This represents a rule suite: the rules that GitHub ran against one
push to a repository, and what came of them. Getting one rule suite,
with C</repos/{owner}/{repo}/rulesets/rule-suites/{rule_suite_id}> or
C</orgs/{org}/rulesets/rule-suites/{rule_suite_id}>, returns one of
these with C<rule_evaluations>, the result of each rule. Listing the
rule suites of a repository or an organization returns these without
C<rule_evaluations>.

It comes from these API schemas:

=over 4

=item * C<rule-suite>

=item * C<rule-suites>, each item

=back

=over 4

=item * new( HASH_REF )

Create a new rule suite from HASH_REF, a rule suite as GitHub sends
it. It warns about each key that is not a rule suite field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * actor_id

An integer, or C<undef>. The ID of the user who pushed.

=item * actor_name

A string, or C<undef>. The login of the user who pushed.

=item * after_sha

A string. The SHA of the commit the ref pointed to after the push.

=item * before_sha

A string. The SHA of the commit the ref pointed to before the push.

=item * evaluation_result

One of C<pass>, C<fail>, or C<bypass>, or C<undef>. What the result
would be if the rules that are only being evaluated were enforced as
well. It is C<undef> when no rule was only being evaluated.

=item * id

An integer. The ID of the rule suite.

=item * pushed_at

A L<Ghojo::Type::Value::DateTime>. When the push happened.

=item * ref

A string. The ref the push went to, such as C<refs/heads/main>.

=item * repository_id

An integer. The ID of the repository the push went to.

=item * repository_name

A string. The name of the repository the push went to, without
C<.git>.

=item * result

One of C<pass>, C<fail>, or C<bypass>. The result of the rules that
are enforced.

=item * rule_evaluations

An array reference of hash references, one for each rule that was
run, with the keys C<rule_source> (a hash reference with C<type>,
C<id>, and C<name>), C<enforcement> (one of C<active>, C<evaluate>, or
C<deleted ruleset>), C<result> (C<pass> or C<fail>), C<rule_type>,
C<metadata> (more about a C<pull_request> or C<required_status_checks>
rule, or C<undef>), and C<details> (why the rule failed, or C<undef>).
Only in one rule suite, not in a list.

=back

=head1 SEE ALSO

=over 4

=item * Managing rulesets for a repository

L<https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/managing-rulesets-for-a-repository>

=item * The REST endpoints for rule suites

L<https://docs.github.com/en/rest/repos/rule-suites?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<rule-suite> and C<rule-suites> schemas in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

L<https://github.com/github/rest-api-description>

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
