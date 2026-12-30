import { endpoint } from '../../shared/endpoint.ts';
import * as C from './charges.ts';
import { FinanceReasonBodySchema } from './common.ts';
import * as M from './money.ts';
import * as R from './reports.ts';
import * as S from './setup.ts';
import * as X from './spending.ts';

const CHARGE_READERS = [
  'finance.view',
  'finance.charges.issue',
  'finance.charges.cancel',
] as const;
const CONCESSION_READERS = [
  'finance.view',
  'finance.concessions.propose',
  'finance.concessions.approve',
] as const;
const PAYMENT_READERS = [
  'finance.view',
  'finance.payments.record',
  'finance.payments.cancel',
] as const;
const REFUND_READERS = [
  'finance.view',
  'finance.refunds.propose',
  'finance.refunds.approve',
] as const;

export const financeEndpoints = {
  // Set-up
  getFinanceSettings: endpoint({
    method: 'GET',
    path: '/finance/settings',
    capabilities: [
      'finance.settings.manage',
      'finance.view',
      'finance.payments.record',
      'finance.expenses.record',
    ],
    response: S.FinanceSettingsSchema,
  }),
  updateFinanceSettings: endpoint({
    method: 'PATCH',
    path: '/finance/settings',
    capabilities: ['finance.settings.manage'],
    body: S.UpdateFinanceSettingsSchema,
    response: S.FinanceSettingsSchema,
  }),
  getFinanceLists: endpoint({
    method: 'GET',
    path: '/finance/lists',
    capabilities: [
      'finance.settings.manage',
      'finance.view',
      'finance.charges.issue',
      'finance.payments.record',
      'finance.income.record',
      'finance.expenses.record',
      'finance.concessions.propose',
      'finance.fees.manage',
      'finance.budgets.manage',
    ],
    response: S.FinanceListsSchema,
  }),
  saveFinanceList: endpoint({
    method: 'PUT',
    path: '/finance/lists/{listKey}',
    capabilities: ['finance.settings.manage'],
    body: S.SaveFinanceListSchema,
    response: S.FinanceListsSchema,
  }),
  listFinanceFees: endpoint({
    method: 'GET',
    path: '/finance/fees',
    capabilities: [
      'finance.fees.manage',
      'finance.view',
      'finance.charges.issue',
    ],
    query: S.FinanceFeeQuerySchema,
    response: S.FinanceFeeListSchema,
  }),
  saveFinanceFees: endpoint({
    method: 'PUT',
    path: '/finance/fees',
    capabilities: ['finance.fees.manage'],
    body: S.SaveFinanceFeesSchema,
    response: S.FinanceSavedFeesSchema,
  }),

  // Charges
  listFinanceCharges: endpoint({
    method: 'GET',
    path: '/finance/charges',
    capabilities: CHARGE_READERS,
    query: C.FinanceChargeQuerySchema,
    response: C.FinanceChargeListSchema,
  }),
  previewFinanceCharges: endpoint({
    method: 'POST',
    path: '/finance/charges/preview',
    capabilities: ['finance.charges.issue'],
    body: C.IssueFinanceChargesSchema,
    response: C.FinanceChargePreviewSchema,
  }),
  issueFinanceCharges: endpoint({
    method: 'POST',
    path: '/finance/charges',
    capabilities: ['finance.charges.issue'],
    body: C.IssueFinanceChargesSchema,
    response: C.FinanceChargeIssueResultSchema,
  }),
  issueFinanceIndividualCharge: endpoint({
    method: 'POST',
    path: '/finance/charges/individual',
    capabilities: ['finance.charges.issue'],
    body: C.CreateFinanceIndividualChargeSchema,
    response: C.FinanceChargeSchema,
  }),
  cancelFinanceCharge: endpoint({
    method: 'POST',
    path: '/finance/charges/{chargeId}/cancel',
    capabilities: ['finance.charges.cancel'],
    body: FinanceReasonBodySchema,
    response: C.FinanceChargeSchema,
  }),

  // Concessions
  listFinanceConcessions: endpoint({
    method: 'GET',
    path: '/finance/concessions',
    capabilities: CONCESSION_READERS,
    query: C.FinanceConcessionQuerySchema,
    response: C.FinanceConcessionListSchema,
  }),
  proposeFinanceConcession: endpoint({
    method: 'POST',
    path: '/finance/concessions',
    capabilities: ['finance.concessions.propose'],
    body: C.CreateFinanceConcessionSchema,
    response: C.FinanceConcessionSchema,
  }),
  approveFinanceConcession: endpoint({
    method: 'POST',
    path: '/finance/concessions/{concessionId}/approve',
    capabilities: ['finance.concessions.approve'],
    response: C.FinanceConcessionSchema,
  }),
  declineFinanceConcession: endpoint({
    method: 'POST',
    path: '/finance/concessions/{concessionId}/decline',
    capabilities: ['finance.concessions.approve'],
    body: FinanceReasonBodySchema,
    response: C.FinanceConcessionSchema,
  }),
  endFinanceConcession: endpoint({
    method: 'POST',
    path: '/finance/concessions/{concessionId}/end',
    capabilities: ['finance.concessions.approve'],
    body: C.EndFinanceConcessionSchema,
    response: C.FinanceConcessionSchema,
  }),

  // Payments and other income
  listFinancePayments: endpoint({
    method: 'GET',
    path: '/finance/payments',
    capabilities: PAYMENT_READERS,
    query: M.FinancePaymentQuerySchema,
    response: M.FinancePaymentListSchema,
  }),
  recordFinancePayment: endpoint({
    method: 'POST',
    path: '/finance/payments',
    capabilities: ['finance.payments.record'],
    body: M.RecordFinancePaymentSchema,
    response: M.FinancePaymentResultSchema,
    idempotent: true,
  }),
  getFinancePayment: endpoint({
    method: 'GET',
    path: '/finance/payments/{paymentId}',
    capabilities: PAYMENT_READERS,
    response: M.FinancePaymentDetailSchema,
  }),
  printFinanceReceipt: endpoint({
    method: 'GET',
    path: '/finance/payments/{paymentId}/receipt',
    capabilities: ['finance.view', 'finance.payments.record'],
    response: null,
    download: true,
  }),
  cancelFinancePayment: endpoint({
    method: 'POST',
    path: '/finance/payments/{paymentId}/cancel',
    capabilities: ['finance.payments.cancel'],
    body: FinanceReasonBodySchema,
    response: M.FinancePaymentSchema,
  }),
  listFinanceIncome: endpoint({
    method: 'GET',
    path: '/finance/income',
    capabilities: [
      'finance.view',
      'finance.income.record',
      'finance.payments.cancel',
    ],
    query: M.FinanceIncomeQuerySchema,
    response: M.FinanceIncomeListSchema,
  }),
  recordFinanceIncome: endpoint({
    method: 'POST',
    path: '/finance/income',
    capabilities: ['finance.income.record'],
    body: M.RecordFinanceIncomeSchema,
    response: M.FinanceIncomeSchema,
  }),
  cancelFinanceIncome: endpoint({
    method: 'POST',
    path: '/finance/income/{incomeId}/cancel',
    capabilities: ['finance.payments.cancel'],
    body: FinanceReasonBodySchema,
    response: M.FinanceIncomeSchema,
  }),

  // Accounts and lists
  getFinanceStatement: endpoint({
    method: 'GET',
    path: '/finance/students/{studentId}/statement',
    capabilities: ['finance.view'],
    query: R.FinanceStatementQuerySchema,
    response: R.FinanceStatementSchema,
  }),
  getMyFinanceStatement: endpoint({
    method: 'GET',
    path: '/finance/me/statement',
    capabilities: ['finance.own.view'],
    query: R.FinanceStatementQuerySchema,
    response: R.FinanceOwnStatementSchema,
  }),
  listFinanceOutstanding: endpoint({
    method: 'GET',
    path: '/finance/outstanding',
    capabilities: [
      'finance.view',
      'finance.outstanding.view',
      'finance.totals.view',
    ],
    query: R.FinanceOutstandingQuerySchema,
    response: R.FinanceOutstandingSchema,
  }),

  // Refunds
  listFinanceRefunds: endpoint({
    method: 'GET',
    path: '/finance/refunds',
    capabilities: REFUND_READERS,
    query: M.FinanceRefundQuerySchema,
    response: M.FinanceRefundListSchema,
  }),
  proposeFinanceRefund: endpoint({
    method: 'POST',
    path: '/finance/refunds',
    capabilities: ['finance.refunds.propose'],
    body: M.CreateFinanceRefundSchema,
    response: M.FinanceRefundSchema,
  }),
  approveFinanceRefund: endpoint({
    method: 'POST',
    path: '/finance/refunds/{refundId}/approve',
    capabilities: ['finance.refunds.approve'],
    response: M.FinanceRefundSchema,
  }),
  declineFinanceRefund: endpoint({
    method: 'POST',
    path: '/finance/refunds/{refundId}/decline',
    capabilities: ['finance.refunds.approve'],
    body: FinanceReasonBodySchema,
    response: M.FinanceRefundSchema,
  }),
  payFinanceRefund: endpoint({
    method: 'POST',
    path: '/finance/refunds/{refundId}/paid',
    capabilities: ['finance.refunds.propose'],
    body: M.PayFinanceRefundSchema,
    response: M.FinanceRefundSchema,
  }),
  cancelFinanceRefund: endpoint({
    method: 'POST',
    path: '/finance/refunds/{refundId}/cancel',
    capabilities: ['finance.refunds.propose'],
    response: M.FinanceRefundSchema,
  }),

  // Expenses and budgets
  listFinanceExpenses: endpoint({
    method: 'GET',
    path: '/finance/expenses',
    capabilities: [
      'finance.view',
      'finance.expenses.record',
      'finance.expenses.approve',
      'finance.expenses.cancel',
    ],
    query: X.FinanceExpenseQuerySchema,
    response: X.FinanceExpenseListSchema,
  }),
  recordFinanceExpense: endpoint({
    method: 'POST',
    path: '/finance/expenses',
    capabilities: ['finance.expenses.record'],
    body: X.RecordFinanceExpenseSchema,
    upload: {
      field: 'bill',
      maxBytes: X.FINANCE_BILL_MAX_BYTES,
      mimeTypes: X.FINANCE_BILL_MIME_TYPES,
    },
    response: X.FinanceExpenseResultSchema,
  }),
  approveFinanceExpense: endpoint({
    method: 'POST',
    path: '/finance/expenses/{expenseId}/approve',
    capabilities: ['finance.expenses.approve'],
    response: X.FinanceExpenseSchema,
  }),
  declineFinanceExpense: endpoint({
    method: 'POST',
    path: '/finance/expenses/{expenseId}/decline',
    capabilities: ['finance.expenses.approve'],
    response: X.FinanceExpenseSchema,
  }),
  cancelFinanceExpense: endpoint({
    method: 'POST',
    path: '/finance/expenses/{expenseId}/cancel',
    capabilities: ['finance.expenses.cancel'],
    body: FinanceReasonBodySchema,
    response: X.FinanceExpenseSchema,
  }),
  listFinanceBudgets: endpoint({
    method: 'GET',
    path: '/finance/budgets',
    capabilities: ['finance.view', 'finance.budgets.manage'],
    query: X.FinanceBudgetQuerySchema,
    response: X.FinanceBudgetListSchema,
  }),
  saveFinanceBudgets: endpoint({
    method: 'PUT',
    path: '/finance/budgets',
    capabilities: ['finance.budgets.manage'],
    body: X.SaveFinanceBudgetsSchema,
    response: X.FinanceSavedBudgetsSchema,
  }),

  // Closing
  listFinanceMonths: endpoint({
    method: 'GET',
    path: '/finance/months',
    capabilities: [
      'finance.view',
      'finance.months.close',
      'finance.months.reopen',
    ],
    query: X.FinanceMonthQuerySchema,
    response: X.FinanceMonthListSchema,
  }),
  closeFinanceMonth: endpoint({
    method: 'POST',
    path: '/finance/months/{month}/close',
    capabilities: ['finance.months.close'],
    response: X.FinanceMonthClosingSchema,
  }),
  reopenFinanceMonth: endpoint({
    method: 'POST',
    path: '/finance/months/{month}/reopen',
    capabilities: ['finance.months.reopen'],
    body: FinanceReasonBodySchema,
    response: X.FinanceMonthClosingSchema,
  }),

  // Reports
  getFinanceReport: endpoint({
    method: 'GET',
    path: '/finance/reports/{report}',
    capabilities: [
      'finance.view',
      'finance.totals.view',
      'finance.outstanding.view',
      'finance.export',
    ],
    query: R.FinanceReportQuerySchema,
    response: R.FinanceReportSchema,
  }),
};
