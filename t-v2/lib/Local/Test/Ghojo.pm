package Local::Test::Ghojo;
use v5.40;

use List::Util qw(all any none);
use Test::More import => [ qw(diag fail is isa_ok ok) ];

use Ghojo;

=encoding utf8

=head1 NAME

Local::Test::Ghojo - test a Ghojo object the way Test::Mojo tests an app

=head1 SYNOPSIS

	use lib qw(lib-v2 t-v2/lib);
	use Local::Test::Ghojo;

	my $gh = Local::Test::Ghojo->new( { token => $token } );
	$gh->ghojo_ok;

	$gh->call_ok( users_get_by_username => username => 'octocat' )
		->success_ok;

	my @users = $gh->objects;
	is scalar @users, 1, 'one user';
	is $users[0]->login, 'octocat', 'login';

	$gh->call_ok( users_get_by_username => username => 'no-such-user' )
		->failure_ok
		->http_status_is( 404 );

	# a rejected token makes a failed Ghojo, and that is the result
	Local::Test::Ghojo->new( { token => 'ghp_nope' } )
		->failure_ok
		->http_status_is_one_of( [ 401, 403 ] );

=head1 DESCRIPTION

A tester is two things: a L<Ghojo> object and the result of the last
operation on it. It wraps the Ghojo object for tests like L<Test::Mojo>
wraps an app. Call a Ghojo method with C<call_ok>, then check its
result with methods that each run one test and return the tester, so
the checks chain.

Each check looks at the result of the last call, or at every error in
that result, since a result can have more than one. When a check
fails, it says why with C<diag>.

When C<new> can't make a Ghojo object, the failure it got is the
result, so the failure checks work on it without a call.

=head2 Methods

=over 4

=item * new( HASH_REF )

Make a tester with the Ghojo object that C<< Ghojo->new >> returns for
HASH_REF. With no HASH_REF, Ghojo starts without a token. This runs no
test.

=cut

sub new ( $class, $args = {} ) {
	my $ghojo = Ghojo->new( $args );
	return bless { ghojo => $ghojo, result => ( $ghojo isa Ghojo ? undef : $ghojo ) }, $class;
	}

=item * ghojo

The Ghojo object, or the failure from C<< Ghojo->new >> if it couldn't
make one.

=cut

sub ghojo ( $self ) { $self->{ghojo} }

=item * result

The result of the last C<call_ok>, or the failure from C<new>.

=cut

sub result ( $self ) { $self->{result} }

=item * objects

The list of objects in the result, which might be empty.

=cut

sub objects ( $self ) { defined $self->result ? $self->result->objects->@* : () }

=item * errors

The list of errors in the result, which might be empty.

=cut

sub errors ( $self ) { defined $self->result ? $self->result->errors->@* : () }

=item * ghojo_ok( [NAME] )

Pass if C<new> made a Ghojo object.

=cut

sub ghojo_ok ( $self, $name = 'made a Ghojo object' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok $self->ghojo isa Ghojo, $name or diag $self->ghojo->errors->join("\n");
	return $self;
	}

=item * call_ok( METHOD, ARGS )

Call METHOD on the Ghojo object with ARGS, and keep what it returns as
the result. Pass if there is a Ghojo object, it has METHOD, and METHOD
returns a result. This doesn't check whether that result is a success.

=cut

sub call_ok ( $self, $method, %args ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my $name  = "call $method";
	my $ghojo = $self->ghojo;

	unless( $ghojo isa Ghojo ) {
		fail $name;
		diag 'There is no Ghojo object: ', $ghojo->errors->join("\n");
		return $self;
		}

	unless( $ghojo->can( $method ) ) {
		$self->{result} = undef;
		fail $name;
		diag "Ghojo has no method $method";
		return $self;
		}

	$self->{result} = $ghojo->$method( %args );
	ok $self->result isa Ghojo::Result::Base, $name;
	return $self;
	}

=item * subtest( NAME, CODE_REF )

Run CODE_REF as a subtest named NAME. CODE_REF gets the Ghojo object
and the result of the last operation. Returns the tester.

	$gh->call_ok( 'rate_limit_get' )
		->success_ok
		->subtest( 'core budget' => sub ( $ghojo, $result ) {
			foreach my $rate_limit ( $result->objects->@* ) {
				ok $rate_limit->resources->{core}->limit > 0, 'has a limit';
				}
			} );

=cut

sub subtest ( $self, $name, $code ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	Test::More::subtest $name => sub { $code->( $self->ghojo, $self->result ) };
	return $self;
	}

=item * success_ok( [NAME] )

Pass if the result is a success. If it isn't, show the result.

=cut

sub success_ok ( $self, $name = 'is a success' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my $result = $self->result;
	ok( ( defined $result and $result->is_success ), $name )
		or diag defined $result ? "$result" : 'There is no result';
	return $self;
	}

=item * failure_ok( [NAME] )

Pass if the result is a failure.

=cut

sub failure_ok ( $self, $name = 'is a failure' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my $result = $self->result;
	ok( ( defined $result and $result->is_failure ), $name )
		or diag defined $result ? 'The result is a success' : 'There is no result';
	return $self;
	}

=item * rate_limit_ok

Call C<rate_limit_get> and check that it succeeds with exactly one
L<Ghojo::Type::RateLimit>. Its C<core> and C<search> budgets each know
their name, have a limit and a reset time, and have no more remaining
than the limit. The rate limit is the result after this.

=cut

sub rate_limit_ok ( $self ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->call_ok( 'rate_limit_get' )->success_ok;

	my @rate_limits = $self->objects;
	is scalar @rate_limits, 1, 'one rate limit' or return $self;

	my( $rate_limit ) = @rate_limits;
	isa_ok $rate_limit, 'Ghojo::Type::RateLimit' or return $self;

	foreach my $name ( qw(core search) ) {
		my $budget = $rate_limit->resources->{$name};
		isa_ok $budget, 'Ghojo::Type::RateLimitResource', $name;
		is $budget->name, $name, "$name knows its name";
		ok $budget->limit > 0, "$name has a limit";
		ok $budget->remaining <= $budget->limit, "$name remaining is at most the limit";
		ok $budget->reset > 0, "$name has a reset time";
		}

	return $self;
	}

=item * http_status_is( STATUS [, NAME] )

Pass if every error in the result has the HTTP status STATUS. The
statuses come from the errors, since a successful result doesn't keep
one, so this fails if the result has no errors.

=cut

sub http_status_is ( $self, $status, $name = "HTTP status is $status" ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my @codes = $self->_error_codes( $name ) or return $self;
	ok( ( all { _in( $_, [ $status ] ) } @codes ), $name )
		or diag 'Got HTTP status ', _show( @codes );
	return $self;
	}

=item * http_status_isnt( STATUS [, NAME] )

Pass if no error in the result has the HTTP status STATUS. This fails
if the result has no errors.

=cut

sub http_status_isnt ( $self, $status, $name = "HTTP status isn't $status" ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my @codes = $self->_error_codes( $name ) or return $self;
	ok( ( none { _in( $_, [ $status ] ) } @codes ), $name )
		or diag 'Got HTTP status ', _show( @codes );
	return $self;
	}

=item * http_status_is_one_of( ARRAY_REF [, NAME] )

Pass if every error in the result has one of the HTTP statuses in
ARRAY_REF. This fails if the result has no errors.

=cut

sub http_status_is_one_of ( $self, $statuses, $name = "HTTP status is one of $statuses->@*" ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my @codes = $self->_error_codes( $name ) or return $self;
	ok( ( all { _in( $_, $statuses ) } @codes ), $name )
		or diag 'Got HTTP status ', _show( @codes );
	return $self;
	}

=item * http_status_isnt_one_of( ARRAY_REF [, NAME] )

Pass if no error in the result has any of the HTTP statuses in
ARRAY_REF. This fails if the result has no errors.

=cut

sub http_status_isnt_one_of ( $self, $statuses, $name = "HTTP status isn't one of $statuses->@*" ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my @codes = $self->_error_codes( $name ) or return $self;
	ok( ( none { _in( $_, $statuses ) } @codes ), $name )
		or diag 'Got HTTP status ', _show( @codes );
	return $self;
	}

sub _error_codes ( $self, $name ) {
	my @errors = $self->errors;
	return map { $_->code } @errors if @errors;

	local $Test::Builder::Level = $Test::Builder::Level + 1;
	fail $name;
	diag 'There are no errors in the result';
	return;
	}

sub _in ( $code, $statuses ) { defined $code and any { $_ == $code } $statuses->@* }

sub _show ( @codes ) { join ', ', map { $_ // 'none' } @codes }

=back

=head1 SEE ALSO

L<Test::Mojo>, L<Ghojo>, L<Ghojo::Result::Base>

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

__PACKAGE__;
