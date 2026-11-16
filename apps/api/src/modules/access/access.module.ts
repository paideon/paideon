import { Global, Module } from '@nestjs/common';
import { AccessController } from './access.controller';
import { AccessService } from './access.service';
import { CapabilityGuard } from './capability.guard';

@Global()
@Module({
  controllers: [AccessController],
  providers: [AccessService, CapabilityGuard],
  exports: [AccessService, CapabilityGuard],
})
export class AccessModule {}
