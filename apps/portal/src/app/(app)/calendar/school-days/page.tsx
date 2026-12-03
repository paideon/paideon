'use client';

import { useEffect, useState } from 'react';
import { SchoolDaysSchema } from '@paideon/contracts';
import { apiFetch } from '@/lib/api';

export default function SchoolDaysPage() {
  const [data, setData] = useState<{
    weeklyDays: number[];
    dates: Array<{ id: string; date: string; name: string; kind: string }>;
  } | null>(null);
  const [error, setError] = useState('');
  const [date, setDate] = useState('');
  const [name, setName] = useState('');
  useEffect(() => {
    reload().catch((cause) =>
      setError(
        cause instanceof Error ? cause.message : 'Unable to load school days.',
      ),
    );
  }, []);
  async function reload() {
    const body = await apiFetch<unknown>('/calendar/school-days');
    setData(SchoolDaysSchema.parse(body) as typeof data);
  }
  async function add(kind: 'CLOSED' | 'EXTRA_SCHOOL_DAY') {
    try {
      await apiFetch('/calendar/school-days/dates', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          date,
          kind,
          name,
          wholeSchool: true,
          grades: [],
          classIds: [],
        }),
      });
      setDate('');
      setName('');
      await reload();
    } catch (cause) {
      setError(cause instanceof Error ? cause.message : 'Unable to add date.');
    }
  }
  return (
    <div className="mx-auto max-w-4xl p-6">
      <h1 className="text-2xl font-bold">School days</h1>
      {error && (
        <p role="alert" className="mt-3 text-semantic-error-base">
          {error}
        </p>
      )}
      {data && (
        <>
          <p className="mt-4">
            Weekly days: {(data.weeklyDays || []).join(', ')}
          </p>
          <div className="mt-4 flex gap-2">
            <input
              className="rounded border p-2"
              type="date"
              value={date}
              onChange={(e) => setDate(e.target.value)}
            />
            <input
              className="rounded border p-2"
              placeholder="Name"
              value={name}
              onChange={(e) => setName(e.target.value)}
            />
            <button
              className="rounded border px-3"
              type="button"
              onClick={() => void add('CLOSED')}
            >
              Add holiday
            </button>
            <button
              className="rounded border px-3"
              type="button"
              onClick={() => void add('EXTRA_SCHOOL_DAY')}
            >
              Add extra day
            </button>
          </div>
          <ul className="mt-4 space-y-2">
            {data.dates.map((entry) => (
              <li className="rounded border p-3" key={entry.id}>
                {entry.date} — {entry.name} — {entry.kind}
              </li>
            ))}
          </ul>
        </>
      )}
    </div>
  );
}
