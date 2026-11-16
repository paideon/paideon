import {
  CanActivate,
  ExecutionContext,
  ForbiddenException,
  Injectable,
} from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import type { CapabilityEnumData } from '@paideon/contracts';
import { AccessService } from './access.service';
import { REQUIRED_CAPABILITIES_KEY } from './require-capability.decorator';
import { holds } from './scope';

// Runs after JwtAuthGuard. Works out what the person may do (their roles and
// grants), keeps it on the request for the handler (see @Grants()), and
// refuses the request unless one of the capabilities named by
// @RequireCapability() is held.
//
// A route nobody labelled is refused: forgetting a label must never leave a
// route open. Everyone signed in holds the Reader role, so "anyone who is
// signed in" is spelled @RequireCapability('library.own.read') and so on.
@Injectable()
export class CapabilityGuard implements CanActivate {
  constructor(
    private readonly reflector: Reflector,
    private readonly access: AccessService,
  ) {}

  async canActivate(context: ExecutionContext): Promise<boolean> {
    const required = this.reflector.getAllAndOverride<
      CapabilityEnumData[] | undefined
    >(REQUIRED_CAPABILITIES_KEY, [context.getHandler(), context.getClass()]);

    const request = context.switchToHttp().getRequest();
    const user = request.user as
      { sub?: string; schoolId?: string; kind?: string } | undefined;
    if (!user?.sub || !user.schoolId || !user.kind) {
      throw new ForbiddenException('Not signed in.');
    }

    const grants = await this.access.capabilitiesFor({
      sub: user.sub,
      schoolId: user.schoolId,
      kind: user.kind as never,
    });
    request.grants = grants;

    if (required && required.some((capability) => holds(grants, capability))) {
      return true;
    }
    throw new ForbiddenException({
      statusCode: 403,
      message: 'You do not have access to this.',
      code: 'MISSING_CAPABILITY',
    });
  }
}
