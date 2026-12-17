# Klingon–English dictionary

Run these commands from the project directory with Perl 5.20 or later.

```sh
bin/lookup tlh "mu'ghom"
bin/lookup tlh Qap
bin/lookup en dictionary
bin/lookup list
```

`tlh` looks up a whole word or phrase. Case matters in Klingon. A curly
apostrophe also works. `en` finds a substring anywhere in the English
gloss, ignoring case. A search with no matches exits with status 1.

## Adding a sense

Edit [data/local.tsv](data/local.tsv) as UTF-8 text. Separate the four
fields with tabs. Use a straight apostrophe in the Klingon spelling.

```text
Klingon	part	English	source
Qap	v	work, function, succeed	KLI/Q • TKD
Qap	v.t.	win a competition	KLI/Q • HolQeD 2(4) p. 18, TKW p. 211
```

Keep distinct senses on separate lines so each can cite its own evidence.
Give the source you consulted and, where available, the publication or
event it cites. Label proposed vocabulary as such in the source field.

* [Wild](https://klingonska.org/academic/okrand%2Badams%2Bother-2011-wild_and_whirling_words.pdf#page=12)
  refers to the vocabulary examples in *Wild and Whirling Words*.
* [KLI](https://www.kli.org/about-klingon/new-klingon-words/) refers to
  the Klingon Language Institute's list of additions and clarifications.
  [KLI/Q](https://www.kli.org/about-klingon/new-klingon-words/Q/) points
  to its capital Q section. TKD is *The Klingon Dictionary* and TKW is
  *The Klingon Way*.
* The [Klingon Corpus](https://korpus.klingonia.fi/en) is useful for
  checking usage. Check the attribution of each example before citing it.

## Expanding the dictionary locally

With Git and Perl's `XML::Parser` installed, you can import the numbered
XML fragments from [boQwI'](https://github.com/De7vID/klingon-assistant-data).
The following Bash commands select the main vocabulary and suffixes,
leaving out the extra entries and examples.

```bash
git clone --depth 1 https://github.com/De7vID/klingon-assistant-data.git upstream
bin/import-boqwi upstream/mem-{01..26}-*.xml
```

Each import replaces `data/boqwi.tsv`. Lookup searches both files and
shows overlapping entries so you can compare sources. The import keeps
the original tags and inline references. Consult the upstream files for
usage notes and other translations. Upstream is changing its schema.
The importer expects the XML format with one table per entry.

## Perl resources

The [Klingon Pocket Dictionary](https://klingonska.org/dict/) uses a
flat text database and [Perl tools](https://klingonska.org/dict/about.html).
Its [alphabet](https://klingonska.org/dict/intro.html) gives the order
used here. The lookup script treats `ch`, `gh`, `ng` and `tlh` as single
letters. It does not analyse morpheme boundaries. CPAN also has
[Lingua::Klingon::Collate](https://metacpan.org/release/PNE/Lingua-Klingon-Collate-1.03).

Run `prove t` to test lookup and import in a temporary directory.

## XPerl diagnostics

The [comparative study](research/README.md) describes the multilingual
corpus, the [word counts](research/terms.tsv) and the first proposed
translations. These drafts are separate from the dictionary.

Use `bin/lookup --computing en "byte string"` to include the
[programming vocabulary](data/computing.tsv). The source column marks
proposed senses separately from terminology used by
[yIghun](https://metacpan.org/release/MSCHWERN/Lingua-tlhInganHol-yIghun-20090601/view/lib/Lingua/tlhInganHol/yIghun.pm).
The KLI letter codes in the local dictionary refer to sections of its
[combined word list](https://www.kli.org/about-klingon/new-klingon-words/all/).
See also the [qep'a' 26 notes on arithmetic](https://www.kli.org/about-klingon/new-language-information/qepa-chamah-javdich-new-words/).

For a Perl spelling, use `bin/lookup perl pack` or `bin/lookup perl '$/'`.
This prints an optional parenthesized explanation and its English sense.
The [literal glossary](data/perl.tsv) preserves case and punctuation.
The explanations are proposals and stay out of the diagnostic text.
