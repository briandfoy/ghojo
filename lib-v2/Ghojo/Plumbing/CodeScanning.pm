package Ghojo::Plumbing::CodeScanning;
use v5.40;

my %Endpoints = (
	'code-scanning/commit-autofix' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix/commits',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true  },
			{ name => 'repo',         in => 'path', type => 'string',  required => true  },
			{ name => 'alert_number', in => 'path', type => 'integer', required => true  },
			{ name => 'target_ref',   in => 'body', type => 'string',  required => false },
			{ name => 'message',      in => 'body', type => 'string',  required => false },
			],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits',
		scopes      => [ 'repo' ],
		summary     => 'Commit an autofix for a code scanning alert',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#commit-an-autofix-for-a-code-scanning-alert',
		},
	'code-scanning/create-autofix' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'alert_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert::Autofix',
		scopes      => [ 'security_events' ],
		summary     => 'Create an autofix for a code scanning alert',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#create-an-autofix-for-a-code-scanning-alert',
		},
	'code-scanning/create-variant-analysis' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/code-scanning/codeql/variant-analyses',
		parameters  => [
			{ name => 'owner',             in => 'path', type => 'string', required => true  },
			{ name => 'repo',              in => 'path', type => 'string', required => true  },
			{ name => 'language',          in => 'body', type => 'string', required => true  },
			{ name => 'query_pack',        in => 'body', type => 'string', required => true  },
			{ name => 'repositories',      in => 'body', type => 'array',  required => false },
			{ name => 'repository_lists',  in => 'body', type => 'array',  required => false },
			{ name => 'repository_owners', in => 'body', type => 'array',  required => false },
			],
		one_of      => [ [ 'repositories' ], [ 'repository_lists' ], [ 'repository_owners' ] ],
		success     => [ 201 ],
		pages       => false,
		list_key    => undef,
		media_types => { 201 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::VariantAnalysis',
		scopes      => [ 'repo' ],
		summary     => 'Create a CodeQL variant analysis',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#create-a-codeql-variant-analysis',
		},
	'code-scanning/delete-analysis' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}',
		parameters  => [
			{ name => 'owner',          in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',           in => 'path',  type => 'string',  required => true  },
			{ name => 'analysis_id',    in => 'path',  type => 'integer', required => true  },
			{ name => 'confirm_delete', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAnalysis::Deletion',
		scopes      => [ 'repo' ],
		summary     => 'Delete a code scanning analysis from a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#delete-a-code-scanning-analysis-from-a-repository',
		},
	'code-scanning/delete-codeql-database' => {
		method      => 'DELETE',
		path        => '/repos/{owner}/{repo}/code-scanning/codeql/databases/{language}',
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'language', in => 'path', type => 'string', required => true },
			],
		success     => [ 204 ],
		pages       => false,
		list_key    => undef,
		media_types => { 204 => [] },
		returns     => undef,
		scopes      => [ 'repo' ],
		summary     => 'Delete a CodeQL database',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#delete-a-codeql-database',
		},
	'code-scanning/get-ai-scan-enablement' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/ai-scan',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeScanning::AiScanEnablement',
		scopes      => [ 'security_events' ],
		summary     => 'Get AI Scan enablement for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-ai-scan-enablement-for-a-repository',
		},
	'code-scanning/get-ai-scan-enablement-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/code-scanning/ai-scan',
		stub        => true,
		parameters  => [
			{ name => 'org', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeScanning::AiScanOrgSettings',
		scopes      => [ 'admin:org', 'repo', 'write:org' ],
		summary     => 'Get the AI Scan setting for an organization',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-ai-scan-setting-for-an-organization',
		},
	'code-scanning/get-alert' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'alert_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200, 304 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert',
		scopes      => [ 'security_events' ],
		summary     => 'Get a code scanning alert',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-code-scanning-alert',
		},
	'code-scanning/get-analysis' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',       in => 'path', type => 'string',  required => true },
			{ name => 'repo',        in => 'path', type => 'string',  required => true },
			{ name => 'analysis_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json', 'application/sarif+json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAnalysis',
		scopes      => [ 'security_events' ],
		summary     => 'Get a code scanning analysis for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-code-scanning-analysis-for-a-repository',
		},
	'code-scanning/get-autofix' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true },
			{ name => 'repo',         in => 'path', type => 'string',  required => true },
			{ name => 'alert_number', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert::Autofix',
		scopes      => [ 'security_events' ],
		summary     => 'Get the status of an autofix for a code scanning alert',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-status-of-an-autofix-for-a-code-scanning-alert',
		},
	'code-scanning/get-codeql-database' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/codeql/databases/{language}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'language', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeqlDatabase',
		scopes      => [ 'repo' ],
		summary     => 'Get a CodeQL database for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-codeql-database-for-a-repository',
		},
	'code-scanning/get-default-setup' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/default-setup',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningDefaultSetup',
		scopes      => [ 'repo' ],
		summary     => 'Get a code scanning default setup configuration',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-code-scanning-default-setup-configuration',
		},
	'code-scanning/get-sarif' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',    in => 'path', type => 'string', required => true },
			{ name => 'repo',     in => 'path', type => 'string', required => true },
			{ name => 'sarif_id', in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningSarifsStatus',
		scopes      => [ 'security_events' ],
		summary     => 'Get information about a SARIF upload',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-information-about-a-sarif-upload',
		},
	'code-scanning/get-variant-analysis' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}',
		stub        => true,
		parameters  => [
			{ name => 'owner',                      in => 'path', type => 'string',  required => true },
			{ name => 'repo',                       in => 'path', type => 'string',  required => true },
			{ name => 'codeql_variant_analysis_id', in => 'path', type => 'integer', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::VariantAnalysis',
		scopes      => [ 'security_events' ],
		summary     => 'Get the summary of a CodeQL variant analysis',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-summary-of-a-codeql-variant-analysis',
		},
	'code-scanning/get-variant-analysis-repo-task' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name}',
		stub        => true,
		parameters  => [
			{ name => 'owner',                      in => 'path', type => 'string',  required => true },
			{ name => 'repo',                       in => 'path', type => 'string',  required => true },
			{ name => 'codeql_variant_analysis_id', in => 'path', type => 'integer', required => true },
			{ name => 'repo_owner',                 in => 'path', type => 'string',  required => true },
			{ name => 'repo_name',                  in => 'path', type => 'string',  required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::VariantAnalysis::RepoTask',
		scopes      => [ 'security_events' ],
		summary     => 'Get the analysis status of a repository in a CodeQL variant analysis',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-analysis-status-of-a-repository-in-a-codeql-variant-analysis',
		},
	'code-scanning/list-alert-instances' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances',
		stub        => true,
		parameters  => [
			{ name => 'owner',        in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',         in => 'path',  type => 'string',  required => true  },
			{ name => 'alert_number', in => 'path',  type => 'integer', required => true  },
			{ name => 'page',         in => 'query', type => 'integer', required => false },
			{ name => 'per_page',     in => 'query', type => 'integer', required => false },
			{ name => 'ref',          in => 'query', type => 'string',  required => false },
			{ name => 'pr',           in => 'query', type => 'integer', required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert::Instance',
		scopes      => [ 'security_events' ],
		summary     => 'List instances of a code scanning alert',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-instances-of-a-code-scanning-alert',
		},
	'code-scanning/list-alerts-for-org' => {
		method      => 'GET',
		path        => '/orgs/{org}/code-scanning/alerts',
		stub        => true,
		parameters  => [
			{ name => 'org',       in => 'path',  type => 'string',  required => true  },
			{ name => 'tool_name', in => 'query', type => 'string',  required => false },
			{ name => 'tool_guid', in => 'query', type => 'string',  required => false },
			{ name => 'before',    in => 'query', type => 'string',  required => false },
			{ name => 'after',     in => 'query', type => 'string',  required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'severity',  in => 'query', type => 'string',  required => false },
			{ name => 'assignees', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert',
		scopes      => [ 'security_events', 'repo' ],
		summary     => 'List code scanning alerts for an organization',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-an-organization',
		},
	'code-scanning/list-alerts-for-repo' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'tool_name', in => 'query', type => 'string',  required => false },
			{ name => 'tool_guid', in => 'query', type => 'string',  required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'ref',       in => 'query', type => 'string',  required => false },
			{ name => 'pr',        in => 'query', type => 'integer', required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'before',    in => 'query', type => 'string',  required => false },
			{ name => 'after',     in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			{ name => 'state',     in => 'query', type => 'string',  required => false },
			{ name => 'severity',  in => 'query', type => 'string',  required => false },
			{ name => 'assignees', in => 'query', type => 'string',  required => false },
			],
		success     => [ 200, 304 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 304 => [] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert',
		scopes      => [ 'security_events' ],
		summary     => 'List code scanning alerts for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-a-repository',
		},
	'code-scanning/list-codeql-databases' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/codeql/databases',
		stub        => true,
		parameters  => [
			{ name => 'owner', in => 'path', type => 'string', required => true },
			{ name => 'repo',  in => 'path', type => 'string', required => true },
			],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeqlDatabase',
		scopes      => [ 'repo' ],
		summary     => 'List CodeQL databases for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-codeql-databases-for-a-repository',
		},
	'code-scanning/list-recent-analyses' => {
		method      => 'GET',
		path        => '/repos/{owner}/{repo}/code-scanning/analyses',
		stub        => true,
		parameters  => [
			{ name => 'owner',     in => 'path',  type => 'string',  required => true  },
			{ name => 'repo',      in => 'path',  type => 'string',  required => true  },
			{ name => 'tool_name', in => 'query', type => 'string',  required => false },
			{ name => 'tool_guid', in => 'query', type => 'string',  required => false },
			{ name => 'page',      in => 'query', type => 'integer', required => false },
			{ name => 'per_page',  in => 'query', type => 'integer', required => false },
			{ name => 'pr',        in => 'query', type => 'integer', required => false },
			{ name => 'ref',       in => 'query', type => 'string',  required => false },
			{ name => 'sarif_id',  in => 'query', type => 'string',  required => false },
			{ name => 'direction', in => 'query', type => 'string',  required => false },
			{ name => 'sort',      in => 'query', type => 'string',  required => false },
			],
		success     => [ 200 ],
		pages       => true,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAnalysis',
		scopes      => [ 'security_events' ],
		summary     => 'List code scanning analyses for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-analyses-for-a-repository',
		},
	'code-scanning/update-ai-scan-enablement' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/code-scanning/ai-scan',
		parameters  => [
			{ name => 'owner',           in => 'path', type => 'string', required => true  },
			{ name => 'repo',            in => 'path', type => 'string', required => true  },
			{ name => 'pr_scan',         in => 'body', type => 'string', required => false },
			{ name => 'repository_scan', in => 'body', type => 'string', required => false },
			],
		any_of      => [ [ 'pr_scan' ], [ 'repository_scan' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeScanning::AiScanEnablement',
		scopes      => [ 'repo' ],
		summary     => 'Update AI Scan enablement for a repository',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-ai-scan-enablement-for-a-repository',
		},
	'code-scanning/update-ai-scan-enablement-for-org' => {
		method      => 'PATCH',
		path        => '/orgs/{org}/code-scanning/ai-scan',
		parameters  => [
			{ name => 'org',             in => 'path', type => 'string', required => true  },
			{ name => 'pr_scan',         in => 'body', type => 'string', required => false },
			{ name => 'repository_scan', in => 'body', type => 'string', required => false },
			],
		any_of      => [ [ 'pr_scan' ], [ 'repository_scan' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::CodeScanning::AiScanOrgSettings',
		scopes      => [ 'admin:org', 'repo', 'write:org' ],
		summary     => 'Update the AI Scan setting for an organization',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-the-ai-scan-setting-for-an-organization',
		},
	'code-scanning/update-alert' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/code-scanning/alerts/{alert_number}',
		parameters  => [
			{ name => 'owner',             in => 'path', type => 'string',  required => true  },
			{ name => 'repo',              in => 'path', type => 'string',  required => true  },
			{ name => 'alert_number',      in => 'path', type => 'integer', required => true  },
			{ name => 'state',             in => 'body', type => 'string',  required => false },
			{ name => 'dismissed_reason',  in => 'body', type => 'string',  required => false },
			{ name => 'dismissed_comment', in => 'body', type => 'string',  required => false },
			{ name => 'create_request',    in => 'body', type => 'boolean', required => false },
			{ name => 'assignees',         in => 'body', type => 'array',   required => false },
			],
		any_of      => [ [ 'state' ], [ 'assignees' ] ],
		success     => [ 200 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningAlert',
		scopes      => [ 'security_events' ],
		summary     => 'Update a code scanning alert',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-alert',
		},
	'code-scanning/update-default-setup' => {
		method      => 'PATCH',
		path        => '/repos/{owner}/{repo}/code-scanning/default-setup',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string', required => true  },
			{ name => 'repo',         in => 'path', type => 'string', required => true  },
			{ name => 'state',        in => 'body', type => 'string', required => false },
			{ name => 'runner_type',  in => 'body', type => 'string', required => false },
			{ name => 'runner_label', in => 'body', type => 'string', required => false },
			{ name => 'query_suite',  in => 'body', type => 'string', required => false },
			{ name => 'threat_model', in => 'body', type => 'string', required => false },
			{ name => 'languages',    in => 'body', type => 'array',  required => false },
			],
		success     => [ 200, 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 200 => [ 'application/json' ], 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse',
		scopes      => [ 'repo' ],
		summary     => 'Update a code scanning default setup configuration',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-default-setup-configuration',
		},
	'code-scanning/upload-sarif' => {
		method      => 'POST',
		path        => '/repos/{owner}/{repo}/code-scanning/sarifs',
		parameters  => [
			{ name => 'owner',        in => 'path', type => 'string',  required => true  },
			{ name => 'repo',         in => 'path', type => 'string',  required => true  },
			{ name => 'commit_sha',   in => 'body', type => 'string',  required => true  },
			{ name => 'ref',          in => 'body', type => 'string',  required => true  },
			{ name => 'sarif',        in => 'body', type => 'string',  required => true  },
			{ name => 'checkout_uri', in => 'body', type => 'string',  required => false },
			{ name => 'started_at',   in => 'body', type => 'string',  required => false },
			{ name => 'tool_name',    in => 'body', type => 'string',  required => false },
			{ name => 'validate',     in => 'body', type => 'boolean', required => false },
			],
		success     => [ 202 ],
		pages       => false,
		list_key    => undef,
		media_types => { 202 => [ 'application/json' ] },
		returns     => 'Ghojo::Type::Repository::CodeScanningSarifsReceipt',
		scopes      => [ 'security_events' ],
		summary     => 'Upload an analysis as SARIF data',
		docs        => 'https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#upload-an-analysis-as-sarif-data',
		},
	);

=encoding utf8

=head1 NAME

Ghojo::Plumbing::CodeScanning - the code scanning operations

=head1 SYNOPSIS

	use Ghojo::Plumbing::CodeScanning;

	my $endpoint = Ghojo::Plumbing::CodeScanning->endpoints->{'code-scanning/list-alerts-for-repo'};
	say $endpoint->{method}, ' ', $endpoint->{path};  # GET /repos/{owner}/{repo}/code-scanning/alerts

=head1 DESCRIPTION

This is the table of operations whose C<operationId> starts with
C<code-scanning/>: code scanning alerts, their instances and their
Copilot autofixes; the analyses and SARIF uploads that produce the
alerts; CodeQL databases and CodeQL variant analyses; a repository's
default setup; and the AI Scan settings for repositories and
organizations.

The endpoint table maps each operation's C<operationId> to what Ghojo needs
to make the request and handle the response:

=over 4

=item * method

The HTTP method, such as C<GET>.

=item * path

The path template, such as C</repos/{owner}/{repo}/code-scanning/alerts>.

=item * parameters

An array reference of the operation's parameters. Each is a hash
reference with the parameter's C<name>, where it goes (C<in>), its
C<type>, and whether it is C<required>.

=item * any_of

An array reference of field sets. Each set is an array reference of
the body parameters that go together. The call must give every
parameter of at least one set, such as at least one of C<state> or
C<assignees>. Only an entry whose body needs at least one of several
sets has this key.

=item * one_of

An array reference of field sets, like C<any_of>. The call must give
every parameter of exactly one set, such as exactly one of
C<repositories>, C<repository_lists> or C<repository_owners>. Only an
entry whose body takes one of several sets has this key.

=item * success

An array reference of the HTTP statuses that mean the operation
worked.

=item * pages

True if the response is a list that comes in pages.

=item * list_key

For a list that GitHub wraps in an object, the key that holds the
list. Otherwise C<undef>.

=item * media_types

A hash reference whose keys are the HTTP statuses of a successful
response and whose values are array references of the media types a
response with that status can have. A status whose response has no
body has an empty array reference.

=item * returns

The L<Ghojo::Type> class of a successful response, C<boolean> for an
operation that answers yes or no with its status, or C<undef> for an
operation that sends no body.

=item * scopes

An array reference of the classic token scopes that every call needs.
When it lists several, the call needs every one of them.

=item * stub

True if Ghojo doesn't implement the operation yet. A stub has every
key a full entry has, and calling it returns a failure without sending
anything.

=item * summary

GitHub's one-line summary of the operation.

=item * docs

The URL of GitHub's documentation for the operation.

=back

=head2 Methods

=over 4

=item * endpoints

Returns the endpoint table, a hash reference of each C<operationId> to
its entry.

=cut

sub endpoints ( $class ) { \%Endpoints }

=back

=head2 Operations

=over 4

=item * code-scanning/commit-autofix

C<POST /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix/commits>.
Commit the autofix for a code scanning alert, optionally to the
existing branch C<target_ref> and with a commit C<message>. It
requires C<owner>, C<repo> and C<alert_number>. It returns a
L<Ghojo::Type::Repository::CodeScanningAlert::AutofixCommits> with
the branch and the new commit's SHA.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#commit-an-autofix-for-a-code-scanning-alert>

=item * code-scanning/create-autofix

C<POST /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix>.
Create an autofix for a code scanning alert on the default branch. It
requires C<owner>, C<repo> and C<alert_number>, and sends no body. It
returns a L<Ghojo::Type::Repository::CodeScanningAlert::Autofix>:
with status 200 if the alert already has one, or with status 202 when
GitHub has only accepted the request. After a 202, GitHub makes the
autofix later, so the autofix's status is C<pending> and it has no
description yet; use C<code-scanning/get-autofix> to see when it's
done.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#create-an-autofix-for-a-code-scanning-alert>

=item * code-scanning/create-variant-analysis

C<POST /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses>.
Run a CodeQL query against many repositories, using this repository
as the controller that runs the workflows and stores the results. It
requires C<owner>, C<repo>, the query's C<language>, C<query_pack>, a
Base64-encoded tarball of the query and its dependencies, and exactly
one of C<repositories> (a list of C<owner/repo> names),
C<repository_lists> or C<repository_owners>. It returns the new
L<Ghojo::Type::Repository::VariantAnalysis>.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#create-a-codeql-variant-analysis>

=item * code-scanning/delete-analysis

C<DELETE /repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}>.
Delete a code scanning analysis from a repository. It requires
C<owner>, C<repo> and C<analysis_id>. Only the newest analysis in a
set (the same ref, tool and category) can be deleted, and deleting
the last one in a set also needs the optional C<confirm_delete> set to
C<true>. It returns a
L<Ghojo::Type::Repository::CodeScanningAnalysis::Deletion>, with the
URLs for deleting the next analysis in the set.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#delete-a-code-scanning-analysis-from-a-repository>

=item * code-scanning/delete-codeql-database

C<DELETE /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}>.
Delete the CodeQL database for one C<language> in a repository. It
requires C<owner>, C<repo> and C<language>. This response returns no
message body.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#delete-a-codeql-database>

=item * code-scanning/get-ai-scan-enablement

C<GET /repos/{owner}/{repo}/code-scanning/ai-scan>. Get whether AI Scan
on pull requests (C<pr_scan>) and on the whole repository
(C<repository_scan>) is C<enabled> or C<disabled> for a repository. It
returns a L<Ghojo::Type::CodeScanning::AiScanEnablement>. Not
implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-ai-scan-enablement-for-a-repository>

=item * code-scanning/get-ai-scan-enablement-for-org

C<GET /orgs/{org}/code-scanning/ai-scan>. Get the AI Scan setting for
an organization: whether AI Scan on pull requests (C<pr_scan>) and on
the whole repository (C<repository_scan>) is C<enabled> or
C<disabled>. The token user must be an owner or security manager of
the organization. It returns a
L<Ghojo::Type::CodeScanning::AiScanOrgSettings>. Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-ai-scan-setting-for-an-organization>

=item * code-scanning/get-alert

C<GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}>. Get
a code scanning alert. It returns a
L<Ghojo::Type::Repository::CodeScanningAlert>. Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-code-scanning-alert>

=item * code-scanning/get-analysis

C<GET /repos/{owner}/{repo}/code-scanning/analyses/{analysis_id}>. Get
a code scanning analysis for a repository. It returns a
L<Ghojo::Type::Repository::CodeScanningAnalysis>. GitHub can also
send the analysis's results as SARIF (C<application/sarif+json>).
Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-code-scanning-analysis-for-a-repository>

=item * code-scanning/get-autofix

C<GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/autofix>.
Get the status and description of the autofix for a code scanning
alert on the default branch. It returns a
L<Ghojo::Type::Repository::CodeScanningAlert::Autofix>. Not
implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-status-of-an-autofix-for-a-code-scanning-alert>

=item * code-scanning/get-codeql-database

C<GET /repos/{owner}/{repo}/code-scanning/codeql/databases/{language}>.
Get the CodeQL database for one C<language> in a repository. It
returns a L<Ghojo::Type::Repository::CodeqlDatabase>. Not implemented
yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-codeql-database-for-a-repository>

=item * code-scanning/get-default-setup

C<GET /repos/{owner}/{repo}/code-scanning/default-setup>. Get a
repository's code scanning default setup configuration. It returns a
L<Ghojo::Type::Repository::CodeScanningDefaultSetup>. Not
implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-a-code-scanning-default-setup-configuration>

=item * code-scanning/get-sarif

C<GET /repos/{owner}/{repo}/code-scanning/sarifs/{sarif_id}>. Get the
processing status of a SARIF upload and the URL of its analyses. It
returns a L<Ghojo::Type::Repository::CodeScanningSarifsStatus>. Not
implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-information-about-a-sarif-upload>

=item * code-scanning/get-variant-analysis

C<GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}>.
Get the summary of a CodeQL variant analysis. It returns a
L<Ghojo::Type::Repository::VariantAnalysis>. Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-summary-of-a-codeql-variant-analysis>

=item * code-scanning/get-variant-analysis-repo-task

C<GET /repos/{owner}/{repo}/code-scanning/codeql/variant-analyses/{codeql_variant_analysis_id}/repos/{repo_owner}/{repo_name}>.
Get the analysis status of one repository, C<repo_owner> and
C<repo_name>, in a CodeQL variant analysis run from the controller
repository C<owner> and C<repo>. It returns a
L<Ghojo::Type::Repository::VariantAnalysis::RepoTask>. Not implemented
yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#get-the-analysis-status-of-a-repository-in-a-codeql-variant-analysis>

=item * code-scanning/list-alert-instances

C<GET /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}/instances>.
List the instances of a code scanning alert, optionally only those on
C<ref> or in pull request C<pr>. It returns a paged list of
L<Ghojo::Type::Repository::CodeScanningAlert::Instance>. Not
implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-instances-of-a-code-scanning-alert>

=item * code-scanning/list-alerts-for-org

C<GET /orgs/{org}/code-scanning/alerts>. List code scanning alerts on
the default branches of an organization's repositories. The token
user must be an owner or security manager of the organization. It
takes these optional filters: C<tool_name> or C<tool_guid> (not both);
C<state> (C<open>, C<closed>, C<dismissed> or C<fixed>); C<severity>;
C<assignees>, a comma-separated list of logins, or C<*> or C<none>;
C<sort> (C<created> or C<updated>) and C<direction>; and the paging
arguments C<before>, C<after>, C<page> and C<per_page>. It returns a
paged list of L<Ghojo::Type::Repository::CodeScanningAlert>, each
with its repository. Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-an-organization>

=item * code-scanning/list-alerts-for-repo

C<GET /repos/{owner}/{repo}/code-scanning/alerts>. List code scanning
alerts for a repository, each with its most recent instance on the
default branch, or on C<ref> or pull request C<pr> if given. It takes
these optional filters: C<tool_name> or C<tool_guid> (not both);
C<state> (C<open>, C<closed>, C<dismissed> or C<fixed>); C<severity>;
C<assignees>, a comma-separated list of logins, or C<*> or C<none>;
C<sort> (C<created> or C<updated>) and C<direction>; and the paging
arguments C<before>, C<after>, C<page> and C<per_page>. It returns a
paged list of L<Ghojo::Type::Repository::CodeScanningAlert>. Not
implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-alerts-for-a-repository>

=item * code-scanning/list-codeql-databases

C<GET /repos/{owner}/{repo}/code-scanning/codeql/databases>. List the
CodeQL databases for a repository. It returns a list of
L<Ghojo::Type::Repository::CodeqlDatabase>. Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-codeql-databases-for-a-repository>

=item * code-scanning/list-recent-analyses

C<GET /repos/{owner}/{repo}/code-scanning/analyses>. List the code
scanning analyses for a repository, newest first. It takes these
optional filters: C<tool_name> or C<tool_guid> (not both); C<ref> or
pull request C<pr>; C<sarif_id>, for the analyses from one SARIF
upload; and C<sort> and C<direction>. It returns a paged list of
L<Ghojo::Type::Repository::CodeScanningAnalysis>. Not implemented yet.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#list-code-scanning-analyses-for-a-repository>

=item * code-scanning/update-ai-scan-enablement

C<PATCH /repos/{owner}/{repo}/code-scanning/ai-scan>. Turn AI Scan on
or off for a repository. It requires C<owner>, C<repo>, and at least
one of C<pr_scan> and C<repository_scan>, each C<enabled> or
C<disabled>. It returns the updated
L<Ghojo::Type::CodeScanning::AiScanEnablement>.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-ai-scan-enablement-for-a-repository>

=item * code-scanning/update-ai-scan-enablement-for-org

C<PATCH /orgs/{org}/code-scanning/ai-scan>. Update the AI Scan setting
for an organization. It requires C<org>, and at least one of
C<pr_scan> and C<repository_scan>, each C<enabled> or C<disabled>.
GitHub refuses to enable AI Scan when the enterprise doesn't allow it.
It returns the updated
L<Ghojo::Type::CodeScanning::AiScanOrgSettings>.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-the-ai-scan-setting-for-an-organization>

=item * code-scanning/update-alert

C<PATCH /repos/{owner}/{repo}/code-scanning/alerts/{alert_number}>.
Update a code scanning alert. It requires C<owner>, C<repo>,
C<alert_number>, and at least one of C<state> (C<open> or
C<dismissed>) and C<assignees> (a list of logins; an empty list
removes them all). Dismissing an alert needs a C<dismissed_reason>
(C<false positive>, C<won't fix>, C<used in tests> or C<mitigated>),
and can have a C<dismissed_comment> and C<create_request>, to ask for
the dismissal to be approved. It returns the updated
L<Ghojo::Type::Repository::CodeScanningAlert>.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-alert>

=item * code-scanning/update-default-setup

C<PATCH /repos/{owner}/{repo}/code-scanning/default-setup>. Update a
repository's code scanning default setup configuration. It requires
C<owner> and C<repo>, and takes these optional arguments: C<state>
(C<configured> or C<not-configured>); C<runner_type> (C<standard> or
C<labeled>) and, for a labeled runner, C<runner_label>; C<query_suite>
(C<default> or C<extended>); C<threat_model> (C<remote> or
C<remote_and_local>); and C<languages>, a list of CodeQL languages.
It returns a
L<Ghojo::Type::Repository::CodeScanningDefaultSetup::UpdateResponse>.
When GitHub starts a run to apply the change, it answers with a 202
and does the work later; the object has the run's ID and URL, for
following the run. Otherwise it answers with a 200 and an empty
object, and the returned object has no fields.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#update-a-code-scanning-default-setup-configuration>

=item * code-scanning/upload-sarif

C<POST /repos/{owner}/{repo}/code-scanning/sarifs>. Upload the results
of a code scanning analysis as SARIF. It requires C<owner>, C<repo>,
the C<commit_sha> and the full C<ref> the analysis is for, and
C<sarif>, the SARIF file compressed with gzip and then Base64-encoded.
It optionally takes the C<checkout_uri> the analysis ran in, its
C<started_at> time, the C<tool_name>, and C<validate>, to have GitHub
check the file. GitHub answers with a 202 once it has
accepted the upload, and processes the SARIF later. It returns a
L<Ghojo::Type::Repository::CodeScanningSarifsReceipt> with the
upload's ID, which C<code-scanning/get-sarif> takes to report how the
processing is going.

L<https://docs.github.com/rest/code-scanning/code-scanning?apiVersion=2026-03-10#upload-an-analysis-as-sarif-data>

=back

=head1 SEE ALSO

=over 4

=item * GitHub's OpenAPI description of the REST API, which defines the C<code-scanning> operations in F<descriptions/api.github.com/api.github.com.2026-03-10.json>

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
