package Ghojo::Engine;
use v5.40;

use builtin qw(load_module);
no warnings qw(experimental::builtin);

use Mojo::Promise;
use Mojo::URL;
use Mojo::UserAgent;
use Mojo::Util qw(encode url_escape);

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
without body parameters sends no body. A query or body parameter with a
C<field> goes to GitHub under that name instead of its own, so an
argument such as C<new_name> can be sent as C<name>. An endpoint
whose body isn't JSON, such as plain text or a file, has a C<raw>
parameter instead: its value is the whole body, sent as UTF-8 if its
type is C<string> or byte for byte if its type is C<binary>, with the
endpoint's C<content_type> as its C<Content-Type>. A C<header>
parameter's value goes to GitHub as the request header named by its
C<field>, such as C<Content-Type>, and replaces the header the engine
would send. The request goes
to the engine's C<base_url>, unless ENDPOINT has a C<base_url> of its
own, such as C<https://uploads.github.com>; then it goes there, with the
same token.

It returns a L<Ghojo::Result::Success> holding the response as the
endpoint's type, or holding nothing for an endpoint whose response has
no body. An endpoint's C<returns> is either one type for every status,
or a hash that maps each status to its type, for an endpoint whose
statuses answer with different things; a status the hash doesn't name
has no body. A 204 or 205 always holds nothing, even for an endpoint
that has a type for its other statuses. An endpoint's C<media_types> is
either a hash that maps each status to its list of media types, or one
list for every status. When none of the media types for the status is JSON,
such as C<text/html>, the success holds one of the endpoint's type,
made from the whole response as its C<content>.
When the response is a list, the success holds one of the
endpoint's type for each thing in it, in GitHub's order. For an
endpoint with a C<list_key>, the response is an object with the list
under that key, and the success holds one of the endpoint's type for
each thing in that list; the success's C<extras> has the object's
other fields, such as Search's C<total_count>. For an endpoint whose
C<map> is true, the response is an
object that maps names to things, and the success holds one of the
endpoint's type for each name, made from C<key>, the name, and
C<value>, what it maps to. For an endpoint whose C<list> is true, the
response is a list of plain values, such as strings, or an object with
that list under its C<list_key>, and the success holds one of the
endpoint's type for each value, made from the value, in GitHub's
order. For an endpoint that lists 302 as its success, GitHub answers
with a short-lived URL for a file, such as a tarball or a run's logs;
the engine fetches the file from that URL, without sending the token,
and the success holds one of the endpoint's type, made from the
C<url>, the file's C<content>, and its C<content_type>. For an
endpoint that answers yes or no,
the success holds true, or false when GitHub answered 404. For an
endpoint whose C<returns> is C<empty_object>, GitHub answers with an
empty JSON object, C<{}>, and the success holds nothing. Otherwise,
it returns a L<Ghojo::Result::Failure> holding the error:

=over 4

=item * L<Ghojo::Error::NoMethod>

ENDPOINT is a stub that Ghojo doesn't implement yet. Nothing is sent.

=item * L<Ghojo::Error::Validation>

ARGS is missing a path value or a required query or body value, or has
a value that is not one of the endpoint's path, query, or body
parameters, and nothing is sent. An endpoint with C<any_of> or
C<one_of> lists sets of body values that go together; ARGS must give
every value of at least one set for C<any_of>, or of exactly one set
for C<one_of>, or nothing is sent. Or GitHub answered 422 because it
didn't accept what the request sent.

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

GitHub answered with a 5xx status, or it couldn't be reached. For a
302 download, the same errors also come from the URL's host: a
ServerError if it couldn't be reached, and the error for its status
if it didn't send the file.

=item * L<Ghojo::Error::Mismatch>

GitHub answered with a status the endpoint doesn't expect, with a
body that isn't the endpoint's type or a list of it, or with a body
when the endpoint expects none or the status is 204 or 205. For an
endpoint whose C<returns> is C<empty_object>, anything but C<{}>,
including no body, a C<null>, or an object with fields, is a mismatch.
A list of anything but JSON objects, such as plain strings, is a
mismatch, except for an endpoint whose
C<list> is true; for that endpoint, a body that isn't a list, or a
list with anything but plain values, such as JSON objects, nulls, or
booleans, is a mismatch. A 302 with no C<Location> header is a
mismatch too.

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
	my %given_body      = map { $_->{name} => true } grep { exists $args{ $_->{name} } } @body_parameters;
	my %query;
	my %body;
	my %header;
	my $raw;
	foreach my $parameter ( $endpoint->{parameters}->@* ) {
		next if $parameter->{in} eq 'path';
		my $name = $parameter->{name};

		unless( exists $args{$name} ) {
			push @errors, "Missing $parameter->{in} value <$name>" if $parameter->{required};
			next;
			}

		my $field = $parameter->{field} // $name;
		if( $parameter->{in} eq 'query' ) {
			$query{$field} = delete $args{$name};
			}
		elsif( $parameter->{in} eq 'body' ) {
			$body{$field} = delete $args{$name};
			}
		elsif( $parameter->{in} eq 'raw' ) {
			$raw = delete $args{$name};
			$raw = encode( 'UTF-8', $raw ) if $parameter->{type} eq 'string';
			}
		elsif( $parameter->{in} eq 'header' ) {
			$header{$field} = delete $args{$name};
			}
		}

	push @errors, map { "Unknown argument <$_>" } sort keys %args;
	push @errors, _alternatives( $endpoint, \%given_body );

	if( @errors ) {
		my @validation = map { Ghojo::Error::Validation->new( message => $_ ) } @errors;
		return Mojo::Promise->resolve( Ghojo::Result::Base->new( errors => \@validation ) );
		}

	my $base = defined $endpoint->{base_url} ? Mojo::URL->new( $endpoint->{base_url} ) : $self->{base_url}->clone;
	my $url  = $base->path( $path )->query( \%query );
	my $headers = $self->_headers;
	my @body    = @body_parameters ? ( json => \%body ) : ();
	if( defined $raw ) {
		$headers->{'Content-Type'} = $endpoint->{content_type} if defined $endpoint->{content_type};
		@body = ( $raw );
		}
	$headers->{$_} = $header{$_} for keys %header;
	my $tx = $self->{ua}->build_tx( $endpoint->{method} => $url => $headers => @body );

	$self->{ua}->start_p( $tx )
		->then( sub ( $tx ) {
			my $code = $tx->res->code;
			return $self->_download_p( $endpoint, $tx )
				if $code == 302 and grep { $_ == $code } $endpoint->{success}->@*;
			$self->_result( $endpoint, $tx->res );
			} )
		->catch( sub ( $error ) {
			_failure( 'ServerError', message => "Could not reach GitHub: $error" );
			} );
	}

=back

=cut

sub _alternatives ( $endpoint, $given ) {
	my @errors;

	foreach my $key ( qw(any_of one_of) ) {
		next unless defined $endpoint->{$key};
		my @sets     = $endpoint->{$key}->@*;
		my $complete = grep { my $set = $_; ! grep { ! exists $given->{$_} } $set->@* } @sets;
		my $choices  = join '; ', map { join ' and ', map { "<$_>" } $_->@* } @sets;

		if( $key eq 'any_of' and $complete == 0 ) {
			push @errors, "Needs at least one of: $choices";
			}
		elsif( $key eq 'one_of' and $complete != 1 ) {
			push @errors, "Needs exactly one of: $choices";
			}
		}

	return @errors;
	}

sub _download_p ( $self, $endpoint, $tx ) {
	my $location = $tx->res->headers->location;
	unless( defined $location and length $location ) {
		return Mojo::Promise->resolve( _failure( 'Mismatch',
			code     => 302,
			message  => 'The redirect has no Location header',
			expected => 'a Location header',
			got      => undef,
			) );
		}

	# The URL is already signed and is on another host, so it gets no token
	my $url = Mojo::URL->new( $location )->to_abs( $tx->req->url );
	$self->{ua}->get_p( $url => { 'User-Agent' => 'Ghojo' } )
		->then( sub ( $download ) {
			my $res = $download->res;
			return $self->_error( $endpoint, $res ) unless $res->is_success;

			my $type = load_module( _returns( $endpoint, 302 ) );
			Ghojo::Result::Base->new( objects => [
				$type->new( {
					url          => $url->to_string,
					content      => $res->body,
					content_type => scalar $res->headers->content_type,
					} ),
				] );
			} )
		->catch( sub ( $error ) {
			_failure( 'ServerError', message => "Could not fetch <$url>: $error" );
			} );
	}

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

	my $returns = _returns( $endpoint, $code );

	if( defined $returns and $returns eq 'boolean' ) {
		return Ghojo::Result::Base->new( objects => [ $code == 404 ? false : true ] );
		}

	# No Content and Reset Content have no body, even for an endpoint with a type
	if( $code == 204 or $code == 205 or ! defined $returns ) {
		return Ghojo::Result::Base->simple_success unless length $res->body;
		return _failure( 'Mismatch',
			code     => $code,
			message  => 'The response has a body, but should not',
			expected => 'no body',
			got      => $res->body,
			);
		}

	if( $returns eq 'empty_object' ) {
		my $json = $res->json;
		return Ghojo::Result::Base->simple_success if ref $json eq ref {} and ! keys $json->%*;
		return _failure( 'Mismatch',
			code     => $code,
			message  => 'The response is not an empty JSON object',
			expected => 'an empty JSON object',
			got      => $res->body,
			);
		}

	my $media_types = $endpoint->{media_types} // [];
	$media_types = $media_types->{$code} // [] if ref $media_types eq ref {};
	my @media_types = $media_types->@*;
	if( @media_types and ! grep { /json/ } @media_types ) {
		my $object = load_module( $returns )->new( { content => $res->body } );
		unless( defined $object ) {
			return _failure( 'Mismatch',
				code     => $code,
				message  => "The response is not a $returns",
				expected => $returns,
				got      => $res->body,
				);
			}
		return Ghojo::Result::Base->new( objects => [ $object ] );
		}

	my $json = $res->json;
	my $key  = $endpoint->{list_key};
	my @elements;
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
		@elements = $json->{$key}->@*;
		%extras   = $json->%*;
		delete $extras{$key};
		}
	elsif( ref $json eq ref [] ) {
		@elements = $json->@*;
		}
	elsif( $endpoint->{list} ) {
		return _failure( 'Mismatch',
			code     => $code,
			message  => 'The response is not a JSON array',
			expected => 'a JSON array',
			got      => $res->body,
			);
		}
	elsif( ref $json eq ref {} ) {
		@elements = $endpoint->{map}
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

	my $type = load_module( $returns );

	my @objects;
	foreach my $element ( @elements ) {
		if( $endpoint->{list} ) {
			unless( defined $element and ! ref $element ) {
				return _failure( 'Mismatch',
					code     => $code,
					message  => 'An element of the response is not a plain value',
					expected => 'a plain value',
					got      => $element,
					);
				}
			}
		elsif( ref $element ne ref {} ) {
			return _failure( 'Mismatch',
				code     => $code,
				message  => 'An element of the response is not a JSON object',
				expected => 'a JSON object',
				got      => $element,
				);
			}

		my $object = $type->new( $element );
		unless( defined $object ) {
			return _failure( 'Mismatch',
				code     => $code,
				message  => "The response is not a $returns",
				expected => $returns,
				got      => $element,
				);
			}
		push @objects, $object;
		}

	return Ghojo::Result::Base->new( objects => \@objects, extras => \%extras );
	}

# What the endpoint returns for this status: one value for every
# status, or a hash keyed by status
sub _returns ( $endpoint, $code ) {
	my $returns = $endpoint->{returns};
	return ref $returns eq ref {} ? $returns->{$code} : $returns;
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
