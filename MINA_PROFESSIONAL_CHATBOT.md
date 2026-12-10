# Mina Professional Chatbot Upgrade

Mina now works as a professional OneTrip virtual travel assistant instead of only acting as a conversational search form.

## Supported areas

- Ticket search for bus, train, flight and launch
- Natural-language route, date, passenger, budget, time-window and class detection
- Cheapest, fastest, earliest, latest and most-available-seat recommendations
- Cross-transport comparison
- Logged-in booking summaries and booking-code lookup
- E-ticket, QR code, seat and booking guidance
- Payment methods, wallet balance and latest payment status
- Cancellation rules and latest refund status
- Active promo-code and offer lookup
- Profile, password, login and account guidance
- Customer-support routing
- English and Bangla responses
- Session-based chat history and conversation context

## Data-aware answers

Mina reads active schedules, fares, available seats, offers, bookings, payments, refunds and wallet balance from the OneTrip database. Account-specific information is returned only for the authenticated user.

## Honest limitations

The current project data does not contain live delay tracking, operator safety ratings, stopover data, Wi-Fi, food service, wheelchair facilities, pet rules, refundable-fare attributes, hotel booking or weather APIs. Mina explains these limitations and directs the user to Support instead of inventing an answer.

## Main files changed

- `Services/LocalTravelAiService.cs`
- `ViewModels/SearchViewModel.cs`
- `Controllers/SearchController.cs`
- `Views/Shared/_Chatbot.cshtml`
- `wwwroot/js/chatbot.js`
- `wwwroot/css/site.css`
