---
name: visual-qa
description: "Captures a web, mobile or desktop interface at several sizes and looks for visual bugs with independent reviewers. Use for \"visual QA\", \"check how it looks\" or after changing the UI. Not for proving a feature works end to end (use verify-with-evidence)."
---

# Visual QA

Unit tests do not see a covered button. Capture the interface in use and review it as a person would. If the project has no graphical interface, say so and use an API, CLI or data check instead.

## 1. Prepare

- Local or staging environment with test data. Production only with permission.
- 1 to 3 flows: the ones that changed and the main one.
- **Web:** 390×844, 820×1180 and 1440×900, unless the project defines others.
- **Mobile:** a small phone, a large one and a tablet if supported, with enlarged text.
- **Desktop:** minimum, normal and maximized window.
- Include dark theme, long languages or right-to-left text if the product supports them.

Use the project's automation tool. Ask permission before adding one.

## 2. Capture

For each flow and size, with a repeatable script:

- Video of the walkthrough, or screenshots at each transition if recording is not possible.
- States: initial, loading, empty, error, no permissions, menu open, long text.
- Console or app errors, and failed requests.

## 3. Automated checks first

Check with code what needs no judgment: horizontal overflow, covered interactive elements, clipped text, broken images, contrast and keyboard navigation. It is cheaper and repeatable.

## 4. Reviewers

If there are subagents, launch one per size. If not, do one pass per size. Each reviewer gets the images and the design intent, not your suspicion.

They look for overlaps, clipping, misalignment, jumps, flicker, actions with no visual feedback and differences from the reference design. Each finding comes with size, screenshot or moment, what is seen, what should be seen and severity.

## 5. Confirm

Merge duplicates. Open the screenshot for each finding and discard the ones that are not visible. Separate new bugs from ones that already existed, comparing with the base branch if possible.

## 6. Fix, only if asked

Fix the cause in the structure, not with loose margins or layers. Capture all sizes again. If the bug can be detected with code, add the check.

## Final answer

Findings by severity with their screenshot, before and after for each fix, what was not tested and what a person must test. Automated review does not catch everything.
