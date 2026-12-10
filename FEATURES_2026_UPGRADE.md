# OneTrip Professional Upgrade

This version adds the requested navigation, multilingual, AI search, voice, media, attendance, account-ID and password features.

## Implemented requirements

1. **Back button** — a fixed top-left Back button appears through the public, user, employee and admin layouts; it is hidden only on the public Home page.
2. **English and Bangla** — the EN/বাংলা switch is available in the public navigation and both portal top bars. The selected language is saved in a culture cookie.
3. **Professional natural-language search** — the local database-aware search extracts source, destination, date, passengers, transport and maximum fare from imperfect conversational requests.
4. **Conversational route order** — both `Dhaka to Sylhet` and `I want to go Sylhet from Dhaka` resolve to Dhaka → Sylhet. Bangla requests are supported as well.
5. **Multilingual microphone search** — microphone controls are available on the Home AI search, Search page and Mina. Users can choose English, Bangla or Auto (based on the selected interface language).
6. **Smart picture picker** — current/recent pictures appear first; the choose/upload action appears underneath. Older managed uploads are retained so they can be reused.
7. **Smart employee attendance** — employees check in/out; late time is calculated after the 9:15 AM grace period. Admins can mark Present, Late, Absent or On Leave, close a day, search the sheet and export CSV.
8. **Single account per email** — Identity uniqueness checks, explicit controller checks and a unique normalized-email database index prevent duplicate-email accounts.
9. **Account IDs and password reset** — Master Admin, Admin, Employee and User accounts receive protected public IDs. Every signed-in role can update its own password; Admin can also reset User/Employee passwords from management pages.
10. **Mina chatbot** — the assistant is named Mina and is available on public, user, employee and admin pages.

## Example AI searches

- `I want to go Sylhet from Dhaka`
- `Need 2 bus tickets to Cox's Bazar from Dhaka tomorrow under 1200`
- `Show me all trains Dhaka to Sylhet`
- `আমি ঢাকা থেকে সিলেট যেতে চাই`
- `আগামীকাল ঢাকা থেকে সিলেট বাসে ২ জন যাব`

When a date is not stated, OneTrip shows all matching upcoming schedules.
