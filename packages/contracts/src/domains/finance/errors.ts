import type { ErrorCatalogue } from '../../shared/api-error.ts';

// Where the documents name several rules, the first is sent.
export const FINANCE_ERRORS = {
  FINANCE_LIST_INVALID: { status: 409, rule: 'FIN-02' },
  FINANCE_FEE_INVALID: { status: 409, rule: 'FIN-04' },
  FINANCE_CHARGE_INVALID: { status: 409, rule: 'FIN-05' },
  FINANCE_CHARGE_DUPLICATE: { status: 409, rule: 'FIN-07' },
  FINANCE_CHARGE_STATE: { status: 409, rule: 'FIN-09' },
  FINANCE_CONCESSION_INVALID: { status: 409, rule: 'FIN-11' },
  FINANCE_CONCESSION_STATE: { status: 409, rule: 'FIN-12' },
  FINANCE_PAYMENT_INVALID: { status: 409, rule: 'FIN-15' },
  FINANCE_PAYMENT_STATE: { status: 409, rule: 'FIN-19' },
  FINANCE_MONTH_CLOSED: { status: 409, rule: 'FIN-33' },
  FINANCE_MONTH_NOT_READY: { status: 409, rule: 'FIN-32' },
  FINANCE_MONTH_STATE: { status: 409, rule: 'FIN-32' },
  FINANCE_REFUND_INVALID: { status: 409, rule: 'FIN-21' },
  FINANCE_REFUND_STATE: { status: 409, rule: 'FIN-21' },
  FINANCE_EXPENSE_INVALID: { status: 409, rule: 'FIN-28' },
  FINANCE_EXPENSE_STATE: { status: 409, rule: 'FIN-29' },
  FINANCE_BUDGET_INVALID: { status: 409, rule: 'FIN-31' },
  FINANCE_SETTING_INVALID: { status: 409, rule: 'FIN-39' },
} as const satisfies ErrorCatalogue;

export type FinanceErrorCode = keyof typeof FINANCE_ERRORS;
