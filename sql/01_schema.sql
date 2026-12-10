BEGIN;

CREATE TABLE "restaurants" (
	"id" SERIAL NOT NULL UNIQUE,
	"name" VARCHAR(255) NOT NULL,
	"latitude" NUMERIC(10, 8) NOT NULL,
	"longitude" NUMERIC(11, 8) NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE "orders" (
	"id" SERIAL NOT NULL UNIQUE,
	"restaurant" INTEGER NOT NULL,
	"courier" INTEGER NOT NULL,
	"customer" INTEGER NOT NULL,
	"price" NUMERIC(10, 2) NOT NULL,
	"fee" NUMERIC(10, 2) NOT NULL,
	"latitude" NUMERIC(10, 8) NOT NULL,
	"longitude" NUMERIC(11, 8) NOT NULL,
	"note" TEXT,
	"order_time" TIMESTAMP NOT NULL,
	"delivery_time" TIMESTAMP,
	"status" VARCHAR(255) NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE "couriers" (
	"id" SERIAL NOT NULL UNIQUE,
	"name" VARCHAR(255) NOT NULL,
	"phone_number" VARCHAR(20) NOT NULL UNIQUE,
	"has_car" BOOLEAN NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE "customers" (
	"id" SERIAL NOT NULL UNIQUE,
	"name" VARCHAR(255) NOT NULL,
	"phone_number" VARCHAR(20) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE "order_review" (
	"order_id" INTEGER NOT NULL UNIQUE,
	"rating" NUMERIC(1, 0) NOT NULL CHECK(rating >= 1 AND rating <= 5),
	"review" TEXT,
	PRIMARY KEY("order_id")
);

CREATE TABLE "courier_review" (
	"order_id" INTEGER NOT NULL UNIQUE,
	"rating" NUMERIC(1, 0) NOT NULL CHECK(rating >= 1 AND rating <= 5),
	"review" TEXT,
	PRIMARY KEY("order_id")
);

CREATE TABLE "restaurant_cuisines" (
	"restaurant" INTEGER NOT NULL,
	"cuisine" INTEGER NOT NULL,
	PRIMARY KEY ("restaurant", "cuisine")
);

CREATE TABLE "cuisine_types" (
	"id" SERIAL NOT NULL UNIQUE,
	"name" VARCHAR(255) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

ALTER TABLE "orders"
ADD FOREIGN KEY("restaurant") REFERENCES "restaurants"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE "orders"
ADD FOREIGN KEY("courier") REFERENCES "couriers"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE "orders"
ADD FOREIGN KEY("customer") REFERENCES "customers"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE "restaurant_cuisines"
ADD FOREIGN KEY("restaurant") REFERENCES "restaurants"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE "restaurant_cuisines"
ADD FOREIGN KEY("cuisine") REFERENCES "cuisine_types"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE "order_review"
ADD FOREIGN KEY("order_id") REFERENCES "orders"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE "courier_review"
ADD FOREIGN KEY("order_id") REFERENCES "orders"("id")
ON UPDATE CASCADE ON DELETE RESTRICT;

COMMIT;