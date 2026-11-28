# SauceDemo test plan

Target: https://www.saucedemo.com/ (public demo).

## Scope
Authentication, cart, checkout, sorting, session protection. Excludes payment processing, load testing and security penetration testing.

## Approach
Run smoke tests QA-01, QA-05 and QA-09 first. Then run negative, functional and regression cases. Reset app state and sign out between tests. Record browser version, date, actual behavior and evidence.

## Entry and exit criteria
Entry: demo reachable, credentials available and browser ready. Exit: all 12 cases attempted; critical failures documented; blocked cases identified. Do not report a pass without observation.

## Reporting
Report executed, passed, failed and blocked counts separately. Link defects to test IDs; retest fixes before closure. Execution recorded November 28, 2026: 12 functional scenarios passed in Microsoft Edge on Windows, based on reviewed candidate screenshots. A potential UI clipping issue requires follow-up. Original screenshots are hosted and displayed as cropped evidence on the project page.
