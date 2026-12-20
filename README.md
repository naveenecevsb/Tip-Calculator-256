# Tip Calculator (Flutter)

A bill and tip calculator built for InternCircle App Development – Project 02.

## Features
- Bill amount `TextField` (decimal keyboard, only digits and one `.` allowed)
- Tip percentage `Slider` (0–30%)
- Split between people with `+` / `−` buttons (never below 1)
- Live results using `setState`: tip, total, tip per person, total per person
- All amounts formatted with 2 decimals

## Run it
1. Open [dartpad.dev](https://dartpad.dev) and choose **Flutter**.
2. Paste the contents of `main.dart` and click **Run**.

## Test cases
| Bill | Tip % | People | Expected per person |
|------|-------|--------|---------------------|
| 1000 | 10    | 4      | 275.00              |
| 500  | 20    | 1      | 600.00              |
| empty / invalid | 10 | 3 | 0.00 (no crash) |
| 1000 | 10    | press − at 1 | stays 1       |

## Concepts used
`StatefulWidget`, `setState`, `double.tryParse`, getters, `Slider`, `IconButton`, `toStringAsFixed`.
