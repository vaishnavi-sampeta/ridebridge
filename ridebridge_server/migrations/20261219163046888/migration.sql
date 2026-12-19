BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "driver_profiles" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "licenceNumber" text NOT NULL,
    "licencePhoto" text,
    "vehicleModel" text NOT NULL,
    "vehicleNumber" text NOT NULL,
    "seatsAvailable" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION ALTER TABLE
--
ALTER TABLE "ride_users" ADD COLUMN "authUserId" text;
ALTER TABLE "ride_users" ADD COLUMN "role" text;
ALTER TABLE "ride_users" ALTER COLUMN "email" DROP NOT NULL;

--
-- MIGRATION VERSION FOR ridebridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ridebridge', '20261219163046888', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219163046888', "timestamp" = now();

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
