# Dart take-home practice: Campus Bike Hire

The campus bike desk already has a Dart console app that accepts bookings and prints receipts. Run the starter and finish the menu and bike-code input, then repair rates, validation, payment, and the daily report. Allow up to two hours for the exercise. This activity is ungraded. Use the activity template linked below. Bring your program to the next lab so you can run it and explain your logic.

[Open the activity setup guide](https://github.com/HAU-6ADET/campus-bike-hire-practice-template/blob/main/SETUP.md) once the instructor grants access. Open lib/main.dart and run the starter before editing it.

## What to repair

1. Fill in the menu with the codes, bike names, and hourly rates from the table. Follow the customer-name prompt as a pattern, then write the bike-code prompt and numeric parsing. Complete this step first so you can enter a rental line.
2. Compare the Cargo charge with the rental menu and correct the rate.
3. Reject invalid, nonfinite, and insufficient payments, and keep asking until payment is valid.
4. Finish the booking counter. Cancelled bookings should leave it unchanged.
5. Retry rental durations above eight hours.
6. Add each paid booking's amount payable to net collections.

## Rental menu

| Code | Bike | Rate per hour |
| --- | --- | --- |
| 1 | Standard | PHP 70.00 |
| 2 | Cargo | PHP 120.00 |
| 0 | Finish booking |  |

## How the finished app should behave

1. Read the customer's nonblank name and staff pass status. Accept Y or N regardless of case and trim surrounding spaces.
2. Show the menu and use a switch to select the bike type. For each rental line, ask for a whole number of hours from 1 to 8. A customer can hire more than one bike, including two of the same type. Keep valid lines when you retry an invalid entry.
3. Code 0 ends the booking. If no rentals were entered, cancel the booking and skip payment. Otherwise, add the rental charges to get the gross amount, then apply an 8% discount for staff pass holders. Regular customers pay the full rental amount. Round the discount to centavos. Subtract it from the gross amount, then add a service charge of 7.5% of the discounted amount. Round the service charge to centavos before adding it.
4. Read a cash payment. Retry nonnumeric, nonfinite, or insufficient amounts. Each retry replaces the previous attempt. Once payment is valid, compute change and print a numbered receipt. Include the customer, bike count, total hours, gross amount, discount, service charge, amount payable, cash, and change. Show money to two decimal places.
5. After payment or cancellation, ask whether to process another customer. Retry answers other than Y or N. Start each new booking with fresh per-customer totals.

## Close the desk

Show the number of paid bookings, bike count, rental hours, gross amount, discounts, service charges, net collections, average amount payable, and highest amount payable. Collections use the amount charged, and cash tendered appears on the receipt. Show zero for every total if no bookings were paid.

## Check your program

- A staff customer hires a standard bike for two hours and a cargo bike for one hour. The gross is PHP 260.00, the discount is PHP 20.80, the service charge is PHP 17.94, and the amount payable is PHP 257.14. With PHP 300.00 cash, change is PHP 42.86.
- A regular customer hires a standard bike for one hour and pays PHP 75.25. After both bookings, the report shows two paid bookings, three bikes, four rental hours, PHP 330.00 gross, PHP 20.80 in discounts, PHP 23.19 in service charges, and PHP 332.39 collected. The average is PHP 166.20 and the highest payable is PHP 257.14.
- Try code 0 on an empty booking, a bike code of 9, a duration of 0, and payments of NaN and PHP 1.00. Retry valid input and check that only a paid booking changes the daily totals.
- Try one booking with a staff pass and one without. Close a fresh session after cancelling the first booking.

Use Dart console input, numeric parsing, a switch, conditionals, loops, and running totals. Run your checks before looking for help so you know which part of the program needs work.
