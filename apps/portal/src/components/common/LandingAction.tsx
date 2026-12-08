'use client';

import { useEffect, useState } from 'react';
import { ButtonLink } from '@paideon/ui';

import { fetchCurrentUser } from '@/lib/api';
import { ROUTES } from '@/lib/routes';

export function LandingAction() {
  const [signedIn, setSignedIn] = useState(false);

  useEffect(() => {
    let active = true;
    fetchCurrentUser({ redirectOnAuthFailure: false })
      .then(() => {
        if (active) setSignedIn(true);
      })
      .catch(() => undefined);
    return () => {
      active = false;
    };
  }, []);

  return (
    <ButtonLink href={signedIn ? ROUTES.home : ROUTES.login} size="lg">
      {signedIn ? 'Go to home' : 'Sign in'}
    </ButtonLink>
  );
}
