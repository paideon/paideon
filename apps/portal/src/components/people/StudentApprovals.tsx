'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { apiFetch } from '@/lib/api';
import { ROUTES, studentRoute } from '@/lib/routes';

type Item = {
  id: string;
  submissionId: string;
  submittedAt: string;
  submittedBy: string;
  student: { firstName: string; lastName: string; admissionNumber: string };
};
type Result = { items: Item[]; total: number };

export function StudentApprovals() {
  const [data, setData] = useState<Result | null>(null);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');

  async function reload() {
    setData(
      await apiFetch<Result>('/people/students/approvals?page=1&pageSize=50'),
    );
  }
  useEffect(() => {
    reload().catch((cause) =>
      setError(
        cause instanceof Error ? cause.message : 'Could not load approvals.',
      ),
    );
  }, []);

  async function decide(id: string, action: 'approve' | 'reject') {
    setError('');
    setNotice('');
    try {
      const reason =
        action === 'reject'
          ? window.prompt('Reason for rejection')?.trim()
          : null;
      if (action === 'reject' && !reason) return;
      await apiFetch(`/people/students/${encodeURIComponent(id)}/${action}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: action === 'reject' ? JSON.stringify({ reason }) : undefined,
      });
      setNotice(action === 'approve' ? 'Record approved.' : 'Record rejected.');
      await reload();
    } catch (cause) {
      setError(
        cause instanceof Error ? cause.message : 'Could not decide the record.',
      );
    }
  }

  return (
    <div className="flex flex-col gap-4 p-6">
      <h1 className="text-2xl font-bold">Student approvals</h1>
      <Link className="underline" href={ROUTES.students}>
        Back to students
      </Link>
      {error && (
        <p role="alert" className="text-semantic-error-base">
          {error}
        </p>
      )}
      {notice && (
        <p role="status" className="text-semantic-success-base">
          {notice}
        </p>
      )}
      {!data ? (
        <p>Loading...</p>
      ) : data.items.length === 0 ? (
        <p>No student records are waiting for approval.</p>
      ) : (
        <div className="space-y-2">
          {data.items.map((item) => (
            <div
              className="flex items-center justify-between rounded border p-3"
              key={item.id}
            >
              <Link className="underline" href={studentRoute(item.id)}>
                {item.student.firstName} {item.student.lastName} —{' '}
                {item.student.admissionNumber}
              </Link>
              <div className="flex gap-2">
                <button
                  type="button"
                  onClick={() => void decide(item.id, 'approve')}
                >
                  Approve
                </button>
                <button
                  type="button"
                  onClick={() => void decide(item.id, 'reject')}
                >
                  Reject
                </button>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
