# Both Doors: Lean 4 for developers and mathematicians

Course materials for *Lean 4 for Mathematicians, Developers and Systems Implementors*, in one place: the course text, every piece of code the lessons show, and the plan for the companion video series.

**This is an independent project.** The author is not a member of the Lean FRO, the Mathlib Initiative, the Mathlib maintainers or any other body that develops or governs Lean. Nothing here is official or endorsed. For Lean itself go to [lean-lang.org](https://lean-lang.org) and the Lean Zulip. "Lean" is used only to name the language this course is about.

## What is here

| Folder | Contents |
|---|---|
| `course/` | The course text as Markdown: the outline of all 12 segments and Segment 1 in full (Lessons 1.0a to 1.20). A snapshot exported on 2 December 2026 |
| `code/lean-core/` | Lean examples that need only core Lean |
| `code/lean-mathlib/` | Lean examples that need Mathlib, with the `lakefile.toml`, toolchain and manifest they were compiled against |
| `code/csharp/`, `code/java/`, `code/python/` | The C#, Java and Python the lessons compare Lean with |
| `video/` | The companion series: style frames, style guide, sound guide, an Episode 1 storyboard, the series plan (113 episodes, 33 outlined in full), and the channel art |
| `check.sh` | Builds and runs the examples and prints what happened |

## What was checked

The course's rule is to say what was run and what was not. The same applies here.

- **Versions used:** Lean 4.36.0, Mathlib v4.36.0, .NET 10, OpenJDK 27.0.1.1, Python 3.9, on macOS.
- **Run from this folder layout on 2 December 2026:** every file in `code/lean-core/`, the C# projects (build), the Java files (compile) and the Python scripts.
- **Compiled in the author's working project, not re-run from a fresh clone:** the files in `code/lean-mathlib/`. Building them needs Mathlib, which is a large download (`lake exe cache get`).
- **Not machine-checked at all:** the course prose, the video plan, and anything a lesson labels as from memory. Each lesson ends with a note saying which is which.

### Some examples fail on purpose

The course teaches from real error messages, so these files are **meant** to be rejected by Lean:

- `code/lean-core/`: `Fail1.lean` to `Fail4.lean`, `Dec.lean`, `Debugging.lean`, `ZeroAdd.lean`
- `code/lean-mathlib/`: `Mash.lean` (first theorem), `Outside.lean` (last example), `Vet.lean`, `Vet2.lean`

`check.sh` reports each file's result and does not treat these as a broken build.

## Running it

```bash
./check.sh            # core Lean, C#, Java, Python
./check.sh mathlib    # also the Mathlib examples (downloads the Mathlib cache first)
```

You need [elan](https://github.com/leanprover/elan) for Lean, and the .NET SDK, a JDK and Python 3 for the comparison code.

## Use it in your own course

Everything here is open for anyone to reuse: in another course, a textbook, a lecture, a workshop, a video, a company training, or anything else. Copy it, cut it up, translate it, rewrite it, sell what you build with it. **No credit is required and you do not need to ask.**

The Apache License normally asks you to keep its notices when you redistribute. For this repository the author waives that: you may reuse the author's text, code and video plan with no attribution, no notice and no copy of the licence. The licence is still there for anyone who wants its terms, including its patent grant and its disclaimer of warranty.

Two limits, neither of them the author's to waive. Do not present your version as official or endorsed by the people who make Lean, and the Lean name and logo remain subject to their owners' trademark policy. And if you reuse a claim, keep its label: the lessons say what was run, what was read and what is from memory, and a claim that loses its label looks more certain than it is.

## Licence

Apache License 2.0, for the code and the text alike, with the additional permission above: no credit or notice is required. See `LICENSE` and `NOTICE`.

The course discusses other people's work, including a machine-written proof that was published without a licence. None of that work is copied here; only the course's own description of it.
