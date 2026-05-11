-- CreateEnum
CREATE TYPE "Severity" AS ENUM ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL');

-- CreateEnum
CREATE TYPE "Source" AS ENUM ('INPE', 'COMMUNITY', 'NASA');

-- CreateEnum
CREATE TYPE "Role" AS ENUM ('COMMUNITY', 'BRIGADE', 'IBAMA', 'ADMIN');

-- CreateTable
CREATE TABLE "fire_alerts" (
    "id" SERIAL NOT NULL,
    "inpe_id" TEXT,
    "lat" DECIMAL(10,6) NOT NULL,
    "lon" DECIMAL(10,6) NOT NULL,
    "bioma" TEXT,
    "municipio" TEXT,
    "estado" CHAR(2),
    "data_hora" TIMESTAMP(3) NOT NULL,
    "satelite" TEXT,
    "frp" DECIMAL(8,2),
    "severity" "Severity" NOT NULL DEFAULT 'MEDIUM',
    "source" "Source" NOT NULL,
    "ai_analysis" JSONB,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "fire_alerts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "community_reports" (
    "id" SERIAL NOT NULL,
    "user_id" INTEGER NOT NULL,
    "lat" DECIMAL(10,6) NOT NULL,
    "lon" DECIMAL(10,6) NOT NULL,
    "description" TEXT NOT NULL,
    "media_urls" TEXT[],
    "severity" "Severity",
    "verified" BOOLEAN NOT NULL DEFAULT false,
    "alert_id" INTEGER,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "community_reports_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "phone" TEXT,
    "role" "Role" NOT NULL DEFAULT 'COMMUNITY',
    "lat" DECIMAL(10,6),
    "lon" DECIMAL(10,6),
    "notify_radius_km" INTEGER NOT NULL DEFAULT 50,
    "password_hash" TEXT NOT NULL,
    "push_subscription" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "fire_alerts_inpe_id_key" ON "fire_alerts"("inpe_id");

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- AddForeignKey
ALTER TABLE "community_reports" ADD CONSTRAINT "community_reports_alert_id_fkey" FOREIGN KEY ("alert_id") REFERENCES "fire_alerts"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "community_reports" ADD CONSTRAINT "community_reports_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
