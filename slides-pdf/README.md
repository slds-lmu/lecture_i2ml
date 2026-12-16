## Slide PDFs

The published slide PDFs of this lecture: one PDF per deck, in the chapter folders of `slides/`.

```
slides-pdf
├── 01-ml-basics
│   ├── 01-ml-basics-01-whatisml.pdf
│   ├── 01-ml-basics-02-data.pdf
│   ...
│   └── 01-ml-basics-09-nutshell.pdf
├── 08-nns
│   ...
│   └── extra/08-nns-nn-basic-backpropagation1.pdf
...
```

- `<chapter>/<chapter>-<NN>-<topic>.pdf` is the deck `slides/<chapter>/<NN>-<topic>.tex`
  (e.g. `01-ml-basics/01-ml-basics-01-whatisml.pdf` is `slides/01-ml-basics/01-whatisml.tex`).
- `<chapter>/<chapter>-99-literature.pdf` is the chapter's literature list (from `slides/<chapter>/references.bib`).
- `<chapter>/extra/<chapter>-<name>.pdf`: PDFs without a source in this repo that the course website still links.

**Keep the chapter prefix in the file names.** The course websites embed these PDFs with the `pdfjs`
shortcode, which shows and downloads the bare file name ("Download »01-intro.pdf«"). Without the prefix, decks
of different chapters share a name (`01-intro.pdf`) and students' downloads collide (`01-intro (1).pdf`). A
`download="..."` attribute does not help: the PDFs are served from github.com, another origin, where browsers
ignore it. Only unique file names work (decided 2026-12-02; `lecture_service_2`, `DECISIONS.md`, "Release PDFs
carry the chapter as file name prefix").

Publishing: `slidemk --release` from the lecture root builds the decks and copies each PDF that is newer than
its copy here, under these names. Bundles are not published here (see the status page and the `latest`
release). The course website (`slds-lmu/i2ml`) links these files, so renaming or removing one needs the
matching change in the website repository.

State after the slidemk migration (2026-12): the PDFs here are the ones that were published before the migration,
moved to these names with their content unchanged; many are older than their sources. After reviewing fresh builds,
the lecturers publish them with `slidemk --release`.
