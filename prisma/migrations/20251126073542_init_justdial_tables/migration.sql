-- CreateTable
CREATE TABLE "cities_tbl" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "cities_tbl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "businesscategories_tbl" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "businesscategories_tbl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "businesses_tbl" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "address" TEXT,
    "cityId" INTEGER NOT NULL,
    "categoryId" INTEGER NOT NULL,

    CONSTRAINT "businesses_tbl_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "cities_tbl_name_key" ON "cities_tbl"("name");

-- CreateIndex
CREATE UNIQUE INDEX "businesscategories_tbl_name_key" ON "businesscategories_tbl"("name");

-- AddForeignKey
ALTER TABLE "businesses_tbl" ADD CONSTRAINT "businesses_tbl_cityId_fkey" FOREIGN KEY ("cityId") REFERENCES "cities_tbl"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "businesses_tbl" ADD CONSTRAINT "businesses_tbl_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "businesscategories_tbl"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
