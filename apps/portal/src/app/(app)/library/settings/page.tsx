'use client';

import { useEffect, useState } from 'react';
import {
  LibrarySettingsSchema,
  type LibrarySettingsData,
} from '@paideon/contracts';
import { apiFetch } from '@/lib/api';

export default function LibrarySettingsPage() {
  const [settings, setSettings] = useState<LibrarySettingsData | null>(null);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');

  useEffect(() => {
    apiFetch<unknown>('/library/settings')
      .then((body) => setSettings(LibrarySettingsSchema.parse(body)))
      .catch((cause) =>
        setError(
          cause instanceof Error ? cause.message : 'Unable to load settings.',
        ),
      );
  }, []);

  async function save() {
    if (!settings) return;
    const parsed = LibrarySettingsSchema.safeParse(settings);
    if (!parsed.success) {
      setError(parsed.error.issues[0]?.message ?? 'Check settings.');
      return;
    }
    try {
      const saved = await apiFetch<unknown>('/library/settings', {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(parsed.data),
      });
      setSettings(LibrarySettingsSchema.parse(saved));
      setNotice('Library settings saved.');
    } catch (cause) {
      setError(
        cause instanceof Error ? cause.message : 'Unable to save settings.',
      );
    }
  }

  if (!settings) return <div className="p-6">{error || 'Loading...'}</div>;
  const field = (key: keyof LibrarySettingsData, label: string) => (
    <label className="flex flex-col gap-1 text-sm">
      {label}
      <input
        className="rounded border p-2"
        type="number"
        value={String(settings[key])}
        onChange={(event) =>
          setSettings({ ...settings, [key]: Number(event.target.value) })
        }
      />
    </label>
  );
  return (
    <div className="mx-auto max-w-3xl p-6">
      <h1 className="text-2xl font-bold">Library settings</h1>
      {error && (
        <p role="alert" className="mt-3 text-semantic-error-base">
          {error}
        </p>
      )}
      {notice && (
        <p role="status" className="mt-3 text-semantic-success-base">
          {notice}
        </p>
      )}
      <div className="mt-6 grid gap-4 sm:grid-cols-2">
        {field('studentLoanLimit', 'Student loan limit')}
        {field('staffLoanLimit', 'Staff loan limit')}
        {field('loanLengthDays', 'Loan length (days)')}
        {field('renewalLimit', 'Renewal limit')}
        {field('holdSchoolDays', 'Reservation hold (school days)')}
        {field('reservationLimit', 'Active reservations')}
        {field('fineDailyAmount', 'Daily fine (Rs)')}
        {field('fineGraceDays', 'Fine grace days')}
        {field('fineMaximumPerLoan', 'Maximum fine (Rs)')}
        <label className="sm:col-span-2">
          <input
            type="checkbox"
            checked={settings.overdueStopsBorrowing}
            onChange={(event) =>
              setSettings({
                ...settings,
                overdueStopsBorrowing: event.target.checked,
              })
            }
          />{' '}
          Stop borrowing when overdue
        </label>
        <label className="sm:col-span-2">
          <input
            type="checkbox"
            checked={settings.finesEnabled}
            onChange={(event) =>
              setSettings({ ...settings, finesEnabled: event.target.checked })
            }
          />{' '}
          Enable fines
        </label>
        <button
          className="rounded bg-green-base px-4 py-2 text-text-inverse sm:col-span-2"
          type="button"
          onClick={() => void save()}
        >
          Save settings
        </button>
      </div>
    </div>
  );
}
