BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "itinerary" (
    "id" bigserial PRIMARY KEY,
    "tripId" bigint NOT NULL,
    "userId" uuid NOT NULL,
    "version" bigint NOT NULL DEFAULT 1,
    "summary" text NOT NULL,
    "days" json NOT NULL,
    "aiProviderUsed" text NOT NULL,
    "promptUsed" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "itinerary_trip_idx" ON "itinerary" USING btree ("tripId");
CREATE INDEX "itinerary_user_idx" ON "itinerary" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "preference" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "preferredStyles" json NOT NULL,
    "favoriteInterests" json NOT NULL,
    "defaultPace" text NOT NULL DEFAULT 'moderate'::text,
    "defaultBudgetPerDayInr" double precision NOT NULL DEFAULT 3500.0,
    "dietaryRestrictions" json NOT NULL,
    "mobilityConcerns" text,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "preference_user_idx" ON "preference" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "saved_place" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "tripId" bigint,
    "name" text NOT NULL,
    "destination" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "durationMinutes" bigint,
    "costDisplay" text,
    "imageUrl" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "saved_place_user_idx" ON "saved_place" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "trip" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "destination" text NOT NULL,
    "startDate" timestamp without time zone NOT NULL,
    "endDate" timestamp without time zone NOT NULL,
    "durationDays" bigint NOT NULL,
    "travelStyle" text NOT NULL,
    "interests" json NOT NULL,
    "groupSize" bigint NOT NULL,
    "pace" text NOT NULL,
    "budgetPerDayInr" double precision NOT NULL,
    "totalEstimatedCost" double precision NOT NULL,
    "dietaryRestrictions" json NOT NULL,
    "mobilityConcerns" text,
    "additionalNotes" text,
    "imageUrl" text,
    "status" text NOT NULL DEFAULT 'planned'::text,
    "shareToken" text,
    "isPublic" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "trip_user_idx" ON "trip" USING btree ("userId");
CREATE UNIQUE INDEX "trip_share_token_idx" ON "trip" USING btree ("shareToken");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "trip_history" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "tripId" bigint,
    "action" text NOT NULL,
    "title" text NOT NULL,
    "details" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "trip_history_user_idx" ON "trip_history" USING btree ("userId");
CREATE INDEX "trip_history_trip_idx" ON "trip_history" USING btree ("tripId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "itinerary"
    ADD CONSTRAINT "itinerary_fk_0"
    FOREIGN KEY("tripId")
    REFERENCES "trip"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR travel_planner
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('travel_planner', '20261215093753822', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261215093753822', "timestamp" = now();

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
