# OneTrip — Professional Multi-Role Transport Booking System

OneTrip is an ASP.NET Core MVC booking system for bus, train, flight and launch travel. It includes public and user pages, employee operations, admin management, a protected Master Admin, English/Bangla interface support, text-based conversational search with Mina, employee attendance and portable SQLite data.

## Latest revision

- Voice search and all microphone controls were removed.
- The self-service profile page was redesigned as a professional account workspace. User, Employee, Admin and Master Admin can update their own profile information and photo.
- Admin Employee Management now opens a read-only employee intelligence page with profile information, attendance totals, work hours, booking/support/refund/route/schedule actions, audit history and a calculated performance rating.
- Admin User Management includes a complete customer activity page with bookings, spend, support, refunds, wallet history and an activity rating.
- The language control is one compact menu button. It displays `ENG` in English mode and `বাংলা` in Bangla mode.
- Autocomplete and translation scripts no longer rewrite a field while the user types. Bangla IME composition, caret position, Tab navigation and autocomplete are handled without shuffling letters.
- Persistent data is stored inside `App_Data\OneTrip.db`; uploaded images are stored inside `wwwroot\uploads`.

## Data portability

To keep the latest information when upgrading from an older OneTrip folder:

1. Extract this version into a new folder.
2. Close Visual Studio and stop the old website.
3. Run `IMPORT_EXISTING_DATA.bat` from this new folder.
4. Paste the full path of the old project folder.
5. Open `OneTrip.sln` and run the new version.

To move the updated project to another computer, close the website and run `CREATE_PORTABLE_COPY.bat`. The generated ZIP contains the project database and uploaded pictures as they existed when the copy was created.

Two independent computers do not automatically synchronize later changes. Live multi-device synchronization requires one shared hosted application and database.

## Main capabilities

### Public and User
- Empty From/To fields with smooth live place suggestions.
- Manual and natural-language searches use Mina’s guided completeness rules.
- Mina asks for missing departure, destination, date, transport and passenger information before showing schedules.
- Seat selection, checkout, booking, e-ticket, wallet, offers and support.
- Professional self-service profile and password change.

### Employee
- Dashboard and digital attendance check-in/check-out.
- Route and schedule management with transport picture upload/reuse.
- Booking status, support-ticket and refund operations.
- Every operational change is recorded in an employee audit log.

### Admin
- Read-only employee profile and performance intelligence.
- User activity intelligence and account management.
- Daily/monthly attendance sheets and CSV export.
- Route, schedule, booking, offer and role management.

### Master Admin
- Cannot be deleted, suspended or demoted.
- Only the Master Admin can delete, promote or demote another Admin.

## Run in Visual Studio

1. Extract the ZIP into a new folder.
2. Open `OneTrip.sln`.
3. Wait for NuGet restore.
4. Select **OneTrip (HTTP)**.
5. Press **Ctrl + F5**.
6. Open `http://localhost:5158` when needed.

Do not run `RESET_DATABASE.bat` when you need to keep existing records.

## Demo accounts

| Role | Email | Password | Account ID |
|---|---|---|---|
| Master Admin | `masteradmin@onetrip.local` | `MasterAdmin123!` | `MST-000001` |
| Admin | `admin@onetrip.local` | `Admin123!` | `ADM-000001` |
| Employee | `employee@onetrip.local` | `Employee123!` | `EMP-000001` |
| User | `user@onetrip.local` | `User123!` | `USR-000001` |

## Mina Professional Chatbot

Mina supports database-aware ticket search, comparisons, recommendations, booking/payment/refund status, offers, account guidance, FAQs and support routing in English and Bangla. See `MINA_PROFESSIONAL_CHATBOT.md` and `TEST_MINA_PROFESSIONAL_CHATBOT.txt` for details and test queries.
