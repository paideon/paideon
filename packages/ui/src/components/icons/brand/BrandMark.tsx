import { cn } from '../../../utilities/cn';

const SIZES = {
  sm: 'w-12',
  md: 'w-16',
  lg: 'w-24',
  xl: 'w-32',
} as const;

type Props = {
  /** Fixed width. Leave out to fill the width of the parent. */
  size?: keyof typeof SIZES;
  className?: string;
};

// A plain Paideon mark for the places a school crest would go. A school's own
// crest is a setting of that school, so it is not part of the shared UI.
export function BrandMark({ size, className }: Props) {
  return (
    <svg
      viewBox="0 0 100 100"
      role="img"
      aria-label="Paideon"
      className={cn(
        'block h-auto text-gold-base',
        size ? SIZES[size] : 'w-full',
        className,
      )}
    >
      <circle
        cx="50"
        cy="50"
        r="46"
        fill="none"
        stroke="currentColor"
        strokeWidth="4"
      />
      <text
        x="50"
        y="52"
        textAnchor="middle"
        dominantBaseline="central"
        fontFamily="Georgia, serif"
        fontSize="54"
        fontWeight="600"
        fill="currentColor"
      >
        P
      </text>
    </svg>
  );
}

BrandMark.displayName = 'BrandMark';
