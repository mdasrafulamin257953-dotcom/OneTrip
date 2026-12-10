# OneTrip Revision 3

This revision adds three requested account and Mina chatbot improvements.

## 1. Show/Hide Password

- Login includes an accessible Show/Hide password control.
- Registration includes separate Show/Hide controls for Password and Confirm Password.
- The control keeps keyboard focus, updates its accessible label, and uses the existing OneTrip visual style.

## 2. Duplicate Account Protection

- Email remains globally unique through ASP.NET Core Identity and the existing unique email database index.
- Phone numbers are normalized before comparison, so formats such as `017XXXXXXXX`, `88017XXXXXXXX`, and `+88017XXXXXXXX` are treated as the same number.
- The same phone number cannot be used by two accounts of the same role/type.
- Validation is applied to:
  - Public user registration
  - User and employee creation by administrators
  - Customer edits
  - Self-service profile updates
  - Account role changes

A phone number may still be used by a different account type, as requested.

## 3. Mina Daily Greeting

- Mina greets the user as soon as the chatbot is opened, before the user types a message.
- The greeting changes between morning, afternoon, evening, and night using the browser's local time.
- Mina gives a short introduction and asks how it can help.
- The greeting is displayed once per day for each signed-in account (or once for the guest scope).
- English pages receive an English greeting and Bangla pages receive a Bangla greeting.
- Chat history and context are separated per signed-in account in the browser.
