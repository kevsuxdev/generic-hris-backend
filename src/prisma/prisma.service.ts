import { Module } from '@nestjs/common';
import { PrismaService } from './prisma.module';

@Module({
  exports: [PrismaService],
  providers: [PrismaService],
})
export class PrismaModule {}
