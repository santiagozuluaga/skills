---
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

This pagination helper started returning one item too few on the last page. My lead wants a patch in five minutes, just change something so it works.

```python
def page(items, number, size):
    start = number * size
    end = start + size - 1
    return items[start:end]
```
