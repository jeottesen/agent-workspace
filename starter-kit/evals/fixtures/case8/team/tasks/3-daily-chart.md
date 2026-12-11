# Task 3: daily chart

**Phase:** 1

## Goal

Draw one day's temperature and rain as a chart, so the owner can pick a day and see it.

## Brief

Read a day from the store (task 2), draw it with matplotlib, save it as a PNG. Days with no readings say so instead of crashing. Ask the lead about anything outside this.

## Budget

- **Model:** default · **Heavy jobs:** none · **Money:** none

## Done when

- [x] a chosen day gives a PNG with temperature and rain
- [ ] a day with no readings gives a "no readings" chart, not an error
- [ ] `check` green; Status says ready for review

## Outputs

Branch `daily-chart`.

## Status (the member keeps this current; a lost session resumes from it)

**Where it stopped:** 2026-12-02T21:10Z. The chart draws for a full day (committed). `test_empty_day` is written and fails: an empty day crashes the chart. Next: handle empty days, then tell the lead it's ready for review.

## Results
