BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "listeninghistory" DROP COLUMN "genre";

--
-- MIGRATION VERSION FOR superbuds
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('superbuds', '20250401215956532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20250401215956532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
