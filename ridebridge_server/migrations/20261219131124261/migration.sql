BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_matches" (
    "id" bigserial PRIMARY KEY,
    "rideAId" bigint NOT NULL,
    "rideBId" bigint NOT NULL,
    "overlapPercent" double precision NOT NULL,
    "matchScore" double precision NOT NULL,
    "status" text NOT NULL,
    "fareTotal" double precision,
    "fareShareA" double precision,
    "fareShareB" double precision,
    "tollAmount" double precision,
    "detourKm" double precision,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_users" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "phone" text NOT NULL,
    "email" text NOT NULL,
    "upiId" text,
    "reliabilityScore" double precision NOT NULL,
    "totalRides" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "rides" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "pickupLat" double precision NOT NULL,
    "pickupLng" double precision NOT NULL,
    "pickupAddress" text NOT NULL,
    "dropLat" double precision NOT NULL,
    "dropLng" double precision NOT NULL,
    "dropAddress" text NOT NULL,
    "rideType" text NOT NULL,
    "role" text NOT NULL,
    "availableSeats" bigint,
    "departureTime" timestamp without time zone NOT NULL,
    "flexMinutes" bigint NOT NULL,
    "isRecurring" boolean NOT NULL,
    "recurringDays" text,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR ridebridge
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ridebridge', '20261219131124261', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219131124261', "timestamp" = now();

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
