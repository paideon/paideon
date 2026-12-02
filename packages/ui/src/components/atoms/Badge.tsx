// packages/ui/src/components/atoms/Badge.tsx

'use client';

import { createElement, type ElementType } from 'react';

import { cn } from '../../utilities/cn';

type BadgeStatus =
  'draft' | 'review' | 'published' | 'archived' | 'unread' | 'reviewed';
type BadgeVariant = 'category' | 'status' | 'achievement';

// Discriminated union for better type safety
type BadgeProps =
  | {
      variant: 'category' | 'achievement';
      label: string;
      className?: string;
      as?: ElementType;
      ref?: React.Ref<HTMLElement>;
    }
  | {
      variant: 'status';
      status: BadgeStatus;
      className?: string;
      as?: ElementType;
      ref?: React.Ref<HTMLElement>;
    };

const variantStyles: Record<Exclude<BadgeVariant, 'status'>, string> = {
  category: 'bg-surface-default text-text-muted',
  achievement: 'bg-gold-pale text-gold-active',
};

const statusStyles: Record<BadgeStatus, string> = {
  draft: 'bg-semantic-warning-surface text-semantic-warning-base',
  review: 'bg-semantic-info-surface text-semantic-info-base',
  published: 'bg-semantic-success-surface text-semantic-success-base',
  archived: 'bg-surface-default text-text-muted',
  unread: 'bg-semantic-info-surface text-semantic-info-base',
  reviewed: 'bg-semantic-success-surface text-semantic-success-base',
};

const statusLabels: Record<BadgeStatus, string> = {
  draft: 'Draft',
  review: 'In Review',
  published: 'Published',
  archived: 'Archived',
  unread: 'Unread',
  reviewed: 'Reviewed',
};

const base = `inline-flex items-center px-space-2 py-space-1 rounded-full font-body text-caption 
uppercase tracking-caption leading-none select-none whitespace-nowrap`;

export function Badge(props: BadgeProps) {
  const { variant, className, as: Tag = 'span', ref } = props;

  const colorClass =
    props.variant === 'status'
      ? statusStyles[props.status]
      : variantStyles[props.variant];

  const label =
    props.variant === 'status' ? statusLabels[props.status] : props.label;

  const ariaLabel = props.variant === 'status' ? `Status: ${label}` : undefined;

  return createElement(
    Tag,
    {
      ref,
      'aria-label': ariaLabel,
      'data-variant': variant,
      'data-status': props.variant === 'status' ? props.status : undefined,
      className: cn(base, colorClass, className),
    },
    label,
  );
}
