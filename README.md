# 🚲 Campus Bike Hire

[![Made with Codex](https://img.shields.io/badge/Made_with-Codex-D97757)](https://tjakoen.github.io/notes/ten-times-zero)

**Kind:** ungraded take-home practice. The app already takes bookings, calculates discounts and service charges, prints receipts, and shows a closing report. Allow up to two hours to repair the app and verify the steps below.

## Before you start

Follow the [setup guide](SETUP.md) and create a private copy named **m5practice-CLASSCODE-USERNAME**. Fill in student.json in that copy. Read the [activity brief](BRIEF.md) for the rates and expected output.

```sh
dart pub get
dart run lib/main.dart
```

Use the [Dart syntax reference](DART_REFERENCE.md) if you need to look up parsing, loops, or formatting while you work.

## What to fix

1. **Finish the menu and bike-code input.** Use the codes, names, and rates in the brief. Follow the customer-name prompt as a pattern and write the prompt and parsing for the numeric bike code. Finish this step before testing a paid booking.
2. **Fix the Cargo rate.** Run a one-hour Cargo booking. Compare the gross amount with the rental menu and correct the rate.
3. **Fix cash validation.** Try NaN, Infinity, and PHP 1.00 on a booking whose payable amount is higher. Each attempt should be rejected and the program should ask again. A valid payment should print one receipt.
4. **Finish the paid-booking counter.** Fill in the TODO in the paid branch. Run two paid bookings and one cancellation. Check that the receipts are numbered in order and that only the two paid bookings count in the report.
5. **Fix duration validation.** Enter nine hours and verify that the app asks for a new duration. Check that it still accepts eight hours.
6. **Fix net collections.** Compare the receipt amount with the daily collections after a paid staff booking. Use the brief to work out which value should be added.

## How to check your work

| Check | What should happen |
|---|---|
| Menu and code | The menu lists both bikes and rates, and the app accepts a bike code. |
| Rental charge | The one-hour Cargo charge matches the brief. |
| Payment retry | Invalid or insufficient cash never creates a receipt. |
| Booking counter | Two paid bookings produce receipts 1 and 2 and a count of 2. An empty booking leaves the count at zero. |
| Duration | The app accepts eight hours and retries nine hours. |
| Report | The two sample bookings produce PHP 332.39 in net collections and a PHP 166.20 average. |

```sh
dart analyze
dart test
```

The starter has failing checks for the parts you will fix. Once the checks pass, commit and push your changes to your private copy. Bring it to the next lab so you can explain each change. There is no graded Canvas submission.

---

[How I use Codex](https://tjakoen.github.io/notes/ten-times-zero)
