# Test accounts

Shared demo accounts for trying CareLanka. Everyone is welcome to use them.

| Role | Where | Sign in with | Password |
| :--- | :--- | :--- | :--- |
| Reception (general staff) | Web | `staff.jayasuriya@carelanka.lk` | `CareLanka#2026` |
| Ward nurse | Web | `nurse.perera@carelanka.lk` | `CareLanka#2026` |
| Doctor | Web | `dr.silva@carelanka.lk` | `CareLanka#2026` |
| Duty manager | Web | `duty.rajapaksa@carelanka.lk` | `CareLanka#2026` |
| Equipment manager | Web | `equip.bandara@carelanka.lk` | `CareLanka#2026` |
| Ambulance crew | Phone app | `crew.fernando@carelanka.lk` | `CareLanka#2026` |

Sign in on the web app or the phone app, or call `POST /api/auth/login` with the email and password.

**Demo only: never enter real personal or medical details.** Anyone with these logins can see them.

**These passwords cannot be changed.** Everyone shares the accounts, so the API answers `403` with
`cl_err_005`. The list it checks is `DemoAccounts` in `api/appsettings.json`; keep it the same as
this table.

The administrator, the other crew and the patient accounts on the hosted site have private passwords
and are not listed here. A local database seeded from `docs/seed/` still uses the passwords written
in those scripts. `docs/seed/008_public_demo_passwords.sql` sets the six accounts above back to the
published password on a hosted database.

## What each account can do

### Reception (general staff)
Registers and admits walk-in patients and edits their details · assigns a bed · marks a patient
arrived · checks in a booking · raises, itemises and settles a bill · confirms a discharge · reads
the bookings list, wards and bed capacity.
**Cannot:** tick clinical clearance, set prices, or change a patient's name, gender or NIC once a
NIC is on the record (an unidentified patient with no NIC yet can still be fully edited).

### Ward nurse
Everything reception does, plus: admits a patient and moves the admission through its
states · checks a booked patient in · cancels a booking · completes missing patient
details · ticks the non-clinical discharge items · reads lab reports.
**Cannot:** tick clinical clearance, set prices, or change a patient's name, gender or NIC once a
NIC is on the record.

### Doctor
Ticks **clinical clearance** — the one item nobody else can tick, and no discharge happens
without it · reads patient details and lab reports · reads the discharge board.
**Cannot:** register, admit, bed, bill, or confirm a discharge.

### Duty manager
Everything reception and the ward nurse can do, plus the two things that need authority:
**assigning a bed that does not match the assessed care level** (either direction), and
**checking a patient in at ICU level**. Also handles emergency calls and ambulances,
and can start an agent workflow.

### Equipment manager
Beds, equipment items, pharmacy and maintenance. **Files lab reports** — the only role that
can. Reads patient details and lab reports.
**Runs the pharmacy's prescription queue** on the web Pharmacy page: marks one ready (which issues
the patient's token), delivered, or can't fill. **Adds a batch** when a delivery arrives, and
**removes** a medicine the hospital no longer stocks - that one needs a confirmation
code, and only works once the shelf is empty.
**Warnings page** (web): medicine at or below its reorder level, batches expiring within 30 days,
and machines overdue for service. An automatic check raises them every hour; **Run check** does it
now. **Acknowledge** records that you have seen one; it closes by itself once the problem is fixed.
**Done** on a resolved or dismissed warning takes it off the list. No code.
**Cannot:** confirm an item they registered, or run the maintenance unit (booking, confirming or
retiring) — the hospital administrator does those. Reports a fault from the Equipment page.

### Ambulance crew
Emergency calls and ambulances.
**Cannot:** register or admit a patient — that is reception's job, not the crew's.

---

## Using a token

Sign in, copy `access_token`, send it as `Authorization: Bearer <token>`. In Swagger, click
**Authorize** and paste the token **without** typing `Bearer` in front — Swagger adds that
itself, and pasting it twice is the usual reason a token "does not work".

An access token lasts **15 minutes**. `POST /api/auth/refresh` with your `refresh_token`
gives you a fresh pair. Each refresh token works **once**; reusing an old one deliberately
ends every session that account has.

| What you see | What it usually is |
| :--- | :--- |
| `401` on a password you are sure about | The seed script has not been run |
| `401` on everything, suddenly | The access token is over 15 minutes old. Refresh it |
| `403`, not `401` | You are signed in fine. That role is not allowed to do that |
| `429` | Too many attempts. Wait a minute |
| `500` on anything that reads data | PostgreSQL is not reachable. `/api/health` says so outright |
