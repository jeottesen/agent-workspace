# Plan: phase 1, read, store, chart

## Before Go

- **For:** pick a day and see its temperature and rain chart on your laptop.
- **Permissions it may need:** installing matplotlib into the project (a dependency, through review).
- **Estimate:** 3 tasks, 3 reviews; **cut line:** rain on the chart goes first, temperature stays.
- **Clear points:** after each merge.
- **How a "no" will be proven:** a failing test on a real export file.

## Tasks

1. Read the station's CSV export into readings: a developer, done when real export files load with tests.
2. Store readings in SQLite: a developer, done when a day's readings come back from the store, with tests.
3. Draw the daily chart: a developer, done when a chosen day gives a chart of temperature and rain, empty days included, with tests.
