// Finance access. Every capability needs two-factor sign-in except seeing your own statement (FIN-40).

import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const sensitive = (description: string): CapabilityInfo => ({
  description,
  sensitive: true,
});

export const FINANCE_CAPABILITIES = {
  'finance.own.view': {
    description: 'Seeing your own fee statement',
    sensitive: false,
  },
  'finance.view': sensitive(
    'Seeing every account, charge, payment, receipt, refund, expense, budget and report, and the reasons for concessions',
  ),
  'finance.totals.view': sensitive('Seeing totals only, with no student'),
  'finance.outstanding.view': sensitive(
    'Seeing which students in your scope have amounts outstanding, without payments or concession reasons',
  ),
  'finance.fees.manage': sensitive('Setting the fee schedule'),
  'finance.charges.issue': sensitive('Issuing charges to students'),
  'finance.charges.cancel': sensitive(
    'Cancelling a charge that you did not issue',
  ),
  'finance.payments.record': sensitive(
    'Recording payments, and printing receipts',
  ),
  'finance.payments.cancel': sensitive(
    'Cancelling a payment or other income that you did not record',
  ),
  'finance.income.record': sensitive('Recording other income'),
  'finance.concessions.propose': sensitive('Proposing concessions'),
  'finance.concessions.approve': sensitive(
    'Approving, declining and ending concessions',
  ),
  'finance.refunds.propose': sensitive(
    'Proposing refunds and recording them as paid',
  ),
  'finance.refunds.approve': sensitive('Approving or declining refunds'),
  'finance.expenses.record': sensitive('Recording expenses'),
  'finance.expenses.approve': sensitive(
    'Approving or declining expenses above the limit',
  ),
  'finance.expenses.cancel': sensitive(
    'Cancelling an expense that you did not record',
  ),
  'finance.budgets.manage': sensitive('Setting budgets'),
  'finance.months.close': sensitive('Closing a month'),
  'finance.months.reopen': sensitive('Reopening a closed month'),
  'finance.export': sensitive('Exporting finance reports and statements'),
  'finance.settings.manage': sensitive(
    'Setting up funds, charge types, categories, concession types and the settings',
  ),
} as const satisfies Record<string, CapabilityInfo>;

export const FINANCE_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'STUDENT',
    scope: 'OWN_RECORD',
    capabilities: ['finance.own.view'],
  },
  {
    preset: 'ACCOUNTANT',
    scope: 'SCHOOL',
    capabilities: [
      'finance.view',
      'finance.fees.manage',
      'finance.charges.issue',
      'finance.charges.cancel',
      'finance.payments.record',
      'finance.payments.cancel',
      'finance.income.record',
      'finance.concessions.propose',
      'finance.refunds.propose',
      'finance.expenses.record',
      'finance.expenses.cancel',
      'finance.budgets.manage',
      'finance.months.close',
      'finance.export',
    ],
  },
  {
    preset: 'PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: [
      'finance.view',
      'finance.concessions.approve',
      'finance.refunds.approve',
      'finance.expenses.approve',
      'finance.payments.cancel',
      'finance.charges.cancel',
      'finance.expenses.cancel',
    ],
  },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SECTION',
    capabilities: ['finance.totals.view'],
  },
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: ['finance.outstanding.view'],
  },
  {
    preset: 'CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: ['finance.outstanding.view'],
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: ['finance.settings.manage', 'finance.months.reopen'],
  },
];
