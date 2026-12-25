# Org Mode Compact Guide for Doom Emacs

# Table of Contents

-   [Copying](#copying)
-   [History](#history)
-   [Introduction](#introduction)
-   [Cheat Sheet](#cheat-sheet)
-   [Document Structure](#document-structure)
    -   [Headlines](#headlines)
    -   [Visibility Cycling](#visibility-cycling)
    -   [Motion](#motion)
    -   [Structure Editing](#structure-editing)
    -   [Sparse Trees](#sparse-trees)
    -   [Plain Lists](#plain-lists)
-   [Tables](#tables)
-   [Hyperlinks](#hyperlinks)
-   [TODO Items](#todo-items)
    -   [TODO Basics](#basic-todo-functionality)
    -   [Multi-state Workflow](#multi-state-workflow)
    -   [Progress Logging](#progress-logging)
    -   [Priorities](#priorities)
    -   [Breaking Down Tasks](#breaking-tasks-down-into-subtasks)
    -   [Checkboxes](#checkboxes)
-   [Tags](#tags)
-   [Properties](#properties)
-   [Dates and Times](#dates-and-times)
    -   [Timestamps](#timestamps)
    -   [Creating Timestamps](#creating-timestamps)
    -   [Deadlines and Scheduling](#deadlines-and-scheduling)
    -   [Clocking Work Time](#clocking-work-time)
-   [Capture, Refile, Archive](#capture-refile-archive)
    -   [Capture](#capture)
    -   [Refile and Copy](#refile-and-copy)
    -   [Archiving](#archiving)
-   [Agenda Views](#agenda-views)
    -   [Agenda Files](#agenda-files)
    -   [Agenda Dispatcher](#the-agenda-dispatcher)
    -   [Built-in Agenda Views](#the-weekly-daily-agenda)
    -   [Global TODO List](#the-global-todo-list)
    -   [Matching Tags and Properties](#matching-tags-and-properties)
    -   [Search View](#search-view)
    -   [Agenda Commands](#commands-in-the-agenda-buffer)
    -   [Custom Agenda Views](#custom-agenda-views)
-   [Markup](#markup-for-rich-contents)
    -   [Paragraphs](#paragraphs)
    -   [Emphasis and Monospace](#emphasis-and-monospace)
    -   [Embedded LaTeX](#embedded-latex)
    -   [Literal examples](#literal-examples)
    -   [Images](#images)
    -   [Creating Footnotes](#creating-footnotes)
-   [Exporting](#exporting)
    -   [The Export Dispatcher](#the-export-dispatcher)
    -   [Export Settings](#export-settings)
    -   [Table of Contents](#table-of-contents-2)
    -   [Include Files](#include-files)
    -   [Comment Lines](#comment-lines)
    -   [ASCII/UTF-8 Export](#ascii-utf-8-export)
    -   [HTML Export](#html-export)
    -   [LaTeX Export](#latex-export)
    -   [iCalendar Export](#icalendar-export)
-   [Publishing](#publishing)
-   [Working with Source Code](#working-with-source-code)
-   [Miscellaneous](#miscellaneous)
-   [Org-roam](#org-roam)
    -   [Setting up Org-roam](#setting-up-org-roam)
    -   [Nodes](#nodes)
    -   [Linking nodes](#linking-nodes)
    -   [Tags, aliases and references](#tags-aliases-and-references)
    -   [Dailies](#dailies)
    -   [Org-roam and the agenda](#org-roam-and-the-agenda)
    -   [Another diary: org-journal](#another-diary-org-journal)
-   [From stock keys to Doom keys](#from-stock-keys-to-doom-keys)
-   [Known problems](#known-problems)



<a id="copying"></a>

# Copying

Copyright &copy; 2004&ndash;2026  Free Software Foundation, Inc.

Copyright &copy; 2026  piakbt (Doom Emacs
adaptation, see [History](#history)).

> Permission is granted to copy, distribute and/or modify this document
> under the terms of the GNU Free Documentation License, Version 1.3 or
> any later version published by the Free Software Foundation; with no
> Invariant Sections, with the Front-Cover Texts being &ldquo;A GNU Manual,&rdquo;
> and with the Back-Cover Texts as in (a) below.  A copy of the license
> is included in the file `LICENSE`, entitled &ldquo;GNU Free Documentation
> License,&rdquo; which is distributed together with this guide.
> 
> (a) The FSF&rsquo;s Back-Cover Text is: &ldquo;You have the freedom to copy and
> modify this GNU manual.&rdquo;

This is a modified version.  It is not published or endorsed by the Org
developers, the Free Software Foundation, or the Doom Emacs project.


<a id="history"></a>

# History

-   **2026:** *Org Mode Compact Guide for Doom Emacs*, published by the owner
    of this repository.  Adapted by Claude Opus 5.6 (Anthropic).  Keys,
    defaults and setup instructions were replaced with those of Doom Emacs;
    the sections &ldquo;How to read the keys&rdquo; and &ldquo;Text objects&rdquo; and the chapters
    &ldquo;Cheat Sheet&rdquo;, &ldquo;Org-roam&rdquo;, &ldquo;From stock keys to Doom keys&rdquo; and &ldquo;Known problems&rdquo; were
    added.  Based on commit `a58ac34` of the Org repository.
-   **2004&ndash;2026:** *Org Mode Compact Guide*, by the Org Mode Developers,
    published by the Free Software Foundation, Inc.  Available at
    <https://orgmode.org/orgguide.html>.


<a id="introduction"></a>

# Introduction

Org is a mode for keeping notes, maintaining TODO lists, and doing
project planning with a fast and effective plain-text system.  It is
also an authoring and publishing system, and it supports working with
source code for literate programming and reproducible research.

This document is the official [Org Mode Compact Guide](https://orgmode.org/orgguide.html) rewritten for
[Doom Emacs](https://github.com/doomemacs/doomemacs) with its default Evil (Vim) bindings.  The concepts and most
of the prose come from the original.  The keys, the defaults and the
setup instructions are Doom&rsquo;s, and the chapter on [Org-roam](#org-roam) is new.  It
is intended for beginners who would shy back from a 200 pages manual
because of sheer size.


## How to read the keys

Plain keys such as <kbd>SPC m t</kbd> are pressed in **Normal** state.
Keys marked <kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> are meant for **Insert** state, and keys
marked <kbd class="v" title="Visual state">&lt;</kbd><sup>v</sup> for **Visual** state.  The name in parentheses is the
Emacs command, which you can always run with <kbd>SPC :</kbd> (or
<kbd>M-x</kbd>).

-   <kbd>SPC</kbd> is the *leader*: commands that work anywhere.
-   <kbd>SPC m</kbd> is the *local leader*: commands for the current major
    mode, here Org.
-   In Insert state, use <kbd class="i" title="Insert state">M-SPC</kbd><sup>i</sup> and <kbd class="i" title="Insert state">M-SPC m</kbd><sup>i</sup> instead.
-   <kbd>C-</kbd>, <kbd>M-</kbd> and <kbd>S-</kbd> stand for Control,
    Alt (Meta) and Shift.  <kbd>M-L</kbd> is Alt+Shift+l.

> **Prefix arguments.**  The original manual says <kbd>C-u</kbd> everywhere.
> In Doom <kbd>C-u</kbd> scrolls up, and the prefix argument is
> <kbd>SPC u</kbd>: &ldquo;<kbd>C-u C-c C-t</kbd>&rdquo; becomes <kbd>SPC u SPC m t</kbd>.
> In Insert state it is <kbd class="i" title="Insert state">M-SPC u</kbd><sup>i</sup>.

If you wait after any prefix, a pop-up lists what can follow.  To
look keys up yourself:

-   **<kbd>SPC h k</kbd> (`helpful-key`):** What does this key do?
-   **<kbd>SPC h w</kbd> (`where-is`):** Which key runs this command?
-   **<kbd>SPC h b b</kbd> (`embark-bindings`):** Search all active bindings.

Nearly all the original <kbd>C-c ...</kbd> keys still work in Doom, so
nothing you find in other tutorials is lost.  See [From stock keys to Doom keys](#from-stock-keys-to-doom-keys)
for a conversion table.

**Terminal users:** many terminals cannot send <kbd>C-RET</kbd>,
<kbd>C-S-h</kbd> or <kbd>C-,</kbd>.  If a key does nothing, use the
alternative given next to it, or run Emacs as a graphical application.


## Installation

Org is part of Doom&rsquo;s `:lang` modules and is enabled by default.  Open
your private configuration with <kbd>SPC f p</kbd>, choose `init.el`, and
make sure the `org` line is not commented out:

```emacs-lisp
(doom! :lang
       (org +roam))   ; plain `org' if you do not want Org-roam
```

After changing `init.el`, run `doom sync` in a shell and restart Emacs.

Your notes live in `org-directory`, which is `~/org/` by default.  Set it
in `config.el`, outside any `after!` block, because it must be known
before Org loads:

```emacs-lisp
(setq org-directory "~/org/")
```

Other Org settings belong inside `after!`, otherwise Doom&rsquo;s own defaults
may overwrite them:

```emacs-lisp
(after! org
  (setq org-log-done 'time))
```

Every `setq` in this guide is meant to go into such an `(after! org ...)`
block.  Apply changes to `config.el` with <kbd>SPC h r r</kbd>
(`doom/reload`) or by restarting Emacs.


## Activation

There is nothing to activate.  Files with extension `.org` are put into
Org mode automatically, and Doom already defines global keys for the
commands that are useful in any buffer:

-   **<kbd>SPC n l</kbd> (`org-store-link`):** Store a link to this place.
-   **<kbd>SPC n a</kbd> (`org-agenda`):** Open the agenda dispatcher.
-   **<kbd>SPC X</kbd>, <kbd>SPC n n</kbd> (`org-capture`):** Capture a note
    or task.
-   **<kbd>SPC n f</kbd> (`+default/find-in-notes`):** Find a file in
    `org-directory`.
-   **<kbd>SPC n s</kbd> (`+default/org-notes-search`):** Search the text of
    your notes.


## Feedback

If you find problems with the keys or Doom-specific text in this
adaptation, report them to the repository you got it from, not to the
Org developers.  For problems with Org itself, first try to reproduce
them without Doom, then see the [main manual](https://orgmode.org/manual/Feedback.html).


<a id="cheat-sheet"></a>

# Cheat Sheet

The keys worth learning first.  They are meant for Normal state; the title of
each table leads to the chapter that explains them.  If you forget the rest,
<kbd>SPC m</kbd> in an Org file and <kbd>SPC n</kbd> anywhere open menus that list it.

**Read the keys as words.**  Doom&rsquo;s menus are named, and most letters are the first
letter of the name: <kbd>SPC n r f</kbd> is *notes, roam, find*.  The last column
spells this out.  <kbd>m</kbd> opens the menu of the current major *mode*, here Org.
The rules behind it are in
[Keys as words](https://piakbt.github.io/doom-emacs-guide/doom-emacs-reference.html#keys-as-words).

**Capture or scratch?**  <kbd>SPC X</kbd> (capital) captures a note and *files* it in
your Org files.  <kbd>SPC x</kbd> opens the *scratch buffer*, a draft pad that belongs to
no file.  Its text is kept, but it is not among your notes, and the agenda does not
see it.

**[Write things down and find them](#capture-refile-archive)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Capture: write down a task or a note, from anywhere</td>
<td class="org-left"><kbd>SPC X</kbd></td>
<td class="org-left">not a word; small <code>x</code> is scratch</td>
</tr>

<tr>
<td class="org-left">Finish it / throw it away</td>
<td class="org-left"><kbd>C-c C-c</kbd> / <kbd>C-c C-k</kbd></td>
<td class="org-left">Emacs&rsquo; usual pair: do it / kill it</td>
</tr>

<tr>
<td class="org-left">Open a file from your notes folder</td>
<td class="org-left"><kbd>SPC n f</kbd></td>
<td class="org-left"><b>n</b>otes, <b>f</b>ind</td>
</tr>

<tr>
<td class="org-left">Search the text of all notes</td>
<td class="org-left"><kbd>SPC n s</kbd></td>
<td class="org-left"><b>n</b>otes, <b>s</b>earch</td>
</tr>

<tr>
<td class="org-left">Move an entry to another heading or file</td>
<td class="org-left"><kbd>SPC m r r</kbd></td>
<td class="org-left"><b>m</b>ode, <b>r</b>efile, <b>r</b>efile</td>
</tr>

<tr>
<td class="org-left">Archive a finished tree</td>
<td class="org-left"><kbd>SPC m A</kbd></td>
<td class="org-left"><b>m</b>ode, <b>A</b>rchive</td>
</tr>
</tbody>
</table>

**[Move and fold](#motion)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Fold or unfold a heading</td>
<td class="org-left"><kbd>TAB</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Fold or unfold the whole file</td>
<td class="org-left"><kbd>S-TAB</kbd></td>
<td class="org-left">Shift: the whole file</td>
</tr>

<tr>
<td class="org-left">Next / previous heading of the same level</td>
<td class="org-left"><kbd>] h</kbd> / <kbd>[ h</kbd></td>
<td class="org-left"><b>h</b>eading</td>
</tr>

<tr>
<td class="org-left">Up to the parent heading</td>
<td class="org-left"><kbd>z u</kbd></td>
<td class="org-left"><b>u</b>p</td>
</tr>

<tr>
<td class="org-left">Go to a heading in this file / in all agenda files</td>
<td class="org-left"><kbd>SPC m .</kbd> / <kbd>SPC m /</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Back to where you were</td>
<td class="org-left"><kbd>C-o</kbd></td>
<td class="org-left"><b>o</b>ld place</td>
</tr>
</tbody>
</table>

**[Headings and lists](#structure-editing)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">New heading or item below / above</td>
<td class="org-left"><kbd>C-RET</kbd> / <kbd>C-S-RET</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Raise or lower the level of a heading</td>
<td class="org-left"><kbd>M-h</kbd> / <kbd>M-l</kbd></td>
<td class="org-left">Vim&rsquo;s left / right</td>
</tr>

<tr>
<td class="org-left">The same with everything below it</td>
<td class="org-left"><kbd>M-H</kbd> / <kbd>M-L</kbd></td>
<td class="org-left">Shift: the whole tree</td>
</tr>

<tr>
<td class="org-left">Move a tree, item or table row up / down</td>
<td class="org-left"><kbd>M-k</kbd> / <kbd>M-j</kbd></td>
<td class="org-left">Vim&rsquo;s up / down</td>
</tr>

<tr>
<td class="org-left">Show only this tree / everything again</td>
<td class="org-left"><kbd>SPC m s n</kbd> / <kbd>SPC m s N</kbd></td>
<td class="org-left"><b>m</b>ode, <b>s</b>ubtree, <b>n</b>arrow; capital: the opposite</td>
</tr>
</tbody>
</table>

**[Tasks](#todo-items)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Set the state of a task</td>
<td class="org-left"><kbd>SPC m t</kbd></td>
<td class="org-left"><b>m</b>ode, <b>t</b>odo</td>
</tr>

<tr>
<td class="org-left">Priority</td>
<td class="org-left"><kbd>SPC m p p</kbd></td>
<td class="org-left"><b>m</b>ode, <b>p</b>riority, <b>p</b>riority</td>
</tr>

<tr>
<td class="org-left">Tags</td>
<td class="org-left"><kbd>SPC m q</kbd></td>
<td class="org-left">not a word; think <b>q</b>uick labels</td>
</tr>

<tr>
<td class="org-left">Tick a checkbox; do the obvious thing at the cursor</td>
<td class="org-left"><kbd>SPC m x</kbd> / <kbd>RET</kbd></td>
<td class="org-left">an <b>x</b> in the box</td>
</tr>
</tbody>
</table>

**[Dates and time](#dates-and-times)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Plan for a day / set a deadline</td>
<td class="org-left"><kbd>SPC m d s</kbd> / <kbd>SPC m d d</kbd></td>
<td class="org-left"><b>m</b>ode, <b>d</b>ate, <b>s</b>chedule / <b>d</b>eadline</td>
</tr>

<tr>
<td class="org-left">Insert a date / a date the agenda ignores</td>
<td class="org-left"><kbd>SPC m d t</kbd> / <kbd>SPC m d T</kbd></td>
<td class="org-left"><b>m</b>ode, <b>d</b>ate, <b>t</b>ime; capital: inactive</td>
</tr>

<tr>
<td class="org-left">Start / stop the clock on a task</td>
<td class="org-left"><kbd>SPC m c i</kbd> / <kbd>SPC m c o</kbd></td>
<td class="org-left"><b>m</b>ode, <b>c</b>lock, <b>i</b>n / <b>o</b>ut</td>
</tr>

<tr>
<td class="org-left">Go to the task that is being timed</td>
<td class="org-left"><kbd>SPC n o</kbd></td>
<td class="org-left"><b>n</b>otes, <b>o</b>ngoing clock</td>
</tr>
</tbody>
</table>

**[Links, tables, code](#hyperlinks)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Remember a link to this place / insert a link</td>
<td class="org-left"><kbd>SPC n l</kbd> / <kbd>SPC m l l</kbd></td>
<td class="org-left"><b>n</b>otes, <b>l</b>ink / <b>m</b>ode, <b>l</b>ink, <b>l</b>ink</td>
</tr>

<tr>
<td class="org-left">Follow a link, run a code block</td>
<td class="org-left"><kbd>RET</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Edit a code block in its own buffer</td>
<td class="org-left"><kbd>SPC m '</kbd></td>
<td class="org-left">the quote marks a block</td>
</tr>

<tr>
<td class="org-left">Insert a table / tidy it up</td>
<td class="org-left"><kbd>SPC m b c</kbd> / <kbd>SPC m b a</kbd></td>
<td class="org-left"><b>m</b>ode, ta<b>b</b>le, <b>c</b>reate / <b>a</b>lign</td>
</tr>

<tr>
<td class="org-left">Insert a row / a column</td>
<td class="org-left"><kbd>SPC m b i r</kbd> / <kbd>SPC m b i c</kbd></td>
<td class="org-left"><b>m</b>ode, ta<b>b</b>le, <b>i</b>nsert, <b>r</b>ow / <b>c</b>olumn</td>
</tr>

<tr>
<td class="org-left">Export to HTML, PDF and others</td>
<td class="org-left"><kbd>SPC m e</kbd></td>
<td class="org-left"><b>m</b>ode, <b>e</b>xport</td>
</tr>
</tbody>
</table>

**[The agenda](#agenda-views)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Open the agenda menu, from anywhere</td>
<td class="org-left"><kbd>SPC n a</kbd></td>
<td class="org-left"><b>n</b>otes, <b>a</b>genda</td>
</tr>

<tr>
<td class="org-left">Open the task under the cursor</td>
<td class="org-left"><kbd>RET</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Set its state</td>
<td class="org-left"><kbd>t</kbd></td>
<td class="org-left"><b>t</b>odo</td>
</tr>

<tr>
<td class="org-left">One day later / earlier</td>
<td class="org-left"><kbd>L</kbd> / <kbd>H</kbd></td>
<td class="org-left">Vim&rsquo;s right / left</td>
</tr>

<tr>
<td class="org-left">Next / previous week or day</td>
<td class="org-left"><kbd>]</kbd> / <kbd>[</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Go to today</td>
<td class="org-left"><kbd>.</kbd></td>
<td class="org-left">&nbsp;</td>
</tr>

<tr>
<td class="org-left">Refresh / leave</td>
<td class="org-left"><kbd>g r</kbd> / <kbd>q</kbd></td>
<td class="org-left"><b>r</b>efresh / <b>q</b>uit</td>
</tr>
</tbody>
</table>

**[Org-roam](#org-roam)**

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">What</th>
<th scope="col" class="org-left">Keys</th>
<th scope="col" class="org-left">Remember</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">Find a note or create it</td>
<td class="org-left"><kbd>SPC n r f</kbd></td>
<td class="org-left"><b>n</b>otes, <b>r</b>oam, <b>f</b>ind</td>
</tr>

<tr>
<td class="org-left">Insert a link to a note</td>
<td class="org-left"><kbd>SPC n r i</kbd></td>
<td class="org-left"><b>n</b>otes, <b>r</b>oam, <b>i</b>nsert</td>
</tr>

<tr>
<td class="org-left">Show what links here</td>
<td class="org-left"><kbd>SPC n r r</kbd></td>
<td class="org-left"><b>n</b>otes, <b>r</b>oam, <b>r</b>oam</td>
</tr>

<tr>
<td class="org-left">Today&rsquo;s note</td>
<td class="org-left"><kbd>SPC n r d t</kbd></td>
<td class="org-left"><b>n</b>otes, <b>r</b>oam, <b>d</b>ate, <b>t</b>oday</td>
</tr>
</tbody>
</table>


<a id="document-structure"></a>

# Document Structure

Org is an outliner.  Outlines allow a document to be organized in
a hierarchical structure, which, at least for me, is the best
representation of notes and thoughts.  An overview of this structure
is achieved by folding, i.e., hiding large parts of the document to
show only the general document structure and the parts currently being
worked on.  In Doom you fold with <kbd>TAB</kbd> or with the Vim fold
keys that start with <kbd>z</kbd>.


<a id="headlines"></a>

## Headlines

Headlines define the structure of an outline tree.  The headlines in
Org start on the left margin<sup><a id="fnr.1" class="footref" href="#fn.1" role="doc-backlink">1</a></sup> with one or more stars followed by
a space.  For example:

```
* First (top) level headline
** Second level
*** Third level
    some text
*** Third level
    more text
* Another first (top) level headline
```

Note that a headline named after `org-footnote-section`, which
defaults to `Footnotes`, is considered as special.  A subtree with
this headline will be silently ignored by exporting functions.

Some people find the many stars too noisy and would prefer an outline
that has whitespace followed by a single star as headline starters.
See [Miscellaneous](#miscellaneous) for a setup to realize this.


<a id="visibility-cycling"></a>

## Visibility Cycling

Outlines make it possible to hide parts of the text in the buffer.

-   **<kbd>TAB</kbd> (`org-cycle`), <kbd>z a</kbd> (`+org/toggle-fold`):** Fold or unfold the subtree at point.  This differs from stock Org,
    where <kbd>TAB</kbd> rotates through three states.  Doom only toggles
    between two:
    
        ,-> FOLDED -> CHILDREN --.
        '------------------------'

-   **<kbd>z O</kbd> (`org-fold-show-subtree`):** Open the whole subtree, including everything below it.

-   **<kbd>z o</kbd> (`+org/open-fold`), <kbd>z c</kbd> (`+org/close-fold`):** Open or close the fold at point.

-   **<kbd>S-TAB</kbd>, <kbd>z A</kbd> (`org-shifttab`):** *Global cycling*: Rotate the entire buffer among the states
    
        ,-> OVERVIEW -> CONTENTS -> SHOW ALL --.
        '--------------------------------------'
    
    With a count, e.g. <kbd>2 S-TAB</kbd>, show headlines down to that
    level.

-   **<kbd>z M</kbd> (`+org/close-all-folds`), <kbd>z R</kbd> (`+org/open-all-folds`):** Close or open all folds in the buffer.

-   **<kbd>z m</kbd> (`+org/hide-next-fold-level`), <kbd>z r</kbd> (`+org/show-next-fold-level`):** Show one level less or one level more in the whole buffer.

If you prefer the three-state <kbd>TAB</kbd> of stock Org, add this to
`config.el`:

```emacs-lisp
(after! org
  (remove-hook 'org-tab-first-hook #'+org-cycle-only-current-subtree-h))
```

When Emacs first visits an Org file, all file content is visible.  This
can be configured through the variable `org-startup-folded`, or on
a per-file basis by adding a `STARTUP` keyword to `overview`, `content`,
`showall`, `showeverything` or `show<n>levels` (n = 2..5) like this:

    #+STARTUP: content


<a id="motion"></a>

## Motion

The following commands jump to other headlines in the buffer.

-   **<kbd>] ]</kbd> (`org-next-visible-heading`):** Next heading.
-   **<kbd>[ [</kbd> (`org-previous-visible-heading`):** Previous heading.
-   **<kbd>] h</kbd>, <kbd>C-j</kbd> (`org-forward-heading-same-level`):** Next heading same level.
-   **<kbd>[ h</kbd>, <kbd>C-k</kbd> (`org-backward-heading-same-level`):** Previous heading same level.
-   **<kbd>z u</kbd> (`outline-up-heading`):** Backward to higher level
    heading.
-   **<kbd>SPC m .</kbd> (`consult-org-heading`):** Jump to any heading in
    this file, with completion.
-   **<kbd>SPC m /</kbd> (`consult-org-agenda`):** Jump to any heading in your
    agenda files.

More places to jump to are under <kbd>SPC m g</kbd>.  <kbd>SPC m g g</kbd> and
<kbd>SPC m g G</kbd> do the same as the two keys above.

-   **<kbd>SPC m g c</kbd> (`org-clock-goto`):** The task that is being timed.
-   **<kbd>SPC m g x</kbd> (`org-capture-goto-last-stored`):** The entry you captured
    last.
-   **<kbd>SPC m g r</kbd> (`org-refile-goto-last-stored`):** The entry you refiled
    last.

A second family moves by *element* (paragraph, list, table, heading):

-   **<kbd>g j</kbd> (`org-forward-element`), <kbd>g k</kbd> (`org-backward-element`):** Next or previous element.
-   **<kbd>g h</kbd> (`org-up-element`), <kbd>g l</kbd> (`org-down-element`):** Out to the parent element, or into the first child.
-   **<kbd>g H</kbd> (`evil-org-top`):** Top-level heading of this tree.

<kbd>C-o</kbd> takes you back to where you were before a jump.


<a id="structure-editing"></a>

## Structure Editing

-   **<kbd>C-RET</kbd> (`+org/insert-item-below`):** Insert a new heading of the same level below the current subtree and
    enter Insert state.  If the current heading is a TODO item, the new
    one is too.  In a list this adds an item, in a table a row.

-   **<kbd>C-S-RET</kbd> (`+org/insert-item-above`):** The same, above the current heading.

-   **<kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> (`org-meta-return`):** Insert a new heading or list item from Insert state.  This also works
    in terminals: type <kbd>A</kbd>, then <kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup>.  The new heading
    goes after the current subtree, and the line is not split<sup><a id="fnr.2" class="footref" href="#fn.2" role="doc-backlink">2</a></sup>.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert new TODO entry with same level as current heading.

-   **<kbd>C-M-RET</kbd> (`org-insert-subheading`):** Insert a heading one level deeper.

-   **<kbd>M-h</kbd> (`org-metaleft`), <kbd>M-l</kbd> (`org-metaright`):** Promote or demote the current heading by one level, leaving its
    children alone.  Also <kbd>&lt; &lt;</kbd> and <kbd>&gt; &gt;</kbd>, and in Insert
    state <kbd class="i" title="Insert state">C-d</kbd><sup>i</sup> and <kbd class="i" title="Insert state">C-t</kbd><sup>i</sup>, as in Vim.

-   **<kbd>M-H</kbd> (`org-shiftmetaleft`), <kbd>M-L</kbd> (`org-shiftmetaright`):** Promote or demote the whole subtree.  Also <kbd>SPC m s h</kbd> and
    <kbd>SPC m s l</kbd>.

-   **<kbd>M-k</kbd> (`org-metaup`), <kbd>M-j</kbd> (`org-metadown`):** Move subtree up or down, i.e., swap with previous or next subtree of
    same level.

-   **<kbd>SPC m s d</kbd> (`org-cut-subtree`):** Cut the subtree.  Paste it back with <kbd>p</kbd>.

-   **<kbd>SPC m r r</kbd> (`org-refile`):** Refile entry or region to a different location.  See [Refile and Copy](#refile-and-copy).

-   **<kbd>SPC m s n</kbd> (`org-narrow-to-subtree`), <kbd>SPC m s N</kbd> (`widen`):** Narrow buffer to current subtree and widen it again.

-   **<kbd>SPC m s b</kbd> (`org-tree-to-indirect-buffer`):** Open the current subtree in a buffer of its own.  It is the same text: changes
    appear in both places.  Close it with <kbd>SPC b k</kbd> to return to the file.

-   **<kbd>SPC m h</kbd> (`org-toggle-heading`):** Turn a line of text into a heading, or back.

When there is an active region (Visual state), promotion and demotion
work on all headlines in the region.


### Text objects

Doom adds Org text objects that combine with the usual Evil operators:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Object</th>
<th scope="col" class="org-left">Meaning</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><kbd>a R</kbd>, <kbd>i R</kbd></td>
<td class="org-left">a subtree, with or without its heading</td>
</tr>

<tr>
<td class="org-left"><kbd>a r</kbd>, <kbd>i r</kbd></td>
<td class="org-left">a larger element: list, table, block</td>
</tr>

<tr>
<td class="org-left"><kbd>a E</kbd>, <kbd>i E</kbd></td>
<td class="org-left">an element: paragraph, list item, table row</td>
</tr>

<tr>
<td class="org-left"><kbd>a e</kbd>, <kbd>i e</kbd></td>
<td class="org-left">an object: link, timestamp, table cell, bold text</td>
</tr>
</tbody>
</table>

For example, <kbd>v a R d</kbd> deletes a subtree and <kbd>v a R M-l</kbd>
demotes all of its headings.  <kbd>d a R</kbd> and <kbd>y a R</kbd> are
meant to work as well, but see [Known problems](#known-problems).


<a id="sparse-trees"></a>

## Sparse Trees

An important feature of Org mode is the ability to construct *sparse
trees* for selected information in an outline tree, so that the entire
document is folded as much as possible, but the selected information
is made visible along with the headline structure above it<sup><a id="fnr.3" class="footref" href="#fn.3" role="doc-backlink">3</a></sup>.
Just try it out and you will see immediately how it works.

Org mode contains several commands creating such trees, all these
commands can be accessed through a dispatcher:

-   **<kbd>SPC m s s</kbd> (`org-sparse-tree`):** This prompts for an extra key to select a sparse-tree creating
    command.

-   **<kbd>SPC m s s r</kbd> (`org-occur`):** Occur.  Prompts for a regexp and shows a sparse tree with all
    matches.  Each match is also highlighted; the highlights disappear
    by pressing <kbd>ESC</kbd> in Normal state.
    
    The other sparse tree commands select headings based on TODO
    keywords, tags, or properties and will be discussed later in this
    manual.

Use <kbd>z R</kbd> to see the whole document again.


<a id="plain-lists"></a>

## Plain Lists

Within an entry of the outline tree, hand-formatted lists can provide
additional structure.  They also provide a way to create lists of
checkboxes (see [Checkboxes](#checkboxes)).  Org supports editing such lists, and
every exporter (see [Exporting](#exporting)) can parse and format them.

Org knows ordered lists, unordered lists, and description lists.

-   *Unordered* list items start with `-`, `+`, or `*` as bullets.

-   *Ordered* list items start with `1.`, or `1)`.

-   *Description* list use `::` to separate the *term* from the
    description.

Items belonging to the same list must have the same indentation on the
first line.  An item ends before the next line that is indented like
its bullet/number, or less.  A list ends when all items are closed, or
before two blank lines.  An example:

```
* Lord of the Rings
  My favorite scenes are (in this order)
  1. The attack of the Rohirrim
  2. Eowyn's fight with the witch king
     + this was already my favorite scene in the book
     + I really like Miranda Otto.
  Important actors in this film are:
  - Elijah Wood :: He plays Frodo
  - Sean Astin :: He plays Sam, Frodo's friend.
```

The following commands act on items when point is in the first line of
an item (the line with the bullet or number).

-   **<kbd>TAB</kbd> (`org-cycle`):** Items can be folded just like headline levels.

-   **<kbd>C-RET</kbd> (`+org/insert-item-below`), <kbd>C-S-RET</kbd> (`+org/insert-item-above`):** Insert a new item below or above, and enter Insert state.  If the
    current item has a checkbox, the new one gets one too.

-   **<kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> (`org-meta-return`):** Insert new item at current level from Insert state.  Note that plain
    <kbd class="i" title="Insert state">RET</kbd><sup>i</sup> and <kbd>o</kbd> only continue the text of the current
    item; they do not start a new one.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert a new item with a checkbox (see [Checkboxes](#checkboxes)).

-   **<kbd>M-k</kbd> (`org-metaup`), <kbd>M-j</kbd> (`org-metadown`):** Move the item including subitems up/down (swap with previous/next
    item of same indentation).  If the list is ordered, renumbering is
    automatic.

-   **<kbd>M-h</kbd> (`org-metaleft`), <kbd>M-l</kbd> (`org-metaright`):** Decrease/increase the indentation of an item, leaving children
    alone.

-   **<kbd>M-H</kbd> (`org-shiftmetaleft`), <kbd>M-L</kbd> (`org-shiftmetaright`):** Decrease/increase the indentation of the item, including subitems.
    In Insert state, <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> and <kbd class="i" title="Insert state">S-TAB</kbd><sup>i</sup> do the same.

-   **<kbd>RET</kbd> (`+org/dwim-at-point`), <kbd>SPC m x</kbd> (`org-toggle-checkbox`):** If there is a checkbox (see [Checkboxes](#checkboxes)) in the item line, toggle
    the state of the checkbox.

-   **<kbd>SPC m -</kbd> (`org-ctrl-c-minus`):** Cycle the entire list level through the different itemize/enumerate
    bullets (`-`, `+`, `*`, `1.`, `1)`).  Also <kbd>C-S-l</kbd> and
    <kbd>C-S-h</kbd>.

-   **<kbd>SPC m i</kbd> (`org-toggle-item`):** Turn lines of text into list items, or back.


<a id="tables"></a>

# Tables

Org comes with a fast and intuitive table editor.  Spreadsheet-like
calculations are supported in connection with the Emacs Calc package
(see [GNU Emacs Calculator Manual](https://www.gnu.org/software/emacs/manual/html_mono/calc.html)).

Org makes it easy to format tables in plain ASCII.  Any line with `|`
as the first non-whitespace character is considered part of a table.
`|` is also the column separator.  A table might look like this:

```
| Name  | Phone | Age |
|-------+-------+-----|
| Peter |  1234 |  17 |
| Anna  |  4321 |  25 |
```

Tables are mostly edited in **Insert** state.  A table is re-aligned
automatically each time you press <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> or <kbd class="i" title="Insert state">RET</kbd><sup>i</sup>
inside the table.  <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> also moves to the next field
(<kbd class="i" title="Insert state">RET</kbd><sup>i</sup> to the next row) and creates new table rows at the end
of the table or before horizontal lines.  The indentation of the table
is set by the first line.  Any line starting with `|-` is considered as
a horizontal separator line and will be expanded on the next re-align to
span the whole table width.  So, to create the above table, you would
only type

    |Name|Phone|Age|
    |-

and then press <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> to align the table and start filling in
fields.  Even faster would be to type `|Name|Phone|Age` followed by
<kbd class="i" title="Insert state">C-c RET</kbd><sup>i</sup>.

In Normal state <kbd>TAB</kbd> re-aligns the table but does not move to
the next field.


## Creation and conversion

-   **<kbd>SPC m b c</kbd> (`org-table-create-or-convert-from-region`):** Convert the active region to table: select the lines with
    <kbd>V</kbd> first.  If every line contains at least one TAB
    character, the function assumes that the material is tab separated.
    If every line contains a comma, comma-separated values (CSV) are
    assumed.  If not, lines are split at whitespace into fields.
    
    If there is no active region, this command creates an empty Org
    table.  But it is easier just to start typing, like
    `|Name|Phone|Age RET |- TAB`.


## Re-aligning and field motion

-   **<kbd>SPC m b a</kbd> (`org-table-align`):** Re-align the table without moving point.

-   **<kbd class="i" title="Insert state">TAB</kbd><sup>i</sup>, <kbd class="i" title="Insert state">C-l</kbd><sup>i</sup> (`org-table-next-field`):** Move to the next field.  <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> also re-aligns and creates
    a new row if necessary.

-   **<kbd class="i" title="Insert state">S-TAB</kbd><sup>i</sup>, <kbd class="i" title="Insert state">C-h</kbd><sup>i</sup> (`org-table-previous-field`):** Move to previous field.

-   **<kbd class="i" title="Insert state">RET</kbd><sup>i</sup>, <kbd class="i" title="Insert state">C-j</kbd><sup>i</sup> (`org-table-next-row`):** Move down to next row.  Creates a new row if necessary.

-   **<kbd class="i" title="Insert state">C-k</kbd><sup>i</sup> (`+org/table-previous-row`):** Move up to the previous row.

-   **<kbd>RET</kbd> (`+org/dwim-at-point`):** In Normal state: **clear the field** and enter Insert state to retype
    it.  Use <kbd>i</kbd> or <kbd>a</kbd> if you want to keep the contents.

-   **<kbd>C-S-k</kbd> (`org-shiftup`), <kbd>C-S-j</kbd> (`org-shiftdown`), <kbd>C-S-h</kbd> (`org-shiftleft`), <kbd>C-S-l</kbd> (`org-shiftright`):** Move a cell up, down, left, and right by swapping with adjacent
    cell.  In a terminal, use <kbd>S-UP</kbd> and friends in Normal state.


## Column and row editing

-   **<kbd>M-h</kbd> (`org-metaleft`), <kbd>M-l</kbd> (`org-metaright`):** Move the current column left/right.

-   **<kbd>M-H</kbd> (`org-shiftmetaleft`), <kbd>SPC m b d c</kbd> (`org-table-delete-column`):** Kill the current column.

-   **<kbd>M-L</kbd> (`org-shiftmetaright`), <kbd>SPC m b i c</kbd> (`org-table-insert-column`):** Insert a new column at point position.

-   **<kbd>M-k</kbd> (`org-metaup`), <kbd>M-j</kbd> (`org-metadown`):** Move the current row up/down.

-   **<kbd>M-K</kbd> (`org-shiftmetaup`), <kbd>SPC m b d r</kbd> (`org-table-kill-row`):** Kill the current row or horizontal line.

-   **<kbd>M-J</kbd> (`org-shiftmetadown`), <kbd>SPC m b i r</kbd> (`org-table-insert-row`):** Insert a new row above the current row.

-   **<kbd>o</kbd> (`evil-org-open-below`), <kbd>O</kbd> (`evil-org-open-above`):** Insert a new row below or above and start typing in it.

-   **<kbd>SPC m b -</kbd>, <kbd>SPC m b i h</kbd> (`org-table-insert-hline`):** Insert a horizontal line below current row.  With a prefix argument
    (<kbd>SPC u</kbd>), the line is created above the current line.

-   **<kbd>SPC m b i H</kbd> (`org-table-hline-and-move`):** Insert a horizontal line below current row, and move the point into
    the row below that line.

-   **<kbd>SPC m b s</kbd> (`org-table-sort-lines`):** Sort the table lines in the region.  The position of point indicates
    the column to be used for sorting, and the range of lines is the
    range between the nearest horizontal separator lines, or the entire
    table.

-   **<kbd>SPC m b f</kbd> (`org-table-edit-formulas`), <kbd>SPC m b r</kbd> (`org-table-recalculate`):** Edit the formulas of the table, or recalculate the current row.

-   **<kbd>SPC m b R</kbd> (`org-table-recalculate-buffer-tables`):** Recalculate all tables of the file.

-   **<kbd>SPC m b p</kbd> (`org-plot/gnuplot`):** Draw a graph of the table.  This needs the `+gnuplot` flag on the `org` line in
    `init.el`, and the program Gnuplot.  A `#+PLOT:` line above the table says what
    to draw.


<a id="hyperlinks"></a>

# Hyperlinks

Like HTML, Org provides links inside a file, external links to other
files, Usenet articles, emails, and much more.

Org recognizes plain URIs, possibly wrapped within angle brackets, and
activate them as clickable links.  The general link format, however,
looks like this:

    [[LINK][DESCRIPTION]]

or alternatively

    [[LINK]]

Once a link in the buffer is complete, with all brackets present, Org
changes the display so that `DESCRIPTION` is displayed instead of
`[[LINK][DESCRIPTION]]` and `LINK` is displayed instead of `[[LINK]]`.
To edit the invisible LINK part, use <kbd>SPC m l l</kbd> with the point
on the link.  To see all links in raw form, use <kbd>SPC m l t</kbd>
(`org-toggle-link-display`).


## Internal links

If the link does not look like a URL, it is considered to be internal
in the current file.  The most important case is a link like
`[[#my-custom-id]]` which links to the entry with the `CUSTOM_ID` property
`my-custom-id`.

Links such as `[[My Target]]` or `[[My Target][Find my target]]` lead
to a text search in the current file for the corresponding target,
which looks like `<<My Target>>`.


## External Links

Org supports links to files, websites, Usenet and email messages, BBDB
database entries and links to both IRC conversations and their logs.
External links are URL-like locators.  They start with a short
identifying string followed by a colon.  There can be no space after
the colon.  Here are some examples:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>http://www.astro.uva.nl/=dominik</code></td>
<td class="org-left">on the web</td>
</tr>

<tr>
<td class="org-left"><code>file:/home/dominik/images/jupiter.jpg</code></td>
<td class="org-left">file, absolute path</td>
</tr>

<tr>
<td class="org-left"><code>/home/dominik/images/jupiter.jpg</code></td>
<td class="org-left">same as above</td>
</tr>

<tr>
<td class="org-left"><code>file:papers/last.pdf</code></td>
<td class="org-left">file, relative path</td>
</tr>

<tr>
<td class="org-left"><code>./papers/last.pdf</code></td>
<td class="org-left">same as above</td>
</tr>

<tr>
<td class="org-left"><code>file:projects.org</code></td>
<td class="org-left">another Org file</td>
</tr>

<tr>
<td class="org-left"><code>docview:papers/last.pdf::NNN</code></td>
<td class="org-left">open in DocView mode at page NNN</td>
</tr>

<tr>
<td class="org-left"><code>id:B7423F4D-2E8A-471B-8810-C40F074717E9</code></td>
<td class="org-left">link to heading by ID</td>
</tr>

<tr>
<td class="org-left"><code>news:comp.emacs</code></td>
<td class="org-left">Usenet link</td>
</tr>

<tr>
<td class="org-left"><code>mailto:adent@galaxy.net</code></td>
<td class="org-left">mail link</td>
</tr>

<tr>
<td class="org-left"><code>mhe:folder#id</code></td>
<td class="org-left">MH-E message link</td>
</tr>

<tr>
<td class="org-left"><code>rmail:folder#id</code></td>
<td class="org-left">Rmail message link</td>
</tr>

<tr>
<td class="org-left"><code>gnus:group#id</code></td>
<td class="org-left">Gnus article link</td>
</tr>

<tr>
<td class="org-left"><code>bbdb:R.*Stallman</code></td>
<td class="org-left">BBDB link (with regexp)</td>
</tr>

<tr>
<td class="org-left"><code>irc:/irc.com/#emacs/bob</code></td>
<td class="org-left">IRC link</td>
</tr>

<tr>
<td class="org-left"><code>info:org#Hyperlinks</code></td>
<td class="org-left">Info node link</td>
</tr>
</tbody>
</table>

File links can contain additional information to make Emacs jump to
a particular location in the file when following a link. This can be
a line number or a search option after a double colon. Here are a few
examples, together with an explanation:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>file:~/code/main.c::255</code></td>
<td class="org-left">Find line 255</td>
</tr>

<tr>
<td class="org-left"><code>file:~/xx.org::My Target</code></td>
<td class="org-left">Find <code>&lt;&lt;My Target&gt;&gt;</code></td>
</tr>

<tr>
<td class="org-left"><code>[[file:~/xx.org::#my-custom-id]]</code></td>
<td class="org-left">Find entry with a custom ID</td>
</tr>
</tbody>
</table>


## Handling Links

Org provides methods to create a link in the correct syntax, to insert
it into an Org file, and to follow the link.

The usual workflow is: go to the place you want to link *to* and store
a link, then return to your notes and insert it.

-   **<kbd>SPC n l</kbd> (`org-store-link`):** Store a link to the current location, from any buffer.  In an Org
    buffer <kbd>SPC m l s</kbd> does the same.

-   **<kbd>SPC m l l</kbd> (`org-insert-link`):** Insert a link.  This prompts for a link to be inserted into the
    buffer.  You can just type a link, or pick one of the stored links.
    You will be prompted for the description part of the link.  Select
    text with <kbd>v</kbd> first to use it as the description.
    
    When called with a prefix argument, <kbd>SPC u SPC m l l</kbd>, file
    name completion is used to link to a file.
    
    When point is on an existing link, the same key allows you to edit
    the link and description parts of the link.

-   **<kbd>RET</kbd> (`+org/dwim-at-point`):** Open link at point.  If the link points to an image, <kbd>RET</kbd>
    toggles the inline preview instead; use <kbd>C-c C-o</kbd>
    (`org-open-at-point`) to open the file.

-   **<kbd>C-o</kbd> (`better-jumper-jump-backward`):** Jump back to where you were before following the link.

-   **<kbd>] l</kbd> (`org-next-link`), <kbd>[ l</kbd> (`org-previous-link`):** Go to the next or previous link.

-   **<kbd>SPC m l y</kbd> (`+org/yank-link`), <kbd>SPC m l d</kbd> (`+org/remove-link`):** Copy the address of the link at point, or unlink it and keep the
    text.

-   **<kbd>SPC m l S</kbd> (`org-insert-last-stored-link`):** Insert the link you stored last, without asking.

-   **<kbd>SPC m l c</kbd> (`org-cliplink`):** Turn the web address on the clipboard into a link, with the title of the page
    as its description.  Doom looks the title up on the web.

-   **<kbd>SPC m l i</kbd> (`org-id-store-link`):** Store a link to the current heading by its `ID`, and create the `ID` if there is
    none.  Such a link still works after the heading is renamed or moved to another
    file.  <kbd>SPC m I</kbd> (`org-id-get-create`) only creates the `ID`.


<a id="todo-items"></a>

# TODO Items

Org mode does not require TODO lists to live in separate documents.
Instead, TODO items are part of a notes file, because TODO items
usually come up while taking notes!  With Org mode, simply mark any
entry in a tree as being a TODO item.  In this way, information is not
duplicated, and TODO items remain in the context from which they
emerged.

Org mode provides methods to give you an overview of all the things
that you have to do, collected from many files.


<a id="basic-todo-functionality"></a>

## Basic TODO Functionality

Any headline becomes a TODO item when it starts with the word `TODO`,
for example:

    *** TODO Write letter to Sam Fortune

The most important commands to work with TODO entries are:

-   **<kbd>SPC m t</kbd> (`org-todo`):** Choose the TODO state of the current item.  Doom shows a menu where
    a single letter picks the state: <kbd>SPC m t t</kbd> is `TODO`,
    <kbd>SPC m t d</kbd> is `DONE`, <kbd>SPC m t SPC</kbd> removes the
    keyword.
    
    The same can also be done &ldquo;remotely&rdquo; from the agenda buffer with the
    <kbd>t</kbd> command key (see [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer)).

-   **<kbd>RET</kbd> (`+org/dwim-at-point`):** On a TODO headline, switch directly between `TODO` and `DONE`.

-   **<kbd>C-S-l</kbd> (`org-shiftright`), <kbd>C-S-h</kbd> (`org-shiftleft`):** Select the following/preceding TODO state.  In a terminal, use
    <kbd>S-RIGHT</kbd> and <kbd>S-LEFT</kbd> in Normal state.

-   **<kbd>SPC m s s t</kbd> (`org-show-todo-tree`):** View TODO items in a *sparse tree* (see [Sparse Trees](#sparse-trees)).  Folds the
    entire buffer, but shows all TODO items&mdash;with not-DONE state&mdash;and
    the headings hierarchy above them.

-   **<kbd>SPC n t</kbd> (`org-todo-list`):** Show the global TODO list.  Collects the TODO items (with not-DONE
    states) from all agenda files (see [Agenda Views](#agenda-views)) into a single
    buffer.  See [The Global TODO List](#the-global-todo-list), for more information.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert a new TODO entry below the current one.

Changing a TODO state can also trigger tag changes.  See the docstring
of the option `org-todo-state-tags-triggers` for details.


<a id="multi-state-workflow"></a>

## Multi-state Workflow

You can use TODO keywords to indicate *sequential* working progress
states.  Doom comes with these, where the letter in parentheses is the
key you press after <kbd>SPC m t</kbd>:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Open</th>
<th scope="col" class="org-left">Closed</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><code>TODO(t)</code>, <code>PROJ(p)</code>, <code>LOOP(r)</code>, <code>STRT(s)</code>, <code>WAIT(w)</code>, <code>HOLD(h)</code>, <code>IDEA(i)</code></td>
<td class="org-left"><code>DONE(d)</code>, <code>KILL(k)</code></td>
</tr>

<tr>
<td class="org-left"><code>[ ](T)</code>, <code>[-](S)</code>, <code>[?](W)</code></td>
<td class="org-left"><code>[X](D)</code></td>
</tr>

<tr>
<td class="org-left">&nbsp;</td>
<td class="org-left"><code>OKAY(o)</code>, <code>YES(y)</code>, <code>NO(n)</code></td>
</tr>
</tbody>
</table>

To define your own, set `org-todo-keywords`:

```emacs-lisp
(after! org
  (setq org-todo-keywords
        '((sequence "TODO(t)" "FEEDBACK(f)" "VERIFY(v)" "|" "DONE(d)" "DELEGATED(D)"))))
```

The vertical bar separates the `TODO` keywords (states that *need
action*) from the `DONE` states (which need *no further action*).  If
you do not provide the separator bar, the last state is used as the
`DONE` state.

Sometimes you may want to use different sets of TODO keywords in
parallel.  For example, you may want to have the basic `TODO=/=DONE`,
but also a workflow for bug fixing.  Your setup would then look like
this:

```emacs-lisp
(after! org
  (setq org-todo-keywords
        '((sequence "TODO(t)" "|" "DONE(d)")
          (sequence "REPORT(r)" "BUG(b)" "KNOWNCAUSE(k)" "|" "FIXED(f)"))))
```

The keywords should all be different, this helps Org mode to keep
track of which subsequence should be used for a given entry.

To define TODO keywords that are valid only in a single file, use the
following text anywhere in the file.

```
#+TODO: TODO(t) | DONE(d)
#+TODO: REPORT(r) BUG(b) KNOWNCAUSE(k) | FIXED(f)
#+TODO: | CANCELED(c)
```

After changing one of these lines, use <kbd>C-c C-c</kbd> with the
cursor still in the line to make the changes known to Org mode.


<a id="progress-logging"></a>

## Progress Logging

To record a timestamp and a note when changing a TODO state, call the
command `org-todo` with a prefix argument.

-   **<kbd>SPC u SPC m t</kbd> (`org-todo`):** Prompt for a note and record the time of the TODO state change.
    Finish the note with <kbd>C-c C-c</kbd>.

Org mode can also automatically record a timestamp and optionally a
note when you mark a TODO item as DONE, or even each time you change
the state of a TODO item.  This system is highly configurable,
settings can be on a per-keyword basis and can be localized to a file
or even a subtree.  For information on how to clock working time for a
task, see [Clocking Work Time](#clocking-work-time).


### Closing items

The most basic logging is to keep track of *when* a certain TODO item
was marked as done.  This can be achieved with<sup><a id="fnr.4" class="footref" href="#fn.4" role="doc-backlink">4</a></sup>

```emacs-lisp
(after! org (setq org-log-done 'time))
```

Then each time you turn an entry from a TODO (not-done) state into any
of the DONE states, a line `CLOSED: [timestamp]` is inserted just
after the headline.

If you want to record a note along with the timestamp, use<sup><a id="fnr.5" class="footref" href="#fn.5" role="doc-backlink">5</a></sup>

```emacs-lisp
(after! org (setq org-log-done 'note))
```

You are then prompted for a note, and that note is stored below the
entry with a `Closing Note` heading.


### Tracking TODO state changes

You might want to keep track of TODO state changes.  You can either
record just a timestamp, or a time-stamped note for a change.  These
records are inserted after the headline as an itemized list.  When
taking a lot of notes, you might want to get the notes out of the way
into a drawer.  Customize the variable `org-log-into-drawer` to get
this behavior.

For state logging, Org mode expects configuration on a per-keyword
basis.  This is achieved by adding special markers `!` (for
a timestamp) and `@` (for a note) in parentheses after each keyword.
For example:

    #+TODO: TODO(t) WAIT(w@/!) | DONE(d!) CANCELED(c@)

defines TODO keywords and fast access keys, and also request that
a time is recorded when the entry is set to `DONE`, and that a note is
recorded when switching to `WAIT` or `CANCELED`.  The same syntax
works also when setting `org-todo-keywords`.


<a id="priorities"></a>

## Priorities

If you use Org mode extensively, you may end up with enough TODO items
that it starts to make sense to prioritize them.  Prioritizing can be
done by placing a *priority cookie* into the headline of a TODO item,
like this

    *** TODO [#A] Write letter to Sam Fortune

Org mode supports three priorities: `A`, `B`, and `C`.  `A` is the
highest, `B` the default if none is given.  Priorities make
a difference only in the agenda.

-   **<kbd>SPC m p p</kbd> (`org-priority`):** Set the priority of the current headline.  Press <kbd>A</kbd>,
    <kbd>B</kbd> or <kbd>C</kbd> to select a priority, or <kbd>SPC</kbd>
    to remove the cookie.

-   **<kbd>SPC m p u</kbd> (`org-priority-up`), <kbd>SPC m p d</kbd> (`org-priority-down`):** Increase/decrease the priority of the current headline.  Also
    <kbd>C-S-k</kbd> and <kbd>C-S-j</kbd>.


<a id="breaking-tasks-down-into-subtasks"></a>

## Breaking Tasks Down into Subtasks

It is often advisable to break down large tasks into smaller,
manageable subtasks.  You can do this by creating an outline tree
below a TODO item, with detailed subtasks on the tree.  To keep an
overview of the fraction of subtasks that have already been marked
as done, insert either `[/]` or `[%]` anywhere in the headline.  These
cookies are updated each time the TODO status of a child changes, or
when pressing <kbd>RET</kbd> on the cookie.  For example:

```
* Organize Party [33%]
** TODO Call people [1/2]
*** TODO Peter
*** DONE Sarah
** TODO Buy food
** DONE Talk to neighbor
```


<a id="checkboxes"></a>

## Checkboxes

Every item in a plain list (see [Plain Lists](#plain-lists)) can be made into
a checkbox by starting it with the string `[ ]`.  Checkboxes are not
included into the global TODO list, so they are often great to split
a task into a number of simple steps.

Here is an example of a checkbox list.

```
* TODO Organize party [2/4]
  - [-] call people [1/2]
    - [ ] Peter
    - [X] Sarah
  - [X] order food
```

Checkboxes work hierarchically, so if a checkbox item has children
that are checkboxes, toggling one of the children checkboxes makes the
parent checkbox reflect if none, some, or all of the children are
checked.

The following commands work with checkboxes:

-   **<kbd>RET</kbd> (`+org/dwim-at-point`), <kbd>SPC m x</kbd> (`org-toggle-checkbox`):** Toggle checkbox status at point.

-   **<kbd>SPC u SPC m x</kbd> (`org-toggle-checkbox`):** Add a checkbox to a plain list item, or remove it.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert a new item with a checkbox.  This works only if point is
    already in a plain list item (see [Plain Lists](#plain-lists)).  If the current
    item already has a checkbox, <kbd>C-RET</kbd> does the same.


<a id="tags"></a>

# Tags

An excellent way to implement labels and contexts for
cross-correlating information is to assign *tags* to headlines.  Org
mode has extensive support for tags.

Every headline can contain a list of tags; they occur at the end of
the headline.  Tags are normal words containing letters, numbers, `_`,
`@`, `#`, and `%`.  Tags must be preceded and followed by a single
colon, e.g., `:work:`.  Several tags can be specified, as in
`:work:urgent:`.  Tags by default are in bold face with the same color
as the headline.


## Tag inheritance

Tags make use of the hierarchical structure of outline trees.  If
a heading has a certain tag, all subheadings inherit the tag as well.
For example, in the list

```
* Meeting with the French group      :work:
** Summary by Frank                  :boss:notes:
*** TODO Prepare slides for him      :action:
```

the final heading has the tags `work`, `boss`, `notes`, and `action`
even though the final heading is not explicitly marked with those
tags.

You can also set tags that all entries in a file should inherit just
as if these tags were defined in a hypothetical level zero that
surrounds the entire file.  Use a line like this<sup><a id="fnr.6" class="footref" href="#fn.6" role="doc-backlink">6</a></sup>:

    #+FILETAGS: :Peter:Boss:Secret:


## Setting tags

Tags can simply be typed into the buffer at the end of a headline.
After a colon, completion offers existing tags.  There is also a special
command for inserting tags:

-   **<kbd>SPC m q</kbd> (`org-set-tags-command`):** Enter new tags for the current headline.  Org mode either offers
    completion or a special single-key interface for setting tags, see
    below.  <kbd>C-c C-c</kbd> on a headline does the same.

Org supports tag insertion based on a *list of tags*.  By default this
list is constructed dynamically, containing all tags currently used in
the buffer.  You may also globally specify a hard list of tags with
the variable `org-tag-alist`.  Finally you can set the default tags
for a given file using the `TAGS` keyword, like

    #+TAGS: @work @home @tennisclub
    #+TAGS: laptop car pc sailboat

By default Org mode uses the standard minibuffer completion facilities
for entering tags.  However, it also implements another, quicker, tag
selection method called *fast tag selection*.  This allows you to
select and deselect tags with just a single key press.  For this to
work well you should assign unique letters to most of your commonly
used tags.  You can do this globally by configuring the variable
`org-tag-alist` in `config.el`.  For example, you may find the need to
tag many items in different files with `@home`.  In this case you can
set something like:

```emacs-lisp
(after! org
  (setq org-tag-alist '(("@work" . ?w) ("@home" . ?h) ("laptop" . ?l))))
```

If the tag is only relevant to the file you are working on, then you
can instead set the `TAGS` keyword as:

    #+TAGS: @work(w)  @home(h)  @tennisclub(t)  laptop(l)  pc(p)


## Tag groups

A tag can be defined as a *group tag* for a set of other tags.  The
group tag can be seen as the &ldquo;broader term&rdquo; for its set of tags.

You can set group tags by using brackets and inserting a colon between
the group tag and its related tags:

    #+TAGS: [ GTD : Control Persp ]

or, if tags in the group should be mutually exclusive:

    #+TAGS: { Context : @Home @Work }

When you search for a group tag, it returns matches for all members in
the group and its subgroups.  In an agenda view, filtering by a group
tag displays or hides headlines tagged with at least one of the members
of the group or any of its subgroups.

If you want to ignore group tags temporarily, toggle group tags
support with <kbd>C-c C-x q</kbd> (`org-toggle-tags-groups`).


## Tag searches

-   **<kbd>SPC m s s m</kbd> (`org-match-sparse-tree`):** Create a sparse tree with all headlines matching a tags search.
    With a <kbd>SPC u</kbd> prefix argument, ignore headlines that are not
    a TODO line.

-   **<kbd>SPC n m</kbd> (`org-tags-view`):** Create a global list of tag matches from all agenda files.  See
    [Matching Tags and Properties](#matching-tags-and-properties).

-   **<kbd>SPC n a M</kbd> (`org-tags-view`):** Create a global list of tag matches from all agenda files, but check
    only TODO items.

These commands all prompt for a match string which allows basic
Boolean logic like `+boss+urgent-project1`, to find entries with tags
`boss` and `urgent`, but not `project1`, or `Kathy|Sally` to find
entries which are tagged, like `Kathy` or `Sally`.  The full syntax of
the search string is rich and allows also matching against TODO
keywords, entry levels and properties.  For a more detailed description
with many examples, see [Matching Tags and Properties](#matching-tags-and-properties).


<a id="properties"></a>

# Properties

Properties are key-value pairs associated with an entry.  They live in
a special drawer with the name `PROPERTIES`.  Each property is
specified on a single line, with the key (surrounded by colons) first,
and the value after it:

```
* CD collection
** Classic
*** Goldberg Variations
    :PROPERTIES:
    :Title:     Goldberg Variations
    :Composer:  J.S. Bach
    :Publisher: Deutsche Grammophon
    :NDisks:    1
    :END:
```

You may define the allowed values for a particular property `Xyz` by
setting a property `Xyz_ALL`.  This special property is *inherited*,
so if you set it in a level 1 entry, it applies to the entire tree.
When allowed values are defined, setting the corresponding property
becomes easier and is less prone to typing errors.  For the example
with the CD collection, we can pre-define publishers and the number of
disks in a box like this:

```
* CD collection
  :PROPERTIES:
  :NDisks_ALL:  1 2 3 4
  :Publisher_ALL: "Deutsche Grammophon" Philips EMI
  :END:
```

If you want to set properties that can be inherited by any entry in
a file, use a line like:

    #+PROPERTY: NDisks_ALL 1 2 3 4

The following commands help to work with properties:

-   **<kbd>SPC m o</kbd> (`org-set-property`):** Set a property.  This prompts for a property name and a value.

-   **<kbd>SPC :</kbd> `org-delete-property`:** Remove a property from the current entry.  There is no key for this;
    you can also just delete the line, for example with <kbd>d d</kbd>.

To create sparse trees and special lists with selection based on
properties, the same commands are used as for tag searches (see
[Tags](#tags)). The syntax for the search string is described in [Matching Tags and Properties](#matching-tags-and-properties).


<a id="dates-and-times"></a>

# Dates and Times

To assist project planning, TODO items can be labeled with a date
and/or a time.  The specially formatted string carrying the date and
time information is called a *timestamp* in Org mode.  This may be
a little confusing because timestamp is often used as indicating when
something was created or last changed.  However, in Org mode this term
is used in a much wider sense.

Timestamps can be used to plan appointments, schedule tasks, set
deadlines, track time, and more.  The following sections describe
the timestamp format and tooling that Org mode provides for common
use cases dealing with time and time intervals.


<a id="timestamps"></a>

## Timestamps

A timestamp is a specification of a date&mdash;possibly with a time or
a range of times&mdash;in a special format, either `<2003-09-16 Tue>` or
`<2003-09-16 Tue 09:39>` or `<2003-09-16 Tue 12:00-12:30>`.
A timestamp can appear anywhere in the headline or body of an Org tree
entry.  Its presence causes entries to be shown on specific dates in
the agenda (see [The Weekly/Daily Agenda](#the-weekly-daily-agenda)).  We distinguish:

-   **Plain timestamp; Event; Appointment:** A simple timestamp just assigns a date/time to an item.  This is
    just like writing down an appointment or event in a paper agenda.
    There can be multiple timestamps in an item.
    
    ```
    * Meet Peter at the movies
      <2006-11-01 Wed 19:15>
    * Discussion on climate change
      <2006-11-02 Thu 20:00-22:00>
    * My days off
      <2006-11-03 Fri>
      <2006-11-06 Mon>
    ```

-   **Timestamp with repeater interval:** A timestamp may contain a *repeater interval*, indicating that it
    applies not only on the given date, but again and again after
    a certain interval of N hours (h), days (d), weeks (w), months (m),
    or years (y).  The following shows up in the agenda every Wednesday:
    
    ```
    * Pick up Sam at school
      <2007-05-16 Wed 12:30 +1w>
    ```

-   **Diary-style expression entries:** For more complex date specifications, Org mode supports using the
    special expression diary entries implemented in the Emacs Calendar
    package.  For example, with optional time:
    
    ```
    * 22:00-23:00 The nerd meeting on every 2nd Thursday of the month
      <%%(diary-float t 4 2)>
    ```

-   **Time range:** Time range is a timestamp having two time units connected by `-`
    
    ```
    * Discussion on climate change
      <2006-11-02 Thu 10:00-12:00>
    ```

-   **Time/Date range:** Two timestamps connected by `--` denote a range.  In the agenda, the
    headline is shown on the first and last day of the range, and on any
    dates that are displayed and fall in the range.  The first example
    specifies just the dates of the range while the second example
    specifies a time range for each date.
    
    ```
    ** Meeting in Amsterdam
       <2004-08-23 Mon>--<2004-08-26 Thu>
    ** This weeks committee meetings
       <2004-08-23 Mon 10:00-11:00>--<2004-08-26 Thu 10:00-11:00>
    ```

-   **Inactive timestamp:** Just like a plain timestamp, but with square brackets instead of
    angular ones.  These timestamps are inactive in the sense that they
    do *not* trigger an entry to show up in the agenda.
    
    ```
    * Gillian comes late for the fifth time
      [2006-11-01 Wed]
    ```


<a id="creating-timestamps"></a>

## Creating Timestamps

For Org mode to recognize timestamps, they need to be in the specific
format.  All commands listed below produce timestamps in the correct
format.

-   **<kbd>SPC m d t</kbd> (`org-timestamp`):** Prompt for a date and insert a corresponding timestamp.  When point
    is at an existing timestamp in the buffer, the command is used to
    modify this timestamp instead of inserting a new one.  When this
    command is used twice in succession, a time range is inserted.  With
    a prefix argument (<kbd>SPC u</kbd>), it also adds the current time.

-   **<kbd>SPC m d T</kbd> (`org-timestamp-inactive`):** Like <kbd>SPC m d t</kbd>, but insert an inactive timestamp that does
    not cause an agenda entry.

-   **<kbd>C-S-h</kbd> (`org-shiftleft`), <kbd>C-S-l</kbd> (`org-shiftright`):** Change date at point by one day.

-   **<kbd>C-S-k</kbd> (`org-shiftup`), <kbd>C-S-j</kbd> (`org-shiftdown`):** On the beginning or enclosing bracket of a timestamp, change its
    type.  Within a timestamp, change the item under point.  Point can
    be on a year, month, day, hour or minute.  When the timestamp
    contains a time range like `15:30-16:30`, modifying the first time
    also shifts the second, shifting the time block with constant
    length.  To change the length, modify the second time.
    
    In a terminal, use <kbd>S-LEFT</kbd>, <kbd>S-RIGHT</kbd>,
    <kbd>S-UP</kbd> and <kbd>S-DOWN</kbd> in Normal state instead of these
    four keys.

-   **<kbd>RET</kbd> (`+org/dwim-at-point`):** Open the agenda for the date at point.

When Org mode prompts for a date/time, it accepts any string
containing some date and/or time information, and intelligently
interprets the string, deriving defaults for unspecified information
from the current date and time.  Try `fri`, `+3d` or `14:30`.  You can
also select a date in the pop-up calendar without leaving the prompt:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Keys in the date prompt</th>
<th scope="col" class="org-left">Move by</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><kbd>C-h</kbd>, <kbd>C-l</kbd></td>
<td class="org-left">day</td>
</tr>

<tr>
<td class="org-left"><kbd>C-k</kbd>, <kbd>C-j</kbd></td>
<td class="org-left">week</td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-h</kbd>, <kbd>C-S-l</kbd></td>
<td class="org-left">month</td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-k</kbd>, <kbd>C-S-j</kbd></td>
<td class="org-left">year</td>
</tr>
</tbody>
</table>

See the [manual](https://orgmode.org/manual/The-date_002ftime-prompt.html) for more information on how exactly the date/time prompt
works.


<a id="deadlines-and-scheduling"></a>

## Deadlines and Scheduling

A timestamp may be preceded by special keywords to facilitate
planning:

-   **<kbd>SPC m d d</kbd> (`org-deadline`):** Insert `DEADLINE` keyword along with a time stamp, in the line
    following the headline.
    
    Meaning: the task&mdash;most likely a TODO item, though not
    necessarily&mdash;is supposed to be finished on that date.
    
    On the deadline date, the task is listed in the agenda.  In
    addition, the agenda for *today* carries a warning about the
    approaching or missed deadline, starting `org-deadline-warning-days`
    before the due date, and continuing until the entry is marked as
    done.  An example:
    
    ```
    *** TODO write article about the Earth for the Guide
        DEADLINE: <2004-02-29 Sun>
        The editor in charge is [[bbdb:Ford Prefect]]
    ```

-   **<kbd>SPC m d s</kbd> (`org-schedule`):** Insert `SCHEDULED` keyword along with a stamp, in the line following
    the headline.
    
    Meaning: you are planning to start working on that task on the given
    date<sup><a id="fnr.7" class="footref" href="#fn.7" role="doc-backlink">7</a></sup>.
    
    The headline is listed under the given date<sup><a id="fnr.8" class="footref" href="#fn.8" role="doc-backlink">8</a></sup>.  In addition,
    a reminder that the scheduled date has passed is present in the
    compilation for *today*, until the entry is marked as done, i.e.,
    the task is automatically forwarded until completed.
    
    ```
    *** TODO Call Trillian for a date on New Years Eve.
        SCHEDULED: <2004-12-25 Sat>
    ```

Some tasks need to be repeated again and again.  Org mode helps to
organize such tasks using a so-called repeater in a `DEADLINE`,
`SCHEDULED`, or plain timestamps.  In the following example:

```
** TODO Pay the rent
   DEADLINE: <2005-10-01 Sat +1m>
```

the `+1m` is a repeater; the intended interpretation is that the task
has a deadline on `<2005-10-01>` and repeats itself every (one) month
starting from that time.


<a id="clocking-work-time"></a>

## Clocking Work Time

Org mode allows you to clock the time you spend on specific tasks in
a project.

-   **<kbd>SPC m c i</kbd> (`org-clock-in`):** Start the clock on the current item (clock-in).  This inserts the
    `CLOCK` keyword together with a timestamp.  When called with
    a <kbd>SPC u</kbd> prefix argument, select the task from a list of
    recently clocked tasks.

-   **<kbd>SPC m c o</kbd> (`org-clock-out`):** Stop the clock (clock-out).  This inserts another timestamp at the
    same location where the clock was last started.  It also directly
    computes the resulting time and inserts it after the time range as
    `=>HH:MM`.

-   **<kbd>SPC n c</kbd> (`+org/toggle-last-clock`):** From any buffer: stop the running clock, or restart the last one.  In an Org
    file <kbd>SPC m c l</kbd> does the same.

-   **<kbd>SPC m c e</kbd> (`org-clock-modify-effort-estimate`):** Update the effort estimate for the current clock task.

-   **<kbd>SPC m c c</kbd>, <kbd>SPC n C</kbd> (`org-clock-cancel`):** Cancel the current clock.  This is useful if a clock was started by
    mistake, or if you ended up working on something else.

-   **<kbd>SPC m c g</kbd>, <kbd>SPC n o</kbd> (`org-clock-goto`):** Jump to the headline of the currently clocked in task.  Use
    <kbd>SPC m c G</kbd> to select the target task from a list of recently
    clocked tasks.

-   **<kbd>SPC m c R</kbd> (`org-clock-report`):** Insert or update a table that sums up the clocked time.

The <kbd>g D l</kbd> keys may be used in the agenda (see [The Weekly/Daily Agenda](#the-weekly-daily-agenda))
to show which tasks have been worked on or closed during a day.


<a id="capture-refile-archive"></a>

# Capture, Refile, Archive

An important part of any organization system is the ability to quickly
capture new ideas and tasks, and to associate reference material with
them.  Org does this using a process called *capture*.  It also can
store files related to a task (*attachments*) in a special directory.
Once in the system, tasks and projects need to be moved around.
Moving completed project trees to an archive file keeps the system
compact and fast.


<a id="capture"></a>

## Capture

Capture lets you quickly store notes with little interruption of your
work flow.  You can define templates for new entries and associate
them with different targets for storing notes.


### Setting up capture

Capture works without any setup.  Doom files new entries under
`org-directory`: tasks in `todo.org`, notes in `notes.org`, and journal
entries in `journal.org`<sup><a id="fnr.9" class="footref" href="#fn.9" role="doc-backlink">9</a></sup>.


### Using capture

-   **<kbd>SPC X</kbd>, <kbd>SPC n n</kbd> (`org-capture`):** Pick a template, then write in the small buffer that opens.  Doom&rsquo;s
    templates are:
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <thead>
    <tr>
    <th scope="col" class="org-left">Key</th>
    <th scope="col" class="org-left">Entry</th>
    </tr>
    </thead>
    <tbody>
    <tr>
    <td class="org-left"><kbd>t</kbd></td>
    <td class="org-left">Personal todo</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>n</kbd></td>
    <td class="org-left">Personal note</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>j</kbd></td>
    <td class="org-left">Journal entry, filed by date</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>p</kbd></td>
    <td class="org-left">Todo, note or changelog entry kept in the current project</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>o</kbd></td>
    <td class="org-left">The same, kept in one central file for all projects</td>
    </tr>
    </tbody>
    </table>

-   **<kbd>C-c C-c</kbd>, <kbd>Z Z</kbd> (`org-capture-finalize`):** Once you have finished entering information into the capture buffer,
    this returns you to the window configuration before the capture
    process, so that you can resume your work without further distraction.

-   **<kbd>C-c C-w</kbd> (`org-capture-refile`):** Finalize the capture process by refiling the note to a different
    place (see [Refile and Copy](#refile-and-copy)).  Use this key and not
    <kbd>SPC m r r</kbd>, which runs the ordinary refile command.

-   **<kbd>C-c C-k</kbd>, <kbd>Z Q</kbd> (`org-capture-kill`):** Abort the capture process and return to the previous state.

To visit a target file without capturing anything, use
<kbd>SPC n N</kbd> (`org-capture-goto-target`).


### Capture templates

You can use templates for different types of capture items, and for
different target locations.  Say you would like to use one template to
create general TODO entries, and you want to put these entries under
the heading `Tasks` in your file `~/org/gtd.org`.  Also, a date tree
in the file `journal.org` should capture journal entries.  A possible
configuration would look like:

```emacs-lisp
(after! org
  (setq org-capture-templates
        '(("t" "Todo" entry (file+headline "~/org/gtd.org" "Tasks")
           "* TODO %?\n  %i\n  %a")
          ("j" "Journal" entry (file+datetree "~/org/journal.org")
           "* %?\nEntered on %U\n  %i\n  %a"))))
```

This replaces all of Doom&rsquo;s templates.  To keep them and add your own,
use `add-to-list` instead of `setq`.

If you then press <kbd>t</kbd> from the capture menu, Org will prepare
the template for you like this:

    * TODO
      [[file:LINK TO WHERE YOU INITIATED CAPTURE]]

During expansion of the template, special %-escapes<sup><a id="fnr.10" class="footref" href="#fn.10" role="doc-backlink">10</a></sup> allow
dynamic insertion of content.  Here is a small selection of the
possibilities, consult the [manual](https://orgmode.org/manual/Template-expansion.html) for more.

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>%a</code></td>
<td class="org-left">annotation, normally the link created with <code>org-store-link</code></td>
</tr>

<tr>
<td class="org-left"><code>%i</code></td>
<td class="org-left">initial content, the region active when capture is called</td>
</tr>

<tr>
<td class="org-left"><code>%t</code>, <code>%T</code></td>
<td class="org-left">timestamp, date only, or date and time</td>
</tr>

<tr>
<td class="org-left"><code>%u</code>, <code>%U</code></td>
<td class="org-left">like above, but inactive timestamps</td>
</tr>

<tr>
<td class="org-left"><code>%?</code></td>
<td class="org-left">after completing the template, position point here</td>
</tr>
</tbody>
</table>


<a id="refile-and-copy"></a>

## Refile and Copy

When reviewing the captured data, you may want to refile or to copy
some of the entries into a different list, for example into a project.
Cutting, finding the right location, and then pasting the note is
cumbersome.  To simplify this process, you can use the following
special command:

-   **<kbd>SPC m r r</kbd> (`org-refile`):** Refile the entry or region at point.  This command offers possible
    locations for refiling the entry and lets you select one with
    completion.  The item (or all items in the region) is filed below
    the target heading as a subitem.
    
    In Doom, headlines down to level 3 in the current buffer and in all
    agenda files are considered to be targets.  See the variable
    `org-refile-targets` to change this.

-   **<kbd>SPC m r .</kbd> (`+org/refile-to-current-file`), <kbd>SPC m r f</kbd> (`+org/refile-to-file`):** Refile only within this file, or to a file you choose.

-   **<kbd>SPC m r l</kbd> (`+org/refile-to-last-location`):** Refile to the same place as last time.  Handy when you sort a long list.

-   **<kbd>SPC m r o</kbd> (`+org/refile-to-other-window`), <kbd>SPC m r O</kbd> (`+org/refile-to-other-buffer`):** Refile to an Org file that is visible in another window, or to any open one.

-   **<kbd>SPC m r v</kbd> (`+org/refile-to-visible`):** Refile below a heading that you can see: a label appears on each, and you type
    the label.

-   **<kbd>SPC m r c</kbd> (`+org/refile-to-running-clock`):** Refile below the task that is being timed.

-   **<kbd>SPC u SPC m r r</kbd> (`org-refile`):** Use the refile interface to jump to a heading.

-   **<kbd>SPC m g r</kbd> (`org-refile-goto-last-stored`):** Jump to the location where `org-refile` last moved a tree to.

-   **<kbd>C-c M-w</kbd> (`org-refile-copy`):** Copying works like refiling, except that the original note is not
    deleted.


<a id="archiving"></a>

## Archiving

When a project represented by a (sub)tree is finished, you may want to
move the tree out of the way and to stop it from contributing to the
agenda.  Archiving is important to keep your working files compact and
global searches like the construction of agenda views fast.

The most common archiving action is to move a project tree to another
file, the archive file.

-   **<kbd>SPC m A</kbd>, <kbd>SPC m s A</kbd> (`org-archive-subtree-default`):** Archive the current entry using the command specified in the
    variable `org-archive-default-command`.

-   **<kbd>C-c $</kbd> (`org-archive-subtree`):** Archive the subtree starting at point position to the location given
    by `org-archive-location`.

The default archive location is a file in the same directory as the
current file, with the name derived by appending `_archive` to the
current file name.  You can also choose what heading to file archived
items under, with the possibility to add them to a datetree in a file.
For information and examples on how to specify the file and the
heading, see the documentation string of the variable
`org-archive-location`.

There is also an in-buffer option for setting this variable, for
example:

    #+ARCHIVE: %s_done::


<a id="agenda-views"></a>

# Agenda Views

Due to the way Org works, TODO items, time-stamped items, and tagged
headlines can be scattered throughout a file or even a number of
files.  To get an overview of open action items, or of events that are
important for a particular date, this information must be collected,
sorted and displayed in an organized way.

The extracted information is displayed in a special *agenda buffer*.
This buffer is read-only, but provides commands to visit the
corresponding locations in the original Org files, and even to edit
these files remotely.  Remote editing from the agenda buffer means,
for example, that you can change the dates of deadlines and
appointments from the agenda buffer.  For commands available in the
Agenda buffer, see [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer).


<a id="agenda-files"></a>

## Agenda Files

The information to be shown is normally collected from all *agenda
files*, the files listed in the variable `org-agenda-files`.  Doom sets
it to `org-directory`, which means every `.org` file directly inside
that directory.  Files in subdirectories, including Org-roam notes, are
not searched unless you add them:

```emacs-lisp
(after! org
  (setq org-agenda-files '("~/org/" "~/org/projects/")))
```

-   **<kbd>C-c [</kbd> (`org-agenda-file-to-front`):** Add current file to the front of the list of agenda files.

-   **<kbd>C-c ]</kbd> (`org-remove-file`):** Remove current file from the list of agenda files.

-   **<kbd>C-'</kbd> (`org-cycle-agenda-files`):** Cycle through agenda file list, visiting one file after the other.

The first two commands replace a directory in `org-agenda-files` with
a fixed list of files, so new files would no longer be picked up.  In
Doom it is usually better to edit the variable.


<a id="the-agenda-dispatcher"></a>

## The Agenda Dispatcher

The views are created through a dispatcher, accessible with
<kbd>SPC n a</kbd> (or <kbd>SPC o A</kbd>).  It displays a menu from which
an additional letter is required to execute a command.  The dispatcher
offers the following default commands:

-   **<kbd>a</kbd>:** Create the calendar-like agenda (see [The Weekly/Daily Agenda](#the-weekly-daily-agenda)).

-   **<kbd>t</kbd>, <kbd>T</kbd>:** Create a list of all TODO items (see [The Global TODO List](#the-global-todo-list)).

-   **<kbd>m</kbd>, <kbd>M</kbd>:** Create a list of headlines matching a given expression (see
    [Matching Tags and Properties](#matching-tags-and-properties)).

-   **<kbd>s</kbd>:** Create a list of entries selected by a boolean expression of
    keywords and/or regular expressions that must or must not occur in
    the entry.

-   **<kbd>n</kbd>:** Show the agenda and all TODO items together.


<a id="the-weekly-daily-agenda"></a>

## The Weekly/Daily Agenda

The purpose of the weekly/daily *agenda* is to act like a page of
a paper agenda, showing all the tasks for the current week or day.

-   **<kbd>SPC n a a</kbd> (`org-agenda-list`):** Compile an agenda from a list of Org files.  The agenda shows the
    entries for each day.  Doom shows ten days, starting three days ago,
    instead of the current week.  To get the stock behavior:
    
    ```emacs-lisp
    (after! org
      (setq org-agenda-span 'week
            org-agenda-start-day nil))
    ```

Org mode understands the syntax of the diary and allows you to use
diary expression entries directly in Org files:

```
* Holidays
  :PROPERTIES:
  :CATEGORY: Holiday
  :END:
%%(org-calendar-holiday)   ; special function for holiday names

* Birthdays
  :PROPERTIES:
  :CATEGORY: Ann
  :END:
%%(org-anniversary 1956  5 14) Arthur Dent is %d years old
%%(org-anniversary 1869 10  2) Mahatma Gandhi would be %d years old
```

Org can interact with Emacs appointments notification facility.  To
add the appointments of your agenda files, use the command
`org-agenda-to-appt`.


<a id="the-global-todo-list"></a>

## The Global TODO List

The global TODO list contains all unfinished TODO items formatted and
collected into a single place.  Remote editing of TODO items lets you
can change the state of a TODO entry with a single key press.  For
commands available in the TODO list, see [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer).

-   **<kbd>SPC n t</kbd>, <kbd>SPC m T</kbd> (`org-todo-list`):** Show the global TODO list.  This collects the TODO items from all
    agenda files (see [Agenda Views](#agenda-views)) into a single buffer.

-   **<kbd>SPC n a T</kbd> (`org-todo-list`):** Like the above, but allows selection of a specific TODO keyword.


<a id="matching-tags-and-properties"></a>

## Matching Tags and Properties

If headlines in the agenda files are marked with *tags* (see [Tags](#tags)),
or have properties (see [Properties](#properties)), you can select headlines based
on this metadata and collect them into an agenda buffer.  The match
syntax described here also applies when creating sparse trees with
<kbd>SPC m s s m</kbd>.

-   **<kbd>SPC n m</kbd> (`org-tags-view`):** Produce a list of all headlines that match a given set of tags.  The
    command prompts for a selection criterion, which is a boolean logic
    expression with tags, like `+work+urgent-withboss` or `work|home`
    (see [Tags](#tags)).  If you often need a specific search, define a custom
    command for it (see [The Agenda Dispatcher](#the-agenda-dispatcher)).

-   **<kbd>SPC n a M</kbd> (`org-tags-view`):** Like <kbd>SPC n m</kbd>, but only select headlines that are also TODO
    items.

A search string can use Boolean operators `&` for AND and `|` for OR.
`&` binds more strongly than `|`.  Parentheses are currently not
implemented.  Each element in the search is either a tag, a regular
expression matching tags, or an expression like `PROPERTY OPERATOR
VALUE` with a comparison operator, accessing a property value.  Each
element may be preceded by `-` to select against it, and `+` is
syntactic sugar for positive selection.  The AND operator `&` is
optional when `+` or `-` is present.  Here are some examples, using
only tags.

-   **`+work-boss`:** Select headlines tagged `work`, but discard those also tagged
    `boss`.

-   **`work|laptop`:** Selects lines tagged `work` or `laptop`.

-   **`work|laptop+night`:** Like before, but require the `laptop` lines to be tagged also
    `night`.

You may also test for properties at the same time as matching tags,
see the [manual](https://orgmode.org/manual/) for more information.


<a id="search-view"></a>

## Search View

This agenda view is a general text search facility for Org mode
entries.  It is particularly useful to find notes.

-   **<kbd>SPC n v</kbd> (`org-search-view`):** This is a special search that lets you select entries by matching
    a substring or specific words using a boolean logic.

For example, the search string `computer equipment` matches entries
that contain `computer equipment` as a substring.

Search view can also search for specific keywords in the entry, using
Boolean logic.  The search string `+computer
+wifi -ethernet -{8\.11[bg]}` matches note entries that contain the
keywords `computer` and `wifi`, but not the keyword `ethernet`, and
which are also not matched by the regular expression `8\.11[bg]`,
meaning to exclude both `8.11b` and `8.11g`.

Note that in addition to the agenda files, this command also searches
the files listed in `org-agenda-text-search-extra-files`.

For a quick full-text search with live results, Doom also has
<kbd>SPC n s</kbd> (`+default/org-notes-search`), which searches all files
under `org-directory`, subdirectories included.


<a id="commands-in-the-agenda-buffer"></a>

## Commands in the Agenda Buffer

Entries in the agenda buffer are linked back to the Org file or diary
file where they originate.  You are not allowed to edit the agenda
buffer itself, but commands are provided to show and jump to the
original entry location, and to edit the Org files &ldquo;remotely&rdquo; from the
agenda buffer.  This is just a selection of the many commands, explore
the [manual](https://orgmode.org/manual/Agenda-Commands.html) for a complete list.

**The agenda is where Doom differs most from the original manual.**  Most
single-letter keys have been rearranged to fit Evil, so do not rely on
the stock letters here: <kbd>d</kbd>, <kbd>w</kbd>, <kbd>f</kbd>, <kbd>b</kbd>
and <kbd>l</kbd>, for example, no longer change the view.


### Motion

-   **<kbd>j</kbd> (`org-agenda-next-line`), <kbd>k</kbd> (`org-agenda-previous-line`):** Next or previous line.

-   **<kbd>g j</kbd>, <kbd>C-j</kbd> (`org-agenda-next-item`), <kbd>g k</kbd>, <kbd>C-k</kbd> (`org-agenda-previous-item`):** Next or previous item, skipping over dates and empty lines.


### View/Go to Org file

-   **<kbd>C-SPC</kbd> (`org-agenda-show-and-scroll-up`):** Display the original location of the item in another window.  (The
    stock key <kbd>SPC</kbd> is the leader in Doom.)

-   **<kbd>TAB</kbd>, <kbd>S-RET</kbd> (`org-agenda-goto`):** Go to the original location of the item in another window.

-   **<kbd>RET</kbd> (`org-agenda-switch-to`):** Go to the original location of the item in this window.


### Change display

-   **<kbd>o</kbd> (`delete-other-windows`):** Delete other windows.

-   **<kbd>g D d</kbd> (`org-agenda-day-view`), <kbd>g D w</kbd> (`org-agenda-week-view`):** Switch to day or week view.  <kbd>g D t</kbd> is a fortnight,
    <kbd>g D m</kbd> a month, and <kbd>g D SPC</kbd> returns to the default.

-   **<kbd>]</kbd> (`org-agenda-later`):** Go forward in time to display the span following the current one.
    For example, if the display covers a week, switch to the following
    week.

-   **<kbd>[</kbd> (`org-agenda-earlier`):** Go backward in time to display earlier dates.

-   **<kbd>.</kbd> (`org-agenda-goto-today`):** Go to today.

-   **<kbd>g d</kbd> (`org-agenda-goto-date`):** Prompt for a date and go there.

-   **<kbd>g D r</kbd>, <kbd>c r</kbd> (`org-agenda-clockreport-mode`):** Show or hide a table with the clocked time of the period on display.

-   **<kbd>g D l</kbd> (`org-agenda-log-mode`):** Toggle Logbook mode.  In Logbook mode, entries that were marked as
    done while logging was on (see the variable `org-log-done`) are
    shown in the agenda, as are entries that have been clocked on that
    day.  <kbd>g D L</kbd> shows all possible logbook entries, including
    state changes.

-   **<kbd>s t</kbd> (`org-agenda-filter-by-tag`), <kbd>s c</kbd> (`org-agenda-filter-by-category`), <kbd>s r</kbd> (`org-agenda-filter-by-regexp`):** Show only items with this tag, category or matching text.
    <kbd>S</kbd> (`org-agenda-filter-remove-all`) removes all filters.

-   **<kbd>g r</kbd> (`org-agenda-redo`), <kbd>g R</kbd> (`org-agenda-redo-all`):** Recreate the agenda buffer, for example to reflect the changes after
    modification of the timestamps of items.

-   **<kbd>C-x C-s</kbd> (`org-save-all-org-buffers`):** Save all Org buffers in the current Emacs session, and also the
    locations of IDs.


### Remote editing

-   **<kbd>t</kbd> (`org-agenda-todo`):** Change the TODO state of the item, both in the agenda and in the
    original Org file.

-   **<kbd>u</kbd> (`org-agenda-undo`):** Undo the last remote edit, in the agenda and in the Org file.

-   **<kbd>d d</kbd> (`org-agenda-kill`):** Delete the current agenda item **along with the entire subtree**
    belonging to it in the original Org file.

-   **<kbd>SPC m r</kbd> (`org-agenda-refile`):** Refile the entry at point.

-   **<kbd>d A</kbd> (`org-agenda-archive`):** Archive the subtree corresponding to the current headline.

-   **<kbd>SPC m d s</kbd> (`org-agenda-schedule`):** Schedule this item.  With a prefix argument, remove the
    scheduling timestamp.

-   **<kbd>SPC m d d</kbd> (`org-agenda-deadline`):** Set a deadline for this item.  With a prefix argument, remove the
    deadline.

-   **<kbd>L</kbd> (`org-agenda-do-date-later`), <kbd>H</kbd> (`org-agenda-do-date-earlier`):** Change the timestamp associated with the current line by one day
    into the future or into the past.

-   **<kbd>K</kbd> (`org-agenda-priority-up`), <kbd>J</kbd> (`org-agenda-priority-down`):** Increase or decrease the priority.

-   **<kbd>c t</kbd>, <kbd>SPC m q</kbd> (`org-agenda-set-tags`):** Set the tags of the item.

-   **<kbd>a</kbd> (`org-agenda-add-note`):** Add a note to the entry.

-   **<kbd>m</kbd> (`org-agenda-bulk-toggle`), <kbd>x</kbd> (`org-agenda-bulk-action`):** Mark several items, then act on all of them at once.

-   **<kbd>I</kbd> (`org-agenda-clock-in`):** Start the clock on the current item.

-   **<kbd>O</kbd> (`org-agenda-clock-out`):** Stop the previously started clock.

-   **<kbd>X</kbd> (`org-agenda-clock-cancel`):** Cancel the currently running clock.

-   **<kbd>c g</kbd> (`org-agenda-clock-goto`):** Jump to the running clock in another window.


### Quit and exit

-   **<kbd>q</kbd>, <kbd>Z Z</kbd> (`org-agenda-quit`):** Quit agenda, remove the agenda buffer.

-   **<kbd>Z Q</kbd> (`org-agenda-exit`):** Exit agenda, remove the agenda buffer and all buffers loaded by
    Emacs for the compilation of the agenda.


<a id="custom-agenda-views"></a>

## Custom Agenda Views

The first application of custom searches is the definition of keyboard
shortcuts for frequently used searches, either creating an agenda
buffer, or a sparse tree (the latter covering of course only the
current buffer).

Custom commands are configured in the variable
`org-agenda-custom-commands`.  Set it in `config.el`.  The following example contains all valid agenda
views:

```emacs-lisp
(after! org
  (setq org-agenda-custom-commands
        '(("w" todo "WAIT")
          ("u" tags "+boss-urgent")
          ("v" tags-todo "+boss-urgent"))))
```

The initial string in each entry defines the keys you have to press
after the dispatcher command in order to access the command.  Usually
this is just a single character.  The second parameter is the search
type, followed by the string or regular expression to be used for the
matching.  The example above will therefore define:

-   **<kbd>SPC n a w</kbd>:** as a global search for TODO entries with `WAIT` as the TODO
    keyword.

-   **<kbd>SPC n a u</kbd>:** as a global tags search for headlines tagged `boss` but not
    `urgent`.

-   **<kbd>SPC n a v</kbd>:** The same search, but limiting it to headlines that are also TODO
    items.


<a id="markup-for-rich-contents"></a>

# Markup for Rich Contents

Org is primarily about organizing and searching through your
plain-text notes.  However, it also provides a lightweight yet robust
markup language for rich text formatting and more.  Used in
conjunction with the export framework (see [Exporting](#exporting)), you can author
beautiful documents in Org.


<a id="paragraphs"></a>

## Paragraphs

Paragraphs are separated by at least one empty line.  If you need to
enforce a line break within a paragraph, use `\\` at the end of
a line.

To preserve the line breaks, indentation and blank lines in a region,
but otherwise use normal formatting, you can use this construct, which
can also be used to format poetry.

```
#+BEGIN_VERSE
 Great clouds overhead
 Tiny black birds rise and fall
 Snow covers Emacs

    ---AlexSchroeder
#+END_VERSE
```

When quoting a passage from another document, it is customary to
format this as a paragraph that is indented on both the left and the
right margin.  You can include quotations in Org documents like this:

```
#+BEGIN_QUOTE
Everything should be made as simple as possible,
but not any simpler ---Albert Einstein
#+END_QUOTE
```

If you would like to center some text, do it like this:

```
#+BEGIN_CENTER
Everything should be made as simple as possible, \\
but not any simpler
#+END_CENTER
```


<a id="emphasis-and-monospace"></a>

## Emphasis and Monospace

You can make words `*bold*`, `/italic/`, `_underlined_`, `=verbatim=`
and `~code~`, and, if you must, `+strike-through+`.  Text in the code
and verbatim string is not processed for Org specific syntax; it is
exported verbatim.


<a id="embedded-latex"></a>

## Embedded LaTeX

For scientific notes which need to be able to contain mathematical
symbols and the occasional formula, Org mode supports embedding LaTeX
code into its files.  You can directly use TeX-like syntax for special
symbols, enter formulas and entire LaTeX environments.

```
The radius of the sun is R_sun = 6.96 x 10^8 m.  On the other hand,
the radius of Alpha Centauri is R_{Alpha Centauri} = 1.28 x R_{sun}.

\begin{equation}                        % arbitrary environments,
x=\sqrt{b}                              % even tables, figures
\end{equation}                          % etc

If $a^2=b$ and \( b=2 \), then the solution must be
either $$ a=+\sqrt{2} $$ or \[ a=-\sqrt{2} \].
```


<a id="literal-examples"></a>

## Literal examples

You can include literal examples that should not be subjected to
markup.  Such examples are typeset in monospace, so this is well
suited for source code and similar examples.

```
#+BEGIN_EXAMPLE
  Some example from a text file.
#+END_EXAMPLE
```

For simplicity when using small examples, you can also start the
example lines with a colon followed by a space.  There may also be
additional whitespace before the colon:

```
Here is an example
   : Some example from a text file.
```

If the example is source code from a programming language, or any
other text that can be marked up by Font Lock in Emacs, you can ask
for the example to look like the fontified Emacs buffer.

```
#+BEGIN_SRC emacs-lisp
  (defun org-xor (a b)
    "Exclusive or."
    (if a (not b) b))
 #+END_SRC
```

To edit the example in a special buffer supporting this language, use
<kbd>SPC m '</kbd> (`org-edit-special`).  Leave the editing buffer with
<kbd>Z Z</kbd> to keep your changes, or <kbd>Z Q</kbd> to discard them.


<a id="images"></a>

## Images

An image is a link to an image file that does not have a description
part, for example

    ./img/cat.jpg

If you wish to define a caption for the image and maybe a label for
internal cross references (see [Hyperlinks](#hyperlinks)), make sure that the
link is on a line by itself and precede it with `CAPTION` and `NAME`
keywords as follows:

```
#+CAPTION: This is the caption for the next figure link (or table)
#+NAME:   fig:SED-HR4049
[[./img/a.jpg]]
```

To show or hide the image itself in the buffer, use <kbd>z i</kbd>
(`org-toggle-inline-images`), or <kbd>RET</kbd> on a single link.


<a id="creating-footnotes"></a>

## Creating Footnotes

A footnote is defined in a paragraph that is started by a footnote
marker in square brackets in column 0, no indentation allowed.  The
footnote reference is simply the marker in square brackets, inside
text.  For example:

```
The Org website[fn:1] now looks a lot better than it used to.
...
[fn:1] The link is: https://orgmode.org
```

The following commands handle footnotes:

-   **<kbd>SPC m f</kbd> (`org-footnote-action`):** The footnote action command.  When point is on a footnote reference,
    jump to the definition.  When it is at a definition, jump to the
    (first) reference.  Otherwise, create a new footnote.  When this
    command is called with a prefix argument, a menu of additional
    options including renumbering is offered.

-   **<kbd>RET</kbd> (`+org/dwim-at-point`):** Jump between definition and reference.


<a id="exporting"></a>

# Exporting

Org can convert and export documents to a variety of other formats
while retaining as much structure (see [Document Structure](#document-structure)) and markup
(see [Markup for Rich Contents](#markup-for-rich-contents)) as possible.


<a id="the-export-dispatcher"></a>

## The Export Dispatcher

The export dispatcher is the main interface for Org&rsquo;s exports.
A hierarchical menu presents the currently configured export formats.
Options are shown as easy toggle switches on the same screen.

-   **<kbd>SPC m e</kbd> (`org-export-dispatch`):** Invokes the export dispatcher interface.

Org exports the entire buffer by default.  If the Org buffer has an
active region, then Org exports just that region.

Doom can also copy the export straight to the clipboard, which is handy
for pasting into other applications: <kbd>SPC n y</kbd>
(`+org/export-to-clipboard`), or <kbd>SPC n Y</kbd>
(`+org/export-to-clipboard-as-rich-text`) to keep the formatting.


<a id="export-settings"></a>

## Export Settings

The exporter recognizes special lines in the buffer which provide
additional information.  These lines may be put anywhere in the file:

    #+TITLE: I'm in the Mood for Org

Most prominent export options include:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>TITLE</code></td>
<td class="org-left">the title to be shown</td>
</tr>

<tr>
<td class="org-left"><code>AUTHOR</code></td>
<td class="org-left">the author (default taken from <code>user-full-name</code>)</td>
</tr>

<tr>
<td class="org-left"><code>DATE</code></td>
<td class="org-left">a date, fixed, or an Org timestamp</td>
</tr>

<tr>
<td class="org-left"><code>EMAIL</code></td>
<td class="org-left">email address (default from <code>user-mail-address</code>)</td>
</tr>

<tr>
<td class="org-left"><code>LANGUAGE</code></td>
<td class="org-left">language code, e.g., <code>en</code></td>
</tr>
</tbody>
</table>

Option keyword sets can be inserted from the export dispatcher (see
[The Export Dispatcher](#the-export-dispatcher)) using the `Insert template` command by
pressing <kbd>#</kbd>.


<a id="table-of-contents-2"></a>

## Table of Contents

The table of contents includes all headlines in the document.  Its
depth is therefore the same as the headline levels in the file.  If
you need to use a different depth, or turn it off entirely, set the
`org-export-with-toc` variable accordingly.  You can achieve the same
on a per file basis, using the following `toc` item in `OPTIONS`
keyword:

```
#+OPTIONS: toc:2          (only include two levels in TOC)
#+OPTIONS: toc:nil        (no default TOC at all)
```

Org normally inserts the table of contents directly before the first
headline of the file.


<a id="include-files"></a>

## Include Files

During export, you can include the content of another file.  For
example, to include your Doom configuration, you could use:

    #+INCLUDE: "~/.config/doom/config.el" src emacs-lisp

The first parameter is the file name to include.  The optional second
parameter specifies the block type: `example`, `export` or `src`.  The
optional third parameter specifies the source code language to use for
formatting the contents.  This is relevant to both `export` and `src`
block types.

You can visit the included file with <kbd>SPC m '</kbd>.


<a id="comment-lines"></a>

## Comment Lines

Lines starting with zero or more whitespace characters followed by one
`#` and a whitespace are treated as comments and, as such, are not
exported.

Likewise, regions surrounded by `#+BEGIN_COMMENT` &hellip; `#+END_COMMENT`
are not exported.

Finally, a `COMMENT` keyword at the beginning of an entry, but after
any other keyword or priority cookie, comments out the entire subtree.
The command below helps changing the comment status of a headline.

-   **<kbd>C-c ;</kbd> (`org-toggle-comment`):** Toggle the `COMMENT` keyword at the beginning of an entry.


<a id="ascii-utf-8-export"></a>

## ASCII/UTF-8 Export

ASCII export produces an output file containing only plain ASCII
characters.  This is the simplest and most direct text output.  It
does not contain any Org markup.  UTF-8 export uses additional
characters and symbols available in this encoding standards.

-   **<kbd>SPC m e t a</kbd>, <kbd>SPC m e t u</kbd> (`org-ascii-export-to-ascii`):** Export as an ASCII file with a `.txt` extension.  For `myfile.org`,
    Org exports to `myfile.txt`, overwriting without warning.  For
    `myfile.txt`, Org exports to `myfile.txt.txt` in order to prevent
    data loss.


<a id="html-export"></a>

## HTML Export

Org mode contains an HTML exporter with extensive HTML formatting
compatible with XHTML 1.0 strict standard.

-   **<kbd>SPC m e h h</kbd> (`org-html-export-to-html`):** Export as HTML file with a `.html` extension.  For `myfile.org`, Org
    exports to `myfile.html`, overwriting without warning.  <kbd>SPC m e h o</kbd> exports to HTML and opens it in a web browser.

The HTML export backend transforms `<` and `>` to `&lt;` and `&gt;`.
To include raw HTML code in the Org file so the HTML export backend
can insert that HTML code in the output, use this inline syntax:
`@@html:...@@`.  For example:

    @@html:<b>@@bold text@@html:</b>@@

For larger raw HTML code blocks, use these HTML export code blocks:

```
#+HTML: Literal HTML code for export

#+BEGIN_EXPORT html
  All lines between these markers are exported literally
#+END_EXPORT
```


<a id="latex-export"></a>

## LaTeX Export

The LaTeX export backend can handle complex documents, incorporate
standard or custom LaTeX document classes, generate documents using
alternate LaTeX engines, and produce fully linked PDF files with
indexes, bibliographies, and tables of contents, destined for
interactive online viewing or high-quality print publication.

By default, the LaTeX output uses the *article* class.  You can change
this by adding an option like `#+LATEX_CLASS: myclass` in your file.
The class must be listed in `org-latex-classes`.

-   **<kbd>SPC m e l l</kbd> (`org-latex-export-to-latex`):** Export to a LaTeX file with a `.tex` extension.  For `myfile.org`,
    Org exports to `myfile.tex`, overwriting without warning.

-   **<kbd>SPC m e l p</kbd> (`org-latex-export-to-pdf`):** Export as LaTeX file and convert it to PDF file.

-   **<kbd>SPC m e l o</kbd> (`<no corresponding named command>`):** Export as LaTeX file and convert it to PDF, then open the PDF using
    the default viewer.

The LaTeX export backend can insert any arbitrary LaTeX code, see
[Embedded LaTeX](#embedded-latex).  There are three ways to embed such code in the Org
file and they all use different quoting syntax.

Inserting in-line quoted with @ symbols:

    Code embedded in-line @@latex:any arbitrary LaTeX code@@ in a paragraph.

Inserting as one or more keyword lines in the Org file:

    #+LATEX: any arbitrary LaTeX code

Inserting as an export block in the Org file, where the backend
exports any code between begin and end markers:

```
#+BEGIN_EXPORT latex
  any arbitrary LaTeX code
#+END_EXPORT
```


<a id="icalendar-export"></a>

## iCalendar Export

A large part of Org mode&rsquo;s interoperability success is its ability to
easily export to or import from external applications.  The iCalendar
export backend takes calendar data from Org files and exports to the
standard iCalendar format.

-   **<kbd>SPC m e c f</kbd> (`org-icalendar-export-to-ics`):** Create iCalendar entries from the current Org buffer and store them
    in the same directory, using a file extension `.ics`.

-   **<kbd>SPC m e c c</kbd> (`org-icalendar-combine-agenda-files`):** Create a combined iCalendar file from Org files in
    `org-agenda-files` and write it to
    `org-icalendar-combined-agenda-file` file name.


<a id="publishing"></a>

# Publishing

Org includes a publishing management system that allows you to
configure automatic HTML conversion of *projects* composed of
interlinked Org files.  You can also configure Org to automatically
upload your exported HTML pages and related attachments, such as
images and source code files, to a web server.

You can also use Org to convert files into PDF, or even combine HTML
and PDF conversion so that files are available in both formats on the
server.

For detailed instructions about setup, see the [manual](https://orgmode.org/manual/Publishing.html). Here is an
example:

```emacs-lisp
(after! org
  (setq org-publish-project-alist
        '(("org"
           :base-directory "~/org/"
           :publishing-function org-html-publish-to-html
           :publishing-directory "~/public_html"
           :section-numbers nil
           :with-toc nil
           :html-head "<link rel=\"stylesheet\"
                      href=\"../other/mystyle.css\"
                      type=\"text/css\"/>"))))
```

-   **<kbd>SPC m P p</kbd> (`org-publish`):** Prompt for a specific project and publish all files that belong to
    it.

-   **<kbd>SPC m P P</kbd> (`org-publish-current-project`):** Publish the project containing the current file.

-   **<kbd>SPC m P f</kbd> (`org-publish-current-file`):** Publish only the current file.

-   **<kbd>SPC m P a</kbd> (`org-publish-all`):** Publish every project.

Org uses timestamps to track when a file has changed.  The above
functions normally only publish changed files.  You can override this
and force publishing of all files by giving a prefix argument to any
of the commands above.


<a id="working-with-source-code"></a>

# Working with Source Code

Org mode provides a number of features for working with source code,
including editing of code blocks in their native major mode,
evaluation of code blocks, tangling of code blocks, and exporting code
blocks and their results in several formats.

A source code block conforms to this structure:

```
#+NAME: <name>
#+BEGIN_SRC <language> <switches> <header arguments>
  <body>
#+END_SRC
```

where:

-   `<name>` is a string used to uniquely name the code block,

-   `<language>` specifies the language of the code block, e.g.,
    `emacs-lisp`, `shell`, `R`, `python`, etc.,

-   `<switches>` can be used to control export of the code block,

-   `<header arguments>` can be used to control many aspects of code
    block behavior as demonstrated below,

-   `<body>` contains the actual source code.

Use <kbd>SPC m '</kbd> (`org-edit-special`) to edit the current code block.
It opens a new major mode edit buffer containing the body of the source
code block, ready for any edits.  Use <kbd>Z Z</kbd> to close the buffer
and return to the Org buffer, or <kbd>Z Q</kbd> to discard the edits.


## Using header arguments

A header argument is specified with an initial colon followed by the
argument&rsquo;s name in lowercase.

Header arguments can be set in several ways; Org prioritizes them in
case of overlaps or conflicts by giving local settings a higher
priority.

-   **System-wide header arguments:** Those are specified by customizing `org-babel-default-header-args`
    variable, or, for a specific language LANG
    `org-babel-default-header-args:LANG`.

-   **Header arguments in properties:** You can set them using `header-args` property (see [Properties](#properties))&mdash;or
    `header-args:LANG` for language LANG.  Header arguments
    set through properties drawers apply at the sub-tree level on down.

-   **Header arguments in code blocks:** Header arguments are most commonly set at the source code block
    level, on the `BEGIN_SRC` line:
    
    ```
    #+NAME: factorial
    #+BEGIN_SRC haskell :results silent :exports code :var n=0
      fac 0 = 1
      fac n = n * fac (n-1)
    #+END_SRC
    ```
    
    Code block header arguments can span multiple lines using `HEADER`
    keyword on each line.


## Evaluating code blocks

-   **<kbd>RET</kbd> (`+org/dwim-at-point`), <kbd>C-c C-c</kbd> (`org-ctrl-c-ctrl-c`):** Evaluate the current code block and insert its results in the Org
    document.

-   **<kbd>SPC m k</kbd> (`org-babel-remove-result`):** Remove the results of the current block.

-   **<kbd>] c</kbd> (`org-babel-next-src-block`), <kbd>[ c</kbd> (`org-babel-previous-src-block`):** Go to the next or previous block.

> **Warning:** stock Org asks before it runs a block.  Doom turns this
> question off (`org-confirm-babel-evaluate` is `nil`), so <kbd>RET</kbd> runs
> the code at once.  Read the blocks in files you did not write, or turn
> the question back on:
> 
>     (after! org (setq org-confirm-babel-evaluate t))

Doom loads support for a language the first time you run a block in it,
so you do not have to set `org-babel-load-languages`.  The language itself
(e.g., Python) must be installed.  For a complete list of supported
languages see the [manual](https://orgmode.org/manual/Languages.html).  The following shows a code block and its
results.

```
#+BEGIN_SRC emacs-lisp
  (+ 1 2 3 4)
#+END_SRC

#+RESULTS:
: 10
```

The following syntax is used to pass arguments to code blocks using
the `var` header argument.

    :var NAME=ASSIGN

NAME is the name of the variable bound in the code block body.  ASSIGN
is a literal value, such as a string, a number, a reference to a table,
a list, a literal example, another code block&mdash;with or without
arguments&mdash;or the results of evaluating a code block.


## Results of evaluation

How Org handles results of a code block execution depends on many
header arguments working together.  The primary determinant, however,
is the `results` header argument.  It controls the *collection*,
*type*, *format*, and *handling* of code block results.

-   **Collection:** How the results should be collected from the code block.  You may
    choose either `output` or `value` (the default).

-   **Type:** What result types to expect from the execution of the code block.
    You may choose among `table`, `list`, `scalar`, and `file`.  Org
    tries to guess it if you do not provide it.

-   **Format:** How Org processes results.  Some possible values are `code`,
    `drawer`, `html`, `latex`, `link`, and `raw`.

-   **Handling:** How to insert the results once properly formatted.  Allowed values
    are `silent`, `replace` (the default), `append`, or `prepend`.

Code blocks which output results to files&mdash;e.g.: graphs, diagrams and
figures&mdash;can accept a `:file FILENAME` header argument, in which case
the results are saved to the named file, and a link to the file is
inserted into the buffer.

<kbd>SPC m k</kbd> (`org-babel-remove-result`) removes the result of the block at
point, and <kbd>SPC m K</kbd> (`+org/remove-result-blocks`) removes all results
below the cursor.


## Exporting code blocks

It is possible to export the *code* of code blocks, the *results* of
code block evaluation, *both* the code and the results of code block
evaluation, or *none*.  Org defaults to exporting *code* for most
languages.

The `exports` header argument is to specify if that part of the Org
file is exported to, say, HTML or LaTeX formats.  It can be set to
either `code`, `results`, `both` or `none`.


## Extracting source code

Use <kbd>C-c C-v t</kbd> (`org-babel-tangle`) to create pure source code files by
extracting code from source blocks in the current buffer.  This is
referred to as &ldquo;tangling&rdquo;&mdash;a term adopted from the literate
programming community.  During tangling of code blocks their bodies
are expanded using `org-babel-expand-src-block`, which can expand both
variable and &ldquo;Noweb&rdquo; style references.  In order to tangle a code
block it must have a `tangle` header argument, see the [manual](https://orgmode.org/manual/) for
details.


<a id="miscellaneous"></a>

# Miscellaneous


## Completion

Org has in-buffer completions.  In Doom they pop up by themselves as you
type in Insert state; <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> asks for them explicitly.  Move
through the list with <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup> and <kbd class="i" title="Insert state">C-p</kbd><sup>i</sup>.

For example, this will complete TODO keywords at the beginning of
a headline, and tags after `:` in a headline.


## Structure Templates

To quickly insert empty structural blocks, such as `#+BEGIN_SRC`
&hellip; `#+END_SRC`, or to wrap existing text in such a block, use

-   **<kbd>C-c C-,</kbd>, <kbd>C-c C-x s</kbd> (`org-insert-structure-template`):** Prompt for a type of block structure, and insert the block at point.
    If the region is active, it is wrapped in the block: select lines
    with <kbd>V</kbd> first.  The second key also works in terminals.

In Insert state you can also type `<s` and press <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> to expand
a snippet for a source block.


## Clean view

Org&rsquo;s default outline with stars and no indents can become too
cluttered for short documents.  For *book-like* long documents, the
effect is not as noticeable.  Org provides an alternate stars and
indentation scheme, as shown on the right in the following table.  It
uses only one star and indents text to line with the heading:

```
* Top level headline             |    * Top level headline
** Second level                  |      * Second level
*** Third level                  |        * Third level
    some text                    |          some text
*** Third level                  |        * Third level
    more text                    |          more text
* Another top level headline     |    * Another top level headline
```

**Doom enables this view by default.**  It is only a matter of display: the
file on disk still contains all the stars and no indentation.  You can
turn it off for all files by setting `org-startup-indented` to `nil`, or
for individual files using

    #+STARTUP: noindent

If you want the indentation to be hard space characters so that the
plain text file looks as similar as possible to the Emacs display, Org
supports you by hiding leading stars, and by only using levels 1, 3,
etc to get two characters indentation for each level.  To get this
support in a file, use

    #+STARTUP: hidestars odd


<a id="org-roam"></a>

# Org-roam

This chapter is not part of the original guide.  [Org-roam](https://www.orgroam.com) is a separate
package that adds a *network* on top of Org&rsquo;s *trees*.  Instead of
deciding where in an outline a note belongs, you write many small notes
and link them to each other.  Every note then shows which other notes
link to it (*backlinks*).

Everything else in this guide still applies: Org-roam notes are ordinary
Org files.


<a id="setting-up-org-roam"></a>

## Setting up Org-roam

Enable the `+roam` flag in `init.el` (see [Installation](#installation)), run `doom sync`
and restart Emacs.  Notes are stored in the `roam/` subdirectory of
`org-directory`.  To use another place, add this to `config.el`:

```emacs-lisp
(setq org-roam-directory "~/notes/")
```

Org-roam keeps an index of your notes in a small SQLite database.  It is
updated when you save a file.  If notes are missing from the list, for
example after copying files from another computer, rebuild it with
<kbd>SPC n r s</kbd> (`org-roam-db-sync`).


<a id="nodes"></a>

## Nodes

A note is called a *node*.  A node is anything that has an `ID` property:
usually a whole file, but it can also be a single headline.  A new file
looks like this:

```
:PROPERTIES:
:ID:       3c86a29e-a670-4839-88a0-9bf85f554469
:END:
#+title: Spaced repetition
```

-   **<kbd>SPC n r f</kbd> (`org-roam-node-find`):** Find a node by title, or create it.  Type a title that does not exist
    yet and press <kbd>RET</kbd>: a capture buffer opens for the new note.
    Write, then finish with <kbd>C-c C-c</kbd> (or drop it with
    <kbd>C-c C-k</kbd>), exactly as in [Using capture](#using-capture).

-   **<kbd>SPC n r n</kbd> (`org-roam-capture`):** Capture to a node and return to what you were doing.

-   **<kbd>SPC m m I</kbd> (`org-id-get-create`):** Give the headline at point an `ID`, which turns it into a node of its
    own.

-   **<kbd>SPC m m r</kbd> (`org-roam-refile`):** Move the subtree at point into another node.

-   **<kbd>SPC n r a</kbd> (`org-roam-node-random`):** Open a random node.


<a id="linking-nodes"></a>

## Linking nodes

-   **<kbd>SPC n r i</kbd>, <kbd class="i" title="Insert state">M-SPC n r i</kbd><sup>i</sup> (`org-roam-node-insert`):** Insert a link to a node.  If the node does not exist yet, it is
    created first and the link is inserted when you finish the capture.
    With text selected, the text becomes the link&rsquo;s description.

-   **<kbd>RET</kbd> (`+org/dwim-at-point`), <kbd>C-o</kbd> (`better-jumper-jump-backward`):** Follow the link at point, and come back.

-   **<kbd>SPC n r r</kbd> (`org-roam-buffer-toggle`):** Show or hide the side window with the backlinks of the node at point.
    It follows you as you move between nodes.

Links use the node&rsquo;s `ID`, not its file name, so they survive renaming
a file or changing a title.

In the backlinks window:

-   **<kbd>RET</kbd> (`org-roam-buffer-visit-thing`):** Visit the note.
-   **<kbd>C-j</kbd> (`magit-section-forward`), <kbd>C-k</kbd> (`magit-section-backward`):** Next or previous entry.
-   **<kbd>z a</kbd> (`magit-section-toggle`):** Fold or unfold the entry.


<a id="tags-aliases-and-references"></a>

## Tags, aliases and references

-   **<kbd>SPC m m o t</kbd> (`org-roam-tag-add`), <kbd>SPC m m o T</kbd> (`org-roam-tag-remove`):** Add or remove a tag.  Tags are shown and can be searched in
    <kbd>SPC n r f</kbd>.

-   **<kbd>SPC m m o a</kbd> (`org-roam-alias-add`), <kbd>SPC m m o A</kbd> (`org-roam-alias-remove`):** Add or remove another title under which the node can be found.

-   **<kbd>SPC m m o r</kbd> (`org-roam-ref-add`), <kbd>SPC m m o R</kbd> (`org-roam-ref-remove`):** Add or remove a reference, such as the URL or citation key the note is
    about.  Find nodes by reference with <kbd>SPC n r F</kbd>
    (`org-roam-ref-find`).


<a id="dailies"></a>

## Dailies

Dailies are notes named after a date, kept in the `daily/` subdirectory of
`org-roam-directory`.  They are a convenient place for anything you do not
want to file yet.

-   **<kbd>SPC n r d t</kbd> (`org-roam-dailies-goto-today`):** Open today&rsquo;s
    note.
-   **<kbd>SPC n r d T</kbd> (`org-roam-dailies-capture-today`):** Add an entry
    to today&rsquo;s note without leaving what you do.
-   **<kbd>SPC n r d y</kbd> (`org-roam-dailies-goto-yesterday`), <kbd>SPC n r d m</kbd> (`org-roam-dailies-goto-tomorrow`):** Open yesterday&rsquo;s or tomorrow&rsquo;s note.
-   **<kbd>SPC n r d d</kbd> (`org-roam-dailies-goto-date`):** Pick a date.
-   **<kbd>SPC n r d b</kbd> (`org-roam-dailies-goto-previous-note`), <kbd>SPC n r d f</kbd> (`org-roam-dailies-goto-next-note`):** From one daily note, go back or forward to the nearest existing one.


<a id="org-roam-and-the-agenda"></a>

## Org-roam and the agenda

The agenda does not search `roam/` by default (see [Agenda Files](#agenda-files)), so
a `TODO` in an Org-roam note does not show up there.  The simplest habit
is to keep tasks in `todo.org` and knowledge in Org-roam, and to link
between them.  If you have only a few hundred notes, you can also add the
directories to the agenda:

```emacs-lisp
(after! org
  (setq org-agenda-files '("~/org/" "~/org/roam/" "~/org/roam/daily/")))
```

The more files are listed, the slower the agenda opens.


<a id="another-diary-org-journal"></a>

## Another diary: org-journal

[Org-journal](https://github.com/bastibe/org-journal) is a separate package for people who mainly want a diary.  It works
without Org-roam.  You do not need both; this table may help you choose:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">&nbsp;</th>
<th scope="col" class="org-left">Org-roam dailies</th>
<th scope="col" class="org-left">Org-journal</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left">A day is</td>
<td class="org-left">a note that others can link to</td>
<td class="org-left">a file in <code>~/org/journal/</code></td>
</tr>

<tr>
<td class="org-left">A new entry</td>
<td class="org-left">uses a capture template</td>
<td class="org-left">is a heading with the current time</td>
</tr>

<tr>
<td class="org-left">Unfinished tasks</td>
<td class="org-left">stay where they are</td>
<td class="org-left">move to the next day by themselves</td>
</tr>

<tr>
<td class="org-left">Searching by period</td>
<td class="org-left">no</td>
<td class="org-left">this week, month or year</td>
</tr>

<tr>
<td class="org-left">Good for</td>
<td class="org-left">notes that grow into a network</td>
<td class="org-left">a log of what happened</td>
</tr>
</tbody>
</table>

To enable it, add the `+journal` flag in `init.el`, run `doom sync` and restart
Emacs:

```emacs-lisp
(org +roam +journal)
```

-   **<kbd>SPC n j j</kbd> (`org-journal-new-entry`):** Open today&rsquo;s file with a new entry that starts with the time.  Press
    <kbd>A</kbd> and write.  With <kbd>SPC u</kbd> first, only open the
    file.

-   **<kbd>SPC n j J</kbd> (`org-journal-new-scheduled-entry`):** Write a `TODO` entry for a day in the future.

-   **<kbd>SPC n j s</kbd> (`org-journal-search-forever`):** Search the whole journal.

These work inside a journal file:

-   **<kbd>SPC m j n</kbd> (`org-journal-next-entry`), <kbd>SPC m j p</kbd> (`org-journal-previous-entry`):** Go to the next or previous day.

-   **<kbd>SPC m s w</kbd> (`org-journal-search-calendar-week`), <kbd>SPC m s m</kbd> (`org-journal-search-calendar-month`), <kbd>SPC m s y</kbd> (`org-journal-search-calendar-year`):** Search this week, month or year.

In journal files these search keys replace the subtree keys under
<kbd>SPC m s</kbd>.


<a id="from-stock-keys-to-doom-keys"></a>

# From stock keys to Doom keys

Use this table when a tutorial or the full Org manual gives you a stock
key.  Except for <kbd>C-u</kbd> and <kbd>C-c !</kbd>, the stock keys listed here
also work in Doom.

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Stock key</th>
<th scope="col" class="org-left">Doom key</th>
<th scope="col" class="org-left">Meaning</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><kbd>C-u</kbd></td>
<td class="org-left"><kbd>SPC u</kbd></td>
<td class="org-left">prefix argument</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-c</kbd></td>
<td class="org-left"><kbd>C-c C-c</kbd> or <kbd>RET</kbd></td>
<td class="org-left">act on the thing at point</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-t</kbd></td>
<td class="org-left"><kbd>SPC m t</kbd></td>
<td class="org-left">TODO state</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c ,</kbd></td>
<td class="org-left"><kbd>SPC m p p</kbd></td>
<td class="org-left">priority</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-q</kbd></td>
<td class="org-left"><kbd>SPC m q</kbd></td>
<td class="org-left">tags</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-x p</kbd></td>
<td class="org-left"><kbd>SPC m o</kbd></td>
<td class="org-left">property</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-s</kbd></td>
<td class="org-left"><kbd>SPC m d s</kbd></td>
<td class="org-left">schedule</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-d</kbd></td>
<td class="org-left"><kbd>SPC m d d</kbd></td>
<td class="org-left">deadline</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c .</kbd></td>
<td class="org-left"><kbd>SPC m d t</kbd></td>
<td class="org-left">timestamp</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c !</kbd></td>
<td class="org-left"><kbd>SPC m d T</kbd></td>
<td class="org-left">inactive timestamp</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-l</kbd></td>
<td class="org-left"><kbd>SPC m l l</kbd></td>
<td class="org-left">insert or edit link</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-o</kbd></td>
<td class="org-left"><kbd>RET</kbd></td>
<td class="org-left">open link</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-w</kbd></td>
<td class="org-left"><kbd>SPC m r r</kbd></td>
<td class="org-left">refile</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-x C-a</kbd></td>
<td class="org-left"><kbd>SPC m A</kbd></td>
<td class="org-left">archive</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c /</kbd></td>
<td class="org-left"><kbd>SPC m s s</kbd></td>
<td class="org-left">sparse tree</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-n</kbd></td>
<td class="org-left"><kbd>] ]</kbd></td>
<td class="org-left">next heading</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-p</kbd></td>
<td class="org-left"><kbd>[ [</kbd></td>
<td class="org-left">previous heading</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-f</kbd></td>
<td class="org-left"><kbd>] h</kbd></td>
<td class="org-left">next heading, same level</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-b</kbd></td>
<td class="org-left"><kbd>[ h</kbd></td>
<td class="org-left">previous heading, same level</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-u</kbd></td>
<td class="org-left"><kbd>z u</kbd></td>
<td class="org-left">up to parent heading</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-j</kbd></td>
<td class="org-left"><kbd>SPC m .</kbd></td>
<td class="org-left">jump to heading</td>
</tr>

<tr>
<td class="org-left"><kbd>C-x n s</kbd></td>
<td class="org-left"><kbd>SPC m s n</kbd></td>
<td class="org-left">narrow to subtree</td>
</tr>

<tr>
<td class="org-left"><kbd>C-x n w</kbd></td>
<td class="org-left"><kbd>SPC m s N</kbd></td>
<td class="org-left">widen</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c '</kbd></td>
<td class="org-left"><kbd>SPC m '</kbd></td>
<td class="org-left">edit source block</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-v t</kbd></td>
<td class="org-left"><kbd>C-c C-v t</kbd></td>
<td class="org-left">tangle</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-e</kbd></td>
<td class="org-left"><kbd>SPC m e</kbd></td>
<td class="org-left">export</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c -</kbd></td>
<td class="org-left"><kbd>SPC m -</kbd></td>
<td class="org-left">list bullet, or table line</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-x C-i</kbd></td>
<td class="org-left"><kbd>SPC m c i</kbd></td>
<td class="org-left">clock in</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-x C-o</kbd></td>
<td class="org-left"><kbd>SPC m c o</kbd></td>
<td class="org-left">clock out</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-x C-j</kbd></td>
<td class="org-left"><kbd>SPC m c g</kbd></td>
<td class="org-left">go to clocked task</td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-x f</kbd></td>
<td class="org-left"><kbd>SPC m f</kbd></td>
<td class="org-left">footnote</td>
</tr>
</tbody>
</table>

If a command is not listed, ask Emacs: <kbd>SPC h w</kbd> (`where-is`),
followed by the name of the command, shows its keys.


<a id="known-problems"></a>

# Known problems

-   **&ldquo;The mark is not set now, so there is no region&rdquo;:** Text objects used directly with an operator, such as <kbd>d a R</kbd> or
    <kbd>y a R</kbd>, fail with this message until a mark has been set in the
    buffer.  Go through Visual state instead: <kbd>v a R d</kbd>,
    <kbd>v a R y</kbd>.

-   **&ldquo;Wrong type argument: number-or-marker-p, nil&rdquo;:** All Org text objects fail with this error on Emacs 29.  There, Doom
    compiles the `evil-org` package against the older Org that is built into
    Emacs, not the one Doom installs.  Delete the compiled file and restart
    Emacs (repeat this after `doom sync` rebuilds the package):
    
        rm ~/.config/emacs/.local/straight/build-*/evil-org/evil-org.elc

-   **A key is missing or does something else:** Bindings depend on your modules.  This guide assumes the default
    `init.el` (Evil, Vertico, Corfu, `:config default +bindings`) plus
    `+roam`.  With other completion modules, a few commands, such as
    <kbd>SPC m .</kbd>, run a different tool for the same purpose.


# Footnotes

<sup><a id="fn.1" href="#fnr.1">1</a></sup> See the variable `org-special-ctrl-a/e` to configure special
behavior of <kbd>0</kbd> and <kbd>$</kbd> in headlines.

<sup><a id="fn.2" href="#fnr.2">2</a></sup> In stock Org the line is split at point.  Doom turns this off; see
the variable `org-M-RET-may-split-line`.

<sup><a id="fn.3" href="#fnr.3">3</a></sup> See also the variable `org-fold-show-context-detail` to decide how
much context is shown around each match.

<sup><a id="fn.4" href="#fnr.4">4</a></sup> The corresponding in-buffer setting is `#+STARTUP: logdone`.

<sup><a id="fn.5" href="#fnr.5">5</a></sup> The corresponding in-buffer setting is `#+STARTUP: lognotedone`.

<sup><a id="fn.6" href="#fnr.6">6</a></sup> As with all these in-buffer settings, pressing <kbd>C-c C-c</kbd> activates any changes in the line.

<sup><a id="fn.7" href="#fnr.7">7</a></sup> This is quite different from what is normally understood by
*scheduling a meeting*, which is done in Org by just inserting a time
stamp without keyword.

<sup><a id="fn.8" href="#fnr.8">8</a></sup> It will still be listed on that date after it has been marked
as done.  If you do not like this, set the variable
`org-agenda-skip-scheduled-if-done`.

<sup><a id="fn.9" href="#fnr.9">9</a></sup> Using capture templates, you get finer control over capture
locations.  See [Capture templates](#capture-templates).

<sup><a id="fn.10" href="#fnr.10">10</a></sup> If you need one of these sequences literally, escape the `%`
with a backslash.
