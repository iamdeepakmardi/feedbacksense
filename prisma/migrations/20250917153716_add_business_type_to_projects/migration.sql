/*
  Warnings:

  - You are about to drop the `export_history` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `export_progress` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `export_templates` table. If the table is not empty, all the data it contains will be lost.
  - Made the column `settings` on table `projects` required. This step will fail if there are existing NULL values in that column.

*/
-- DropForeignKey
ALTER TABLE "public"."categories" DROP CONSTRAINT "categories_project_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."export_history" DROP CONSTRAINT "export_history_project_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."export_history" DROP CONSTRAINT "export_history_user_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."export_progress" DROP CONSTRAINT "export_progress_export_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."export_templates" DROP CONSTRAINT "export_templates_project_id_fkey";

-- DropForeignKey
ALTER TABLE "public"."export_templates" DROP CONSTRAINT "export_templates_user_id_fkey";

-- AlterTable
ALTER TABLE "public"."projects" ADD COLUMN     "archived_at" TIMESTAMPTZ(6),
ADD COLUMN     "business_type" TEXT,
ADD COLUMN     "is_archived" BOOLEAN NOT NULL DEFAULT false,
ALTER COLUMN "settings" SET NOT NULL;

-- DropTable
DROP TABLE "public"."export_history";

-- DropTable
DROP TABLE "public"."export_progress";

-- DropTable
DROP TABLE "public"."export_templates";

-- CreateIndex
CREATE INDEX "categories_user_id_idx" ON "public"."categories"("user_id");

-- CreateIndex
CREATE INDEX "projects_is_archived_idx" ON "public"."projects"("is_archived");

-- AddForeignKey
ALTER TABLE "public"."categories" ADD CONSTRAINT "categories_project_id_fkey" FOREIGN KEY ("project_id") REFERENCES "public"."projects"("id") ON DELETE CASCADE ON UPDATE CASCADE;
