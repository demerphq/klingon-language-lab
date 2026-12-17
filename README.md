# Klingon Language Lab

How would you tell a programmer in Klingon that a function received
too few arguments? What if it received too many?

```text
copy - yapbe' Dochmey lunoblu'bogh.
copy - 'Iq Dochmey lunoblu'bogh.
```

The first says that the things supplied are insufficient. The second
says there are too many. Counting the things matters here. A single
argument could contain a great deal of data.

This is a place to try out Klingon vocabulary and grammar on problems
like that one. We keep a small dictionary, compare translations of
Perl diagnostics across 21 languages and test what happens when
[XPerl](https://github.com/demerphq/xperl) prints the result.

**The translations are drafts.** Try the
[reading exercise](research/review.md) before looking at the English.
If you read a message differently, we'd like to hear how.

## Look up a word

The lookup tool needs Perl 5.20 or later. Run these commands from a
checkout. The small dictionary and the computing glossary come with it.

```sh
git clone https://github.com/demerphq/klingon-language-lab.git
cd klingon-language-lab
bin/lookup tlh "mu'ghom"
bin/lookup en vocabulary
bin/lookup --computing tlh "Hut'on mIr"
bin/lookup perl 'defined()'
```

`tlh` looks up a whole word or phrase. Case matters. Straight and
curly apostrophes both work. `en` finds a substring of the English
gloss, ignoring case. `bin/lookup list` shows the entries in Klingon
alphabetical order. A search with no matches exits with status 1.

The source column tells you how to interpret a result. For example,
the [local dictionary](data/local.tsv) cites `Hut'on` for *byte* and
`mI' mIr` for *sequence of numbers*. We propose `Hut'on mIr` for
*byte string*. You need `--computing` to include that proposal.
[What does a Perl string contain?](research/data.md) explains the
evidence and the limits of the analogy.

The [Perl glossary](data/perl.tsv) works in the other direction.
Look up a spelling such as `defined()` or `$/` to see a proposed
explanation. The spelling stays intact in the diagnostic.

## Explore the translations

* [The study](research/README.md) explains the examples above, the
  source snapshot and how to reproduce the comparison.
* [The worksheets](research/diagnostics/) group messages by subject.
  Together with [arity](research/arity.tsv) and [data](research/data.tsv)
  they cover all 1,749 fixed diagnostics in the snapshot. A message
  may have several forms, for a total of 2,058 cases. Four other
  diagnostics take their text from the caller.
* [Operation names](research/operations.tsv) supply 209 labels that
  XPerl can insert into messages. [Iteration and dispatch](research/iteration.md)
  shows how the behaviour of the code affects the choice of words.

## Add a larger dictionary locally

This optional step needs Git, Bash and the Perl module
[XML::Parser](https://metacpan.org/pod/XML::Parser). The example uses
the [boQwI' data](https://github.com/De7vID/klingon-assistant-data)
revision we studied because its XML format is changing.

```bash
git clone https://github.com/De7vID/klingon-assistant-data.git upstream
git -C upstream checkout --detach 62007fec5d29cb13d9189cb2a406287c131bcf56
bin/import-boqwi upstream/mem-{01..26}-*.xml
bin/lookup tlh Qap
```

Each import replaces `data/boqwi.tsv`. The lookup tool shows matching
entries from both dictionaries so you can compare senses and sources.
The upstream checkout and the generated file stay out of Git.

## Help with a reading

[Open an issue](https://github.com/demerphq/klingon-language-lab/issues)
with the diagnostic number, the Klingon line and what you think it
asks the programmer to do. A different reading is useful even if you
have no replacement to suggest. For a term you have seen before,
please include a source and enough context to check the sense.

For a dictionary change, add one sense per line in UTF-8, with tabs
between the four fields. Use straight apostrophes in the file. Put
proposed computing senses in [computing.tsv](data/computing.tsv).
Keep citations with the rows and leave imported files out of patches.
Run `prove -j4 t` with XML::Parser installed. The corpus and runtime
checks run when their [optional inputs](research/README.md) are present.

## Credits and reuse

This work draws on Marc Okrand's Klingon, the Klingon Language
Institute's word lists, boQwI', Damian Conway's yIghun and the
work of Perl and XPerl contributors. [Sources and credits](CREDITS.md)
identifies the people, publications and upstream terms.

The project's original work is dedicated to the public domain under
[CC0 1.0](LICENSE). Third-party material keeps its own terms.
Please submit only work you can share on that basis.
