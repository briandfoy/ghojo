package Ghojo::Type::Repository::SecretScanningPushProtectionBypass;
use v5.40;
use parent qw(Ghojo::Type::Base);

sub _accepts ( $class ) {
	qw(
		expire_at
		reason
		token_type
		);
	}

sub _datetime_fields ( $class ) { qw(expire_at) }

=encoding utf8

=head1 NAME

Ghojo::Type::Repository::SecretScanningPushProtectionBypass - a bypass of secret scanning push protection

=head1 SYNOPSIS

	use Ghojo::Type::Repository::SecretScanningPushProtectionBypass;

	my $bypass = Ghojo::Type::Repository::SecretScanningPushProtectionBypass->new( {
		reason     => 'will_fix_later',
		expire_at  => '2020-11-06T18:18:30Z',
		token_type => 'mailchimp_api_key',
		} );

	say $bypass->reason;      # will_fix_later
	say $bypass->token_type;  # mailchimp_api_key

=head1 DESCRIPTION

This represents a bypass of push protection for a secret that secret
scanning blocked in a push to a repository. Only the person who
committed the secret can make one. Creating one with
C</repos/{owner}/{repo}/secret-scanning/push-protection-bypasses>
returns one of these.

It comes from these API schemas:

=over 4

=item * C<secret-scanning-push-protection-bypass>

=back

=over 4

=item * new( HASH_REF )

Create a new push protection bypass from HASH_REF, a bypass as GitHub
sends it. It warns about each key that is not a bypass field and leaves
it out.

=back

=head2 Fields

Each field is a method that returns its value. A field that GitHub did
not send returns C<undef>.

=over 4

=item * expire_at

A L<Ghojo::Type::Value::DateTime>, or C<undef>. When the bypass
expires.

=item * reason

One of C<false_positive>, C<used_in_tests>, or C<will_fix_later>. Why
the secret may be pushed.

=item * token_type

A string. The kind of secret the bypass is for, such as
C<mailchimp_api_key>.

=back

=head1 SEE ALSO

=over 4

=item * The REST endpoints for secret scanning

L<https://docs.github.com/en/rest/secret-scanning/secret-scanning?apiVersion=2026-03-10>

=item * GitHub's OpenAPI description of the REST API, which defines the C<secret-scanning-push-protection-bypass> schema in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
