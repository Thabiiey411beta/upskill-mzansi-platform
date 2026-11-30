-- Careers24 scrape output — INSERTs for public.jobs.
-- Run in the Supabase SQL Editor AFTER applying
-- supabase/migrations/20261126_add_job_source_url.sql (adds the source_url column).
-- Idempotent-ish: re-running inserts duplicates (no dedupe key) — check for
-- existing rows first; the scraper already dedupes against the live table.
-- Every row links back to its Careers24 advert via source_url.
-- Run date: Mon 2026-11-30. 3 new jobs (job-074–076).
-- Link re-verification this run: all 30 stored source_urls MATCH (0 mismatch/expired/blocked).
-- EXCLUDED as body mismatches (do NOT insert): Mid-Level MS SQL DBA 2396428
-- (body = AI Data Analytics Internal Auditor) and Diesel Mechanic 2393696
-- (body = Code 14 truck driver) — same two as 2026-11-29.
-- EXCLUDED as repost: Production Manager 2391194 (Dynamic Outsourced Solutions,
-- Limpopo) — same employer/title/posted date as the live Production Manager
-- Modimolle 2391191; same call as 2026-11-29.
-- Salary convention: salary_min/salary_max are NOT NULL in the DB, so
-- "Market Related" / no salary is stored as 0/0 and renders "Salary on application".
-- Electrician - Durban lists R1 000.00 Per Month, stored as 12000/12000 annual (quoted exactly as listed).
--
INSERT INTO public.jobs (title, company, location, province, type, salary_min, salary_max, currency, sector, description, requirements, is_active, source_url) VALUES ('Clinical Facilitator', 'MSP Staffing (PTY) LTD', 'Cape Town', 'Western Cape', 'Full-time', 0, 0, 'ZAR', 'Healthcare', 'An experienced Clinical Facilitator is needed to support the ongoing development of nursing staff in a private healthcare environment in Cape Town''s Southern Suburbs, through mentorship and training.', ARRAY['Registered nursing qualification', 'Clinical training or facilitation experience', 'Mentorship and staff development skills'], true, 'https://www.careers24.com/jobs/adverts/2392181-clinical-facilitator-cape-town/');
INSERT INTO public.jobs (title, company, location, province, type, salary_min, salary_max, currency, sector, description, requirements, is_active, source_url) VALUES ('Registered Nurse Theatre', 'MSP Staffing (PTY) LTD', 'Cape Town', 'Western Cape', 'Full-time', 0, 0, 'ZAR', 'Healthcare', 'A theatre-trained Registered Nurse is wanted for a busy surgical environment, suited to a clinically confident nurse with strong scrub experience, particularly in General Surgery.', ARRAY['Registered nursing qualification', 'Theatre nursing experience', 'Scrub experience in General Surgery'], true, 'https://www.careers24.com/jobs/adverts/2390526-registered-nurse-theatre-cape-town/');
INSERT INTO public.jobs (title, company, location, province, type, salary_min, salary_max, currency, sector, description, requirements, is_active, source_url) VALUES ('Electrician - Durban', 'Recruitment Legends', 'Durban', 'KwaZulu-Natal', 'Full-time', 12000, 12000, 'ZAR', 'Construction & Engineering', 'A Trade Tested Electrician with FMCG experience is needed in Durban to install, repair and maintain electrical systems, machinery and equipment.', ARRAY['Trade-tested Electrician', 'FMCG experience', 'Electrical installation and maintenance experience'], true, 'https://www.careers24.com/jobs/adverts/2392418-electrician-durban-durban/');
