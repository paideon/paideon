import { endpoint } from '../../shared/endpoint.ts';
import { ListQuerySchema } from '../../shared/pagination.ts';
import * as K from './catalogue.ts';
import { LibraryBorrowerSchema } from './common.ts';
import * as N from './condition.ts';
import * as G from './lending.ts';
import * as P from './reports.ts';

const COPY_READERS = [
  'library.lend',
  'library.catalog.edit',
  'library.copy.status',
] as const;
const RESERVERS = ['library.own.use', 'library.reservation.manage'] as const;

export const libraryEndpoints = {
  // Catalogue
  listLibraryTitles: endpoint({
    method: 'GET',
    path: '/library/titles',
    capabilities: ['library.catalog.search'],
    query: K.LibraryTitleQuerySchema,
    response: K.LibraryTitleListSchema,
  }),
  getLibraryTitle: endpoint({
    method: 'GET',
    path: '/library/titles/{titleId}',
    capabilities: ['library.catalog.search'],
    response: K.LibraryTitleDetailSchema,
  }),
  lookUpLibraryIsbn: endpoint({
    method: 'GET',
    path: '/library/isbn/{isbn}',
    capabilities: ['library.catalog.edit'],
    response: K.LibraryIsbnLookupSchema,
  }),
  createLibraryTitle: endpoint({
    method: 'POST',
    path: '/library/titles',
    capabilities: ['library.catalog.edit'],
    body: K.CreateLibraryTitleSchema,
    response: K.LibraryTitleSchema,
  }),
  updateLibraryTitle: endpoint({
    method: 'PATCH',
    path: '/library/titles/{titleId}',
    capabilities: ['library.catalog.edit'],
    body: K.UpdateLibraryTitleSchema,
    response: K.LibraryTitleSchema,
  }),
  reviewLibraryTitle: endpoint({
    method: 'POST',
    path: '/library/titles/{titleId}/review',
    capabilities: ['library.catalog.review'],
    response: K.LibraryTitleSchema,
  }),
  addLibraryCopy: endpoint({
    method: 'POST',
    path: '/library/titles/{titleId}/copies',
    capabilities: ['library.catalog.edit'],
    body: K.CreateLibraryCopySchema,
    response: K.LibraryCopySchema,
  }),
  findLibraryCopy: endpoint({
    method: 'GET',
    path: '/library/copies/{barcode}',
    capabilities: COPY_READERS,
    response: K.LibraryCopyLookupSchema,
  }),
  listLibraryTitleCopies: endpoint({
    method: 'GET',
    path: '/library/titles/{titleId}/copies',
    capabilities: COPY_READERS,
    query: ListQuerySchema,
    response: K.LibraryCopyListSchema,
  }),
  updateLibraryCopy: endpoint({
    method: 'PATCH',
    path: '/library/copies/{copyId}',
    capabilities: ['library.catalog.edit'],
    body: K.UpdateLibraryCopySchema,
    response: K.LibraryCopySchema,
  }),
  uploadLibraryImport: endpoint({
    method: 'POST',
    path: '/library/imports',
    capabilities: ['library.catalog.edit'],
    upload: {
      field: 'file',
      maxBytes: K.LIBRARY_IMPORT_MAX_BYTES,
      mimeTypes: K.LIBRARY_IMPORT_MIME_TYPES,
    },
    response: K.LibraryImportSchema,
  }),
  confirmLibraryImport: endpoint({
    method: 'POST',
    path: '/library/imports/{importId}/confirm',
    capabilities: ['library.catalog.edit'],
    response: K.LibraryImportSchema,
  }),
  createLibraryBarcodes: endpoint({
    method: 'POST',
    path: '/library/barcodes',
    capabilities: ['library.catalog.edit'],
    body: K.CreateLibraryBarcodesSchema,
    response: K.LibraryBarcodeListSchema,
  }),
  printLibraryLabels: endpoint({
    method: 'POST',
    path: '/library/labels',
    capabilities: ['library.catalog.edit'],
    body: K.LibraryLabelSheetSchema,
    response: null,
    download: true,
  }),

  // Categories and shelves
  listLibraryCategories: endpoint({
    method: 'GET',
    path: '/library/categories',
    capabilities: ['library.catalog.search'],
    query: K.LibraryListQuerySchema,
    response: K.LibraryCategoryListSchema,
  }),
  createLibraryCategory: endpoint({
    method: 'POST',
    path: '/library/categories',
    capabilities: ['library.lists.manage'],
    body: K.CreateLibraryListEntrySchema,
    response: K.LibraryListEntrySchema,
  }),
  updateLibraryCategory: endpoint({
    method: 'PATCH',
    path: '/library/categories/{categoryId}',
    capabilities: ['library.lists.manage'],
    body: K.UpdateLibraryListEntrySchema,
    response: K.LibraryListEntrySchema,
  }),
  listLibraryShelves: endpoint({
    method: 'GET',
    path: '/library/shelves',
    capabilities: ['library.catalog.search'],
    query: K.LibraryListQuerySchema,
    response: K.LibraryShelfListSchema,
  }),
  createLibraryShelf: endpoint({
    method: 'POST',
    path: '/library/shelves',
    capabilities: ['library.lists.manage'],
    body: K.CreateLibraryListEntrySchema,
    response: K.LibraryListEntrySchema,
  }),
  updateLibraryShelf: endpoint({
    method: 'PATCH',
    path: '/library/shelves/{shelfId}',
    capabilities: ['library.lists.manage'],
    body: K.UpdateLibraryListEntrySchema,
    response: K.LibraryListEntrySchema,
  }),

  // Borrowers
  findLibraryBorrowers: endpoint({
    method: 'GET',
    path: '/library/borrowers',
    capabilities: [
      'library.lend',
      'library.history.view',
      'library.card.print',
      'library.reservation.manage',
      'library.block.manage',
      'library.borrower.create',
    ],
    query: ListQuerySchema,
    response: G.LibraryBorrowerListSchema,
  }),
  getLibraryBorrower: endpoint({
    method: 'GET',
    path: '/library/borrowers/{personId}',
    capabilities: [
      'library.lend',
      'library.history.view',
      'library.block.manage',
    ],
    response: G.LibraryBorrowerDetailSchema,
  }),
  createLibraryBorrower: endpoint({
    method: 'POST',
    path: '/library/borrowers',
    capabilities: ['library.borrower.create'],
    body: G.CreateLibraryBorrowerSchema,
    response: LibraryBorrowerSchema,
  }),
  listLibraryBorrowerLoans: endpoint({
    method: 'GET',
    path: '/library/borrowers/{personId}/loans',
    capabilities: ['library.history.view'],
    query: ListQuerySchema,
    response: G.LibraryLoanListSchema,
  }),
  printLibraryCards: endpoint({
    method: 'POST',
    path: '/library/cards',
    capabilities: ['library.card.print'],
    body: G.CreateLibraryCardsSchema,
    response: null,
    download: true,
  }),

  // Lending
  issueLibraryLoan: endpoint({
    method: 'POST',
    path: '/library/loans',
    capabilities: ['library.lend'],
    body: G.IssueLibraryLoanSchema,
    response: G.LibraryIssueResultSchema,
    idempotent: true,
  }),
  undoLibraryLoan: endpoint({
    method: 'POST',
    path: '/library/loans/{loanId}/undo',
    capabilities: ['library.lend'],
    response: G.LibraryLoanSchema,
  }),
  returnLibraryLoan: endpoint({
    method: 'POST',
    path: '/library/returns',
    capabilities: ['library.lend'],
    body: G.ReturnLibraryLoanSchema,
    response: G.LibraryReturnResultSchema,
    idempotent: true,
  }),
  renewLibraryLoan: endpoint({
    method: 'POST',
    path: '/library/loans/{loanId}/renew',
    capabilities: ['library.lend'],
    body: G.RenewLibraryLoanSchema,
    response: G.LibraryRenewResultSchema,
    idempotent: true,
  }),
  setLibraryTemporaryLimit: endpoint({
    method: 'POST',
    path: '/library/borrowers/{personId}/temporary-limits',
    capabilities: ['library.exception.grant'],
    body: G.CreateLibraryTemporaryLimitSchema,
    response: G.LibraryTemporaryLimitSchema,
  }),
  endLibraryTemporaryLimit: endpoint({
    method: 'POST',
    path: '/library/temporary-limits/{limitId}/end',
    capabilities: ['library.exception.grant'],
    response: G.LibraryTemporaryLimitSchema,
  }),

  // Reservations
  createLibraryReservation: endpoint({
    method: 'POST',
    path: '/library/reservations',
    capabilities: RESERVERS,
    body: G.CreateLibraryReservationSchema,
    response: G.LibraryReservationSchema,
    idempotent: true,
  }),
  cancelLibraryReservation: endpoint({
    method: 'POST',
    path: '/library/reservations/{reservationId}/cancel',
    capabilities: RESERVERS,
    response: G.LibraryReservationSchema,
  }),
  listLibraryTitleReservations: endpoint({
    method: 'GET',
    path: '/library/titles/{titleId}/reservations',
    capabilities: ['library.reservation.manage'],
    query: ListQuerySchema,
    response: G.LibraryReservationListSchema,
  }),
  listLibraryReservations: endpoint({
    method: 'GET',
    path: '/library/reservations',
    capabilities: ['library.reservation.manage'],
    query: G.LibraryReservationQuerySchema,
    response: G.LibraryReservationListSchema,
  }),

  // Your own library page
  listMyLibraryLoans: endpoint({
    method: 'GET',
    path: '/library/me/loans',
    capabilities: ['library.own.use'],
    query: ListQuerySchema,
    response: G.LibraryOwnLoanListSchema,
  }),
  listMyLibraryReservations: endpoint({
    method: 'GET',
    path: '/library/me/reservations',
    capabilities: ['library.own.use'],
    query: ListQuerySchema,
    response: G.LibraryReservationListSchema,
  }),
  listMyLibraryFines: endpoint({
    method: 'GET',
    path: '/library/me/fines',
    capabilities: ['library.own.use'],
    query: ListQuerySchema,
    response: N.LibraryOwnFineListSchema,
  }),

  // Condition and blocks
  recordLibraryCopyEvent: endpoint({
    method: 'POST',
    path: '/library/copies/{copyId}/events',
    capabilities: ['library.copy.status'],
    body: N.CreateLibraryCopyEventSchema,
    response: N.LibraryCopyEventResultSchema,
  }),
  listLibraryCopyEvents: endpoint({
    method: 'GET',
    path: '/library/copy-events',
    capabilities: ['library.copy.status', 'library.block.manage'],
    query: N.LibraryCopyEventQuerySchema,
    response: N.LibraryCopyEventListSchema,
  }),
  recordLibraryReplacement: endpoint({
    method: 'POST',
    path: '/library/copy-events/{eventId}/replacement',
    capabilities: ['library.copy.status'],
    body: N.CreateLibraryReplacementSchema,
    response: N.LibraryCopyEventSchema,
  }),
  createLibraryBlock: endpoint({
    method: 'POST',
    path: '/library/blocks',
    capabilities: ['library.block.manage'],
    body: N.CreateLibraryBlockSchema,
    response: N.LibraryBlockSchema,
  }),
  removeLibraryBlock: endpoint({
    method: 'POST',
    path: '/library/blocks/{blockId}/remove',
    capabilities: ['library.block.manage'],
    body: N.RemoveLibraryBlockSchema,
    response: N.LibraryBlockSchema,
  }),

  // Fines
  listLibraryFines: endpoint({
    method: 'GET',
    path: '/library/fines',
    capabilities: ['library.fine.manage', 'library.fine.waive'],
    query: ListQuerySchema,
    response: N.LibraryFineListSchema,
  }),
  recordLibraryFinePayment: endpoint({
    method: 'POST',
    path: '/library/fines/{fineId}/payments',
    capabilities: ['library.fine.manage'],
    body: N.RecordLibraryFinePaymentSchema,
    response: N.LibraryFineSchema,
    idempotent: true,
  }),
  cancelLibraryFine: endpoint({
    method: 'POST',
    path: '/library/fines/{fineId}/cancel',
    capabilities: ['library.fine.waive'],
    body: N.CancelLibraryFineSchema,
    response: N.LibraryFineSchema,
  }),

  // Stocktake
  listLibraryStocktakes: endpoint({
    method: 'GET',
    path: '/library/stocktakes',
    capabilities: ['library.stocktake.run'],
    query: ListQuerySchema,
    response: N.LibraryStocktakeListSchema,
  }),
  startLibraryStocktake: endpoint({
    method: 'POST',
    path: '/library/stocktakes',
    capabilities: ['library.stocktake.run'],
    body: N.CreateLibraryStocktakeSchema,
    response: N.LibraryStocktakeSchema,
  }),
  addLibraryStocktakeScan: endpoint({
    method: 'POST',
    path: '/library/stocktakes/{stocktakeId}/scans',
    capabilities: ['library.stocktake.run'],
    body: N.AddLibraryStocktakeScanSchema,
    response: N.LibraryStocktakeScanSchema,
  }),
  finishLibraryStocktake: endpoint({
    method: 'POST',
    path: '/library/stocktakes/{stocktakeId}/finish',
    capabilities: ['library.stocktake.run'],
    response: N.LibraryStocktakeSchema,
  }),
  getLibraryStocktakeResults: endpoint({
    method: 'GET',
    path: '/library/stocktakes/{stocktakeId}/results',
    capabilities: ['library.stocktake.run'],
    response: N.LibraryStocktakeResultsSchema,
  }),

  // Reports and settings
  getLibraryReport: endpoint({
    method: 'GET',
    path: '/library/reports/{report}',
    capabilities: ['library.report.view'],
    query: P.LibraryReportQuerySchema,
    response: P.LibraryReportSchema,
  }),
  exportLibraryReport: endpoint({
    method: 'GET',
    path: '/library/reports/{report}/export',
    capabilities: ['library.report.export'],
    query: P.LibraryReportExportQuerySchema,
    response: null,
    download: true,
  }),
  getLibrarySettings: endpoint({
    method: 'GET',
    path: '/library/settings',
    capabilities: [
      'library.settings.manage',
      'library.lend',
      'library.report.view',
    ],
    response: P.LibrarySettingsSchema,
  }),
  updateLibrarySettings: endpoint({
    method: 'PATCH',
    path: '/library/settings',
    capabilities: ['library.settings.manage'],
    body: P.UpdateLibrarySettingsSchema,
    response: P.LibrarySettingsSchema,
  }),
};
