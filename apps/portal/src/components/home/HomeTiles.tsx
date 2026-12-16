import Link from 'next/link';

import type { HomeTile } from '@/lib/nav';

// Tint follows the module the tile leads to.
function tintFor(href: string) {
  if (href.startsWith('/people')) return 'bg-[var(--tint-people)]';
  if (href.startsWith('/library')) return 'bg-[var(--tint-services)]';
  return 'bg-[var(--tint-management)]';
}

// The shortcut cards on /home. What appears comes from navFor(user).tiles.
export function HomeTiles({
  tiles,
  label = 'Your tools',
}: {
  tiles: HomeTile[];
  label?: string;
}) {
  return (
    <nav aria-label={label}>
      <ul className="m-space-0 grid list-none gap-space-3 p-space-0 sm:grid-cols-2">
        {tiles.map((tile) => (
          <li key={tile.href}>
            <Link
              href={tile.href}
              className={`flex h-full flex-col gap-space-1 rounded-md border border-transparent p-space-4 transition-colors duration-fast hover:border-gold-base focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-gold-base ${tintFor(tile.href)}`}
            >
              <span className="font-body text-body font-semibold text-text-primary">
                {tile.label}
              </span>
              <span className="font-body text-body-sm text-text-primary">
                {tile.description}
              </span>
            </Link>
          </li>
        ))}
      </ul>
    </nav>
  );
}
