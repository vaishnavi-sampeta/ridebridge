BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "driver_profiles" ADD COLUMN "rcNumber" text;
ALTER TABLE "driver_profiles" ADD COLUMN "verified" boolean NOT NULL DEFAULT false;
ALTER TABLE "driver_profiles" ADD COLUMN "verifiedAt" timestamp without time zone;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_ratings" (
    "id" bigserial PRIMARY KEY,
    "driverUserId" bigint NOT NULL,
    "passengerUserId" bigint NOT NULL,
    "stars" bigint NOT NULL,
    "comment" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ix_ride_ratings_driver" ON "ride_ratings" USING btree ("driverUserId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "ride_users" ADD COLUMN "emergencyContact" text;
ALTER TABLE "ride_users" ADD COLUMN "photoUrl" text;
ALTER TABLE "ride_users" ADD COLUMN "collegeCompanyId" text;

--
-- MIGRATION VERSION FOR ridebridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ridebridge', '20261220000208871', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220000208871', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
