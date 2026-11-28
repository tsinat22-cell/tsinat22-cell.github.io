# Incident investigation — practice scenario

Incident: INC-101; order submission returns HTTP 500. All data is fictional.

Impact: customer cannot confirm an order; scope unknown until logs and monitoring are checked.

Timeline (synthetic): 10:01 request R12 received; database timeout; response 500.

Hypothesis: dependency timeout, not yet a confirmed root cause.

Investigation: correlate request ID; check database health; query order ID before retry; inspect recent changes; escalate with sanitized evidence.

Recovery criteria: controlled order succeeds, no duplicate order, error rate returns to baseline.

Status: simulated investigation plan; no production incident or remediation performed.
