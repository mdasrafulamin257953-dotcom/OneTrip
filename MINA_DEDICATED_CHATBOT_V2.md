# Mina Dedicated Professional Chatbot — V2

## What changed

Mina now treats short keywords as real user intents instead of forcing every message into travel search. Examples include `login`, `register`, `booking`, `ticket`, `payment`, `refund`, `profile`, `wallet`, `offers`, `support`, `dashboard`, and their Bangla equivalents.

The chatbot also:

- responds in the language used in the message (English, Bangla, or common Banglish phrasing),
- corrects common spelling mistakes before intent detection,
- shows a small “interpreted as” note when a likely typo is corrected,
- greets the user on the first successful chatbot message of each local calendar day,
- keeps focused conversational context while collecting route, date, transport and passenger details,
- provides direct action buttons for Login, Register, Dashboard, Smart Search, My Bookings, Profile, Wallet, Offers and Support,
- uses a redesigned responsive chat panel with bilingual and typo-aware indicators.

## Suggested tests

### English keywords and typos

- `logn`
- `regster`
- `bokking`
- `paymnt`
- `refnd`
- `profle`
- `schdule`
- `suport`
- `Dhaka to Sylhet tomorow`

### Bangla

- `লগইন`
- `রেজিস্টার করতে চাই`
- `আমার বুকিং দেখান`
- `পেমেন্ট কীভাবে করব`
- `আগামীকাল ঢাকা থেকে সিলেট`
- `টিকিট বাতিল করতে চাই`

### Banglish

- `login korbo kivabe`
- `booking dekhte chai`
- `password vule gechi`
- `ticket kivabe katbo`
- `amar refund status`

## Daily greeting test

1. Clear the browser key `onetrip-mina-last-successful-message-day` from Local Storage, or test on a new day.
2. Send any non-greeting message.
3. Mina should prepend a time-appropriate greeting in the language of that message.
4. Further successful messages on the same day should not repeat the daily greeting.

## Important implementation note

This is a local, controlled intent-and-data chatbot that uses the OneTrip database and website routes. It is designed for a broad set of OneTrip-related questions and common spelling variations without sending private booking data to an external AI service. Completely unlimited language understanding would require integrating a production NLP/LLM service and additional security, cost, privacy and monitoring controls.
