# Introduction to Machine Learning (I2ML)

[![Course Website](https://img.shields.io/badge/Main_Course_Site-517FF7)](https://slds-lmu.github.io/i2ml/)
[![slide-check](https://github.com/slds-lmu/lecture_i2ml/actions/workflows/slide-check.yaml/badge.svg?branch=master)](https://github.com/slds-lmu/lecture_i2ml/actions/workflows/slide-check.yaml)
[![Slide status page](https://img.shields.io/badge/Slide_status_page-E0911F)](https://slds-lmu.github.io/lecture_i2ml/)

This project offers a free, open source introductory and applied overview of supervised machine learning.

## Contents, License, Team and Further Info

Please see the main course site.

## Future Development

We are collecting ideas for future development in [this list](https://docs.google.com/document/d/1-Qj-i-dgRMiLyniBV2-_bQKtlBUMoMpktc2oGVgll3k/edit?usp=sharing).
For suggestions regarding the existing material, please open an issue.


## Help is appreciated and welcome!

We hope to continuously improve and expand this course over the coming years.
We strongly believe in open source and collaborative work. Please contact us if
you think likewise and would like to contribute.
See also our [contributing guidelines](CONTRIBUTING.md)

- Are you an ML expert and like the course, but have some feedback or consider
  extending it?
  Write an email to Bernd and Fabian (see [Team page](vignettes/team.Rmd)) or
  Open an [issue](https://github.com/compstat-lmu/lecture_i2ml/issues).
- Are you a student taking the lecture - either at the LMU or online - and you
  spotted a typo, think we should rephrase something be or even would like to
  provide a new quiz question or coding example? Please consider providing a
  pull request. To do so, please check out the *devel* branch of the repo and
  add your fixes there. Writing an e-mail or opening an
  [issue](https://github.com/compstat-lmu/lecture_i2ml/issues) with suggested
  improvements is obviously very welcome as well!
- You are none of the above but would like to contribute, get in touch / open
  [issues](https://github.com/compstat-lmu/lecture_i2ml/issues) / create pull
  requests! We are happy about any help.

## Citation

If you use our material, please consider citing us as follows:

```
@misc{bischl22i2ml,
  author = {Bischl, Bernd and Bothmann, Ludwig and Casalicchio, Giuseppe and Scheipl, Fabian and Pielok, Tobias and Wimmer, Lisa and Li, Yawei and Kolb, Chris and Schalk, Daniel and Seibold, Heidi and Molnar, Christoph and Richter, Jakob},
  title = {{Introduction to Machine Learning (I2ML)}},
  howpublished = "\url{https://slds-lmu.github.io/i2ml/}",
  year = {2022},
  note = "[Online; accessed yyyy-mm-dd]"
}
```

This course is based on our concept of open-source educational resources (OSER) as described in our paper:

```
@InProceedings{bothmann23oser,
  title = 	 {Developing Open Source Educational Resources for Machine Learning and Data Science},
  author =       {Bothmann, Ludwig and Strickroth, Sven and Casalicchio, Giuseppe and R\"ugamer, David and Lindauer, Marius and Scheipl, Fabian and Bischl, Bernd},
  booktitle = 	 {Proceedings of the Third Teaching Machine Learning and Artificial Intelligence Workshop},
  pages = 	 {1--6},
  year = 	 {2023},
  editor = 	 {Kinnaird, Katherine M. and Steinbach, Peter and Guhr, Oliver},
  volume = 	 {207},
  series = 	 {Proceedings of Machine Learning Research},
  month = 	 {19--23 Sep},
  publisher =    {PMLR},
  url = 	 {https://proceedings.mlr.press/v207/bothmann23a.html},
}
```

## Overleaf

The slides compile on Overleaf: open a deck (`slides/<NN>-<chapter>/<NN>-<topic>.tex`) and recompile.
Overleaf compiles the file open in the editor; if it compiles another file, set the deck as main document
in the menu. This works through two files that come from
[`lecture_service_2`](https://github.com/slds-lmu/lecture_service_2), the central slide build:

- `slidemk/`: a read-only copy of the central slide style and `latex-math`. The workflow `sync-slidemk`
  refreshes it weekly.
- `latexmkrc` (repo root): puts `slidemk/` on LaTeX's search path when Overleaf (or plain `latexmk`)
  compiles a deck.

Do not edit `slidemk/` or `latexmkrc`, neither here nor on Overleaf: changes go to `lecture_service_2`.
Outside Overleaf, build the slides with `slidemk` (see `lecture_service_2`).

Switching an Overleaf project that uses GitHub Sync to this layout (once, when the slidemk migration PR is
merged):

1. Before the merge, everyone pushes their Overleaf changes to GitHub; then nobody edits in Overleaf
   until step 3.
2. The migration PR is merged.
3. Right after the merge, pull the GitHub changes into Overleaf. The switchover changes many files at once
   (Overleaf recommends fewer than 100 per commit), so the pull may be slow.
4. If the pull fails or leaves the project broken: New Project > Import from GitHub (a fresh project;
   share it again and archive the old one, which keeps its comments and history).
5. Folders the migration deleted or renamed may stay behind in Overleaf as empty folders: delete them
   there.

## License

<a rel="license" href="http://creativecommons.org/licenses/by/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by/4.0/88x31.png" /></a><br />This work is licensed under a <a rel="license" href="http://creativecommons.org/licenses/by/4.0/">Creative Commons Attribution 4.0 International License</a>.

We would appreciate it if you contact us in case you are re-using our course.
Knowing this helps us to keep the project alive. Thank you!

## Further topics

We also have a list of unfinished topics that could be again interesting in the future: <a href="https://docs.google.com/spreadsheets/d/1fHbLj4w4J9A9wSqtfQWJsDiWjjnUEyJIEks5cgPLTs0/edit#gid=0">Link to G-Drive</a>

