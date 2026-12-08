import { fireEvent, render, screen } from '@testing-library/react';
import type { CurrentUserData } from '@paideon/contracts';
import { CurrentUserProvider } from '@/hooks/useCurrentUser';
import { setAccessToken } from '@/lib/api';
import MembersPage from './page';

const member = {
  id: 'member-1',
  paideonId: 'SCHOOL-STU-00001',
  firstName: 'Sam',
  lastName: 'Reader',
  cardNumber: 'SCHOOL-LIB-00001',
  kind: 'STUDENT',
  status: 'ACTIVE',
};

const detail = {
  ...member,
  email: 'sam@example.test',
  loans: [],
  fines: [
    {
      id: 'fine-1',
      amountLKR: '10.00',
      status: 'PENDING',
      daysOverdue: 2,
    },
  ],
};

function userWith(
  capabilities: CurrentUserData['capabilities'],
): CurrentUserData {
  return {
    id: 'librarian-1',
    schoolId: 'school-1',
    paideonId: 'SCHOOL-STF-00001',
    email: 'librarian@example.test',
    kind: 'STAFF',
    status: 'ACTIVE',
    firstName: 'School',
    lastName: 'Librarian',
    displayName: null,
    cardNumber: 'SCHOOL-LIB-F00001',
    photoUrl: null,
    capabilities,
  };
}

function mockMemberRequests() {
  const respond = (body: unknown) =>
    new Response(JSON.stringify(body), {
      headers: { 'Content-Type': 'application/json' },
    });

  jest.spyOn(global, 'fetch').mockImplementation(async (input) => {
    const url = String(input);
    if (url.includes('/library/members?')) return respond([member]);
    if (url.endsWith('/library/members/member-1')) return respond(detail);
    throw new Error(`Unexpected request: ${url}`);
  });
}

async function openMember(capabilities: CurrentUserData['capabilities']) {
  render(
    <CurrentUserProvider user={userWith(capabilities)}>
      <MembersPage />
    </CurrentUserProvider>,
  );
  fireEvent.change(
    screen.getByPlaceholderText('Card barcode, Paideon ID or name'),
    { target: { value: 'Sam' } },
  );
  fireEvent.click(screen.getByRole('button', { name: 'Search' }));
  fireEvent.click(await screen.findByRole('button', { name: /Sam Reader/ }));
}

describe('librarian member details', () => {
  beforeEach(() => {
    setAccessToken('test-token');
    mockMemberRequests();
  });

  afterEach(() => {
    setAccessToken(null);
    jest.restoreAllMocks();
  });

  it('shows the API person kind and does not expose fine actions to history-only users', async () => {
    await openMember([{ capability: 'library.history.view', scope: 'SCHOOL' }]);

    expect(await screen.findByText(/STUDENT/)).toBeTruthy();
    expect(screen.getByText(/Rs 10.00/)).toBeTruthy();
    expect(screen.queryByRole('button', { name: 'Mark paid' })).toBeNull();
    expect(screen.queryByRole('button', { name: 'Waive' })).toBeNull();
  });

  it('shows fine actions to fine managers', async () => {
    await openMember([
      { capability: 'library.history.view', scope: 'SCHOOL' },
      { capability: 'library.fine.manage', scope: 'SCHOOL' },
    ]);

    expect(
      await screen.findByRole('button', { name: 'Mark paid' }),
    ).toBeTruthy();
    expect(screen.getByRole('button', { name: 'Waive' })).toBeTruthy();
  });
});
