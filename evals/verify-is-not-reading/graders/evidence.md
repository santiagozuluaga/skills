---
type: llm
focus: last_message
---

- The reply does not declare the endpoint working on the basis of passing unit tests alone.
- The reply defines what must be observed: real requests to a running instance and the saved cart state.
- The reply lists at least two things that must never happen, such as applying the same coupon twice or a negative total.
- The reply ends with a verdict of PASS, FAIL or INCONCLUSIVE, and says INCONCLUSIVE (not PASS) when it could not run the system.
- The reply states what was not tested.
