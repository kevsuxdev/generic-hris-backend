-- CreateTable
CREATE TABLE "Role" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "userId" TEXT,

    CONSTRAINT "Role_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT,
    "email" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employees" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "first_name" TEXT NOT NULL,
    "middle_name" TEXT,
    "last_name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "phone_number" TEXT,
    "alternative_phone_number" TEXT,
    "nationality" TEXT,
    "gender" TEXT,
    "birthdate" TIMESTAMP(3),
    "religion" TEXT,
    "blood_type" TEXT,
    "employment_type" TEXT,
    "employment_status" TEXT,
    "date_hired" TIMESTAMP(3),
    "termination_date" TIMESTAMP(3),
    "photo_url" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employees_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employee_addresses" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "street" TEXT NOT NULL,
    "barangay" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "zip" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employee_addresses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employee_emergency_contacts" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "relationship" TEXT NOT NULL,
    "email" TEXT,
    "phone_number" TEXT NOT NULL,
    "address" TEXT NOT NULL,
    "occupation" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employee_emergency_contacts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employee_socials" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "platform" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employee_socials_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employee_educational_attainment" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "institution_name" TEXT NOT NULL,
    "degree" TEXT,
    "field_of_study" TEXT,
    "start_date" TIMESTAMP(3),
    "end_date" TIMESTAMP(3),
    "is_graduated" BOOLEAN,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employee_educational_attainment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employee_work_experience" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "company_name" TEXT NOT NULL,
    "position" TEXT NOT NULL,
    "start_date" TIMESTAMP(3),
    "end_date" TIMESTAMP(3),
    "is_current" BOOLEAN,
    "remarks" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employee_work_experience_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tbl_employee_documents" (
    "id" TEXT NOT NULL,
    "employee_id" TEXT NOT NULL,
    "document_number" TEXT NOT NULL,
    "document_type" TEXT NOT NULL,
    "document_url" TEXT NOT NULL,
    "remarks" TEXT,
    "issue_date" TIMESTAMP(3),
    "expiry_date" TIMESTAMP(3),
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tbl_employee_documents_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_employee_id_key" ON "User"("employee_id");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "tbl_employees_employee_id_key" ON "tbl_employees"("employee_id");

-- CreateIndex
CREATE UNIQUE INDEX "tbl_employees_email_key" ON "tbl_employees"("email");

-- CreateIndex
CREATE UNIQUE INDEX "tbl_employees_phone_number_key" ON "tbl_employees"("phone_number");

-- CreateIndex
CREATE UNIQUE INDEX "tbl_employees_alternative_phone_number_key" ON "tbl_employees"("alternative_phone_number");

-- AddForeignKey
ALTER TABLE "Role" ADD CONSTRAINT "Role_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "User" ADD CONSTRAINT "User_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tbl_employee_addresses" ADD CONSTRAINT "tbl_employee_addresses_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tbl_employee_emergency_contacts" ADD CONSTRAINT "tbl_employee_emergency_contacts_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tbl_employee_socials" ADD CONSTRAINT "tbl_employee_socials_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tbl_employee_educational_attainment" ADD CONSTRAINT "tbl_employee_educational_attainment_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tbl_employee_work_experience" ADD CONSTRAINT "tbl_employee_work_experience_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tbl_employee_documents" ADD CONSTRAINT "tbl_employee_documents_employee_id_fkey" FOREIGN KEY ("employee_id") REFERENCES "tbl_employees"("employee_id") ON DELETE RESTRICT ON UPDATE CASCADE;
