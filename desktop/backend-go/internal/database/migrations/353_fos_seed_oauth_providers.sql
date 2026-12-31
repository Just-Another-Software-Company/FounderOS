-- FounderOS 2.2 W01-SEC-10 (M10 Connections): seed the nine OAuth providers the
-- connections catalogue offers. user_integrations.provider_id has a foreign key
-- to integration_providers(id); without these rows a successful Google (or any
-- other provider) token exchange dies with a foreign-key violation, which the
-- callback reports as the generic "Failed to save token". The repo's own
-- connection tests insert the provider as a fixture (connections/helpers_test.go)
-- for exactly this reason.
--
-- The rows are idempotent, so an install that already seeded them (a fresh
-- onebox volume does not, but an upgraded database might) is left alone.

INSERT INTO integration_providers (
	id,
	name,
	description,
	category,
	icon_url,
	modules,
	skills,
	status,
	created_at,
	updated_at
) VALUES
	('google',    'Google',    'Google Workspace sign-in, Gmail, Calendar, Drive, Sheets and Docs.', 'productivity', NULL, ARRAY['productivity'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('microsoft', 'Microsoft', 'Microsoft 365 sign-in, mail, calendar and files.',                   'productivity', NULL, ARRAY['productivity'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('notion',    'Notion',    'Notion pages, databases and search.',                                'productivity', NULL, ARRAY['productivity'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('slack',     'Slack',     'Slack channels, messages and users.',                                'communication', NULL, ARRAY['communication'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('linear',    'Linear',    'Linear issues, projects and cycles.',                                'productivity', NULL, ARRAY['productivity'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('hubspot',   'HubSpot',   'HubSpot contacts, companies and deals.',                             'crm',           NULL, ARRAY['crm'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('clickup',   'ClickUp',   'ClickUp tasks, lists and spaces.',                                   'productivity', NULL, ARRAY['productivity'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('airtable',  'Airtable',  'Airtable bases, tables and records.',                                'productivity', NULL, ARRAY['productivity'], ARRAY[]::text[], 'available', NOW(), NOW()),
	('fathom',    'Fathom',    'Fathom meeting recordings and transcripts.',                         'communication', NULL, ARRAY['communication'], ARRAY[]::text[], 'available', NOW(), NOW())
ON CONFLICT (id) DO UPDATE SET
	name = EXCLUDED.name,
	description = EXCLUDED.description,
	category = EXCLUDED.category,
	modules = EXCLUDED.modules,
	skills = EXCLUDED.skills,
	updated_at = NOW();
