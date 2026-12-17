# Sources, credits and reuse

Klingon Language Lab is an independent project by
[Yves Orton](https://github.com/demerphq). It draws on the work of
Klingon speakers, lexicographers, translators and Perl developers.
A reference here does not imply that the people named have reviewed
or endorsed our proposals.

## What you can reuse

Yves Orton dedicates his rights in the original code, documentation,
research, data, translations and tests in this repository to the
public domain under [CC0 1.0 Universal](LICENSE). You can copy, change,
redistribute and sell that work without asking or giving credit.
[Creative Commons explains the dedication](https://creativecommons.org/publicdomain/zero/1.0/).

The dedication applies only to rights Yves can grant. It does not
change the terms of the source material, including text retained or
adapted from XPerl, or grant trademark rights. The notes below identify
what came from where. If you reuse our work in research, a link to the
commit you used will help readers trace the evidence.

## Klingon words and grammar

Marc Okrand created Klingon. In [the local word list](data/local.tsv),
each row gives a source for the sense recorded there. The list is a
small selection for experiments.

* **Wild** refers to the vocabulary examples in
  [*Wild and Whirling Words: The Invention and Use of Klingon*](https://klingonska.org/academic/okrand%2Badams%2Bother-2011-wild_and_whirling_words.pdf#page=12)
  by Marc Okrand, Michael Adams, Judith Hendriks-Hermans and Sjaak
  Kroon. Thanks to [Klingonska Akademien](https://klingonska.org/)
  for the archive and the [alphabet guide](https://klingonska.org/dict/intro.html).
* **KLI** refers to the Klingon Language Institute's
  [New Klingon Words](https://www.kli.org/about-klingon/new-klingon-words/all/).
  Will Martin compiled the list, Alan Anderson continued it and
  Tali Smith leads the volunteer team that maintains it. A letter
  after the slash identifies a section, for example
  [KLI/Q](https://www.kli.org/about-klingon/new-klingon-words/Q/).
  The rest of the field records the cited publication, event or
  communication. A citation through the list is a secondary source.
* **TKD** and **TKW** refer to Okrand's *The Klingon Dictionary* and
  *The Klingon Way*. **HolQeD** is the KLI journal. The KLI's
  [arithmetic notes](https://www.kli.org/about-klingon/new-language-information/qepa-chamah-javdich-new-words/)
  and [mailing list](https://www.kli.org/activities/email-discussion-group/)
  helped us interpret number ranges and quantities. The
  [case studies](research/README.md) link to individual discussions.

## Dictionary and programming precedents

[De'vID and the boQwI' contributors](https://github.com/De7vID/klingon-assistant-data)
provide machine-readable vocabulary, usage notes and references.
We used [revision 62007fe](https://github.com/De7vID/klingon-assistant-data/tree/62007fec5d29cb13d9189cb2a406287c131bcf56).
The database and generated lookup file are outside this repository.
The optional importer selects four fields, normalizes whitespace and
records the source filename. The upstream
[Apache License 2.0](https://github.com/De7vID/klingon-assistant-data/blob/62007fec5d29cb13d9189cb2a406287c131bcf56/LICENSE)
accompanies the database. Keep its references and check those terms
before redistributing an extract.

Damian Conway wrote
[Lingua::tlhInganHol::yIghun](https://metacpan.org/pod/Lingua::tlhInganHol::yIghun)
with help from Michael G Schwern. We credit that precedent for
`nab` in the sense of a user-defined subroutine. Entries marked
`Proposed` in [computing.tsv](data/computing.tsv) are our attempts
to express programming concepts. The [Perl glossary](data/perl.tsv)
points to the Perl documentation or source for each spelling.

## Perl and XPerl

Perl is Copyright (C) 1993 - 2026 by Larry Wall and others.
All rights reserved.

Thanks to the [Perl contributors](https://github.com/Perl/perl5/blob/blead/AUTHORS)
and the developers and translators of [XPerl](https://github.com/demerphq/xperl).
The study compares the translations in XPerl's
[diagnostic catalogue](https://github.com/demerphq/xperl/blob/4e51f0f0c62b20d2238145f7aa95c89a0e4d6b6c/diag_conf.pl)
and [operation vocabulary](https://github.com/demerphq/xperl/blob/4e51f0f0c62b20d2238145f7aa95c89a0e4d6b6c/diag_op_conf.pl).
We do not distribute the full multilingual corpus here.

The worksheets use XPerl's IDs, selector names, placeholders and
operation labels. Rows marked `retain` reproduce the existing Klingon.
Rows marked `proposed` may adapt earlier wording. The English column
in [operations.tsv](research/operations.tsv) comes from XPerl.
The tests and research notes also include examples from the catalogue.
For the underlying Perl and XPerl material, see
[XPerl's licensing statement](https://github.com/demerphq/xperl/blob/4e51f0f0c62b20d2238145f7aa95c89a0e4d6b6c/README#licensing).
It offers the [Artistic License](licenses/Artistic) or the
[GNU General Public License](licenses/Copying) version 1 or later.
