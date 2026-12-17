# Translating XPerl diagnostics into Klingon

The worksheets cover all 1,749 static diagnostics in the source
snapshot and all 209 operation labels. The 2,058 template cases
include 28 retained translations. Four other diagnostics take their
text from the caller. The proposals still need independent linguistic
review.

## Checking a translated build

Use the original checkout for extraction and export. The source
hashes change when XPerl imports a worksheet. To check a trusted
build after importing both worksheets, run this from the dictionary
directory.

```sh
XPERL_TLH_BUILD=../xperl prove -j4 t
```

The test reads the two Perl catalogues in that checkout and compares
every Klingon template and operation label with the worksheets. It
also runs the interpreter. For example, try this in the build tree.

```sh
PERL_DIAG_RENDER=tlh:legacy ./perl -Ilib -e 'use strict; $x + $y + + 1 1'
```

In 2440 the variable occurs twice, once in the error and once in
the suggested declaration. Look for both `"$x"` and `"my $x"` on
the first line and the corresponding pair for `$y` on the second.
The operator hint quotes `1`. The source excerpt quotes `1 1`.

The templates use ASCII punctuation because writing a typographic
dash to byte-oriented standard error can itself produce a wide
character warning. This leaves names supplied by the program alone.

## First case study

What does a call supply too few of? In XPerl, the same diagnostic can
describe a missing operand to a unary operator or an argument to a call.
The number of supplied items matters even when one item contains a
large amount of data.

Compare these messages side by side with their other translations.

```sh
bin/compare-xperl show 1404 1405 1500 2431
bin/compare-xperl show argcheck argelem argdefelem
```

| Diagnostic | Evidence in XPerl |
| --- | --- |
| 1404 and 1405 | The Klingon templates repeat the English. In `op.c`, `Perl_newYIELD_FROMOP` uses both messages for a unary operator. The name may be literal or come from the operation vocabulary. |
| 1500 | In `pp.c` the comparison uses the argument count. The Klingon draft contrasts little and much data. The Chinese version explicitly refers to what was passed to the function. |
| 2431 | In `pp.c`, `S_argc_error` distinguishes an exact count from a minimum or maximum. German and Chinese preserve these distinctions. The Klingon templates still contain English words. |

The Turkish versions of 1404 and 1405 describe what was supplied.
The Chinese versions focus on quantity. Together they suggest a
paraphrase that counts individual things supplied. The Finnish versions
also make the operation explicit. We can put its name in a heading so
that the inserted text need not take a Klingon suffix.

### Proposed wording

[The draft templates](arity.tsv) use the same pair of predicates.
For example, substituting `yield_from` gives

| Draft | Literal reading |
| --- | --- |
| `yield_from - yapbe' Dochmey lunoblu'bogh.` | The things supplied are insufficient. |
| `yield_from - 'Iq Dochmey lunoblu'bogh.` | The things supplied are too numerous. |

The verbs [yap](https://lists.kli.org/archives/list/tlhingan-hol%40lists.kli.org/thread/35TADKVVKHE5H3YFBJGROW2GP4THIMMV/)
and ['Iq](https://lists.kli.org/archives/list/tlhingan-hol%40lists.kli.org/thread/CIRORBUYVVC7MP6R4KIFMBE5MV2IDD4S/)
supply the contrast. The first takes the negative suffix `-be'`.

In `Dochmey lunoblu'bogh`, the things are the object of giving, so
`Dochmey` precedes the verb. With an indefinite giver, `lu-` marks
the plural object and `-lu'` leaves the giver unspecified. The suffix
`-bogh` makes the clause relative. The entire phrase is the subject
of the main predicate. See the KLI lessons on
[relative clauses](https://www.kli.org/duolingo/use-relative-clauses/)
and [indefinite subjects](https://www.kli.org/duolingo/use-unknown-subjects/).

This is a proposed paraphrase. We have no evidence here that speakers
use it as a technical term. For independent review, show a reader the
two lines without the English and ask which input to change. Check
zero, one and several supplied items. Can the reader tell whether to
change the number of items or the contents of an item? Would the same
phrase work for a subroutine call and an operator?

For 2431 the number in parentheses is the actual count. The exact
case says how many are required. The other cases use the labels
`rav` (minimum) and `'aqroS` (maximum), following the
[KLI notes on ranges](https://www.kli.org/about-klingon/new-language-information/qepa-chamah-javdich-new-words/).
An actual count of two and an expected count of
three can mean either exactly three or at least three. Supplying four would
fix only the latter case for a simple positional call.

## Data and representation

The [second study](data.md) covers references, values, strings and
characters. Run `bin/compare-xperl drafts` for a tab-separated review
of both studies with the English, current Klingon and proposed text.
The report joins the exact stored paths, including literal wildcards.
It leaves the source catalogue untouched.

## Corpus and method

The original analysis used XPerl revision
`edbff653281d7ab75fc70c70df553202a8c396c8`. The public revision below
has the same templates and operation labels. The severity of notes
2479 and 2522 differs. Use the same checkout for extraction and export
because the exporter checks the hashes of both source files.

Run from the dictionary directory with a trusted checkout. The
extractor executes XPerl's two Perl configuration files. Keep this
source checkout separate from the build used to test translations.

```sh
git clone --no-checkout https://github.com/demerphq/xperl.git ../xperl-source
git -C ../xperl-source checkout --detach 4e51f0f0c62b20d2238145f7aa95c89a0e4d6b6c
bin/extract-xperl ../xperl-source > research/xperl.jsonl
bin/compare-xperl summary
bin/compare-xperl queue > /tmp/xperl-review.tsv
bin/compare-xperl groups > /tmp/xperl-groups.tsv
bin/compare-xperl terms > research/terms.tsv
prove t
```

The local JSON Lines file starts with the revision, source hashes and
language codes. Each subsequent record contains a diagnostic or an
operation with the original language variants. The generated corpus
stays out of Git. The drafts and counts can be reviewed independently.

Of 1,753 diagnostics, 1,730 have templates in all 21 languages, 19 have
only English and four are dynamic. All 209 Klingon operation entries
are marked draft. Of their default forms, 102 match English exactly.

The queue compares literal selector paths. A dot denotes an unbranched
template. Among matching diagnostic paths, 347 identical pairs contain
a word detected by the filter, 17 other pairs are identical and 1,633
differ. Another 74 paths appear only in English and eight only in
Klingon. A wildcard may cover a more specific path in another language.
These figures describe stored text. Runtime coverage also depends on
selector resolution and plural rules. The groups report replaces
placeholder names with a common marker to find repeated English phrasing.
Check parameter roles before reusing a translation.

[Term counts](terms.tsv) include differing pairs with at least ten
other languages at the same path. We remove named placeholders and
count each shared word once per pair. The filter accepts ASCII words
of at least three letters with an optional initial capital and folds
that capital. It misses inflected loans such as `referenceDaq`.
It can also mistake a Klingon word for an English one.

The first count ranks words present in at most one other translation
of that case. The second counts every eligible pair sharing the word.
This measures spelling overlap. Languages using different scripts or
inflections will tend to share fewer spellings. The translations share
a source and may share mistakes. Use the ranking to find examples,
then check the Perl meaning and ask speakers to evaluate the wording.

Start with `bin/compare-xperl show 1006 1035 1087 1120 1172`. These
examples distinguish a reference, a reference to a particular type,
and dereferencing. A glossary entry should explain how to express all
three and distinguish Perl references from references to documentation.

## Making an XPerl worksheet

Use a trusted checkout at the same revision as the extracted corpus.

```sh
bin/export-xperl ../xperl-source > /tmp/perldiag_trans_tlh.json
```

The exporter checks the hashes of both source catalogues and uses
XPerl's own worksheet loader in memory. It writes JSON to standard
output and coverage to standard error. It changes no XPerl files.
The worksheet contains whole diagnostics, normally using the existing
Klingon selectors. For missing translations and the eight expansions
listed in the exporter, use all the source paths. An English article
change alone needs no additional Klingon case (1172 and 1206).
Dynamic messages have no templates to translate.

Add batches to `research/diagnostics/*.tsv` using the header in
`research/data.tsv`. Write `proposed` for new wording. Use `retain`
only after reviewing an existing case and copying it verbatim. Escape
tabs, carriage returns, line feeds and backslashes as `\t`, `\r`,
`\n` and `\\`. Use `\x20` for a trailing space.
An absent decision leaves the diagnostic pending.
The exporter rejects incomplete sets, duplicate decisions and stale
retained text. Case counts refer to stored paths, not runtime branches.

## Operation labels

[Operation decisions](operations.tsv) cover the default forms used by
the Klingon profile. Use `bin/compare-xperl show aelemfast i_equ` to see
the parallel forms. To create a separate vocabulary worksheet run

```sh
bin/export-xperl --words ../xperl-source > /tmp/perldiag_words_tlh.json
```

The exporter computes source fingerprints with XPerl's vocabulary
code. It leaves the translated words at draft status for independent
review. Each worksheet can be tested in a separate disposable copy of
XPerl with `LOAD_TRANS_TABLE=/absolute/path/to/file.json perl regen/diag.pl`.
That command **rewrites the checkout** including generated files.

We use short noun phrases because a label may be inserted into a
sentence that already has a verb. A common pattern is a purpose clause
followed by `mIw` (procedure). For example `boqmeH mIw (+)` names
addition. In the [boQwI' snapshot](data.md#scope-of-the-evidence),
`boq`, `boqHa'`, `boq'egh` and `boqHa''egh` cite *HolQeD* 9(3).
Other useful vocabulary includes `San'on` (bit, qep'a' 26), `Dol mI'`
(integer, qep'a' 29) and `Day` (compare, qep'a' 30).

French and German both specify a constant index for `aelemfast`.
`SIrlop 'oH Daq mI''e'` makes that distinction explicit. The value
at the index can change. French `introcv` identifies the private
subroutine as lexical, which motivates `ngoq Sep nab` throughout
the related pad operations. For the meaning of `equ` and `neu`, see
the equality operators in XPerl's `pod/perlop.pod`. In particular
`equ` compares strings while `===` compares numbers.

## Diagnostics that describe other diagnostics

For 2720 the Spanish translation makes the list of children explicit.
The container must be an array reference. In 2721 each child must
itself be a diagnostic object. A derived diagnostic has the same
distinction in 2723 and 2724. We avoid implying that a reader should
call a method named `children`. XPerl's `pod/perlexcept.pod` documents
`contents` for that purpose.

The French 2738 spells out that zero is allowed. The previous Klingon
says the number lacks one, which does not express a lower bound. We
name the actual `context_follows_index` field, require an integer and
forbid negative values. See `lib/XPerl/Diagnostic.pm` for the older
fields `light` and `context_follows_index`. In 2745 `pack` is part of
the phrase “language pack”. It denotes a bundle, so the draft uses
`Hol vey` and the literal test excludes this particular use.

In the [phase and feature notices](diagnostics/phases.tsv),
`waHlu'taH` means that something is still being tried out. Compare
`notlh` for a deprecated use. Diagnostics 2416 and 2417 also say
what happens in the named Perl release. In the first the feature
disappears. In the second the error stops execution. Pass-through
messages such as 2437 only forward text supplied by their caller.

## Handles and selector choices

German describes the bit bucket in 1174 as a dummy output sink.
`De' woDmeH He ngeb` gives its function, a simulated path for
discarding data. The [I/O proposals](diagnostics/io.tsv) use
`ta tetlh` for a directory and `patlh` for an I/O layer. These
are proposed technical senses. In 2079 and 2080 the direction
matters. A reopened output handle can now only be read, while
STDIN can now only be written.

In 2325 the original catch-all has a handle name even when the
caller supplies none. The new cases separate named and unnamed
handles, preserve parentheses on calls and distinguish a closed
handle from one that has never been opened. In 2326 the second
line asks specifically about testing a file in the operator cases.
The one-byte cases in 2618 likewise need no count argument for
the available byte. The worksheet can express all these distinctions
using the source selectors.

## Numbers, storage and portability

The boQwI' entries for `qovDa'` (qep'a' 28) and `mI' mob` supply
the mathematical senses in 2302, 2303 and 1737. In particular
`mob` describes parity here. The data structure uses of `Doj` and
`tIrwI'` are proposals. In 2897 the heap compares keys. This is
distinct from the memory pool that receives a block in 2382.

Spanish and German both distinguish 2357 from 2358. For the first
we state the dependency on a Perl extension. For the second,
`chaq` leaves failure on another system uncertain. The UTF-8 cases
also distinguish the byte that starts a sequence from the bytes
that continue it. In 2619 the start byte is missing. In 2311 the
start byte is present but the next byte cannot continue the sequence.

Try the [reading exercise](review.md) before consulting the worksheet.
