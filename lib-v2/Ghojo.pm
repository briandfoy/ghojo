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
for one section of the API, and documents them.

Each operation in the C<Ghojo::Plumbing::> tables is a method named for
its C<operationId>, with C</> and C<-> turned into C<_>, so
C<rate-limit/get> is C<rate_limit_get>. Each method also has a twin
that ends in C<_p> and returns a L<Mojo::Promise> that resolves to the
result. The arguments are the values for the operation's path, query,
and body parameters. Every method returns a result; see L<Ghojo::Engine>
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

=item * unimplemented_endpoints

Returns a hash reference of the endpoints Ghojo doesn't implement yet.
Each key is a plumbing module, such as C<Ghojo::Plumbing::Emojis>, and
its value is an array reference of the paths of that module's
unimplemented operations, sorted. A path appears once for each
operation, so a path with two unimplemented methods appears twice. A
module with no unimplemented operations isn't a key. It dies if a
plumbing module won't load.

=cut

sub unimplemented_endpoints ( $self ) {
	my %unimplemented;

	foreach my $section ( Ghojo::Plumbing->sections ) {
		my $module = "Ghojo::Plumbing::$section";
		my $error = load_class( $module );
		die $error if ref $error;

		my @paths = sort map { $_->{path} } grep { $_->{stub} } values $module->endpoints->%*;
		$unimplemented{$module} = \@paths if @paths;
		}

	return \%unimplemented;
	}

=back

=head2 Porcelain methods

These modules document the methods they give Ghojo, including the ones
Ghojo doesn't implement yet:

=over 4

=item * L<Ghojo::Porcelain::Actions>

=item * L<Ghojo::Porcelain::Activity>

=item * L<Ghojo::Porcelain::AgentAutomations>

=item * L<Ghojo::Porcelain::AgentMerge>

=item * L<Ghojo::Porcelain::AgentTasks>

=item * L<Ghojo::Porcelain::Agents>

=item * L<Ghojo::Porcelain::ApiInsights>

=item * L<Ghojo::Porcelain::Apps>

=item * L<Ghojo::Porcelain::Billing>

=item * L<Ghojo::Porcelain::Campaigns>

=item * L<Ghojo::Porcelain::Checks>

=item * L<Ghojo::Porcelain::Classroom>

=item * L<Ghojo::Porcelain::CodeQuality>

=item * L<Ghojo::Porcelain::CodeScanning>

=item * L<Ghojo::Porcelain::CodeSecurity>

=item * L<Ghojo::Porcelain::CodesOfConduct>

=item * L<Ghojo::Porcelain::Codespaces>

=item * L<Ghojo::Porcelain::Copilot>

=item * L<Ghojo::Porcelain::CopilotSpaces>

=item * L<Ghojo::Porcelain::Credentials>

=item * L<Ghojo::Porcelain::Dependabot>

=item * L<Ghojo::Porcelain::DependencyGraph>

=item * L<Ghojo::Porcelain::Emojis>

=item * L<Ghojo::Porcelain::Gists>

=item * L<Ghojo::Porcelain::Git>

=item * L<Ghojo::Porcelain::Gitignore>

=item * L<Ghojo::Porcelain::HostedCompute>

=item * L<Ghojo::Porcelain::Interactions>

=item * L<Ghojo::Porcelain::Issues>

=item * L<Ghojo::Porcelain::Licenses>

=item * L<Ghojo::Porcelain::Markdown>

=item * L<Ghojo::Porcelain::Meta>

=item * L<Ghojo::Porcelain::Migrations>

=item * L<Ghojo::Porcelain::Oidc>

=item * L<Ghojo::Porcelain::Orgs>

=item * L<Ghojo::Porcelain::Packages>

=item * L<Ghojo::Porcelain::PrivateRegistries>

=item * L<Ghojo::Porcelain::Projects>

=item * L<Ghojo::Porcelain::PullRequestStacks>

=item * L<Ghojo::Porcelain::Pulls>

=item * L<Ghojo::Porcelain::RateLimit>

=item * L<Ghojo::Porcelain::Reactions>

=item * L<Ghojo::Porcelain::Repos>

=item * L<Ghojo::Porcelain::Search>

=item * L<Ghojo::Porcelain::SecretScanning>

=item * L<Ghojo::Porcelain::SecurityAdvisories>

=item * L<Ghojo::Porcelain::Teams>

=item * L<Ghojo::Porcelain::Users>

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
