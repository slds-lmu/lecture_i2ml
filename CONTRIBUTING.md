# SLDS Lecture Repos Contributing Guide

This repository contains the slides and exercises for an SLDS lecture. The slides are built with `slidemk`,
the central slide build in [`lecture_service_2`](https://github.com/slds-lmu/lecture_service_2), which also
holds the slide style (`style/`) and the math macros (`latex-math/`) for all lectures.

## Slides

- One deck per file: `slides/<NN>-<chapter>/<NN>-<topic>.tex`; the numbers give the order. Each chapter
  folder has a `chapter.tex` with `\chaptertitle{...}`; `local/local.tex` holds the lecture title and
  per-lecture settings. Other `.tex` files directly in `slides/` or a chapter folder are not built (and
  fail the `slide-check` CI): helper or quiz files go into a subfolder.
- A deck starts like this; it has no `\title` and no chapter name:

  ```tex
  \documentclass[11pt,compress,t,notes=noshow,xcolor=table]{beamer}
  \input{preamble-slides}
  \input{basic-math}   % latex-math files by bare name, only those you use
  \input{basic-ml}

  \begin{document}

  \titlemeta{Deck title}{figure/title-figure}{
    \item First learning goal
  }

  % frames

  \endlecture
  \end{document}
  ```

- Style and macros come from `lecture_service_2` (macro reference: its `STYLE_API.md`). `slidemk/` in this
  repo is a read-only copy for Overleaf, refreshed by the `sync-slidemk` workflow: never edit `slidemk/` or
  the root `latexmkrc`; changes go to `lecture_service_2`. There is no lecture-local slide preamble or
  `latex-math/`.
- Build locally with `lecture_service_2/bin` on your `PATH`: `slidemk` in the lecture root builds every
  deck and the chapter literature into `build/`, in a chapter folder that chapter;
  `slidemk slides/<NN>-<chapter>/<NN>-<topic>.tex` builds one deck; `slidemk --bundle <all|NN-chapter|name>`
  builds a bundle (`build/bundles/`). `slidemk --release` copies deck and literature PDFs to
  `slides-pdf/<NN>-<chapter>/<NN>-<chapter>-<NN>-<topic>.pdf`: keep the chapter prefix in these names (the
  course websites download PDFs under their bare file name, so names from different chapters would collide).
- On Overleaf, open a deck and recompile (see the README).
- The `slide-check` workflow builds all decks and bundles on every PR and push; the status page links the
  results.

The [Teaching DevOps Wiki](https://github.com/slds-lmu/lecture_service/wiki) has guidance on slide content
and style; its file layout and build instructions describe the old setup (`style/preamble`, `slides-*.tex`,
per-chapter Makefiles) and no longer apply.

## Exercises and cheatsheets

They keep their own build files and read the central math macros from the copy in `slidemk/latex-math/`
(e.g. `\input{../../slidemk/latex-math/basic-math.tex}`).

Questions not answered here can be asked in the
[SLDS Mattermost channel](https://lmmisld-lmu-stats-slds.srv.mwn.de/slds/channels/teaching-devops).
