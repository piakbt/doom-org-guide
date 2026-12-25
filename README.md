# Org Mode Compact Guide for Doom Emacs

The official [Org Mode Compact Guide](https://orgmode.org/orgguide.html),
rewritten for Doom Emacs with its default Evil (Vim) bindings, so you do not
have to translate `C-c C-t` into `SPC m t` in your head.

**[Read the guide](doom-org-guide.md)** here, or
**[as a website](https://piakbt.github.io/doom-org-guide/)**.

What differs from the original:

- Every key, default and setup step is Doom's. This matters most in the agenda,
  where Doom rearranges almost all single-letter keys.
- Keys for Insert state are marked.
- There is a one-page cheat sheet, a new chapter on Org-roam (with a section on
  Org-journal), a table that converts stock Org keys to
  Doom keys, and a list of known problems.

## Tested against a real Doom Emacs

`test/check-bindings.el` reads every key and command pair from the guide and
looks it up in a running Doom, in the right buffer and Evil state. The last run
is in `test/report.txt`: Emacs 29.3, Org 9.8.13, Doom `49213b4` with modules
`e32ae69`, default modules plus `+roam`,
`+journal` and `+gnuplot`. A few modules unrelated to Org were
disabled for the test.

To check the guide against your own setup:

    test/run.sh

## Related guides

- [doom-emacs-guide](https://github.com/piakbt/doom-emacs-guide): Doom Emacs itself: a tutorial and a reference
- [doom-org-manual](https://github.com/piakbt/doom-org-manual): the full Org manual
- [doom-org-roam-manual](https://github.com/piakbt/doom-org-roam-manual): Org-roam, linked notes

## How this was made

The original guide is the work of the Org mode developers. It was adapted by Claude
Opus 5.6, an AI model by Anthropic, at the request of
[piakbt](https://github.com/piakbt), on 24 December 2026.

- **Adapting.** Keys, defaults and setup steps were replaced using Doom's source
  code and a running Doom.
- **Checking.** A script compared 403 pairs of key and command with a running Doom,
  with no mismatches in the last run. A deliberately wrong entry was caught, so the
  script does find mistakes.
- **Not checked.** Mac and Windows keys, and explanations that do not name a key and a
  command, unless the text says otherwise.

It has not been proofread from start to end by a person. If you find a mistake,
please open an issue.

## Building

The source is `doom-org-guide.org`. This regenerates the web page and the
Markdown version (needs Org 9.7 or later):

    emacs --batch -l build.el

## License

GNU Free Documentation License 1.3 or later, like the original. See `LICENSE`,
and the sections "Copying" and "History" in the guide.

This is an unofficial, modified version. It is not published or endorsed by the
Org developers, the Free Software Foundation, or the Doom Emacs project.
