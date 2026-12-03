'use client';
import type { ReactNode } from 'react';
import { RequireCapability } from '@/components/common/RequireCapability';
export default function Layout({ children }: { children: ReactNode }) {
  return (
    <RequireCapability capability="library.settings.manage">
      {children}
    </RequireCapability>
  );
}
