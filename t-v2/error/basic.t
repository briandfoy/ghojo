#!perl
use v5.40;
use Test::More 1;

use lib qw(lib-v2);

my $Base = 'Ghojo::Error::Base';

my @kinds = qw(
	Mismatch MissingScope NeedsAuth NoMethod NotFound NotLoaded
	RateLimited ServerError Unclassified Validation
	);

subtest 'sanity' => sub {
	use_ok $Base;
	can_ok $Base, qw(new message code kind);
	foreach my $kind ( @kinds ) {
		my $class = "Ghojo::Error::$kind";
		use_ok $class;
		isa_ok $class, $Base;
		}
	} or do {
		diag 'sanity failed, cannot continue';
		done_testing;
		exit 255;
		};

subtest 'Base' => sub {
	my $e = $Base->new;
	isa_ok $e, $Base;
	is $e->kind,    'Base',       'kind';
	is $e->message, 'Base error', 'default message';
	ok ! defined $e->code, 'no code';
	};

foreach my $kind ( @kinds ) {
	my $class = "Ghojo::Error::$kind";

	subtest "$kind with no arguments" => sub {
		my $e = $class->new;
		isa_ok $e, $class;
		is $e->kind,    $kind,          'kind';
		is $e->message, "$kind error",  'default message';
		is "$e",        "$kind error",  'stringifies to the message';
		ok ! defined $e->code, 'no code';
		};

	subtest "$kind with arguments" => sub {
		my $e = $class->new( message => 'Something went wrong', code => 404 );
		is $e->kind,    $kind,                 'kind';
		is $e->message, 'Something went wrong', 'message';
		is "$e",        'Something went wrong', 'stringifies to the message';
		is $e->code,    404,                    'code';
		};

	subtest "$kind keeps an empty message" => sub {
		my $e = $class->new( message => '' );
		is $e->message, '', 'message';
		};
	}

subtest 'Mismatch' => sub {
	my $class = 'Ghojo::Error::Mismatch';
	can_ok $class, qw(expected got);

	my $e = $class->new( expected => 204, got => 200 );
	is $e->expected, 204, 'expected';
	is $e->got,      200, 'got';

	my $empty = $class->new;
	ok ! defined $empty->expected, 'no expected';
	ok ! defined $empty->got,      'no got';
	};

subtest 'MissingScope' => sub {
	my $class = 'Ghojo::Error::MissingScope';
	can_ok $class, qw(needed has);

	my $e = $class->new( needed => [ 'user:email' ], has => [ 'repo', 'gist' ] );
	is_deeply $e->needed, [ 'user:email' ],   'needed';
	is_deeply $e->has,    [ 'repo', 'gist' ], 'has';

	my $empty = $class->new;
	is_deeply $empty->needed, [], 'needed defaults to empty';
	is_deeply $empty->has,    [], 'has defaults to empty';
	is $empty->message, 'MissingScope error', 'no scopes to add';

	is $class->new( message => 'Resource not accessible', needed => [ 'repo', 'read:org' ] )->message,
		'Resource not accessible (needs repo, read:org)', 'adds the needed scopes';
	is $class->new( message => 'Needs the repo scope', needed => [ 'repo', 'read:org' ] )->message,
		'Needs the repo scope (needs read:org)', 'adds only the scopes the message lacks';
	is $class->new( message => 'Needs repo and read:org', needed => [ 'repo', 'read:org' ] )->message,
		'Needs repo and read:org', 'adds nothing when the message names them all';
	is $class->new( message => 'Not accessible by repository', needed => [ 'repo' ] )->message,
		'Not accessible by repository (needs repo)', 'a longer word does not count as the scope';
	};

subtest 'RateLimited' => sub {
	my $class = 'Ghojo::Error::RateLimited';
	can_ok $class, qw(next_allowed);

	my $time = time + 60;
	my $e = $class->new( next_allowed => $time );
	is $e->next_allowed, $time, 'next_allowed';

	ok ! defined $class->new->next_allowed, 'no next_allowed';
	};

done_testing();
