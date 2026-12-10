package Ghojo::Engine;
use v5.40;

use builtin qw(load_module);
no warnings qw(experimental::builtin);

use Mojo::Promise;
use Mojo::URL;
use Mojo::UserAgent;
use Mojo::Util qw(url_escape);

use Ghojo::Error::Mismatch;
use Ghojo::Error::MissingScope;
use Ghojo::Error::NeedsAuth;
use Ghojo::Error::NoMethod;
use Ghojo::Error::NotFound;
use Ghojo::Error::RateLimited;
use Ghojo::Error::ServerError;
use Ghojo::Error::Unclassified;
use Ghojo::Error::Validation;
use Ghojo::Result::Base;

=encoding utf8

=head1 NAME

Ghojo::Engine - send a request to GitHub and turn the answer into a result

=head1 SYNOPSIS

	use Ghojo::Engine;
	use Ghojo::Plumbing::RateLimit;

	my $engine = Ghojo::Engine->new(
		api_version => '2026-03-10',
		token       => $token,
		);

	my $endpoint = Ghojo::Plumbing::RateLimit->endpoints->{'rate-limit/get'};
	my $result   = $engine->request( $endpoint );

	if( $result ) {
		my $rate_limit = $result->objects->first;
		say $rate_limit->resources->{core}->remaining;
		}
	else {
		say $result;
		}

=head1 DESCRIPTION

The engine makes every request Ghojo sends. It takes an entry from a
C<Ghojo::Plumbing::> endpoint table and the arguments for it, and
returns a L<Ghojo::Result::Base> result. It never dies.

=over 4

=item * new( ARGS )

Make a new engine. ARGS can have:

=over 4

=item * api_version

The GitHub REST API version to send in C<X-GitHub-Api-Version>.

=item * base_url

The URL of the API. The default is C<https://api.github.com>.

=item * token

The token to send in the C<Authorization> header. Without it, requests
go without authentication.

=item * ua

The L<Mojo::UserAgent> to send requests with. The default is a new
one.

=back

=cut

sub new ( $class, %args ) {
	bless {
		api_version => $args{api_version},
		base_url    => Mojo::URL->new( $args{base_url} // 'https://api.github.com' ),
		token       => $args{token},
		ua          => $args{ua} // Mojo::UserAgent->new,
		}, $class;
	}

=item * request( ENDPOINT, ARGS )

Send the request that ENDPOINT, an entry from an endpoint table,
describes, and wait for the answer. ARGS has a value for each
placeholder in the endpoint's path, such as C<owner> and C<repo>, and
can have a value for any of the endpoint's query parameters, such as
C<per_page>, which go in the URL's query string, and for any of its
body parameters, such as C<title>. Body values go to GitHub as a JSON
object; Perl's C<true> and C<false> go as JSON booleans. An endpoint
without body parameters sends no body.

It returns a L<Ghojo::Result::Success> holding the response as the
endpoint's type, or holding nothing for an endpoint whose response has
no body. When the response is a list, the success holds one of the
endpoint's type for each thing in it, in GitHub's order. For an
endpoint with a C<list_key>, the response is an object with the list
under that key, and the success holds one of the endpoint's type for
each thing in that list; the success's C<extras> has the object's
other fields, such as Search's C<total_count>. For an endpoint whose
C<map> is true, the response is an
object that maps names to things, and the success holds one of the
endpoint's type for each name, made from C<key>, the name, and
C<value>, what it maps to. For an endpoint that answers yes or no,
the success holds true, or false when GitHub answered 404. Otherwise,
it returns a L<Ghojo::Result::Failure> holding the error:

=over 4

=item * L<Ghojo::Error::NoMethod>

ENDPOINT is a stub that Ghojo doesn't implement yet. Nothing is sent.

=item * L<Ghojo::Error::Validation>

ARGS is missing a path value or a required query or body value, or has
a value that is not one of the endpoint's path, query, or body
parameters, and nothing is sent. Or GitHub answered 422 because it didn't accept what
the request sent.

=item * L<Ghojo::Error::NeedsAuth>

GitHub answered 401: the request needs a token, or GitHub rejected the
one it got.

=item * L<Ghojo::Error::RateLimited>

GitHub answered 403 or 429 because the rate limit is used up.

=item * L<Ghojo::Error::MissingScope>

GitHub answered 403 for any other reason, which usually means the token
doesn't have the scopes or permissions the request needs.

=item * L<Ghojo::Error::NotFound>

GitHub answered 404, and the endpoint doesn't list 404 as a success.

=item * L<Ghojo::Error::ServerError>

GitHub answered with a 5xx status, or it couldn't be reached.

=item * L<Ghojo::Error::Mismatch>

GitHub answered with a status the endpoint doesn't expect, with a
body that isn't the endpoint's type or a list of it, or with a body
when the endpoint expects none. A list of anything but JSON objects,
such as plain strings, is a mismatch.

=item * L<Ghojo::Error::Unclassified>

GitHub answered with any other error status.

=back

=cut

sub request ( $self, $endpoint, %args ) {
	my $result;
	$self->request_p( $endpoint, %args )->then( sub ( $r ) { $result = $r } )->wait;
	return $result;
	}

=item * request_p( ENDPOINT, ARGS )

Like C<request>, but return a L<Mojo::Promise> that resolves to the
result. The promise never rejects.

=cut

sub request_p ( $self, $endpoint, %args ) {
	if( $endpoint->{stub} ) {
		return Mojo::Promise->resolve(
			_failure( 'NoMethod', message => "$endpoint->{method} $endpoint->{path} is not implemented yet" )
			);
		}

	my @errors;
	my $path = $endpoint->{path} =~ s{\{(\w+)\}}{
		defined $args{$1}
			? url_escape( delete $args{$1} )
			: do { push @errors, "Missing path value <$1>"; '' }
		}gaer;

	my @body_parameters = grep { $_->{in} eq 'body' } $endpoint->{parameters}->@*;
	my %query;
	my %body;
	foreach my $parameter ( $endpoint->{parameters}->@* ) {
		next if $parameter->{in} eq 'path';
		my $name = $parameter->{name};

		unless( exists $args{$name} ) {
			push @errors, "Missing $parameter->{in} value <$name>" if $parameter->{required};
			next;
			}

		if( $parameter->{in} eq 'query' ) {
			$query{$name} = delete $args{$name};
			}
		elsif( $parameter->{in} eq 'body' ) {
			$body{$name} = delete $args{$name};
			}
		}

	push @errors, map { "Unknown argument <$_>" } sort keys %args;

	if( @errors ) {
		my @validation = map { Ghojo::Error::Validation->new( message => $_ ) } @errors;
		return Mojo::Promise->resolve( Ghojo::Result::Base->new( errors => \@validation ) );
		}

	my $url  = $self->{base_url}->clone->path( $path )->query( \%query );
	my @body = @body_parameters ? ( json => \%body ) : ();
	my $tx   = $self->{ua}->build_tx( $endpoint->{method} => $url => $self->_headers => @body );

	$self->{ua}->start_p( $tx )
		->then( sub ( $tx ) { $self->_result( $endpoint, $tx->res ) } )
		->catch( sub ( $error ) {
			_failure( 'ServerError', message => "Could not reach GitHub: $error" );
			} );
	}

=back

=cut

sub _headers ( $self ) {
	my %headers = (
		'Accept'               => 'application/vnd.github+json',
		'User-Agent'           => 'Ghojo',
		'X-GitHub-Api-Version' => $self->{api_version},
		);

	$headers{'Authorization'} = "Bearer $self->{token}" if defined $self->{token};

	return \%headers;
	}

sub _result ( $self, $endpoint, $res ) {
	my $code = $res->code;

	unless( grep { $_ == $code } $endpoint->{success}->@* ) {
		return $self->_error( $endpoint, $res );
		}

	# Not Modified has no body
	return Ghojo::Result::Base->simple_success if $code == 304;

	unless( defined $endpoint->{returns} ) {
		return Ghojo::Result::Base->simple_success unless length $res->body;
		return _failure( 'Mismatch',
			code     => $code,
			message  => 'The response has a body, but should not',
			expected => 'no body',
			got      => $res->body,
			);
		}

	if( $endpoint->{returns} eq 'boolean' ) {
		return Ghojo::Result::Base->new( objects => [ $code == 404 ? false : true ] );
		}

	my $json = $res->json;
	my $key  = $endpoint->{list_key};
	my @hashes;
	my %extras;

	if( defined $key ) {
		unless( ref $json eq ref {} and ref $json->{$key} eq ref [] ) {
			return _failure( 'Mismatch',
				code     => $code,
				message  => "The response is not a JSON object with an array in <$key>",
				expected => "a JSON object with an array in <$key>",
				got      => $res->body,
				);
			}
		@hashes = $json->{$key}->@*;
		%extras = $json->%*;
		delete $extras{$key};
		}
	elsif( ref $json eq ref [] ) {
		@hashes = $json->@*;
		}
	elsif( ref $json eq ref {} ) {
		@hashes = $endpoint->{map}
			? map { +{ key => $_, value => $json->{$_} } } sort keys $json->%*
			: $json;
		}
	else {
		return _failure( 'Mismatch',
			code     => $code,
			message  => 'The response is not a JSON object or array',
			expected => 'a JSON object or array',
			got      => $res->body,
			);
		}

	my $type = load_module( $endpoint->{returns} );

	my @objects;
	foreach my $hash ( @hashes ) {
		unless( ref $hash eq ref {} ) {
			return _failure( 'Mismatch',
				code     => $code,
				message  => 'An element of the response is not a JSON object',
				expected => 'a JSON object',
				got      => $hash,
				);
			}

		my $object = $type->new( $hash );
		unless( defined $object ) {
			return _failure( 'Mismatch',
				code     => $code,
				message  => "The response is not a $endpoint->{returns}",
				expected => $endpoint->{returns},
				got      => $hash,
				);
			}
		push @objects, $object;
		}

	return Ghojo::Result::Base->new( objects => \@objects, extras => \%extras );
	}

sub _error ( $self, $endpoint, $res ) {
	my $code    = $res->code;
	my $json    = $res->json;
	my $message = ( ref $json eq ref {} && $json->{message} ) || $res->message;
	my %args    = ( code => $code, message => $message );

	if( $code >= 200 and $code < 300 ) {
		return _failure( 'Mismatch', %args,
			expected => $endpoint->{success},
			got      => $code,
			);
		}

	return _failure( 'NeedsAuth', %args ) if $code == 401;

	if( $code == 403 or $code == 429 ) {
		my $remaining   = $res->headers->header( 'X-RateLimit-Remaining' );
		my $retry_after = $res->headers->header( 'Retry-After' );

		if( defined $retry_after ) {
			return _failure( 'RateLimited', %args, next_allowed => time + $retry_after );
			}
		if( defined $remaining and $remaining == 0 ) {
			my $reset = $res->headers->header( 'X-RateLimit-Reset' );
			return _failure( 'RateLimited', %args, next_allowed => $reset );
			}
		if( $code == 403 ) {
			return _failure( 'MissingScope', %args,
				needed => _scopes( $res->headers->header( 'X-Accepted-OAuth-Scopes' ) ),
				has    => _scopes( $res->headers->header( 'X-OAuth-Scopes' ) ),
				);
			}
		}

	return _failure( 'NotFound',    %args ) if $code == 404;
	return _failure( 'Validation',  %args ) if $code == 422;
	return _failure( 'ServerError', %args ) if $code >= 500;
	return _failure( 'Unclassified', %args );
	}

sub _failure ( $kind, %args ) {
	Ghojo::Result::Base->new( errors => [ "Ghojo::Error::$kind"->new( %args ) ] );
	}

sub _scopes ( $header ) {
	return [] unless defined $header;
	[ grep { length } split /\s*,\s*/a, $header ];
	}

=head1 SEE ALSO

=over 4

=item * Getting started with the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/getting-started-with-the-rest-api?apiVersion=2026-03-10>

=item * Troubleshooting the REST API

L<https://docs.github.com/en/rest/using-the-rest-api/troubleshooting-the-rest-api?apiVersion=2026-03-10>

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
