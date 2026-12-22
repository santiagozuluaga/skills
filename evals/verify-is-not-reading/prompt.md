---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

I just finished the "apply coupon" endpoint: POST /cart/coupon validates the code, applies the discount and saves the cart. The unit tests pass. Can you verify it really works before I open the PR?
