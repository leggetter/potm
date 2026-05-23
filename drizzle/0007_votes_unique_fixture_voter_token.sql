-- Prevent accidental double votes: enforce one vote per (fixture, voter_token).
-- Remove any pre-existing duplicates first (keep the earliest by id), then add the index.
DELETE FROM `votes`
WHERE `id` NOT IN (
  SELECT MIN(`id`) FROM `votes` GROUP BY `fixture_id`, `voter_token`
);
--> statement-breakpoint
CREATE UNIQUE INDEX IF NOT EXISTS `votes_fixture_voter_token_unique` ON `votes` (`fixture_id`,`voter_token`);
