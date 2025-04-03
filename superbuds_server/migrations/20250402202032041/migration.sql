BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "friends" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "friends" (
    "id" bigserial PRIMARY KEY,
    "friendId" bigint NOT NULL,
    "friend2Id" bigint NOT NULL,
    "areFriends" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "friend_unique_idx" ON "friends" USING btree ("friendId", "friend2Id");
CREATE UNIQUE INDEX "friend2_unique_idx" ON "friends" USING btree ("friend2Id", "friendId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "listeninghistory" ADD COLUMN "imageUri" text;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "friends"
    ADD CONSTRAINT "friends_fk_0"
    FOREIGN KEY("friendId")
    REFERENCES "supermembers"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "friends"
    ADD CONSTRAINT "friends_fk_1"
    FOREIGN KEY("friend2Id")
    REFERENCES "supermembers"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR superbuds
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('superbuds', '20250402202032041', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20250402202032041', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
