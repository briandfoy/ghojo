package Local::Test::Ghojo;
use v5.40;

use List::Util qw(all any none);
use Mojo::Collection;
use Test::More import => [ qw(diag fail is isa_ok ok) ];

use Ghojo;

=encoding utf8

=head1 NAME

Local::Test::Ghojo - test a Ghojo object the way Test::Mojo tests an app

=head1 SYNOPSIS

	use lib qw(lib-v2 t-v2/lib);
	use Local::Test::Ghojo;

	my $id;
	Local::Test::Ghojo->new( { token => $token } )
		->ghojo_ok

		->can_call_ok( 'users_get_by_username' )
		->call_ok( users_get_by_username => username => 'octocat' )
		->user_is( 'octocat' )

		->success_isa_ok( 'Ghojo::Type::User' )
		->interstitial( sub ( $ghojo, $result ) {
			$id = $result->objects->first->id;
			}, 'got the user id' )

		->can_call_ok( 'users_get_by_id' )
		->call_ok( users_get_by_id => account_id => $id )
		->user_is( 'octocat' )

		->call_ok( users_get_by_username => username => 'no-such-user' )
		->error_isa_ok( 'Ghojo::Error::NotFound' )
		->http_status_is( 404 )

		->call_ok( 'users_get_context_for_user' => username => 'octocat' )
		->error_isa_ok( 'Ghojo::Error::NoMethod' )
		->no_objects_ok

		->rate_limit_ok
		->subtest( 'core budget' => sub ( $ghojo, $result ) {
			ok $_->resources->{core}->limit > 60, 'higher limit with a token'
				foreach $result->objects->@*;
			} );

	# a rejected token makes a failed Ghojo, and that is the result
	Local::Test::Ghojo->new( { token => 'ghp_nope' } )
		->error_isa_ok( 'Ghojo::Error::NeedsAuth' )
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

The objects in the result, as the L<Mojo::Collection> that the
result's C<objects> returns. With no result, this is an empty
collection.

=cut

sub objects ( $self ) { defined $self->result ? $self->result->objects : Mojo::Collection->new }

=item * errors

The errors in the result, as the L<Mojo::Collection> that the result's
C<errors> returns. With no result, this is an empty collection.

=cut

sub errors ( $self ) { defined $self->result ? $self->result->errors : Mojo::Collection->new }

=item * ghojo_ok( [NAME] )

Pass if C<new> made a Ghojo object.

=cut

sub ghojo_ok ( $self, $name = 'made a Ghojo object' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok $self->ghojo isa Ghojo, $name or diag $self->ghojo->errors->join("\n");
	return $self;
	}

=item * can_call_ok( METHOD [, NAME] )

Pass if there is a Ghojo object and it has METHOD. This doesn't call
METHOD, and it doesn't change the result.

=cut

sub can_call_ok ( $self, $method, $name = "can call $method" ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	my $ghojo = $self->ghojo;

	unless( $ghojo isa Ghojo ) {
		fail $name;
		diag 'There is no Ghojo object: ', $ghojo->errors->join("\n");
		return $self;
		}

	ok $ghojo->can( $method ), $name or diag "Ghojo has no method $method";
	return $self;
	}

=item * call_ok( METHOD, ARGS )

Call METHOD on the Ghojo object with ARGS, and keep what it returns as
the result. Pass if there is a Ghojo object, it has METHOD, and METHOD
returns a result. This doesn't check whether that result is a success.

Each C<call_ok> replaces the result, so one chain can make several
calls, and each check looks at the call just before it:

	$gh->call_ok( 'users_get_authenticated' )
		->user_is( 'octocat' )
		->call_ok( users_get_by_username => username => 'no-such-user' )
		->error_isa_ok( 'Ghojo::Error::NotFound' );

If the Ghojo object doesn't have METHOD, the result is cleared, so the
checks after it fail instead of looking at an older result.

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

=item * interstitial( CODE_REF [, NAME] )

Run CODE_REF with the Ghojo object and the result of the last
operation, and pass if it returns true. If CODE_REF dies, this fails
and shows the exception, and the chain goes on. CODE_REF can run any
code, such as setting a variable that the test closed over, so a later
step of the same chain can use it. Returns the tester.

	my $id;
	$gh->call_ok( users_get_by_username => username => 'octocat' )
		->success_isa_ok( 'Ghojo::Type::User' )
		->interstitial( sub ( $ghojo, $result ) {
			$id = $result->objects->first->id;
			}, 'got the user id' )
		->call_ok( users_get_by_id => account_id => $id );

Arguments to a method in a chain are worked out when that method is
called, so C<$id> above is the one that C<interstitial> set.

=cut

sub interstitial ( $self, $code, $name = 'interstitial' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;

	my( $passed, $died, $error );
	try {
		$passed = $code->( $self->ghojo, $self->result );
		}
	catch( $e ) {
		( $died, $error ) = ( true, $e );
		}

	if( $died ) {
		fail $name;
		diag "The code died: $error";
		}
	else {
		ok $passed, $name;
		}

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

=item * has_objects_ok( [NAME] )

Pass if the result has at least one object. This fails if there is no
result.

=cut

sub has_objects_ok ( $self, $name = 'has objects' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok $self->objects->size, $name
		or diag defined $self->result ? 'There are no objects in the result' : 'There is no result';
	return $self;
	}

=item * no_objects_ok( [NAME] )

Pass if the result has no objects. This fails if there is no result.

=cut

sub no_objects_ok ( $self, $name = 'has no objects' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok( ( defined $self->result and ! $self->objects->size ), $name )
		or diag defined $self->result
			? sprintf( 'There are %d objects in the result', $self->objects->size )
			: 'There is no result';
	return $self;
	}

=item * has_errors_ok( [NAME] )

Pass if the result has at least one error. This fails if there is no
result.

=cut

sub has_errors_ok ( $self, $name = 'has errors' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok $self->errors->size, $name
		or diag defined $self->result ? 'There are no errors in the result' : 'There is no result';
	return $self;
	}

=item * no_errors_ok( [NAME] )

Pass if the result has no errors. This fails if there is no result. If
there are errors, it shows them.

=cut

sub no_errors_ok ( $self, $name = 'has no errors' ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok( ( defined $self->result and ! $self->errors->size ), $name )
		or diag defined $self->result ? $self->errors->join("\n") : 'There is no result';
	return $self;
	}

=item * success_isa_ok( CLASS | ARRAY_REF [, NAME] )

Pass if the result is a success, it has at least one object, and its
objects are of the classes given. With one CLASS, every object must be
a CLASS. With an ARRAY_REF of classes, the result must have one object
for each class, and each object must be the class in the same
position.

	$gh->success_isa_ok( 'Ghojo::Type::User' );
	$gh->success_isa_ok( [ 'Ghojo::Type::User', 'Ghojo::Type::Owner' ] );

=cut

sub success_isa_ok ( $self, $classes, $name = undef ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->_isa_ok( true, $classes, $name );
	return $self;
	}

=item * error_isa_ok( CLASS | ARRAY_REF [, NAME] )

Pass if the result is a failure, it has at least one error, and its
errors are of the classes given, in the same way as C<success_isa_ok>.

	$gh->error_isa_ok( 'Ghojo::Error::NotFound' );

=cut

sub error_isa_ok ( $self, $classes, $name = undef ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->_isa_ok( false, $classes, $name );
	return $self;
	}

=item * objects_can_ok( METHOD | ARRAY_REF [, NAME] )

Pass if the result has at least one object, and every object has
METHOD, or every method in ARRAY_REF. For a Ghojo type, that's a field
the type accepts or a method its class defines (see
L<Ghojo::Type::Base/can>).

=cut

sub objects_can_ok ( $self, $methods, $name = undef ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->_can_ok( 'objects', $methods, $name );
	return $self;
	}

=item * errors_can_ok( METHOD | ARRAY_REF [, NAME] )

Pass if the result has at least one error, and every error has METHOD,
or every method in ARRAY_REF.

=cut

sub errors_can_ok ( $self, $methods, $name = undef ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->_can_ok( 'errors', $methods, $name );
	return $self;
	}

sub _can_ok ( $self, $kind, $methods, $name ) {
	my @methods = ref $methods ? $methods->@* : $methods;
	my @things  = ( $kind eq 'objects' ? $self->objects : $self->errors )->@*;
	$name //= "$kind can @methods";

	my @problems;
	if( ! defined $self->result ) {
		push @problems, 'There is no result';
		}
	elsif( ! @things ) {
		push @problems, "There are no $kind in the result";
		}
	else {
		foreach my $i ( 0 .. $#things ) {
			foreach my $method ( @methods ) {
				next if blessed $things[$i] and $things[$i]->can( $method );
				push @problems, sprintf 'Item %d of the %s can\'t %s', $i, $kind, $method;
				}
			}
		}

	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok ! @problems, $name or diag join "\n", @problems;
	}

sub _isa_ok ( $self, $success, $classes, $name ) {
	my @classes = ref $classes ? $classes->@* : $classes;
	my $kind    = $success ? 'objects' : 'errors';
	my $result  = $self->result;
	my @things  = ( $success ? $self->objects : $self->errors )->@*;
	$name //= "$kind are @classes";

	@classes = ( $classes[0] ) x @things if @classes == 1;

	my @problems;
	if( ! defined $result ) {
		push @problems, 'There is no result';
		}
	elsif( $success ? ! $result->is_success : ! $result->is_failure ) {
		push @problems, 'The result is a ' . ( $success ? 'failure' : 'success' );
		}

	if( ! @things ) {
		push @problems, "There are no $kind in the result";
		}
	elsif( @things != @classes ) {
		push @problems, sprintf 'Expected %d %s, got %d', scalar @classes, $kind, scalar @things;
		}
	else {
		foreach my $i ( 0 .. $#things ) {
			next if $things[$i] isa $classes[$i];
			push @problems, sprintf 'Item %d of the %s is a %s, not a %s', $i, $kind, ref $things[$i] || 'non-object', $classes[$i];
			}
		}

	local $Test::Builder::Level = $Test::Builder::Level + 1;
	ok ! @problems, $name or diag join "\n", @problems;
	}

=item * rate_limit_ok

Call C<rate_limit_get> and check that it succeeds with exactly one
L<Ghojo::Type::RateLimit>. Its C<core> and C<search> budgets each know
their name, have a limit and a reset time, and have no more remaining
than the limit. The rate limit is the result after this.

=cut

sub rate_limit_ok ( $self ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->call_ok( 'rate_limit_get' )->success_isa_ok( 'Ghojo::Type::RateLimit' );

	my @rate_limits = $self->objects->@*;
	is scalar @rate_limits, 1, 'one rate limit' or return $self;

	my( $rate_limit ) = @rate_limits;
	return $self unless $rate_limit isa Ghojo::Type::RateLimit;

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

=item * user_is( LOGIN )

Check that the result is a success with exactly one
L<Ghojo::Type::User>, whose login is LOGIN. The user also has an id
and a C<created_at> time.

	$gh->call_ok( users_get_by_username => username => 'octocat' )
		->user_is( 'octocat' );

=cut

sub user_is ( $self, $login ) {
	local $Test::Builder::Level = $Test::Builder::Level + 1;
	$self->success_isa_ok( 'Ghojo::Type::User' );

	my @users = $self->objects->@*;
	is scalar @users, 1, 'one user' or return $self;

	my( $user ) = @users;
	return $self unless $user isa Ghojo::Type::User;
	is $user->login, $login, "login is $login";
	ok $user->id > 0, 'has an id';
	isa_ok $user->created_at, 'Ghojo::Type::Value::DateTime', 'created_at';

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
	my @errors = $self->errors->@*;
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
