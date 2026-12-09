package Ghojo;
use v5.40;

use builtin qw(load_module);
no warnings qw(experimental::builtin);

use Ghojo::Engine;
use Ghojo::Error::NeedsAuth;
use Ghojo::Error::Validation;
use Ghojo::Plumbing;
use Ghojo::Result::Base;

foreach my $section ( @Ghojo::Plumbing::Sections ) {
	my $module = load_module( "Ghojo::Plumbing::$section" );

	no strict 'refs';
	my %endpoints = "${module}::Endpoints"->%*;

	foreach my $operation ( keys %endpoints ) {
		my $endpoint = $endpoints{$operation};
		my $name     = $operation =~ tr{/-}{__}r;

		*{$name}      = sub ( $self, %args ) { $self->{engine}->request(   $endpoint, %args ) };
		*{"${name}_p"} = sub ( $self, %args ) { $self->{engine}->request_p( $endpoint, %args ) };
		}
	}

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

=back

Without C<token> or C<token_file>, requests go without authentication.

C<new> asks GitHub for the rate limit, which works with or without a
token and doesn't count against it. If that request fails, C<new>
returns its L<Ghojo::Result::Failure>, so a false value means Ghojo
couldn't start; for example, a token that GitHub rejects gives a
L<Ghojo::Error::NeedsAuth>. C<new> also returns a failure with a
L<Ghojo::Error::NeedsAuth> if it can't read a token from C<token_file>,
and with a L<Ghojo::Error::Validation> if HASH_REF has both C<token>
and C<token_file>, or a key it doesn't know.

=cut

sub new ( $class, $hash = {} ) {
	my %args = $hash->%*;

	my @unknown = grep { ! /\A(?:base_url|token|token_file|ua)\z/ } sort keys %args;
	return _failure( 'Validation', map { "Unknown key <$_>" } @unknown ) if @unknown;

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
			api_version => $Ghojo::Plumbing::API_VERSION,
			base_url    => $args{base_url},
			token       => $token,
			ua          => $args{ua},
			),
		}, $class;

	my $result = $self->rate_limit_get;
	return $result unless $result;

	return $self;
	}

=back

=head2 Plumbing methods

=over 4

=item * rate_limit_get

=item * rate_limit_get_p

Get the rate limit, as a L<Ghojo::Type::RateLimit>. See
L<Ghojo::Plumbing::RateLimit>.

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
	$token =~ s/\A\s+|\s+\z//ag;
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
