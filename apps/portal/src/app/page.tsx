import { BrandMark, Heading, InlineLink, Text } from '@paideon/ui';

import { LandingAction } from '@/components/common/LandingAction';
import { ROUTES } from '@/lib/routes';

export const metadata = { title: 'Paideon' };

// Public landing page. Anyone can see it; someone who is already signed in
// can continue to /home from the landing action.

export default function LandingPage() {
  const schoolName =
    process.env.NEXT_PUBLIC_PAIDEON_SCHOOL_NAME ?? 'Paideon School';

  return (
    <main className="flex min-h-screen flex-col items-center justify-between bg-surface-canopy p-space-6">
      <div className="flex flex-1 flex-col items-center justify-center gap-space-6 text-center">
        <div className="w-40">
          <BrandMark />
        </div>
        <div className="flex flex-col gap-space-2">
          <Heading as="h1" level="h1">
            Paideon
          </Heading>
          <Text color="muted">{schoolName}</Text>
        </div>
        <Text className="max-w-prose">
          Your school&apos;s records, library and everyday tools in one place.
        </Text>
        <LandingAction />
      </div>

      <footer>
        <Text variant="body-sm" color="muted">
          <InlineLink href={ROUTES.privacy}>Privacy notice</InlineLink>
        </Text>
      </footer>
    </main>
  );
}
