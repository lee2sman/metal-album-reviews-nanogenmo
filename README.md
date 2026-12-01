# 1234 Essential Metal Albums 

![screenshot of a metal album review](screenshot.jpg)

A {middling, muddy, bad, funky} metal album review generator, created for NaNoGenMo 2026.

Created in [L5](https://l5lua.org).

This repo contains the L5 main.lua file, which creates single screens of album reviews when run. 

Mouse press or 'n' to generate a new album review.

Press space or 's' to save a screenshot.

Press 'e' to export 1,234 "reviews" as markdown text to standard output. This number was selected because a NaNoGenMo "book" requires at least 50,000 words and I found that 1,234 produces just over 50,000 words.

## Requirements

* [L5](https://l5lua.org)
* which requires [Love2d](https://love2d.org)
* the [L5-tracery](https://codeberg.org/L5lua/L5-tracery) library

To compile the markdown file, run the L5 project in the command line and pipe its print output to a markdown file.:

```sh
love . > book.md
```

To convert the markdown into a book:

```sh
pandoc book.md -s -o book.html --css=style.css
```

Images from Metropolitan Museum.

Fonts from dafont.com

Corpora from [Corpora](https://github.com/dariusk/corpora)

