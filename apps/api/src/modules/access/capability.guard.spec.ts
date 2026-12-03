import 'reflect-metadata';
import { ForbiddenException, type ExecutionContext } from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { CapabilityGuard } from './capability.guard';
import { RequireCapability } from './require-capability.decorator';

class Routes {
  @RequireCapability('library.lend')
  desk() {
    return 'desk';
  }

  @RequireCapability('library.report.view', 'library.lend')
  either() {
    return 'either';
  }

  unlabelled() {
    return 'open?';
  }
}

const contextFor = (handler: () => string, user?: object) => {
  const request: { user?: object; grants?: unknown } = { user };
  const context = {
    getHandler: () => handler,
    getClass: () => Routes,
    switchToHttp: () => ({ getRequest: () => request }),
  } as unknown as ExecutionContext;
  return { context, request };
};

const person = { sub: 'u1', schoolId: 's1', kind: 'STUDENT' };

function guardFor(held: { capability: string; scope: string }[]) {
  const access = { capabilitiesFor: jest.fn().mockResolvedValue(held) };
  return {
    guard: new CapabilityGuard(new Reflector(), access as never),
    access,
  };
}

describe('CapabilityGuard', () => {
  const routes = new Routes();

  it('lets in a person who holds the capability', async () => {
    const { guard } = guardFor([
      { capability: 'library.lend', scope: 'SCHOOL' },
    ]);
    const { context } = contextFor(routes.desk, person);
    await expect(guard.canActivate(context)).resolves.toBe(true);
  });

  it('keeps what the person may do on the request for the handler', async () => {
    const held = [{ capability: 'library.lend', scope: 'SCHOOL' }];
    const { guard, access } = guardFor(held);
    const { context, request } = contextFor(routes.desk, person);
    await guard.canActivate(context);
    expect(request.grants).toBe(held);
    expect(access.capabilitiesFor).toHaveBeenCalledWith({
      sub: 'u1',
      schoolId: 's1',
      kind: 'STUDENT',
    });
  });

  it('refuses a person who does not', async () => {
    const { guard } = guardFor([
      { capability: 'library.catalog.search', scope: 'SCHOOL' },
    ]);
    const { context } = contextFor(routes.desk, person);
    await expect(guard.canActivate(context)).rejects.toBeInstanceOf(
      ForbiddenException,
    );
  });

  it('accepts any one of several capabilities', async () => {
    const { guard } = guardFor([
      { capability: 'library.lend', scope: 'SCHOOL' },
    ]);
    const { context } = contextFor(routes.either, person);
    await expect(guard.canActivate(context)).resolves.toBe(true);
  });

  it('fails closed on a route nobody labelled', async () => {
    const { guard } = guardFor([
      { capability: 'library.lend', scope: 'SCHOOL' },
    ]);
    const { context } = contextFor(routes.unlabelled, person);
    await expect(guard.canActivate(context)).rejects.toBeInstanceOf(
      ForbiddenException,
    );
  });

  it('refuses a request with no signed-in person', async () => {
    const { guard } = guardFor([
      { capability: 'library.lend', scope: 'SCHOOL' },
    ]);
    const { context } = contextFor(routes.desk);
    await expect(guard.canActivate(context)).rejects.toBeInstanceOf(
      ForbiddenException,
    );
  });
});
