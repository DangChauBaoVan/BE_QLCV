-- CreateEnum
CREATE TYPE "PawnTicketStatus" AS ENUM ('DANG_CAM', 'DA_CHUOC', 'QUA_HAN');

-- CreateTable
CREATE TABLE "PawnTicket" (
    "id" TEXT NOT NULL,
    "ticketNo" TEXT NOT NULL,
    "customerId" TEXT NOT NULL,
    "loanAmount" DECIMAL(12,2) NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "dueDate" TIMESTAMP(3) NOT NULL,
    "redemptionDate" TIMESTAMP(3),
    "status" "PawnTicketStatus" NOT NULL,
    "note" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PawnTicket_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Customer" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "cccd" TEXT,
    "address" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Customer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LoanExtension" (
    "id" TEXT NOT NULL,
    "pawnTicketId" TEXT NOT NULL,
    "amount" DECIMAL(12,2) NOT NULL,
    "takenAt" TIMESTAMP(3) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LoanExtension_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "PawnTicket_ticketNo_key" ON "PawnTicket"("ticketNo");

-- AddForeignKey
ALTER TABLE "PawnTicket" ADD CONSTRAINT "PawnTicket_customerId_fkey" FOREIGN KEY ("customerId") REFERENCES "Customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LoanExtension" ADD CONSTRAINT "LoanExtension_pawnTicketId_fkey" FOREIGN KEY ("pawnTicketId") REFERENCES "PawnTicket"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
