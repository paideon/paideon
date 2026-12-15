'use client';

import { usePathname } from 'next/navigation';
import Link from 'next/link';
import { type ReactNode, useEffect, useState } from 'react';

import { cn } from '../../utilities/cn';
import { Icon } from '../icons/Icon';
import { Drawer } from '../overlays/Drawer';
import type { SidebarItem } from './Sidebar';
import { Topbar } from './Topbar';

const COLLAPSE_KEY = 'paideon-sidebar';

const tabClass =
  'flex min-h-[56px] flex-1 flex-col items-center justify-center gap-space-1 font-body text-body-sm focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-gold-base';

export interface AppShellProps {
  /**
   * The navigation. Rendered twice by design: fixed on the left from `lg`
   * up, and inside a Drawer on phones. It receives `onNavigate` so the
   * drawer can close itself when a link is chosen.
   */
  sidebar: (props: {
    onNavigate?: () => void;
    collapsed?: boolean;
  }) => ReactNode;
  /** Main destinations for the phone bottom bar; "Menu" is added. */
  bottomNav?: SidebarItem[];
  topbarStart?: ReactNode;
  topbarEnd?: ReactNode;
  children: ReactNode;
}

export function AppShell({
  sidebar,
  topbarStart,
  topbarEnd,
  bottomNav = [],
  children,
}: AppShellProps) {
  const [collapsed, setCollapsed] = useState(false);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const pathname = usePathname();

  // Close the drawer after any navigation (including back/forward).
  useEffect(() => {
    setDrawerOpen(false);
  }, [pathname]);

  // Restore the sidebar choice. Storage can be unavailable (private mode).
  useEffect(() => {
    try {
      setCollapsed(localStorage.getItem(COLLAPSE_KEY) === 'collapsed');
    } catch {
      // keep the default
    }
  }, []);

  const toggleCollapsed = () => {
    const next = !collapsed;
    setCollapsed(next);
    try {
      localStorage.setItem(COLLAPSE_KEY, next ? 'collapsed' : 'open');
    } catch {
      // the choice lasts for this visit only
    }
  };

  // Escape closes the drawer.
  useEffect(() => {
    if (!drawerOpen) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setDrawerOpen(false);
    };
    document.addEventListener('keydown', onKey);
    return () => document.removeEventListener('keydown', onKey);
  }, [drawerOpen]);

  return (
    <div className="flex min-h-screen bg-surface-default">
      <a
        href="#main-content"
        className="sr-only focus:not-sr-only focus:fixed focus:left-space-4 focus:top-space-4 focus:z-toast focus:rounded-sm focus:bg-green-base focus:px-space-4 focus:py-space-2 focus:text-text-inverse"
      >
        Skip to content
      </a>

      <aside
        className={cn(
          'sticky top-0 hidden h-screen shrink-0 border-r border-border-light lg:block print:hidden',
          collapsed ? 'w-[5rem]' : 'w-64',
        )}
      >
        {sidebar({ collapsed })}
      </aside>

      {/* The Drawer always mounts its panel, even when closed, so only fill
          it while open: otherwise the nav would exist twice for screen
          readers and the closed panel could still take focus. */}
      <Drawer
        isOpen={drawerOpen}
        onClose={() => setDrawerOpen(false)}
        size="sm"
        className="lg:hidden"
      >
        {drawerOpen
          ? sidebar({ onNavigate: () => setDrawerOpen(false) })
          : null}
      </Drawer>

      <div className="flex min-w-0 flex-1 flex-col">
        <Topbar
          onMenuClick={() => setDrawerOpen(true)}
          collapsed={collapsed}
          onToggleCollapse={toggleCollapsed}
          start={topbarStart}
          end={topbarEnd}
        />
        <main
          id="main-content"
          className="flex-1 pb-[calc(56px+env(safe-area-inset-bottom))] lg:pb-0"
        >
          {children}
        </main>
      </div>

      {bottomNav.length > 0 && (
        <nav
          aria-label="Quick navigation"
          className="fixed inset-x-0 bottom-0 z-raised flex border-t border-border-light bg-surface-elevated pb-[env(safe-area-inset-bottom)] lg:hidden print:hidden"
        >
          {bottomNav.map((item) => {
            const active =
              pathname === item.href || pathname.startsWith(`${item.href}/`);
            return (
              <Link
                key={item.id}
                href={item.href}
                aria-current={active ? 'page' : undefined}
                className={cn(
                  tabClass,
                  active
                    ? 'font-semibold text-text-primary'
                    : 'text-text-muted',
                )}
              >
                {item.icon && (
                  <Icon name={item.icon} size="sm" aria-hidden="true" />
                )}
                {item.label}
              </Link>
            );
          })}
          <button
            type="button"
            onClick={() => setDrawerOpen(true)}
            className={cn(tabClass, 'bg-transparent text-text-muted')}
          >
            <Icon name="menu" size="sm" aria-hidden="true" />
            Menu
          </button>
        </nav>
      )}
    </div>
  );
}

AppShell.displayName = 'AppShell';
