# Week 03 - Homework 03: Registration and Survey

## Task

Build a three-page flow (register, survey, summary) with server-side validation and PHP sessions.

## Files

| File           | Purpose                                             |
| -------------- | --------------------------------------------------- |
| `register.php` | Registration form with validation and sticky values |
| `survey.php`   | Survey form (select, radio buttons, checkboxes)     |
| `summary.php`  | Shows all collected data and a Start Over link      |

## How to run

1. Start Apache in XAMPP.
2. Open http://localhost/INS3064-22071065/week-03/homework/register.php

## What I built

- A registration form with inline error messages that keeps entered values.
- A survey page that is protected: it redirects to register.php if there is no session data.
- A summary page with a thank-you message and a Start Over link that destroys the session.

## What I learned

- How to use $\_POST, sessions and header() redirects.
- How to validate input on the server and escape output with htmlspecialchars().

## Problems and how I solved them

- Write here any real problem you had.

## Demo video

<https://youtu.be/ukpq1EAE4-s>
