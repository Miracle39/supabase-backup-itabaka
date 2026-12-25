SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict bGC7T02gbS9hkqGVcpwR7Fj6fSaxWxNsm42TaBwDCjmRovOkfNIK8dJ7eKqLYDZ

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."custom_oauth_providers" ("id", "provider_type", "identifier", "name", "client_id", "client_secret", "acceptable_client_ids", "scopes", "pkce_enabled", "attribute_mapping", "authorization_params", "enabled", "email_optional", "issuer", "discovery_url", "skip_nonce_check", "cached_discovery", "discovery_cached_at", "authorization_url", "token_url", "userinfo_url", "jwks_uri", "created_at", "updated_at", "custom_claims_allowlist", "client_auth_method", "client_assertion_audience") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at", "invite_token", "referrer", "oauth_client_state_id", "linking_target_id", "email_optional") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
00000000-0000-0000-0000-000000000000	091bbc1b-3dde-4005-af30-6e309b8fdfeb	authenticated	authenticated	itabaka@gmail.com	$2a$10$bZCffyi5CQOvJe71wmSSzO6WHMtal1lEB6/1dNSzuwqRt1TkyFCAK	2026-09-23 12:09:08.996733+00	\N		\N		\N			\N	2026-12-07 13:34:46.038942+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-09-23 12:09:08.980081+00	2026-12-19 17:37:20.22088+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	269cbcb4-95cc-42a7-a44c-9c52b29472b1	authenticated	authenticated	nazma@gmail.com	$2a$10$npxJqjOaeYyveE/MJNUlX.5zwM2796JPCN1trKDyyHSvQmfpQExqC	2026-12-05 13:30:31.991823+00	\N		\N		\N			\N	2026-12-05 13:30:57.948759+00	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-12-05 13:30:31.940517+00	2026-12-05 13:30:57.994259+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
091bbc1b-3dde-4005-af30-6e309b8fdfeb	091bbc1b-3dde-4005-af30-6e309b8fdfeb	{"sub": "091bbc1b-3dde-4005-af30-6e309b8fdfeb", "email": "itabaka@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-09-23 12:09:08.991694+00	2026-09-23 12:09:08.991756+00	2026-09-23 12:09:08.991756+00	c4333ebe-3493-413d-adaa-9e239b1aadce
269cbcb4-95cc-42a7-a44c-9c52b29472b1	269cbcb4-95cc-42a7-a44c-9c52b29472b1	{"sub": "269cbcb4-95cc-42a7-a44c-9c52b29472b1", "email": "nazma@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-12-05 13:30:31.983204+00	2026-12-05 13:30:31.983274+00	2026-12-05 13:30:31.983274+00	650b9250-2999-476b-929f-c45df98f0641
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_clients" ("id", "client_secret_hash", "registration_type", "redirect_uris", "grant_types", "client_name", "client_uri", "logo_uri", "created_at", "updated_at", "deleted_at", "client_type", "token_endpoint_auth_method") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") FROM stdin;
ac283ee9-a2da-416f-aee2-c52b7a5d5ba2	091bbc1b-3dde-4005-af30-6e309b8fdfeb	2026-12-07 13:34:46.040211+00	2026-12-19 17:14:21.771015+00	\N	aal1	\N	2026-12-19 17:14:21.770911	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	104.28.218.135	\N	\N	\N	\N	\N
07d4e864-eadd-4585-8796-430b683173e8	091bbc1b-3dde-4005-af30-6e309b8fdfeb	2026-12-07 11:45:18.555205+00	2026-12-19 17:37:20.23706+00	\N	aal1	\N	2026-12-19 17:37:20.236929	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	104.28.218.135	\N	\N	\N	\N	\N
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
07d4e864-eadd-4585-8796-430b683173e8	2026-12-07 11:45:18.599398+00	2026-12-07 11:45:18.599398+00	password	d32a3c80-a467-4e0d-a286-f8e30342c08f
ac283ee9-a2da-416f-aee2-c52b7a5d5ba2	2026-12-07 13:34:46.099066+00	2026-12-07 13:34:46.099066+00	password	13645774-7f38-40e2-b21d-d3db1262d631
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid", "last_webauthn_challenge_data") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_code_sets" ("id", "user_id", "mfa_factor_id", "failed_verification_count", "verification_locked_until", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_codes" ("id", "mfa_recovery_code_set_id", "code_hash", "consumed_at", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_authorizations" ("id", "authorization_id", "client_id", "user_id", "redirect_uri", "scope", "state", "resource", "code_challenge", "code_challenge_method", "response_type", "status", "authorization_code", "created_at", "expires_at", "approved_at", "nonce") FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_client_states" ("id", "provider_type", "code_verifier", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_consents" ("id", "user_id", "client_id", "scopes", "granted_at", "revoked_at") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at", "expires_at", "link_token_hash") FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
00000000-0000-0000-0000-000000000000	133	q3lljll7zvvd	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-07 11:45:18.584453+00	2026-12-07 17:04:07.25329+00	\N	07d4e864-eadd-4585-8796-430b683173e8
00000000-0000-0000-0000-000000000000	134	fyvrgbxukzsg	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-07 13:34:46.074192+00	2026-12-08 16:16:50.302119+00	\N	ac283ee9-a2da-416f-aee2-c52b7a5d5ba2
00000000-0000-0000-0000-000000000000	136	ququ7v4uzlvi	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-08 16:16:50.320828+00	2026-12-08 17:15:58.961289+00	fyvrgbxukzsg	ac283ee9-a2da-416f-aee2-c52b7a5d5ba2
00000000-0000-0000-0000-000000000000	135	mbh2mzszv2ec	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-07 17:04:07.274911+00	2026-12-09 11:29:55.103738+00	q3lljll7zvvd	07d4e864-eadd-4585-8796-430b683173e8
00000000-0000-0000-0000-000000000000	138	6sbnq7ihafss	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-09 11:29:55.129409+00	2026-12-19 16:26:47.180107+00	mbh2mzszv2ec	07d4e864-eadd-4585-8796-430b683173e8
00000000-0000-0000-0000-000000000000	137	jheu2uqwm4ly	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-08 17:15:58.973432+00	2026-12-19 17:14:21.723486+00	ququ7v4uzlvi	ac283ee9-a2da-416f-aee2-c52b7a5d5ba2
00000000-0000-0000-0000-000000000000	140	5pqlvtutdjw6	091bbc1b-3dde-4005-af30-6e309b8fdfeb	f	2026-12-19 17:14:21.736307+00	2026-12-19 17:14:21.736307+00	jheu2uqwm4ly	ac283ee9-a2da-416f-aee2-c52b7a5d5ba2
00000000-0000-0000-0000-000000000000	139	ruco4cndduuy	091bbc1b-3dde-4005-af30-6e309b8fdfeb	t	2026-12-19 16:26:47.202188+00	2026-12-19 17:37:20.197389+00	6sbnq7ihafss	07d4e864-eadd-4585-8796-430b683173e8
00000000-0000-0000-0000-000000000000	141	kq2cvwbzi5rv	091bbc1b-3dde-4005-af30-6e309b8fdfeb	f	2026-12-19 17:37:20.210976+00	2026-12-19 17:37:20.210976+00	ruco4cndduuy	07d4e864-eadd-4585-8796-430b683173e8
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format", "dedicated_scope") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_tokens" ("id", "sso_provider_id", "token_hash", "prefix", "created_at", "expires_at", "revoked_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_users" ("id", "sso_provider_id", "user_id", "resource", "created_at", "updated_at", "deleted_at") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_challenges" ("id", "user_id", "challenge_type", "session_data", "created_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_credentials" ("id", "user_id", "credential_id", "public_key", "attestation_type", "aaguid", "sign_count", "transports", "backup_eligible", "backed_up", "friendly_name", "created_at", "updated_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: apparel_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."apparel_types" ("code", "name", "is_active", "sort_order", "created_at", "updated_at") FROM stdin;
JACKET	Jaket	t	20	2026-11-11 21:36:31.391569+00	2026-11-11 21:36:31.391569+00
HOODIE	Hoodie	t	20	2026-11-11 21:46:32.990068+00	2026-11-11 21:46:32.990068+00
TSHIRT	Kaos	f	10	2026-11-11 21:36:31.391569+00	2026-11-11 21:36:31.391569+00
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."products" ("id", "code", "name", "description", "price", "image_url", "stock", "active", "sort_order", "created_at", "updated_at", "category", "available_sizes", "apparel_type", "featured", "detail_description", "gallery_images") FROM stdin;
aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	ITB-003	C&C Sticker Pack	Art By Oshii	10000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/2aecb6c9-d2d3-410c-be71-7fbbe099470f.png	5	t	30	2026-09-23 12:03:15.698514+00	2026-11-26 01:03:24.71424+00	MERCHANDISE	{}	\N	f	\N	{}
2405f07d-b40c-4df2-a4ca-fb28f03219c2	ITB-006	Keychain GR Supra	art by.........	30000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/23601b3a-ac5a-4e75-8fcc-adf6884a5983.png	9	t	0	2026-10-03 17:33:52.146386+00	2026-12-01 15:14:26.214744+00	MERCHANDISE	{}	\N	f	\N	{}
6cf8ac72-c00a-4577-8535-138bca761e68	APP-003	Jaket ARA IRNG	\N	400000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/11916c1e-4ebf-4cd8-8f70-2f10fa59a2d7.jpg	3	t	0	2026-10-03 09:15:45.064886+00	2026-11-25 17:40:49.706723+00	APPAREL	{L,XL,2XL}	JACKET	f	\N	{}
c7c87c22-78b2-40ec-8a04-83c493dc0b1b	APP-004	Itabaka Hoddie v7	\N	220000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/cd10ce78-db3a-4a67-931c-1075fba7d185.jpg	4	t	0	2026-11-24 16:48:28.414432+00	2026-11-25 17:22:33.465487+00	APPAREL	{M,L,XL}	HOODIE	f	\N	{}
a8e991fc-b5ab-487c-886a-b385eac8a3dd	ITB-008	Keychain Sawit Industries	\N	30000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/be0b494d-f1a6-4336-b9b2-2cc54fc4c182.png	6	t	0	2026-11-24 16:47:58.836645+00	2026-12-01 15:14:26.214744+00	MERCHANDISE	{}	\N	f	\N	{}
8a637a2e-2359-449e-80ff-69c79669730e	APP-002	Tshirt	asdasdsa	250000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/7efce189-5faf-4d2b-92d9-7333d5d56729.jpg	0	f	0	2026-10-03 09:12:05.99958+00	2026-11-29 17:50:10.382512+00	APPAREL	{M,L,XL}	TSHIRT	f	\N	{}
1d9554b9-62e4-45aa-8505-905feaf23e5b	ITB-007	Rotating Standee Ichinose Asuna	\N	120000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/fad4d964-7802-4f85-ba48-2a957790f59f.png	4	t	0	2026-11-24 16:47:37.786204+00	2026-12-01 15:14:26.214744+00	MERCHANDISE	{}	\N	f	\N	{}
e6f00df9-6ff6-4b11-8092-af24e540c29c	APP-005	Itabaka Hoodie v3	\N	220000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/2bb8ad94-b378-426d-8792-191cf59e0fdc.jpg	9	t	0	2026-11-24 16:48:51.148227+00	2026-11-25 17:26:09.574985+00	APPAREL	{L,XL,2XL}	HOODIE	f	\N	{}
f0d41124-482d-4f5e-9041-7863b0d4ae92	ITB-009	Standee Rio Armed	\N	140000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/dcc26d7b-c46a-48a5-9147-90a3d632a062.png	9	t	0	2026-11-26 00:56:04.663213+00	2026-12-01 15:14:26.214744+00	MERCHANDISE	{}	\N	f	\N	{}
4c614771-69cf-4f8d-b4e2-3da8be684a49	ITB-001	Yvonne Acrylic Standee	[PRE-ORDER ITEM]	140000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/3997379b-1b76-454f-a614-84d0ff871219.png	4	t	10	2026-09-23 12:03:15.698514+00	2026-12-05 13:56:16.806177+00	MERCHANDISE	{}	\N	f	\N	{}
04cdbbdf-07db-44f4-bcac-e6c9d12145c1	ITB-002	Ichinose Asuna School w R125 itansha photocard	\N	50000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/2c1a05e9-a9c2-4985-95a3-a6934e1e9211.png	3	t	0	2026-11-14 22:05:24.654612+00	2026-12-07 07:31:46.813844+00	MERCHANDISE	{}	\N	f	\N	{}
712e41e7-8d86-499d-868e-c3f28e51b5af	APP-001	Jaket ARA Biru	lorem ipsum dolor sit amet	400000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/7bf90a31-3e67-423d-b8bb-c20083662685.jpg	\N	t	0	2026-10-02 23:45:30.642821+00	2026-11-30 17:55:12.682762+00	APPAREL	{M,L,XL,XXL}	JACKET	f	\N	{}
03b97cd0-0eda-4b57-b740-99f2d68e5be4	ITB-005	Volkswagen Scirocco GT 24 Sunaookami Shiroko	Art by @hazaky	175000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/6c79e246-3528-4719-b5cf-92e326d3c524.png	1	t	0	2026-10-03 09:14:39.496659+00	2026-11-25 17:46:47.451162+00	MERCHANDISE	{}	\N	f	\N	{}
7b84e2ce-3092-45b5-a88d-d442c1a3facd	ITB-004	Keychain Ichinose Asuna	Art by Oshii\n- askjdhaksdhjaksjhd\n- asdklhaslkdhaslkdhas\n- askldjalsjkda\n- wkadlawodhasodh\n- alskhdsldhwiahdlawdnald	30000	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/product-images/products/b1f50c49-70be-4cff-b01d-f013db3964e3.png	5	t	0	2026-10-03 09:12:56.87318+00	2026-12-08 17:27:01.915253+00	MERCHANDISE	{}	\N	f	\N	{}
\.


--
-- Data for Name: apparel_size_prices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."apparel_size_prices" ("product_id", "size", "extra_price", "created_at", "updated_at") FROM stdin;
712e41e7-8d86-499d-868e-c3f28e51b5af	XL	20000	2026-11-30 17:55:12.872891+00	2026-11-30 17:55:12.872891+00
712e41e7-8d86-499d-868e-c3f28e51b5af	XXL	30000	2026-11-30 17:55:12.872891+00	2026-11-30 17:55:12.872891+00
\.


--
-- Data for Name: apparel_size_stocks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."apparel_size_stocks" ("product_id", "size", "stock", "updated_at") FROM stdin;
712e41e7-8d86-499d-868e-c3f28e51b5af	M	3	2026-11-30 17:55:12.782463+00
712e41e7-8d86-499d-868e-c3f28e51b5af	L	3	2026-11-30 17:55:12.782463+00
712e41e7-8d86-499d-868e-c3f28e51b5af	XL	3	2026-11-30 17:55:12.782463+00
712e41e7-8d86-499d-868e-c3f28e51b5af	XXL	3	2026-11-30 17:55:12.782463+00
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."orders" ("id", "invoice_no", "customer_name", "customer_email", "customer_address", "customer_phone", "payment_status", "total_amount", "paid_amount", "created_at", "updated_at", "customer_contact", "payment_plan", "payment_method", "payment_amount_due", "payment_proof_path", "payment_proof_uploaded_at", "proof_token", "delivery_method", "payment_verified_at", "notes", "subtotal_amount", "discount_amount", "promo_code", "customer_payment_status", "settlement_token", "settlement_proof_path", "settlement_proof_uploaded_at", "payment_provider", "payment_gateway_status", "payment_gateway_payment_type", "payment_gateway_bank", "payment_gateway_order_id", "payment_gateway_transaction_id", "payment_gateway_transaction_time", "payment_gateway_settlement_time") FROM stdin;
49e5e7a0-786d-46be-9dcd-be1434ae7004	ITB-PO-2026-000044	Miracle	luqmankun9029@gmail.com	Jl. Hegarmanah 1b no 164, RT 002 RW 008, Kel. gunungbatu, Kec Bogor Barat, Kota Bogor	6282134656255	DP	400000	0	2026-11-11 18:17:09.596659+00	2026-11-11 18:58:25.758664+00	6282134656255	FULL	QRIS	400000	orders/49e5e7a0-786d-46be-9dcd-be1434ae7004/64e3654b-1777-4538-af4d-11dd69b12153.png	2026-11-11 18:17:10.026673+00	64e3654b-1777-4538-af4d-11dd69b12153	SHIP_TO_ADDRESS	\N	\N	500000	100000	F4382FHS	LUNAS	c10dab21-a3fb-4fec-9d9b-156f6af8fb3f	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
f8de8b0e-342f-4bbb-a243-c36768e6213d	ITB-PO-2026-000033	luqman	luqmankun9029@gmail.com	Jl. Hegarmanah 1b no 164, RT 002 RW 008, Kel. gunungbatu, Kec Bogor Barat, Kota Bogor	134234234234234	DP	570000	0	2026-10-14 07:07:23.563872+00	2026-11-11 18:58:25.758664+00	134234234234234	FULL	QRIS	570000	orders/f8de8b0e-342f-4bbb-a243-c36768e6213d/07c31f25-97db-4d8f-9fd9-8f8b9477ebf0.jpg	2026-10-14 07:07:23.965546+00	07c31f25-97db-4d8f-9fd9-8f8b9477ebf0	SHIP_TO_ADDRESS	\N	\N	\N	0	\N	LUNAS	3041fa65-d741-4c63-a8b0-b78aa5fee364	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
da987a0d-531b-440b-b577-9db6ece48cca	ITB-PO-2026-000052	cek full paymenr	luqmankun9029@gmail.com	\N	6282134656255	DP	300000	0	2026-11-14 17:44:25.15317+00	2026-11-14 17:44:25.850639+00	6282134656255	FULL	QRIS	300000	orders/da987a0d-531b-440b-b577-9db6ece48cca/0859f737-5149-432a-a96d-209f8534b41a.jpg	2026-11-14 17:44:25.850639+00	0859f737-5149-432a-a96d-209f8534b41a	BOOTH_CF24	\N	\N	300000	0	\N	LUNAS	65897c40-72b7-42d1-85da-df041a307009	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
08e95d73-eaae-4acf-a487-2d33bdde800e	ITB-PO-2026-000046	Miracle	luqmankun9029@gmail.com	\N	6282134656255	DP	490000	0	2026-11-11 18:38:14.995355+00	2026-11-11 18:58:25.758664+00	6282134656255	FULL	QRIS	490000	orders/08e95d73-eaae-4acf-a487-2d33bdde800e/6d277eb1-bf32-4289-914a-786398fbfa0f.jpg	2026-11-11 18:38:15.400763+00	6d277eb1-bf32-4289-914a-786398fbfa0f	BOOTH_CF24	\N	\N	590000	100000	F4382FHS	LUNAS	7d2a2211-0f95-4b83-9271-1a220472b087	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
eef4b711-fba2-4ba4-8f2d-6d835685c965	ITB-PO-2026-000045	ibay	ibay@gmail.com	\N	023984029384029	DP	680000	0	2026-11-11 18:18:48.757075+00	2026-11-11 19:00:32.501317+00	023984029384029	DP	QRIS	340000	orders/eef4b711-fba2-4ba4-8f2d-6d835685c965/0407b05e-ca0c-4656-b3a1-16ddc07b83aa.png	2026-11-11 18:18:49.140658+00	0407b05e-ca0c-4656-b3a1-16ddc07b83aa	BOOTH_CF24	\N	\N	780000	100000	D4444ERK	LUNAS	4f52f320-520e-4387-bd48-6d0b30bb2f7a	settlements/eef4b711-fba2-4ba4-8f2d-6d835685c965/4f52f320-520e-4387-bd48-6d0b30bb2f7a.jpg	2026-11-11 19:00:32.501317+00	MANUAL	\N	\N	\N	\N	\N	\N	\N
c8208e68-2c38-4412-9be6-d307baa90203	ITB-PO-2026-000048	nana	luqmankun9029@gmail.com	\N	6282134656255	DP	1250000	0	2026-11-11 19:25:00.667202+00	2026-11-11 19:26:42.675284+00	6282134656255	DP	QRIS	625000	orders/c8208e68-2c38-4412-9be6-d307baa90203/5586351a-79cd-4551-be6a-fb58904cf1dd.jpg	2026-11-11 19:25:01.014073+00	5586351a-79cd-4551-be6a-fb58904cf1dd	BOOTH_CF24	\N	\N	1250000	0	\N	LUNAS	08ccc6fd-4226-40d8-b8a5-f4442eb07adf	settlements/c8208e68-2c38-4412-9be6-d307baa90203/08ccc6fd-4226-40d8-b8a5-f4442eb07adf.jpg	2026-11-11 19:26:42.675284+00	MANUAL	\N	\N	\N	\N	\N	\N	\N
73257fa3-f4f2-4e1f-afe1-0d9ab0d52016	ITB-PO-2026-000034	Miracle	luqmankun9029@gmail.com	\N	567567567575675	DP	1140000	0	2026-10-14 07:11:34.707861+00	2026-11-11 19:12:54.685165+00	567567567575675	DP	QRIS	570000	orders/73257fa3-f4f2-4e1f-afe1-0d9ab0d52016/bc795ad8-e9c9-4d8b-ab89-51c5b230f0b5.jpg	2026-10-14 07:11:35.052788+00	bc795ad8-e9c9-4d8b-ab89-51c5b230f0b5	BOOTH_CF24	\N	\N	\N	0	\N	LUNAS	245a691b-9097-4980-aaae-f2ab19b07d0f	settlements/73257fa3-f4f2-4e1f-afe1-0d9ab0d52016/245a691b-9097-4980-aaae-f2ab19b07d0f.jpg	2026-11-11 19:12:54.685165+00	MANUAL	\N	\N	\N	\N	\N	\N	\N
7b968ac4-d4dc-414c-95de-7f3ba48c3459	ITB-PO-2026-000054	Miracle	luqmankun9029@gmail.com	asasdasd	6282134656255	DP	2400000	0	2026-11-14 20:09:14.511923+00	2026-11-14 20:09:15.041511+00	6282134656255	FULL	QRIS	2400000	orders/7b968ac4-d4dc-414c-95de-7f3ba48c3459/b1127872-3df4-40c8-8083-b5486692ba66.jpg	2026-11-14 20:09:15.041511+00	b1127872-3df4-40c8-8083-b5486692ba66	SHIP_TO_ADDRESS	\N	\N	2500000	100000	F4382FHS	LUNAS	7be6590c-9e95-467d-a1a4-013881ace06f	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7	ITB-PO-2026-000047	Miracle	luqmankun9029@gmail.com	\N	6282134656255	DP	1000000	0	2026-11-11 19:14:46.250008+00	2026-11-11 19:38:43.051042+00	6282134656255	DP	QRIS	500000	orders/7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7/30fe04b4-5a2d-4a39-b4e0-d49946ddf4a2.jpg	2026-11-11 19:14:46.803487+00	30fe04b4-5a2d-4a39-b4e0-d49946ddf4a2	BOOTH_CF24	\N	\N	1000000	0	\N	LUNAS	ca7a5eed-a178-4d90-ae3c-0755ad1b8143	settlements/7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7/ca7a5eed-a178-4d90-ae3c-0755ad1b8143.jpg	2026-11-11 19:38:43.051042+00	MANUAL	\N	\N	\N	\N	\N	\N	\N
a3cf662e-ee5e-4184-be06-94f3c840d8ca	ITB-PO-2026-000050	rexa	luqmankun9029@gmail.com	\N	6282134656255	DP	1310000	0	2026-11-11 19:50:02.230028+00	2026-11-11 20:00:37.199567+00	6282134656255	DP	QRIS	655000	orders/a3cf662e-ee5e-4184-be06-94f3c840d8ca/a42bf11f-855f-4b34-86fc-47b3c7207d25.jpg	2026-11-11 19:50:03.472757+00	a42bf11f-855f-4b34-86fc-47b3c7207d25	BOOTH_CF24	\N	\N	1310000	0	\N	LUNAS	1667d915-bbd2-4d24-bcc4-21eaa6a5ad89	settlements/a3cf662e-ee5e-4184-be06-94f3c840d8ca/1667d915-bbd2-4d24-bcc4-21eaa6a5ad89.png	2026-11-11 20:00:37.199567+00	MANUAL	\N	\N	\N	\N	\N	\N	\N
e12f97f9-0d82-464e-9d71-a62415142994	ITB-PO-2026-000053	ibay	ibya@gmail.com	siweouifwoefhjweoifjwoejfowefjowefjowiejfiowejfowiejfweiofwefwfwefw	359345098340598	DP	900000	0	2026-11-14 18:02:16.447865+00	2026-11-14 18:02:16.955242+00	359345098340598	FULL	QRIS	900000	orders/e12f97f9-0d82-464e-9d71-a62415142994/e435b58c-2e00-46cd-b7c3-4979a589ea7a.jpg	2026-11-14 18:02:16.955242+00	e435b58c-2e00-46cd-b7c3-4979a589ea7a	SHIP_TO_ADDRESS	\N	\N	1000000	100000	D4444ERK	LUNAS	0a9cb2df-29f9-4024-966c-14e4f06e476a	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
efa96de8-fc77-4cf8-8396-3e7929256b03	ITB-PO-2026-000051	aduy	luqmankun9029@gmail.com	\N	6282134656255	DP	1750000	0	2026-11-11 20:51:06.483173+00	2026-11-11 20:51:06.925088+00	6282134656255	DP	QRIS	875000	orders/efa96de8-fc77-4cf8-8396-3e7929256b03/4d3707e7-cc07-4d55-bdf8-f195fada366d.jpg	2026-11-11 20:51:06.925088+00	4d3707e7-cc07-4d55-bdf8-f195fada366d	BOOTH_CF24	\N	\N	1750000	0	\N	DP	da80c74d-7101-42fa-8539-e02464e11879	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
2f00dfef-b116-40a6-8150-56729c3b2ff9	ITB-PO-2026-000049	kiki	luqmankun9029@gmail.com	\N	6282134656255	DP	1370000	0	2026-11-11 19:47:21.67335+00	2026-11-11 19:48:34.39757+00	6282134656255	DP	QRIS	685000	orders/2f00dfef-b116-40a6-8150-56729c3b2ff9/154ed114-83cd-477d-ac36-8b3656db40b0.jpg	2026-11-11 19:47:22.071975+00	154ed114-83cd-477d-ac36-8b3656db40b0	BOOTH_CF24	\N	\N	1370000	0	\N	LUNAS	9cae779c-a9ea-4798-b3d5-0e484cd7ba9d	settlements/2f00dfef-b116-40a6-8150-56729c3b2ff9/9cae779c-a9ea-4798-b3d5-0e484cd7ba9d.jpg	2026-11-11 19:48:34.39757+00	MANUAL	\N	\N	\N	\N	\N	\N	\N
c614cd78-232d-4c75-a2fa-5a4e1a92ec63	ITB-PO-2026-000056	Bambang	meh@gmail.com	Alam terbuka	08819237629	DP	50000	0	2026-11-14 22:27:53.682338+00	2026-11-14 22:27:55.443381+00	08819237629	FULL	QRIS	50000	orders/c614cd78-232d-4c75-a2fa-5a4e1a92ec63/0e0f3ead-afd8-4c0a-9eb2-a59e27e59fcd.png	2026-11-14 22:27:55.443381+00	0e0f3ead-afd8-4c0a-9eb2-a59e27e59fcd	SHIP_TO_ADDRESS	\N	\N	50000	0	\N	LUNAS	377c200f-ecfb-4a3b-890f-01cde387442d	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
d5d68efd-3496-4178-af05-eab4eb5f0fe8	ITB-PO-2026-000055	Miracle	luqmankun9029@gmail.com	\N	123523452353453	DP	450000	0	2026-11-14 20:24:57.489323+00	2026-11-14 20:24:57.9135+00	123523452353453	FULL	QRIS	450000	orders/d5d68efd-3496-4178-af05-eab4eb5f0fe8/3f0e5c31-596f-4012-bc15-e4367dab6d4e.jpg	2026-11-14 20:24:57.9135+00	3f0e5c31-596f-4012-bc15-e4367dab6d4e	BOOTH_CF24	\N	\N	550000	100000	D 2556 UDN	LUNAS	4506fa8e-f4c8-4650-9d8c-29bac875ed1e	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
e37db794-9fea-4778-9e41-fcbe8684f557	ITB-PO-2026-000057	luqman	luqman@gmail.com	wefwfjweifhjsldhfneosnosncosinvslkniofseofns	039485034859083	DP	500000	0	2026-11-14 22:36:58.506948+00	2026-11-14 22:36:58.885684+00	039485034859083	FULL	QRIS	500000	orders/e37db794-9fea-4778-9e41-fcbe8684f557/83b0b91a-6032-42ee-a902-6fdb64d4bd5b.png	2026-11-14 22:36:58.885684+00	83b0b91a-6032-42ee-a902-6fdb64d4bd5b	SHIP_TO_ADDRESS	\N	\N	500000	0	\N	LUNAS	075afbbb-562e-4043-be77-f811aba11a7c	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
dfd1e6c9-e3ca-41cc-86ac-194cb11d5a2f	ITB-PO-2026-000058	riski	asjdaslkj@gmail.com	\N	238523534905834	DP	550000	0	2026-11-14 22:42:09.492487+00	2026-11-14 22:42:09.795226+00	238523534905834	FULL	QRIS	550000	orders/dfd1e6c9-e3ca-41cc-86ac-194cb11d5a2f/58e50464-c61b-4a62-b123-aceaec910ede.jpg	2026-11-14 22:42:09.795226+00	58e50464-c61b-4a62-b123-aceaec910ede	BOOTH_CF24	\N	\N	650000	100000	D3508UCC	LUNAS	45a3b8d3-4c88-4c08-af25-3a85bd2fac3a	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
c3aa1732-887f-4c6b-91c5-0ad3d41a702c	ITB-PO-2026-000059	Luqman ahmad	39luqman.ahmad@gmail.com	Jl hegarmanah 1b	082134656255	DP	290000	0	2026-11-19 22:06:25.085527+00	2026-11-19 22:06:25.883254+00	082134656255	FULL	QRIS	290000	orders/c3aa1732-887f-4c6b-91c5-0ad3d41a702c/394f25bf-5de6-45e7-a411-6c0746b444ad.png	2026-11-19 22:06:25.883254+00	394f25bf-5de6-45e7-a411-6c0746b444ad	SHIP_TO_ADDRESS	\N	\N	390000	100000	F4382FHS	LUNAS	fa747633-9772-4613-9d06-1e94ec98c967	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
dae51826-81bb-4443-81ac-a6908de96707	ITB-PO-2026-000061	tes midtrans  va	luqmankun9029@gmail.com	\N	6282134656255	LUNAS	200000	200000	2026-11-22 18:23:07.827701+00	2026-11-22 18:23:56.150852+00	6282134656255	FULL	QRIS	200000	\N	\N	37505cb5-e991-41ed-9afe-485a2031bfb4	BOOTH_CF24	2026-11-22 18:23:56.048+00	\N	200000	0	\N	LUNAS	03e2d415-e0e2-4c84-906f-8f4536de203a	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000061-M1	cb5a8614-e5fd-4139-ba31-84be0d3030ff	2026-11-22 18:23:45+00	2026-11-22 18:23:55+00
93f7b233-7965-44d0-811a-8f5f4d975e7c	ITB-PO-2026-000071	cek midtrans payment web	luqmankun9029@gmail.com	\N	312423423423423	DP	60000	0	2026-11-25 23:12:12.866025+00	2026-11-26 00:47:50.147387+00	312423423423423	FULL	QRIS	60000	\N	\N	7cc95649-9f43-4945-a278-bedc2fd711ad	BOOTH_CF24	\N	\N	60000	0	\N	DP	7a1294c9-19f0-41a7-9662-3f90df205f8a	\N	\N	MIDTRANS	CANCEL	\N	\N	ITB-PO-2026-000071-M1	\N	\N	\N
88004298-8aea-4e16-9fd8-5f2f97044459	ITB-PO-2026-000064	cek midtrans payment	luqmankun9029@gmail.com	\N	6282134656255	LUNAS	120000	120000	2026-11-24 15:46:29.654671+00	2026-11-24 15:46:47.645501+00	6282134656255	FULL	QRIS	120000	\N	\N	5e6f34d3-694f-47e1-b252-9eb56b640926	BOOTH_CF24	2026-11-24 15:46:47.324+00	\N	120000	0	\N	LUNAS	08d606be-c676-48f7-9425-58f8c8eb9fee	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000064-M1	a04f83aa-d912-46d9-9b9b-939ef3203bf8	2026-11-24 15:46:36+00	2026-11-24 15:46:46+00
25571122-075f-47df-ae64-f0d342d2c531	ITB-PO-2026-000062	ngetes midtrans baru	luqmankun9029@gmail.com	\N	6282134656255	LUNAS	300000	300000	2026-11-24 15:41:47.170688+00	2026-11-24 15:42:20.623704+00	6282134656255	FULL	QRIS	300000	\N	\N	a5a2c21b-f32d-4a08-9f27-a7dddba43c93	BOOTH_CF24	2026-11-24 15:42:20.525+00	\N	300000	0	\N	LUNAS	a0fa879f-4301-4f60-86cf-19a83e3810f7	\N	\N	MIDTRANS	SETTLEMENT	qris	\N	ITB-PO-2026-000062-M1	7072ab45-5626-4b07-bb66-bbc44a417f55	2026-11-24 15:42:01+00	2026-11-24 15:42:18+00
f4b530ed-67cf-4212-bc27-537cb1aa9e29	ITB-PO-2026-000067	cek manual	manual@gmail.com	\N	209384023840238	DP	450000	0	2026-11-24 17:50:13.597043+00	2026-11-24 17:50:14.116643+00	209384023840238	FULL	QRIS	450000	orders/f4b530ed-67cf-4212-bc27-537cb1aa9e29/c78e2b5b-d961-40b5-aaea-70db83344939.jpg	2026-11-24 17:50:14.116643+00	c78e2b5b-d961-40b5-aaea-70db83344939	BOOTH_CF24	\N	\N	450000	0	\N	LUNAS	0f14f794-1a76-4725-bc6f-5f9e77a5e737	\N	\N	MANUAL	\N	\N	\N	\N	\N	\N	\N
a45a2d36-41a2-427e-a1c9-e191a2ff015b	ITB-PO-2026-000069	tes loading lagi	tes@gmail.com	\N	235235235234234	LUNAS	400000	400000	2026-11-24 18:03:21.776037+00	2026-11-24 18:03:32.102457+00	235235235234234	FULL	QRIS	400000	\N	\N	5e4e2768-9c54-4ea2-ba9d-e8ec57efc08a	BOOTH_CF24	2026-11-24 18:03:31.981+00	\N	400000	0	\N	LUNAS	ce5c12d3-bfc3-4371-8d82-2b6908190598	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000069-M1	b07e6eb7-ded9-482a-a34f-2ae8212791ba	2026-11-24 18:03:26+00	2026-11-24 18:03:31+00
221cf316-6346-414d-8a1c-8748058a3378	ITB-PO-2026-000065	nazma kauysar	nazma@gmail.com	\N	456849864756945	LUNAS	100000	100000	2026-11-24 15:54:29.473792+00	2026-11-24 15:54:48.857627+00	456849864756945	FULL	QRIS	100000	\N	\N	5b85a363-9400-4988-9329-e0fe85fda0f1	BOOTH_CF24	2026-11-24 15:54:48.738+00	\N	100000	0	\N	LUNAS	91e09fde-c8cb-4c7e-a8bf-e2f5e473de63	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000065-M1	9b715d23-54dd-45df-b72b-3c78e07e7bca	2026-11-24 15:54:37+00	2026-11-24 15:54:47+00
e7a749fb-cd50-451c-9819-894a05374693	ITB-PO-2026-000063	hmm cek lagi midtrans	luqmankun9029@gmail.com	\N	6282134656255	LUNAS	100000	100000	2026-11-24 15:43:04.127358+00	2026-11-24 15:44:27.11008+00	6282134656255	FULL	QRIS	100000	\N	\N	d4a9abe2-79f3-4b8b-b02b-b8b52e7f5f37	BOOTH_CF24	2026-11-24 15:44:26.996+00	\N	100000	0	\N	LUNAS	5a196e1d-a988-4dab-acee-1db8d5a73933	\N	\N	MIDTRANS	SETTLEMENT	echannel	\N	ITB-PO-2026-000063-M1	8bb46fd2-b975-412b-855a-e375dfd46516	2026-11-24 15:43:57+00	2026-11-24 15:44:25+00
728df606-6ffb-4dca-9a70-09273e69d6ff	ITB-PO-2026-000060	midtrans sandbox	luqmankun9029@gmail.com	\N	6282134656255	LUNAS	250000	250000	2026-11-22 17:26:06.16507+00	2026-11-22 18:14:07.941685+00	6282134656255	FULL	QRIS	250000	\N	\N	fcd8333e-4dec-4b73-a6f7-a2c350bd584f	BOOTH_CF24	2026-11-22 18:14:07.811+00	\N	350000	100000	F4382FHS	LUNAS	8c3ae488-ae08-42f4-8433-0d9a0cb9cb77	\N	\N	MIDTRANS	SETTLEMENT	qris	\N	ITB-PO-2026-000060-M2	e26cc6e0-540a-474a-b163-113326e4822b	2026-11-22 17:54:23+00	2026-11-22 18:14:06+00
670de27b-971f-44f5-bde9-d925b8673eaa	ITB-PO-2026-000074	akun testing transaksi	test.dummy99033@gmail.com	jl cuma testing transkasi	091234567890	DP	80000	0	2026-12-07 07:31:46.813844+00	2026-12-07 07:34:14.314043+00	091234567890	FULL	QRIS	80000	\N	\N	7318780d-9271-4931-8788-2b08c9c98d9e	SHIP_TO_ADDRESS	\N	\N	80000	0	\N	DP	38bde9a1-aafc-4254-8825-d68539be0cf2	\N	\N	MIDTRANS	PENDING	\N	\N	ITB-PO-2026-000074-M1	\N	\N	\N
50c2e18d-4023-4532-b667-77381d621851	ITB-PO-2026-000068	tes animasi invoice	invoice@gmail.com	\N	230028502384029	LUNAS	400000	400000	2026-11-24 17:57:57.991115+00	2026-11-24 17:58:10.627582+00	230028502384029	FULL	QRIS	400000	\N	\N	32d71f56-d205-4e7f-b2ba-fc7be482a7af	BOOTH_CF24	2026-11-24 17:58:10.54+00	\N	400000	0	\N	LUNAS	c7e194b6-add5-4fe0-9d2d-87a0cc562411	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000068-M1	c5a76b96-1844-4c4d-8d84-ce8e5a9bae19	2026-11-24 17:58:01+00	2026-11-24 17:58:09+00
dea31f2a-49a1-488a-bede-65a6833144b7	ITB-PO-2026-000066	tes setelah ganti layout	tes@gmail.com	\N	235235235235235	LUNAS	600000	600000	2026-11-24 17:48:14.421189+00	2026-11-24 17:48:37.562926+00	235235235235235	FULL	QRIS	600000	\N	\N	12b0d38f-dd63-4b78-9a8b-a161e7600c6f	BOOTH_CF24	2026-11-24 17:48:37.41+00	\N	700000	100000	F4382FHS	LUNAS	63882af3-7fdf-4a6c-be1d-20889a7ef9b0	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000066-M1	0f3b9aaf-036a-407c-bf9b-1c68a5b841d1	2026-11-24 17:48:29+00	2026-11-24 17:48:36+00
3a732e3b-9f39-45bc-89d7-ede4b1f1afa1	ITB-PO-2026-000072	tes mindtrans error payment	luqmankun9029@gmail.com	\N	234234242342342	LUNAS	60000	60000	2026-11-25 23:51:16.575518+00	2026-11-25 23:51:32.429312+00	234234242342342	FULL	QRIS	60000	\N	\N	11c17e47-bb33-4705-84a2-daa108deea25	BOOTH_CF24	2026-11-25 23:51:32.363+00	\N	60000	0	\N	LUNAS	2b834ce3-6f05-4101-aa9c-ad225d7b5154	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000072-M1	5f422048-5680-4625-9596-93fba9737bb0	2026-11-25 23:51:22+00	2026-11-25 23:51:31+00
d3e8835c-8853-4072-9921-667233b21504	ITB-PO-2026-000073	luqman ahmad	luqman@gmail.com	\N	082136572345	LUNAS	400000	400000	2026-12-01 15:14:26.214744+00	2026-12-01 15:14:46.890812+00	082136572345	FULL	QRIS	400000	\N	\N	06f9cfc7-37eb-47e0-9c66-4b665700f978	BOOTH_CF24	2026-12-01 15:14:46.765+00	\N	400000	0	\N	LUNAS	4bd3a655-6e40-4b1e-8ea5-a4045205f3a1	\N	\N	MIDTRANS	SETTLEMENT	bank_transfer	bca	ITB-PO-2026-000073-M1	81a535a0-e1d0-4906-a65d-997cc69c89a2	2026-12-01 15:14:35+00	2026-12-01 15:14:46+00
0b4f143b-9cbe-47c2-a91b-b3e4ef72dae8	ITB-PO-2026-000070	Luqman dari hp	luqmanhp@gmail.com	\N	515181881815518	DP	400000	0	2026-11-24 22:01:56.03772+00	2026-11-26 00:47:42.567298+00	515181881815518	FULL	QRIS	400000	\N	\N	4d6a03c7-e5d7-4ea1-a476-fe88980f4623	BOOTH_CF24	\N	\N	400000	0	\N	DP	7b6c9319-2fa5-424d-bdea-e0c081319b54	\N	\N	MIDTRANS	CANCEL	\N	\N	ITB-PO-2026-000070-M1	\N	\N	\N
\.


--
-- Data for Name: midtrans_transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."midtrans_transactions" ("id", "order_id", "midtrans_order_id", "snap_token", "redirect_url", "gross_amount", "transaction_status", "transaction_id", "payment_type", "bank", "fraud_status", "status_code", "transaction_time", "settlement_time", "notification_payload", "signature_verified_at", "created_at", "updated_at") FROM stdin;
4da2a1ec-3147-4be2-b8dd-b61ebc4a8848	728df606-6ffb-4dca-9a70-09273e69d6ff	ITB-PO-2026-000060-M1	\N	\N	250000	FAILURE	\N	\N	\N	\N	\N	\N	\N	{"error": "Unauthorized"}	\N	2026-11-22 17:37:15.024435+00	2026-11-22 17:37:15.344+00
d0f3e01b-264f-480e-af7f-c8cce55d7c20	728df606-6ffb-4dca-9a70-09273e69d6ff	ITB-PO-2026-000060-M2	9327e538-46b2-47ae-a7e7-bb4946120030	https://app.sandbox.midtrans.com/snap/v4/redirection/9327e538-46b2-47ae-a7e7-bb4946120030	250000	SETTLEMENT	e26cc6e0-540a-474a-b163-113326e4822b	qris	\N	accept	200	2026-11-22 17:54:23+00	2026-11-22 18:14:06+00	{"issuer": "gopay", "pop_id": "e022cc5e-1196-4870-a30a-8fb151f5a310", "acquirer": "gopay", "currency": "IDR", "order_id": "ITB-PO-2026-000060-M2", "expiry_time": "2026-11-24 00:54:23", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "250000.00", "payment_type": "qris", "signature_key": "f6c8a0c6a6e438a9acb72162965cc3bb1dfc743400d557b4e50dd5bd43894709a9af500ce707f00d3b43118bc4fa6d2af6adc46363583f77969ad3dceb4cf121", "status_message": "midtrans payment notification", "transaction_id": "e26cc6e0-540a-474a-b163-113326e4822b", "settlement_time": "2026-11-23 01:14:06", "customer_details": {"email": "luqmankun9029@gmail.com", "phone": "+6282134656255", "full_name": "midtrans sandbox"}, "transaction_time": "2026-11-23 00:54:23", "transaction_type": "on-us", "transaction_status": "settlement", "merchant_cross_reference_id": "01bd330b-b459-499b-b626-47f8a5dfc358"}	2026-11-22 18:14:07.811+00	2026-11-22 17:52:26.243512+00	2026-11-22 18:14:07.811+00
fdb154f9-8f70-4e9d-9792-0c56301ccbb3	dae51826-81bb-4443-81ac-a6908de96707	ITB-PO-2026-000061-M1	5bfb1ffa-47e1-443a-97cd-27bce7cab042	https://app.sandbox.midtrans.com/snap/v4/redirection/5bfb1ffa-47e1-443a-97cd-27bce7cab042	200000	SETTLEMENT	cb5a8614-e5fd-4139-ba31-84be0d3030ff	bank_transfer	bca	accept	200	2026-11-22 18:23:45+00	2026-11-22 18:23:55+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000061-M1", "va_numbers": [{"bank": "bca", "va_number": "86389398589400770241820"}], "expiry_time": "2026-11-24 01:23:45", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "200000.00", "payment_type": "bank_transfer", "signature_key": "7ece305db6e0fa0d3807409e783b3dff59b01cc0dbd8a03d18c49c17c1ca32b11afa80f0622d3647c401a34f5d4003d4f31441718192daaaff34576e8353a572", "status_message": "midtrans payment notification", "transaction_id": "cb5a8614-e5fd-4139-ba31-84be0d3030ff", "payment_amounts": [], "settlement_time": "2026-11-23 01:23:55", "customer_details": {"email": "luqmankun9029@gmail.com", "phone": "+6282134656255", "full_name": "tes midtrans  va"}, "transaction_time": "2026-11-23 01:23:45", "transaction_status": "settlement"}	2026-11-22 18:23:56.048+00	2026-11-22 18:23:08.978178+00	2026-11-22 18:23:56.048+00
b0a12301-b264-41c4-81d8-62e5f4aa6d9c	e7a749fb-cd50-451c-9819-894a05374693	ITB-PO-2026-000063-M1	60766441-9f46-4ddf-bba8-d4cf71012e10	https://app.sandbox.midtrans.com/snap/v4/redirection/60766441-9f46-4ddf-bba8-d4cf71012e10	100000	SETTLEMENT	8bb46fd2-b975-412b-855a-e375dfd46516	echannel	\N	accept	200	2026-11-24 15:43:57+00	2026-11-24 15:44:25+00	{"bill_key": "578057533971", "currency": "IDR", "order_id": "ITB-PO-2026-000063-M1", "biller_code": "70012", "expiry_time": "2026-11-25 22:43:57", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "100000.00", "payment_type": "echannel", "signature_key": "b14715516009e9a687c9dcd958e53e2973aa8f0861135b33d1e4592057ffb507358646435ecc51eb5de2ca0eec12f841540a07f43ba623da3e4102374fb042dc", "status_message": "midtrans payment notification", "transaction_id": "8bb46fd2-b975-412b-855a-e375dfd46516", "settlement_time": "2026-11-24 22:44:25", "customer_details": {"email": "luqmankun9029@gmail.com", "phone": "+6282134656255", "full_name": "hmm cek lagi midtrans"}, "transaction_time": "2026-11-24 22:43:57", "transaction_status": "settlement"}	2026-11-24 15:44:26.996+00	2026-11-24 15:43:04.852089+00	2026-11-24 15:44:26.996+00
6bfe0d03-e891-434a-a841-8d198e235529	25571122-075f-47df-ae64-f0d342d2c531	ITB-PO-2026-000062-M1	3aae9a50-98ab-42b1-a954-e77976b44884	https://app.sandbox.midtrans.com/snap/v4/redirection/3aae9a50-98ab-42b1-a954-e77976b44884	300000	SETTLEMENT	7072ab45-5626-4b07-bb66-bbc44a417f55	qris	\N	accept	200	2026-11-24 15:42:01+00	2026-11-24 15:42:18+00	{"issuer": "gopay", "pop_id": "e022cc5e-1196-4870-a30a-8fb151f5a310", "acquirer": "gopay", "currency": "IDR", "order_id": "ITB-PO-2026-000062-M1", "expiry_time": "2026-11-25 22:42:01", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "300000.00", "payment_type": "qris", "signature_key": "e998d3356848faaf18b4db065d650c7e28319d8de24496a0deb82955fc409566d539ca511f47a3947d9869523dd69bb02f1ca855177965298ddd21126e44ec08", "status_message": "midtrans payment notification", "transaction_id": "7072ab45-5626-4b07-bb66-bbc44a417f55", "settlement_time": "2026-11-24 22:42:18", "customer_details": {"email": "luqmankun9029@gmail.com", "phone": "+6282134656255", "full_name": "ngetes midtrans baru"}, "transaction_time": "2026-11-24 22:42:01", "transaction_type": "on-us", "transaction_status": "settlement", "merchant_cross_reference_id": "01bd330b-b459-499b-b626-47f8a5dfc358"}	2026-11-24 15:42:20.525+00	2026-11-24 15:41:48.627883+00	2026-11-24 15:42:20.525+00
aae984a0-d633-43c5-8ec1-ae883f2711a3	88004298-8aea-4e16-9fd8-5f2f97044459	ITB-PO-2026-000064-M1	033c1f1b-9556-4819-8cc1-e426527ecdce	https://app.sandbox.midtrans.com/snap/v4/redirection/033c1f1b-9556-4819-8cc1-e426527ecdce	120000	SETTLEMENT	a04f83aa-d912-46d9-9b9b-939ef3203bf8	bank_transfer	bca	accept	200	2026-11-24 15:46:36+00	2026-11-24 15:46:46+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000064-M1", "va_numbers": [{"bank": "bca", "va_number": "86389892679226316505534"}], "expiry_time": "2026-11-25 22:46:36", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "120000.00", "payment_type": "bank_transfer", "signature_key": "13ff3d8b9a2a1a70db9f09ba55781cf8a9fc261472bccf63991934076fe366858e21c8d241636fae7555993eb177d8ee946787162fdd20669b24fedb34a9d5ed", "status_message": "midtrans payment notification", "transaction_id": "a04f83aa-d912-46d9-9b9b-939ef3203bf8", "payment_amounts": [], "settlement_time": "2026-11-24 22:46:46", "customer_details": {"email": "luqmankun9029@gmail.com", "phone": "+6282134656255", "full_name": "cek midtrans payment"}, "transaction_time": "2026-11-24 22:46:36", "transaction_status": "settlement"}	2026-11-24 15:46:47.324+00	2026-11-24 15:46:30.4013+00	2026-11-24 15:46:47.324+00
4d255abc-336e-4e5d-9b36-1b0080e25a08	221cf316-6346-414d-8a1c-8748058a3378	ITB-PO-2026-000065-M1	c8aaabf0-7374-43e9-8eb9-54e6dd9d01b6	https://app.sandbox.midtrans.com/snap/v4/redirection/c8aaabf0-7374-43e9-8eb9-54e6dd9d01b6	100000	SETTLEMENT	9b715d23-54dd-45df-b72b-3c78e07e7bca	bank_transfer	bca	accept	200	2026-11-24 15:54:37+00	2026-11-24 15:54:47+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000065-M1", "va_numbers": [{"bank": "bca", "va_number": "86389904119587007199312"}], "expiry_time": "2026-11-25 22:54:37", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "100000.00", "payment_type": "bank_transfer", "signature_key": "bf876fd0ae8401aeeb618d1c51fb718a7fb7e0d89517df453bc95d3ee45beda96860e41c259126f276167384949ffa23a181edba83494ece0cb9e03384872182", "status_message": "midtrans payment notification", "transaction_id": "9b715d23-54dd-45df-b72b-3c78e07e7bca", "payment_amounts": [], "settlement_time": "2026-11-24 22:54:47", "customer_details": {"email": "nazma@gmail.com", "phone": "456849864756945", "full_name": "nazma kauysar"}, "transaction_time": "2026-11-24 22:54:37", "transaction_status": "settlement"}	2026-11-24 15:54:48.738+00	2026-11-24 15:54:30.564932+00	2026-11-24 15:54:48.738+00
6706175b-b02e-478b-8714-b343886bdc51	dea31f2a-49a1-488a-bede-65a6833144b7	ITB-PO-2026-000066-M1	b1b0d4da-4909-4c6b-b12d-32c8ba00d9fd	https://app.sandbox.midtrans.com/snap/v4/redirection/b1b0d4da-4909-4c6b-b12d-32c8ba00d9fd	600000	SETTLEMENT	0f3b9aaf-036a-407c-bf9b-1c68a5b841d1	bank_transfer	bca	accept	200	2026-11-24 17:48:29+00	2026-11-24 17:48:36+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000066-M1", "va_numbers": [{"bank": "bca", "va_number": "86389605409889903006956"}], "expiry_time": "2026-11-26 00:48:29", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "600000.00", "payment_type": "bank_transfer", "signature_key": "be1d6bee6ff175bdbfc3de6c698848758ed8cb263e12a54ed446a2fa6ec2b89f13fe80faa395ad89cd6a734f093445f1dd5e156b92555a31bbca3388201ea571", "status_message": "midtrans payment notification", "transaction_id": "0f3b9aaf-036a-407c-bf9b-1c68a5b841d1", "payment_amounts": [], "settlement_time": "2026-11-25 00:48:36", "customer_details": {"email": "tes@gmail.com", "phone": "235235235235235", "full_name": "tes setelah ganti layout"}, "transaction_time": "2026-11-25 00:48:29", "transaction_status": "settlement"}	2026-11-24 17:48:37.41+00	2026-11-24 17:48:15.508031+00	2026-11-24 17:48:37.41+00
eb1b3f3a-19ad-4cbb-bd67-fa1ba9e2b484	50c2e18d-4023-4532-b667-77381d621851	ITB-PO-2026-000068-M1	62adcc5f-131e-4f38-9f03-d32a0e8cde1c	https://app.sandbox.midtrans.com/snap/v4/redirection/62adcc5f-131e-4f38-9f03-d32a0e8cde1c	400000	SETTLEMENT	c5a76b96-1844-4c4d-8d84-ce8e5a9bae19	bank_transfer	bca	accept	200	2026-11-24 17:58:01+00	2026-11-24 17:58:09+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000068-M1", "va_numbers": [{"bank": "bca", "va_number": "86389655017935070696889"}], "expiry_time": "2026-11-26 00:58:01", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "400000.00", "payment_type": "bank_transfer", "signature_key": "fb11fe2a3fcae1153cb0c5e7b12b98b4e5e190719bdb943110c52853e2ff1a0adc03dff377301a53ede2f10c0110d4c6eea28e798d556c0cc7a9045520b0b507", "status_message": "midtrans payment notification", "transaction_id": "c5a76b96-1844-4c4d-8d84-ce8e5a9bae19", "payment_amounts": [], "settlement_time": "2026-11-25 00:58:09", "customer_details": {"email": "invoice@gmail.com", "phone": "230028502384029", "full_name": "tes animasi invoice"}, "transaction_time": "2026-11-25 00:58:01", "transaction_status": "settlement"}	2026-11-24 17:58:10.54+00	2026-11-24 17:57:59.042192+00	2026-11-24 17:58:10.54+00
fe3307a6-fff7-4948-b05d-e3448d0ba7b9	a45a2d36-41a2-427e-a1c9-e191a2ff015b	ITB-PO-2026-000069-M1	6af9608a-f64b-4bbc-8bab-12ad2782c4c6	https://app.sandbox.midtrans.com/snap/v4/redirection/6af9608a-f64b-4bbc-8bab-12ad2782c4c6	400000	SETTLEMENT	b07e6eb7-ded9-482a-a34f-2ae8212791ba	bank_transfer	bca	accept	200	2026-11-24 18:03:26+00	2026-11-24 18:03:31+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000069-M1", "va_numbers": [{"bank": "bca", "va_number": "86389262233291095779033"}], "expiry_time": "2026-11-26 01:03:26", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "400000.00", "payment_type": "bank_transfer", "signature_key": "8047634b5f55e5b59559b3fd184dcf449fe32d4f9dc28f5fad44178640f9d0314826eea2bc82a25cd7e3b435a79acb2c8427f2a7a74743f53938c28bc1d8a5eb", "status_message": "midtrans payment notification", "transaction_id": "b07e6eb7-ded9-482a-a34f-2ae8212791ba", "payment_amounts": [], "settlement_time": "2026-11-25 01:03:31", "customer_details": {"email": "tes@gmail.com", "phone": "235235235234234", "full_name": "tes loading lagi"}, "transaction_time": "2026-11-25 01:03:26", "transaction_status": "settlement"}	2026-11-24 18:03:31.981+00	2026-11-24 18:03:22.982372+00	2026-11-24 18:03:31.981+00
a4e03a1f-b8f9-4a13-8ba8-821551c42eaf	3a732e3b-9f39-45bc-89d7-ede4b1f1afa1	ITB-PO-2026-000072-M1	d1d8b085-7e0a-4033-87a0-22ba100773db	https://app.sandbox.midtrans.com/snap/v4/redirection/d1d8b085-7e0a-4033-87a0-22ba100773db	60000	SETTLEMENT	5f422048-5680-4625-9596-93fba9737bb0	bank_transfer	bca	accept	200	2026-11-25 23:51:22+00	2026-11-25 23:51:31+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000072-M1", "va_numbers": [{"bank": "bca", "va_number": "86389135416687522576892"}], "expiry_time": "2026-11-27 06:51:22", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "60000.00", "payment_type": "bank_transfer", "signature_key": "13297b53de9b2210a65984c1d0d334dbe39027837cd69e6f8dd471fb78fbb0cacb9eba450c9f9298e95da8821beb35b5a90d1583d6f88a76bc718dab9977b73d", "status_message": "midtrans payment notification", "transaction_id": "5f422048-5680-4625-9596-93fba9737bb0", "payment_amounts": [], "settlement_time": "2026-11-26 06:51:31", "customer_details": {"email": "luqmankun9029@gmail.com", "phone": "234234242342342", "full_name": "tes mindtrans error payment"}, "transaction_time": "2026-11-26 06:51:22", "transaction_status": "settlement"}	2026-11-25 23:51:32.363+00	2026-11-25 23:51:17.52425+00	2026-11-25 23:51:32.363+00
4ba71c3f-7df6-4cbf-9177-201b30addd84	0b4f143b-9cbe-47c2-a91b-b3e4ef72dae8	ITB-PO-2026-000070-M1	154eb80f-fe88-4786-91e1-463d4880689a	https://app.sandbox.midtrans.com/snap/v4/redirection/154eb80f-fe88-4786-91e1-463d4880689a	400000	CANCELLED_LOCAL	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-24 22:01:57.114653+00	2026-11-26 00:47:42.45+00
d30d61fd-3670-4e9f-b751-05e44d986576	93f7b233-7965-44d0-811a-8f5f4d975e7c	ITB-PO-2026-000071-M1	7294f00e-510d-4223-9b56-65bc0c3b0c83	https://app.sandbox.midtrans.com/snap/v4/redirection/7294f00e-510d-4223-9b56-65bc0c3b0c83	60000	CANCELLED_LOCAL	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-25 23:12:14.168096+00	2026-11-26 00:47:50.058+00
9e727977-05e6-44ce-8593-63c27e8cf77a	d3e8835c-8853-4072-9921-667233b21504	ITB-PO-2026-000073-M1	2170d1f7-e059-40c6-837e-7e989ff6256f	https://app.sandbox.midtrans.com/snap/v4/redirection/2170d1f7-e059-40c6-837e-7e989ff6256f	400000	SETTLEMENT	81a535a0-e1d0-4906-a65d-997cc69c89a2	bank_transfer	bca	accept	200	2026-12-01 15:14:35+00	2026-12-01 15:14:46+00	{"currency": "IDR", "order_id": "ITB-PO-2026-000073-M1", "va_numbers": [{"bank": "bca", "va_number": "86389354368448986926006"}], "expiry_time": "2026-12-02 22:14:35", "merchant_id": "M664486389", "status_code": "200", "fraud_status": "accept", "gross_amount": "400000.00", "payment_type": "bank_transfer", "signature_key": "277fc68c90a707a17365362d0f713fc43e6c457a4ea9e4dbb2b4106e2e844febe215e40e49be7798b2154b270c27ce3cc3b25812cf5741226ee6c2be2341dfa4", "status_message": "midtrans payment notification", "transaction_id": "81a535a0-e1d0-4906-a65d-997cc69c89a2", "payment_amounts": [], "settlement_time": "2026-12-01 22:14:46", "customer_details": {"email": "luqman@gmail.com", "phone": "+6282136572345", "full_name": "luqman ahmad"}, "transaction_time": "2026-12-01 22:14:35", "transaction_status": "settlement"}	2026-12-01 15:14:46.765+00	2026-12-01 15:14:27.656359+00	2026-12-01 15:14:46.765+00
fb03fef0-5e2c-4198-8adc-a613d7abfdfa	670de27b-971f-44f5-bde9-d925b8673eaa	ITB-PO-2026-000074-M1	76a47bf2-b5d9-43e6-908d-648b4ce15dc4	https://app.sandbox.midtrans.com/snap/v4/redirection/76a47bf2-b5d9-43e6-908d-648b4ce15dc4	80000	PENDING	\N	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-07 07:31:48.325152+00	2026-12-07 07:31:48.688+00
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."order_items" ("id", "order_id", "product_id", "product_name", "unit_price", "quantity", "product_category", "size", "apparel_type") FROM stdin;
ae717c4e-543a-49cc-8b16-218031d5c9ea	73257fa3-f4f2-4e1f-afe1-0d9ab0d52016	4c614771-69cf-4f8d-b4e2-3da8be684a49	Yvonne Acrylic Standee	140000	1	MERCHANDISE	\N	\N
c3b690cf-d896-4add-8a4a-f9471aa6230a	f8de8b0e-342f-4bbb-a243-c36768e6213d	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	2	MERCHANDISE	\N	\N
d34f0e41-a2d0-4353-ab15-f3bb461b79ba	f8de8b0e-342f-4bbb-a243-c36768e6213d	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	1	MERCHANDISE	\N	\N
6bb44ca7-6663-451a-b8ca-b1e2fc91be57	eef4b711-fba2-4ba4-8f2d-6d835685c965	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	1	MERCHANDISE	\N	\N
53c4ba14-ef01-4547-bdaf-e43067f19b8e	08e95d73-eaae-4acf-a487-2d33bdde800e	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	3	MERCHANDISE	\N	\N
8856ddd0-6fa9-4e0b-a002-63b7df261e25	2f00dfef-b116-40a6-8150-56729c3b2ff9	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	4	MERCHANDISE	\N	\N
16e7cc2a-8e09-4b54-b419-90cd143c0f59	a3cf662e-ee5e-4184-be06-94f3c840d8ca	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	6	MERCHANDISE	\N	\N
820a0404-83d4-4a59-8016-c8aaff27ebf4	73257fa3-f4f2-4e1f-afe1-0d9ab0d52016	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
5ab32739-fd5b-4b7e-a7a4-9a0ef4157ea4	73257fa3-f4f2-4e1f-afe1-0d9ab0d52016	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
53abf889-181a-4f5e-a205-1979e167cb6d	f8de8b0e-342f-4bbb-a243-c36768e6213d	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
289e8988-51c5-4171-90a6-27f3c9170b8b	49e5e7a0-786d-46be-9dcd-be1434ae7004	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	L	JACKET
dfd5ac8e-d13f-4b44-8206-0461cb74fc17	eef4b711-fba2-4ba4-8f2d-6d835685c965	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
f1f53a76-a7cf-451f-80cd-2d9e34d764eb	eef4b711-fba2-4ba4-8f2d-6d835685c965	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	TSHIRT	M	TSHIRT
544bab27-1b62-4e4c-a71f-11d26139c444	08e95d73-eaae-4acf-a487-2d33bdde800e	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
5f267d23-f554-460e-964e-2581e6abdbe8	7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
082b24dd-6ea4-48e0-a780-4b1f2d606b27	7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
7fe69918-6e89-473f-9bcc-749af765d3f5	c8208e68-2c38-4412-9be6-d307baa90203	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	TSHIRT	M	TSHIRT
861ef3f5-d7cf-44b8-abc6-d6f8d3bcfa6b	c8208e68-2c38-4412-9be6-d307baa90203	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
c0112e61-3193-4aa3-a7a1-334b1f486ec9	c8208e68-2c38-4412-9be6-d307baa90203	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
4a6232b2-c305-4343-8947-9d6195c1c4c2	2f00dfef-b116-40a6-8150-56729c3b2ff9	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
c0b13e24-2c5c-4fff-a78d-29803318f81a	2f00dfef-b116-40a6-8150-56729c3b2ff9	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
ddb3207c-36ea-4d58-8282-a6a2d6622643	2f00dfef-b116-40a6-8150-56729c3b2ff9	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	TSHIRT	M	TSHIRT
e0259456-4feb-4408-b2ac-a957461f34fb	a3cf662e-ee5e-4184-be06-94f3c840d8ca	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	1	JACKET	M	JACKET
088717c4-4091-49e1-a9c1-1542f9d969c4	a3cf662e-ee5e-4184-be06-94f3c840d8ca	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
cc8ac40e-c6ac-4ffb-89ef-afaaae5ae536	a3cf662e-ee5e-4184-be06-94f3c840d8ca	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	TSHIRT	M	TSHIRT
165e97c6-68f1-472b-9d62-2952566f955b	efa96de8-fc77-4cf8-8396-3e7929256b03	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	2	JACKET	M	JACKET
6dd2f870-af6b-4b9b-9eb8-18afda3a8a65	efa96de8-fc77-4cf8-8396-3e7929256b03	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	JACKET	L	JACKET
ff9a8545-1bbe-4c50-86c1-aedbdda7483f	efa96de8-fc77-4cf8-8396-3e7929256b03	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	TSHIRT	M	TSHIRT
ea5d4c78-1f71-440b-a35d-7ff8e65a8216	da987a0d-531b-440b-b577-9db6ece48cca	4c614771-69cf-4f8d-b4e2-3da8be684a49	Yvonne Acrylic Standee	140000	2	MERCHANDISE	\N	\N
24cff061-da1d-442e-a45d-1836b253b416	da987a0d-531b-440b-b577-9db6ece48cca	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	2	MERCHANDISE	\N	\N
7cab88d0-dfdb-4b7e-9fb3-8afec00fdb77	e12f97f9-0d82-464e-9d71-a62415142994	712e41e7-8d86-499d-868e-c3f28e51b5af	Jaket ARA Biru	500000	2	APPAREL	M	JACKET
06683718-5105-4553-a0d1-44efc369d70a	7b968ac4-d4dc-414c-95de-7f3ba48c3459	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	APPAREL	L	JACKET
e68a1602-b91b-42b5-972d-aeea5b859da9	7b968ac4-d4dc-414c-95de-7f3ba48c3459	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	1	APPAREL	XL	JACKET
ea7da499-7b7e-46f9-9c7f-a8faae087b13	7b968ac4-d4dc-414c-95de-7f3ba48c3459	6cf8ac72-c00a-4577-8535-138bca761e68	Jaket ARA Merah	500000	3	APPAREL	2XL	JACKET
7ae71575-b872-4ef0-af71-c677cce1de24	d5d68efd-3496-4178-af05-eab4eb5f0fe8	4c614771-69cf-4f8d-b4e2-3da8be684a49	Yvonne Acrylic Standee	140000	2	MERCHANDISE	\N	\N
82c3d351-1155-4492-a4cc-839bea8b7e70	d5d68efd-3496-4178-af05-eab4eb5f0fe8	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	2	MERCHANDISE	\N	\N
b8135bbf-75d4-4fde-8819-67bbe51506ee	d5d68efd-3496-4178-af05-eab4eb5f0fe8	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	APPAREL	M	TSHIRT
c7f40813-507e-4cd9-99df-dedf0df4957d	c614cd78-232d-4c75-a2fa-5a4e1a92ec63	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	Ichinose Asuna School w R125 itansha photocard	50000	1	MERCHANDISE	\N	\N
3bdbe7af-d835-4474-bee0-337050cca85c	e37db794-9fea-4778-9e41-fcbe8684f557	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	2	APPAREL	M	TSHIRT
2dff6ef0-a9a6-4329-8038-ef2d92ce011c	dfd1e6c9-e3ca-41cc-86ac-194cb11d5a2f	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	Ichinose Asuna School w R125 itansha photocard	50000	3	MERCHANDISE	\N	\N
32b91c81-0a2f-4c36-9acb-9d03b88b7d40	dfd1e6c9-e3ca-41cc-86ac-194cb11d5a2f	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	2	APPAREL	M	TSHIRT
30664cee-cf85-4529-a818-e3a54455db91	c3aa1732-887f-4c6b-91c5-0ad3d41a702c	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	APPAREL	M	TSHIRT
5f480b3a-755a-4821-9132-b9616a3aa2a6	c3aa1732-887f-4c6b-91c5-0ad3d41a702c	4c614771-69cf-4f8d-b4e2-3da8be684a49	Yvonne Acrylic Standee	140000	1	MERCHANDISE	\N	\N
b2edff16-ede3-41c1-9277-224b59141dc0	728df606-6ffb-4dca-9a70-09273e69d6ff	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	Ichinose Asuna School w R125 itansha photocard	50000	2	MERCHANDISE	\N	\N
123612b9-599a-4cee-ad54-d6511c08b305	728df606-6ffb-4dca-9a70-09273e69d6ff	8a637a2e-2359-449e-80ff-69c79669730e	Tshirt	250000	1	APPAREL	M	TSHIRT
a737d45b-5c15-400d-8a83-8d05b19da0b1	dae51826-81bb-4443-81ac-a6908de96707	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	Ichinose Asuna School w R125 itansha photocard	50000	4	MERCHANDISE	\N	\N
0715de15-e751-4f99-906a-cad613db7139	25571122-075f-47df-ae64-f0d342d2c531	4c614771-69cf-4f8d-b4e2-3da8be684a49	Yvonne Acrylic Standee	140000	2	MERCHANDISE	\N	\N
78c6f0b8-50e5-4b7f-927f-47144406b7bd	25571122-075f-47df-ae64-f0d342d2c531	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	2	MERCHANDISE	\N	\N
dd2aba7e-5717-4e9a-a67a-1d63ed2d6430	e7a749fb-cd50-451c-9819-894a05374693	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	10	MERCHANDISE	\N	\N
4ee092fd-97a1-4981-bd4c-83fa4655c4b1	88004298-8aea-4e16-9fd8-5f2f97044459	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	12	MERCHANDISE	\N	\N
4def4843-2b90-4dcb-be7f-8da14309bbe2	221cf316-6346-414d-8a1c-8748058a3378	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	C&C Sticker Pack	10000	10	MERCHANDISE	\N	\N
6765c5f2-fe99-4433-9415-fd03d6af9500	dea31f2a-49a1-488a-bede-65a6833144b7	e6f00df9-6ff6-4b11-8092-af24e540c29c	v2	200000	1	APPAREL	L	HOODIE
b3a826c4-c208-4b8b-b4f4-05a0dfde2eff	dea31f2a-49a1-488a-bede-65a6833144b7	c7c87c22-78b2-40ec-8a04-83c493dc0b1b	v1	300000	1	APPAREL	M	HOODIE
54b23627-ca7b-4696-bece-5d1b169d177d	dea31f2a-49a1-488a-bede-65a6833144b7	1d9554b9-62e4-45aa-8505-905feaf23e5b	cek nambah produk aja	200000	1	MERCHANDISE	\N	\N
be8c3831-c7da-43be-a13c-b63c98992a6e	f4b530ed-67cf-4212-bc27-537cb1aa9e29	a8e991fc-b5ab-487c-886a-b385eac8a3dd	terus produk	250000	1	MERCHANDISE	\N	\N
0a3476b0-75da-4fa3-9786-08b116b122c0	f4b530ed-67cf-4212-bc27-537cb1aa9e29	1d9554b9-62e4-45aa-8505-905feaf23e5b	cek nambah produk aja	200000	1	MERCHANDISE	\N	\N
5dcb6f7b-4375-4fe2-83db-e8e9345f8242	50c2e18d-4023-4532-b667-77381d621851	1d9554b9-62e4-45aa-8505-905feaf23e5b	cek nambah produk aja	200000	2	MERCHANDISE	\N	\N
aacb926b-1f5e-41d2-8534-056ff5ce1c1b	a45a2d36-41a2-427e-a1c9-e191a2ff015b	e6f00df9-6ff6-4b11-8092-af24e540c29c	v2	200000	2	APPAREL	L	HOODIE
dcd30826-0299-476e-99b6-3360405492ad	0b4f143b-9cbe-47c2-a91b-b3e4ef72dae8	1d9554b9-62e4-45aa-8505-905feaf23e5b	cek nambah produk aja	200000	2	MERCHANDISE	\N	\N
7b9ba4b8-adfc-48fd-9fde-b4687f818b2f	93f7b233-7965-44d0-811a-8f5f4d975e7c	a8e991fc-b5ab-487c-886a-b385eac8a3dd	Keychain Sawit Industries	30000	2	MERCHANDISE	\N	\N
691d937b-fadf-4fcd-96bb-568f65041e34	3a732e3b-9f39-45bc-89d7-ede4b1f1afa1	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	2	MERCHANDISE	\N	\N
95ea1d6d-83dc-4aad-8e72-09db3b504726	d3e8835c-8853-4072-9921-667233b21504	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	Ichinose Asuna School w R125 itansha photocard	50000	1	MERCHANDISE	\N	\N
1fbdbf53-1d8a-4596-8a12-6a880445c437	d3e8835c-8853-4072-9921-667233b21504	2405f07d-b40c-4df2-a4ca-fb28f03219c2	Keychain GR Supra	30000	1	MERCHANDISE	\N	\N
32c9dfe5-0223-46f6-9edf-f799b60a3879	d3e8835c-8853-4072-9921-667233b21504	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	1	MERCHANDISE	\N	\N
a55bee5a-c539-472c-81ca-c5a85b769cc5	d3e8835c-8853-4072-9921-667233b21504	a8e991fc-b5ab-487c-886a-b385eac8a3dd	Keychain Sawit Industries	30000	1	MERCHANDISE	\N	\N
5d49ad02-35ed-4889-ad64-fd58df5ec599	d3e8835c-8853-4072-9921-667233b21504	1d9554b9-62e4-45aa-8505-905feaf23e5b	Rotating Standee Ichinose Asuna	120000	1	MERCHANDISE	\N	\N
7d6caddc-128b-43da-b3a0-f86fe4c88861	d3e8835c-8853-4072-9921-667233b21504	f0d41124-482d-4f5e-9041-7863b0d4ae92	Standee Rio Armed	140000	1	MERCHANDISE	\N	\N
50134f53-ede2-4fda-8a18-00bb518d6c32	670de27b-971f-44f5-bde9-d925b8673eaa	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	Ichinose Asuna School w R125 itansha photocard	50000	1	MERCHANDISE	\N	\N
d69d41d5-8d4f-4ab9-b6a3-0c918289b558	670de27b-971f-44f5-bde9-d925b8673eaa	7b84e2ce-3092-45b5-a88d-d442c1a3facd	Keychain Ichinose Asuna	30000	1	MERCHANDISE	\N	\N
\.


--
-- Data for Name: order_payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."order_payments" ("id", "order_id", "payment_type", "expected_amount", "reported_amount", "proof_path", "internal_status", "internal_note", "uploaded_at", "checked_at", "checked_by") FROM stdin;
83e77d9e-303e-43b9-afa1-47fab99a4a3e	49e5e7a0-786d-46be-9dcd-be1434ae7004	INITIAL	400000	400000	orders/49e5e7a0-786d-46be-9dcd-be1434ae7004/64e3654b-1777-4538-af4d-11dd69b12153.png	PENDING	\N	2026-11-11 18:58:25.758664+00	\N	\N
5a3a4669-e27f-43c3-adc9-7bfc64123415	eef4b711-fba2-4ba4-8f2d-6d835685c965	INITIAL	340000	340000	orders/eef4b711-fba2-4ba4-8f2d-6d835685c965/0407b05e-ca0c-4656-b3a1-16ddc07b83aa.png	PENDING	\N	2026-11-11 18:58:25.758664+00	\N	\N
99d16c25-a62b-4b9f-8993-c08ff67ade76	f8de8b0e-342f-4bbb-a243-c36768e6213d	INITIAL	570000	570000	orders/f8de8b0e-342f-4bbb-a243-c36768e6213d/07c31f25-97db-4d8f-9fd9-8f8b9477ebf0.jpg	PENDING	\N	2026-11-11 18:58:25.758664+00	\N	\N
3d45878d-2189-4a5c-a610-dddd1b214102	73257fa3-f4f2-4e1f-afe1-0d9ab0d52016	INITIAL	570000	570000	orders/73257fa3-f4f2-4e1f-afe1-0d9ab0d52016/bc795ad8-e9c9-4d8b-ab89-51c5b230f0b5.jpg	PENDING	\N	2026-11-11 18:58:25.758664+00	\N	\N
1c12e722-4fb1-4c8c-8ba5-8622196d1772	08e95d73-eaae-4acf-a487-2d33bdde800e	INITIAL	490000	490000	orders/08e95d73-eaae-4acf-a487-2d33bdde800e/6d277eb1-bf32-4289-914a-786398fbfa0f.jpg	PENDING	\N	2026-11-11 18:58:25.758664+00	\N	\N
47ad0b09-6376-4de8-a92c-795e3d918072	eef4b711-fba2-4ba4-8f2d-6d835685c965	SETTLEMENT	340000	340000	settlements/eef4b711-fba2-4ba4-8f2d-6d835685c965/4f52f320-520e-4387-bd48-6d0b30bb2f7a.jpg	PENDING	\N	2026-11-11 19:00:32.501317+00	\N	\N
646c2de7-1499-464d-8d14-b17486279dd6	73257fa3-f4f2-4e1f-afe1-0d9ab0d52016	SETTLEMENT	570000	570000	settlements/73257fa3-f4f2-4e1f-afe1-0d9ab0d52016/245a691b-9097-4980-aaae-f2ab19b07d0f.jpg	PENDING	\N	2026-11-11 19:12:54.685165+00	\N	\N
65fd68f0-1b67-4f12-be42-06bf7b116ce2	7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7	INITIAL	500000	500000	orders/7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7/30fe04b4-5a2d-4a39-b4e0-d49946ddf4a2.jpg	PENDING	\N	2026-11-11 19:14:46.803487+00	\N	\N
b2718735-e696-4434-8444-7308ddb2427c	c8208e68-2c38-4412-9be6-d307baa90203	INITIAL	625000	625000	orders/c8208e68-2c38-4412-9be6-d307baa90203/5586351a-79cd-4551-be6a-fb58904cf1dd.jpg	PENDING	\N	2026-11-11 19:25:01.014073+00	\N	\N
ea956c01-be50-48f0-8911-8baf2dd64152	c8208e68-2c38-4412-9be6-d307baa90203	SETTLEMENT	625000	625000	settlements/c8208e68-2c38-4412-9be6-d307baa90203/08ccc6fd-4226-40d8-b8a5-f4442eb07adf.jpg	PENDING	\N	2026-11-11 19:26:42.675284+00	\N	\N
995d8e86-0287-42c2-a33f-429ab7062fba	7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7	SETTLEMENT	500000	500000	settlements/7a99e0ab-a86a-4a12-9d1b-e26eb3a2a6a7/ca7a5eed-a178-4d90-ae3c-0755ad1b8143.jpg	PENDING	\N	2026-11-11 19:38:43.051042+00	\N	\N
71b44a8e-6d71-4d9e-ba11-c7fc82f9b7d2	2f00dfef-b116-40a6-8150-56729c3b2ff9	INITIAL	685000	685000	orders/2f00dfef-b116-40a6-8150-56729c3b2ff9/154ed114-83cd-477d-ac36-8b3656db40b0.jpg	PENDING	\N	2026-11-11 19:47:22.071975+00	\N	\N
dc53ef39-ac13-4be8-87df-961127b22115	2f00dfef-b116-40a6-8150-56729c3b2ff9	SETTLEMENT	685000	685000	settlements/2f00dfef-b116-40a6-8150-56729c3b2ff9/9cae779c-a9ea-4798-b3d5-0e484cd7ba9d.jpg	PENDING	\N	2026-11-11 19:48:34.39757+00	\N	\N
ff6f92cd-095c-4bfe-9f2d-9dd8ebba4898	a3cf662e-ee5e-4184-be06-94f3c840d8ca	INITIAL	655000	655000	orders/a3cf662e-ee5e-4184-be06-94f3c840d8ca/a42bf11f-855f-4b34-86fc-47b3c7207d25.jpg	PENDING	\N	2026-11-11 19:50:03.472757+00	\N	\N
d3483e8a-c788-42cc-9295-56bd81346394	a3cf662e-ee5e-4184-be06-94f3c840d8ca	SETTLEMENT	655000	655000	settlements/a3cf662e-ee5e-4184-be06-94f3c840d8ca/1667d915-bbd2-4d24-bcc4-21eaa6a5ad89.png	PENDING	\N	2026-11-11 20:00:37.199567+00	\N	\N
eed08f85-01e9-483d-b03d-8ee3e0ca54ad	efa96de8-fc77-4cf8-8396-3e7929256b03	INITIAL	875000	875000	orders/efa96de8-fc77-4cf8-8396-3e7929256b03/4d3707e7-cc07-4d55-bdf8-f195fada366d.jpg	PENDING	\N	2026-11-11 20:51:06.925088+00	\N	\N
e65e4c5f-20d7-420c-b1ec-9cb4b3d07382	da987a0d-531b-440b-b577-9db6ece48cca	INITIAL	300000	300000	orders/da987a0d-531b-440b-b577-9db6ece48cca/0859f737-5149-432a-a96d-209f8534b41a.jpg	PENDING	\N	2026-11-14 17:44:25.850639+00	\N	\N
21c6e156-9f54-47fe-b15a-301c63bcabcc	e12f97f9-0d82-464e-9d71-a62415142994	INITIAL	900000	900000	orders/e12f97f9-0d82-464e-9d71-a62415142994/e435b58c-2e00-46cd-b7c3-4979a589ea7a.jpg	PENDING	\N	2026-11-14 18:02:16.955242+00	\N	\N
3d0bc373-4107-4c93-91c0-78db335a7fab	7b968ac4-d4dc-414c-95de-7f3ba48c3459	INITIAL	2400000	2400000	orders/7b968ac4-d4dc-414c-95de-7f3ba48c3459/b1127872-3df4-40c8-8083-b5486692ba66.jpg	PENDING	\N	2026-11-14 20:09:15.041511+00	\N	\N
e227cddc-43b1-445a-a39e-201c5ba9461b	d5d68efd-3496-4178-af05-eab4eb5f0fe8	INITIAL	450000	450000	orders/d5d68efd-3496-4178-af05-eab4eb5f0fe8/3f0e5c31-596f-4012-bc15-e4367dab6d4e.jpg	PENDING	\N	2026-11-14 20:24:57.9135+00	\N	\N
f65bead9-39ea-4116-8719-497cc2139689	c614cd78-232d-4c75-a2fa-5a4e1a92ec63	INITIAL	50000	50000	orders/c614cd78-232d-4c75-a2fa-5a4e1a92ec63/0e0f3ead-afd8-4c0a-9eb2-a59e27e59fcd.png	PENDING	\N	2026-11-14 22:27:55.443381+00	\N	\N
462a419b-38e5-4575-b510-273bb8a588e9	e37db794-9fea-4778-9e41-fcbe8684f557	INITIAL	500000	500000	orders/e37db794-9fea-4778-9e41-fcbe8684f557/83b0b91a-6032-42ee-a902-6fdb64d4bd5b.png	PENDING	\N	2026-11-14 22:36:58.885684+00	\N	\N
509a924b-3313-472e-b6f8-9a6e7e7edafd	dfd1e6c9-e3ca-41cc-86ac-194cb11d5a2f	INITIAL	550000	550000	orders/dfd1e6c9-e3ca-41cc-86ac-194cb11d5a2f/58e50464-c61b-4a62-b123-aceaec910ede.jpg	PENDING	\N	2026-11-14 22:42:09.795226+00	\N	\N
6d14e8f3-e0e4-4f62-a6db-198719b3aa44	c3aa1732-887f-4c6b-91c5-0ad3d41a702c	INITIAL	290000	290000	orders/c3aa1732-887f-4c6b-91c5-0ad3d41a702c/394f25bf-5de6-45e7-a411-6c0746b444ad.png	PENDING	\N	2026-11-19 22:06:25.883254+00	\N	\N
0b84dc59-6fb3-437a-b280-5113e27df959	f4b530ed-67cf-4212-bc27-537cb1aa9e29	INITIAL	450000	450000	orders/f4b530ed-67cf-4212-bc27-537cb1aa9e29/c78e2b5b-d961-40b5-aaea-70db83344939.jpg	PENDING	\N	2026-11-24 17:50:14.116643+00	\N	\N
\.


--
-- Data for Name: product_search_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."product_search_events" ("id", "search_term", "created_at") FROM stdin;
bfebcce9-0a66-4f3d-85cd-0cb84ccace3f	Keychain GR Supra	2026-11-24 17:37:59.774243+00
\.


--
-- Data for Name: product_view_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."product_view_events" ("id", "product_id", "created_at", "search_term") FROM stdin;
bb635713-21e9-4808-9fc0-1a9239136b37	2405f07d-b40c-4df2-a4ca-fb28f03219c2	2026-11-24 17:37:56.541943+00	\N
165d80d0-ce14-4ce2-bd1c-c246fa4643d8	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-11-30 17:54:24.970448+00	\N
d0afdeb3-d735-4c64-a1c8-b1d6123d5821	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-11-30 17:56:03.082382+00	\N
c5823ef2-4685-4298-9f7d-250fb7ef1e26	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-11-30 18:00:16.528469+00	\N
e8ffbf63-9ea2-4ba5-8a5b-b56d6c5ba81e	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-11-30 18:03:13.29872+00	\N
1742e40c-436e-4222-b0da-cbe0ee04e981	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-11-30 18:03:54.420209+00	\N
078a8315-c875-4d98-9169-0cbb9aa3b994	e6f00df9-6ff6-4b11-8092-af24e540c29c	2026-11-30 18:04:50.849984+00	\N
7c0571f9-4b25-42ef-a10b-decea2c5ec3c	e6f00df9-6ff6-4b11-8092-af24e540c29c	2026-11-30 18:04:51.070233+00	\N
29570526-9e64-4ce8-93d1-331b01fcf500	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-11-30 18:04:53.29507+00	\N
b05d27c6-9f61-4caa-8299-0d63456b6b16	6cf8ac72-c00a-4577-8535-138bca761e68	2026-12-04 21:17:32.882268+00	\N
bbba1e96-560c-4c3d-944c-0a536548c7eb	6cf8ac72-c00a-4577-8535-138bca761e68	2026-12-04 21:17:33.484165+00	\N
ef0c1951-755a-40ac-a367-850d0cd248ce	aca4e3e6-28d3-42d8-bad1-3ba8915a3bb4	2026-12-04 21:17:36.638469+00	\N
7be66cea-19bb-45a7-973e-13d84d9494aa	c7c87c22-78b2-40ec-8a04-83c493dc0b1b	2026-12-05 13:45:27.855233+00	\N
69a0fb94-866a-4b26-af80-f9ea975d60ad	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:45.497574+00	\N
05291906-2575-40c0-a585-4d2dc4f8beb9	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:48.932062+00	\N
1bfaec6f-b99f-44d9-b287-2c23a2d60d6c	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:53.498093+00	\N
ca5b5ab7-8619-4893-9293-62028c198749	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:53.920494+00	\N
aa2e7bfa-2619-47b1-9e35-491c97191faf	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:54.584505+00	\N
3013e1a2-3c08-481b-b2a3-37e0fe0af0bd	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:54.836406+00	\N
8f8548e2-e69d-45e2-a5eb-df20bbbe393a	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:54.969431+00	\N
eb98b62c-0f63-4dfd-bceb-03d815ca60fd	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:58.999695+00	\N
756fc0f7-9069-42af-952b-147776be6b81	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:59.188179+00	\N
80d5649a-08be-4911-9cfe-9488d5a48ed5	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:59.399266+00	\N
2aa6c59e-87eb-4dc7-b08a-ef9fc3e8a8ba	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:52:59.545739+00	\N
7684e251-5274-483b-9d45-81d022e4d7ad	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-05 13:53:29.035631+00	\N
17c4e6b6-a77a-46f8-aaa5-f3d2e9574025	2405f07d-b40c-4df2-a4ca-fb28f03219c2	2026-12-05 13:53:31.452371+00	\N
1ecee09e-621a-4561-a118-0dac39d85fb1	2405f07d-b40c-4df2-a4ca-fb28f03219c2	2026-12-05 13:53:31.666001+00	\N
3296793b-116e-4f40-9c84-8d8a876c2105	4c614771-69cf-4f8d-b4e2-3da8be684a49	2026-12-05 13:57:38.166319+00	\N
1809d97a-425d-496b-b96c-5e0c26b07bdc	4c614771-69cf-4f8d-b4e2-3da8be684a49	2026-12-05 13:57:38.599649+00	\N
dad7c146-29c5-46c8-a686-1d99b04a83da	4c614771-69cf-4f8d-b4e2-3da8be684a49	2026-12-05 13:57:38.69351+00	\N
64c764fe-780a-4fb8-8a95-383645878a77	4c614771-69cf-4f8d-b4e2-3da8be684a49	2026-12-05 13:57:38.942+00	\N
25e41b53-f41e-4993-9768-ee135d25dd96	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	2026-12-07 02:35:40.904878+00	\N
63414c24-93c8-4116-aecd-db0facf107fd	04cdbbdf-07db-44f4-bcac-e6c9d12145c1	2026-12-07 02:35:41.53598+00	\N
46e3a8c6-d767-4626-965a-8fd9dbbe5749	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-07 02:35:48.667861+00	\N
626b04c2-e338-484d-bb66-b3d061f2011a	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-07 02:35:49.808456+00	\N
3f37646d-6d20-47ea-bd1a-454dcbd34817	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-07 02:35:50.557537+00	\N
47f07d1c-e553-492e-89ee-1d7536455a1a	f0d41124-482d-4f5e-9041-7863b0d4ae92	2026-12-07 02:35:51.425491+00	\N
6d7510ea-4bf2-4a2f-8947-6e368b38fbab	712e41e7-8d86-499d-868e-c3f28e51b5af	2026-12-08 17:12:54.189465+00	\N
\.


--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."profiles" ("id", "role", "display_name", "created_at") FROM stdin;
091bbc1b-3dde-4005-af30-6e309b8fdfeb	admin	itabaka@gmail.com	2026-09-23 12:09:08.977778+00
269cbcb4-95cc-42a7-a44c-9c52b29472b1	staff	nazma@gmail.com	2026-12-05 13:30:31.937605+00
\.


--
-- Data for Name: promo_members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."promo_members" ("id", "plate_code", "member_name", "discount_type", "discount_value", "is_active", "is_used", "used_order_id", "used_at", "created_at", "updated_at") FROM stdin;
6d57bd6d-4d8e-41bd-b878-ec889fc15326	D3508UCC	FATHUR RIZQI	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-22 17:21:34.735+00
bbc7b69b-b0fc-4b2c-b4d8-21470cfe6973	F4382FHS	LUQMAN AHMAD	PERCENT	10	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-12-05 13:45:15.464+00
a96d61e3-391e-4a95-83f4-3072028dd7d3	D1586YVL	ALFINDI	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
55dab504-e829-4d37-b926-5a7ed080c4d8	D4056ZCU	ERLANGGA FERDIANSYAH	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
be7885f2-c502-4be9-bda2-201259b6f9a7	D4520SBM	KLEINDA FATIMA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
3ec0076a-e1b1-443a-be5d-25ebb3247466	D6982ZDP	MUHAMAD RIZKI	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
72772e83-c15f-4ec7-b914-bac05d387b54	D2582SBQ	HANSEL	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
1f43e2ad-2e6d-4584-88a5-5529c5cfb9dd	D6087ZTT	MUHAMMAD IQBAL MAULANA FIRDAUS	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
9009f605-62f7-44fd-94bd-bbc9aa40cb9a	D2445SBE	MURTI LABIB MUSLIM	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
46fe7bcc-0c00-421c-8a2c-6d8b38ea611d	D4142ACP	RAKHA DITIA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
a970f41b-8d14-4870-b852-34d0d0a756e1	D3614AAA	ANDRI SETIAWAN	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
a7ffb24e-98db-4438-bf26-b958a089d865	D1341YTX	FAUZI AGUNG	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
1d90bb59-1d56-42a4-811c-51027c1552d4	D3965AEL	PRATA YUDA NUGRAHA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
46342eee-b048-45b7-ae84-974ae582ca43	D5903VCZ	WRINDHA IYANA H	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
6f0ca245-f3ff-49f3-988b-e98b5e6de502	D2627AEL	JONATHAN	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
947fdd9d-d5d4-4180-89cf-0bd34dd7ced2	D2958AEE	ALVIN ADITYA RENALDI	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
6fcb5ebe-393e-4944-9d35-63c6f4fb5268	D3074ZCC	SOFYAN CHOERUDIN	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
9378cf33-d146-4764-bd3c-cd28f1885f9c	D5247ADL	NAZMA KAUTSAR	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
a16c0789-8682-4540-9a97-668e792ef3e7	D6948FT	MUHAMAD RIZKY, M.HUM., M.H	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
25023048-cdc4-420b-8b55-c395f146ae07	D5453ABO	ADAM RAMADHAN	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
911fc6c7-df71-41d5-a2fc-bc83f5c9707a	D3812HK	JEFFRY	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
893ee952-2086-4db7-9b4a-a8c970daeffa	D6487VCJ	EGATAMMA NUGRAHA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
84c34a60-c647-4640-9c72-fe371f251eb4	D2058AAW	THEOFILLUS ARDITYA KURNIADI Y	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
40d102f2-41aa-4872-b670-77990e9c16a1	D6312UDT	YULIUS WILLIAM	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
9708d523-fe80-49cb-a848-7f8fcdcd895b	D4156ZFC	SANSAN FIRMANSYAH	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
001ed6ff-3d18-44f8-9896-084b83d06391	D6680OF	ABDILLAH AZIZ RIZKILILLAH	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
62f4539d-1bb4-4154-9f4d-eb98d65b7ee2	D4850VBX	RIZAL MAULANA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
a4be6059-1ab7-4110-b562-d8cb8929803e	D4873SGR	KEVIN DIAZ PRATAMA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
18e58e12-68a1-4498-8ddc-232970774d38	D2415ABH	WAHYU DWI NUGRAHA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
96ad9db5-38f7-4cfa-bce9-7b540e170a81	D4287ZFN	MOCH. REYZHA ADRIANSYAH	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
7febab39-2d3e-45e5-8d77-61636364da8f	D3527II	YUDHA NUGRAHA	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
a1a7a17b-8a13-4357-8699-d45979050024	D4112GW	PANGESTU MUHAMAD RIZKI	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
68b81dde-81d2-49e0-8d5b-9af1197085ae	D4904GT	RICHARD MARTIN IBRAHIM	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-14 22:26:21.303594+00
7cdf5a1c-c10d-4b4e-9f49-79a0692f3a10	D2556UDN	APRILIANA PURNAMA SIDIK	FIXED	100000	t	f	\N	\N	2026-11-14 20:21:05.513538+00	2026-11-22 17:21:38.457+00
\.


--
-- Data for Name: site_hero_slides; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."site_hero_slides" ("id", "image_url", "title", "subtitle", "button_text", "button_url", "sort_order", "is_active", "created_at", "updated_at") FROM stdin;
624fb0fa-f528-43ce-981b-bdca2b6a323b	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/hero-slides/4d87d972-d5ea-4dca-b2ad-48dcada97b9f.jpg					2	t	2026-11-24 19:07:06.212529+00	2026-11-26 00:11:11.892+00
4a4ee762-2f1e-4b14-a593-31447948e95d	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/hero-slides/69cce773-3f9b-4ba4-ae73-4c5aced7cdd1.jpg					1	t	2026-11-24 18:51:29.421134+00	2026-11-26 00:11:13.086+00
dc6cda6e-6471-46d6-beca-98e6cf6b7d39	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/hero-slides/9a44b557-83c0-43d3-a7ce-22fbab8b05f9.png					3	t	2026-11-26 00:10:34.55868+00	2026-11-29 15:51:43.627+00
5e0fbede-7e2d-432d-98bd-97b7a315f649	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/hero-slides/925e44bd-7bcc-42de-9802-b7a4b4f6b229.png					4	t	2026-12-01 17:46:43.986704+00	2026-12-01 17:47:20.384+00
\.


--
-- Data for Name: site_pages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."site_pages" ("slug", "title", "content", "active", "sort_order", "updated_at", "content_blocks") FROM stdin;
terms-and-conditions	Terms and Conditions	Syarat dan ketentuan pemesanan akan ditampilkan di halaman ini.	t	20	2026-11-24 16:44:27.364125+00	[]
design-print-and-wrap-services	Design, Print and Wrap Services	Informasi layanan desain, printing, dan wrapping Itabaka.	t	50	2026-11-24 16:44:27.364125+00	[]
about-us	Tentang Kami		t	10	2026-11-26 01:46:59.56+00	[{"text": "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.", "type": "text", "heading": ""}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/81a6223e-261f-4989-a156-d4aefc3e515b.png", "type": "banner", "caption": ""}, {"type": "gallery", "images": ["https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/0936abfb-38a4-4fba-bc06-2867ac70a013.png", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/9e87db8f-b534-432a-84ce-25c2ac3ee665.jpg", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/be54222c-6564-4279-b0b3-692da340c108.jpg", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/43ce7cdc-5c51-4d18-8958-0a0c06d2968d.jpg"], "columns": "4"}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/c6efc991-5816-484e-b899-448561d8ae46.jpg", "type": "image", "caption": "", "position": "center"}]
itazaki-akane-info	Itazaki Akane		t	40	2026-11-26 03:23:41.211+00	[{"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/d2aa0671-d02a-4654-adb0-4919116141b3.jpg", "text": "Secara singkat, Itazaki Akane adalah representasi dari semangat para builder, desainer decal, dan penikmat Itasha di Tanah Air. Dia hadir bukan sekadar jadi karakter pemanis di banner acara atau stiker kaca belakang doang, tapi juga jadi simbol bahwa hobi otomotif dan wibu itu bisa jalan bareng dengan keren.", "type": "image_text", "heading": "", "position": "left"}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/64defce3-ea51-46b8-8169-0d66d5da94e4.jpg", "text": "Pembawaannya yang energik, penuh semangat, dan selalu siap gaspol mencerminkan vibe anak-anak komunitas Itasha Indonesia—entah itu yang main di roda empat (Itasha) maupun roda dua (Itansha). Tapi jangan kaget ya kalau dia agak jual mahal pas dipuji, soalnya sifat aslinya emang tsundere banget!", "type": "image_text", "heading": "", "position": "right"}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/ccc1dbe5-e2c0-4c8b-a815-3e5bd8e0ec69.jpg", "text": "Tsundere Garis Keras!\\nIni nih salah satu daya tarik utama Akane. Di luar, dia mungkin kelihatan galak, judes, atau pura-pura nggak peduli sama konsep livery barumu. Tapi aslinya? Dia perhatian banget sama skena Itasha dan diam-diam kagum sama karya anak-anak komunitas. Kalau kamu pamerin hasil wrapping barumu ke dia, siap-siap aja denger kalimat semacam: \\"Hmph! B-bukan berarti aku muji decal barumu ya! Cuma... ya, lumayan rapi lah daripada yang kemarin!\\"\\n\\nPunya Arti Nama yang \\"Itasha Banget\\"\\nCoba perhatikan namanya baik-baik. Kata \\"Itazaki\\" jelas banget mengambil inspirasi dari kata Itasha (痛車)—istilah Jepang untuk kendaraan berstiker anime yang secara harfiah berarti \\"kendaraan yang menyakitkan\\" (entah bikin sakit mata buat yang nggak biasa lihat, atau bikin sakit dompet pas bikin decalnya, haha!). Sementara \\"Akane\\" (茜) berarti warna merah tua atau merah senja. Selain identik dengan nuansa racing dan semangat yang membara, warna merah ini juga pas banget mewakili identitas Indonesia—plus cocok banget sama mukanya yang gampang merah kalau lagi salting.\\n\\nJiwa Petrolhead Sejati\\nBeda dari karakter anime kebanyakan, Akane itu punya vibe anak bengkel dan aspal banget. Dia paling betah kalau udah bahas soal fitment, konsep livery, proses wrapping, sampai nongkrong bareng di pit stop atau kopdar malam minggu.\\n\\nGaya Desain yang Ikonik\\nDari ujung rambut sampai outfit-nya, desain Akane memang dirancang supaya gampang diaplikasikan ke berbagai media—mulai dari livery bodi mobil/motor, cutting sticker, sampai merchandise keren. Nggak heran kalau visualnya selalu kelihatan stand out dan gampang banget langsung dikenali di tengah keramaian event.\\n\\nSimbol Solidaritas Komunitas\\nKehadiran Akane juga jadi pengingat kalau skena Itasha Indonesia itu inklusif. Nggak peduli kendaraanmu mobil sport, city car, motor fairing, sampai skutik harian—selama ada niat dan kebanggaan buat nempelin karakter favorit di kendaraanmu, kamu adalah bagian dari keluarga besar ini.", "type": "image_text", "heading": "Fun Fact Seputar Itazaki Akane", "position": "left"}, {"type": "gallery", "images": ["https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/d3737fa6-89f5-483d-94a7-5ee8bb7720d2.png", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/24ccfedb-cb0e-4937-ad86-929c1a7c080a.png", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/1b93ca64-fc72-4a14-8838-4ea28cda3012.png"], "columns": 3}, {"type": "gallery", "images": ["https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/60ccfa59-635d-40ab-80c5-687b50fe2d2c.png", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/c01697f5-576f-4160-b02e-62effe077b4d.png", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/1d444737-5ce3-40db-814b-abbb622d409f.png", "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/5a5f07d8-0d1e-4d13-8e96-f89874790fba.png"], "columns": "4"}]
itasha-faqs	Itasha FAQs		t	30	2026-12-01 17:44:18.289+00	[{"text": "Sebenarnya konsepnya sama persis—kendaraan yang dihias stiker karakter anime, manga, atau game. Bedanya cuma di jenis kendaraannya aja:\\nItasha (痛車): Untuk mobil.\\nItansha (痛単車): Untuk sepeda motor.\\nItachari (痛チャリ): Untuk sepeda gowes.", "type": "text", "heading": "Apa bedanya Itasha, Itansha, dan Itachari?"}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/801f9e2c-c4bc-4209-b32b-bc7b6149e270.jpg", "text": "@firefly.r6", "type": "image_text", "heading": "Itasha (痛車)", "position": "left"}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/e3ae7fda-24d0-417a-8135-ef3085c2c5e4.jpg", "text": "@luck_man.id", "type": "image_text", "heading": "Itansha (痛単車)", "position": "right"}, {"alt": "", "url": "https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/page-content/5e172cde-ca50-41f3-8f2e-10949e7454b2.jpg", "text": "@viennar7", "type": "image_text", "heading": "Itachari (痛チャリ)", "position": "left"}, {"text": "Kalau pakai bahan stiker berkualitas (seperti vinyl khusus otomotif) dan dipasang di bengkel wrapping yang berpengalaman, cat asli justru terlindungi dari goresan halus dan sinar UV. Cat biasanya baru berisiko terkelupas kalau kendaraanmu sebelumnya pernah dicat ulang (repaint) dengan kualitas kurang bagus, atau stikernya dibiarkan terlalu lama (di atas 3–5 tahun) sampai lemnya mengeras dan pecah-pecah.", "type": "text", "heading": "Pasang stiker Itasha bikin cat asli kendaraan rusak nggak?"}, {"text": "Aman banget, asalkan kamu tetap memperhatikan aturan warna kendaraan di STNK. Tips paling aman dari anak-anak komunitas: pastikan warna dasar STNK tetap dominan (minimal sekitar 50–60% dari tampilan keseluruhan, atau sesuaikan warna dominan livery dengan warna asli di STNK). Selain itu, pastikan stiker tidak menutupi lampu utama, lampu sein, pelat nomor, atau menghalangi pandangan kaca depan.", "type": "text", "heading": "Aman nggak dipakai harian? Kena tilang polisi nggak soal warna di STNK?"}, {"text": "Nggak ada aturan wajib langsung full wrap! Banyak banget builder yang mulai pelan-pelan sesuai budget dan selera:\\nLevel Pemula: Pasang stiker peeker (karakter mengintip) di kaca atau visor.\\nLevel Menengah (Cutting Wrap): Fokus di bagian kap mesin (hood) atau sisi samping bodi aja.\\nLevel Sultan (Full Wrap): Seluruh bodi kendaraan dibalut desain livery penuh.", "type": "text", "heading": "Harus langsung full wrap, atau boleh mulai dari yang chiki-chiki dulu?"}, {"text": "Biayanya sangat bervariasi tergantung ukuran kendaraan, cakupan desain (side vs full wrap), jenis bahan stiker + laminasi (glossy atau doff), serta biaya jasa desain.\\nItansha: Mulai dari ratusan ribu (untuk partial/decal standar) hingga kisaran 1,5–4 jutaan untuk full wrap dengan bahan premium dan desain custom.\\nItasha: Mulai dari 1–3 jutaan (untuk kap mesin atau sisi samping saja) hingga 7–15 jutaan ke atas untuk full body wrap kualitas tinggi.", "type": "text", "heading": "Berapa sih estimasi biaya bikin Itasha?"}, {"text": "Sangat disarankan untuk menghargai hak cipta ilustrator. Kalau kamu mau pakai fanart dari artis di media sosial/Pixiv, selalu minta izin dulu atau sekalian pesan commission khusus. Selain lebih etis, gambar hasil commission atau official art beresolusi tinggi (HD/Vector) bakal bikin hasil cetak stikermu jauh lebih tajam dan nggak pecah saat dibesarkan ke ukuran bodi mobil atau motor.", "type": "text", "heading": "Boleh pakai gambar dari Google/Pixiv, atau harus bikin ilustrasi sendiri?"}, {"text": "Rata-rata stiker wrapping otomotif yang bagus bisa bertahan 2 sampai 4 tahun, tergantung perawatan. Biar warnanya nggak cepat pudar dan lemnya awet:\\nHindari parkir di bawah terik matahari langsung terlalu sering.\\nCuci secara manual pakai sampo mobil/motor yang lembut—hindari semprotan air bertekanan tinggi (high pressure washer) terlalu dekat ke bagian pinggiran sambungan stiker.\\nHindari penggunaan wax atau obat poles berbahan keras yang bersifat abrasif.", "type": "text", "heading": "Stikernya tahan berapa lama dan gimana cara ngerawatnya?"}, {"text": "Boleh banget! Skena Itasha Indonesia itu ramah buat semua kalangan. Mau kendaraanmu mobil sport, LCGC, motor fairing, sampai skutik harian buat ngantor atau kuliah—selama ada semangat dan kebanggaan buat berkarya, kamu selalu disambut hangat di komunitas.", "type": "text", "heading": "Kendaraan harian/standar boleh ikut gabung komunitas Itasha nggak?"}]
\.


--
-- Data for Name: site_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."site_settings" ("id", "site_name", "site_title", "site_description", "logo_url", "banner_url", "primary_color", "accent_color", "updated_at", "qris_image_url", "bca_account_name", "bca_account_number", "dp_percentage", "full_payment_enabled", "midtrans_enabled") FROM stdin;
1	ITABAKA	Itabaka Pre-Order	Search, Add, Pay, Weeb	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/logo/248ef2ea-573d-42aa-987d-1b6ed139df5e.png	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/banner/a352ee6c-8985-4a07-84ea-9975ed98e6bc.png	#ffffff	#ff0000	2026-11-29 15:51:44.457271+00	https://zzwmrvddaegjybsskmjv.supabase.co/storage/v1/object/public/site-media/qris/36c6f124-c788-4aff-83c5-27d5b13a09e5.png	Fauzi Agung Gumelar	3462518142	50	t	t
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 141, true);


--
-- Name: order_invoice_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."order_invoice_seq"', 74, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict bGC7T02gbS9hkqGVcpwR7Fj6fSaxWxNsm42TaBwDCjmRovOkfNIK8dJ7eKqLYDZ

RESET ALL;
