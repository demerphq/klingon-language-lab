# What does a Perl string contain?

A caller requests four random bytes. The provider returns a number
instead. On the next call it returns three bytes. The first result has
the wrong representation. The second has the wrong length. A translation
should let a programmer tell which problem to investigate.

Compare `bin/compare-xperl show 1093 1094` with the calls to
`PERL_THROW_ERROR_RNG_PROVIDER_BYTE_STRING_REQUIRED` and
`PERL_THROW_ERROR_RNG_PROVIDER_BYTE_COUNT_MISMATCH` in XPerl's `pp.c`.
The first check examines the string flag. After conversion to bytes the
second compares lengths. The Turkish and French versions both put the
provider on the returning side. The current Klingon uses `Hevbe'`
(does not receive). The [drafts](data.tsv) use `tatlh` (return something).

| ID | Proposed back-translation |
| --- | --- |
| 1093 | The RNG provider's rand_bytes() did not return a byte string. |
| 1094 | The RNG provider's rand_bytes() returned bytes. Their number is wrong. |

The second wording needs a test with an empty result. Does it suggest
that at least one byte came back? The actual length may be zero.

## Evidence for a family of terms

The [KLI word list](https://www.kli.org/about-klingon/new-klingon-words/all/)
records `Hut'on` (byte, qep'a' 26), `ngutlh` (written character, qepHom
2016) and `mI' mIr` (sequence of numbers, qepHom 2024). The last example
gives us a model for a sequence whose units matter. German uses
*Zeichenkette* in 1015. French uses *chaîne d'octets* in 1093.
Those comparisons suggested the chain metaphor. The Klingon example
is the evidence that speakers already use it for an abstract sequence.

| Proposal | Intended reading | Limit |
| --- | --- | --- |
| `De' mIr` | data string | Leaves the unit open, useful for malformed input in 1015 and 1016. |
| `Hut'on mIr` | byte string | May contain zero bytes, including embedded NUL. |
| `ngutlh mIr` | character string | Says nothing about the encoding. |
| `ngutlh mI'` | numeric code of a character | A proposed extension. A glyph can represent several code points. |

In `sv.c` and `pp_sys.c`, 1223, 1349 and 1350 concern conversion to
bytes. See also the entry for wide characters in `pod/perldiag.pod`.
The drafts use `ngutlh mI' > 255`. A character can fit in one byte
even when its UTF-8 encoding takes two. A visually wide glyph would
also be a misleading test. For 1642 compare these inputs on XPerl.

```sh
./perl -Ilib -we 'for (255, 256) { my $s = chr; print vec($s, 0, 8), "\n" }'
```

The first succeeds and the second raises the error. A review should
include a combining mark and a control character. Can readers apply
`ngutlh` to both, given its established sense of a written sign?

## Values, references and targets

In 1065, `mg.c` converts the result of `FETCHSIZE` to an integer.
The draft uses `mI' Dop`, a negative number. In 1006 the value may
instead be a reference. We propose `De' 'ay'` (a piece of data) for
that broader sense. The dictionary gloss “value” for `lo'laHghach`
alone does not establish a programming sense.

We propose `De' SIqwI'` for a Perl reference. This borrows the image
of an [index finger](https://www.kli.org/about-klingon/new-klingon-words/S/).
A reference lets the program get at its target. The term makes no
claim about how Perl stores addresses. Record the target type before
the phrase, as in `nab De' SIqwI'`. The programming use of `nab` follows
[yIghun](https://metacpan.org/release/MSCHWERN/Lingua-tlhInganHol-yIghun-20090601/view/lib/Lingua/tlhInganHol/yIghun.pm).
That module also uses `-laHwI'` to construct a reference to a named
subroutine. That syntax does not supply a general noun for references.

For 1172 and 1206 English chooses *a* or *an* by target type. One
Klingon wildcard covers both articles. The placeholder still matters.
The user needs to know which kind of reference was required.

The three checks in `os2/os2.c` provide a test for the terminology.
French in 1919 makes the target explicit with *référence à un tableau
vide*. The proposed `vay'mey chIm De' SIqwI'` also puts the property
of emptiness on the array. This use of `vay'mey` follows XPerl's
`planning/diagnostic-language-queue.md`.

| ID | What the reader should infer | Example input |
| --- | --- | --- |
| 1917 | The supplied thing isn't a reference. | `42` |
| 1918 | It is a reference, but its target isn't an array. | `{}` |
| 1919 | Its target is an array containing no elements. | `[]` |

For independent review, shuffle the three Klingon lines and ask
speakers to match each one to an input before showing the English.
Ask what they understand by `De' SIqwI'` on its own. A reading of
“array index” would be evidence against adopting the term.

## Scope of the evidence

These are proposals for review. The examples describe source checks
at the [catalogue revision](README.md#corpus-and-method). The OS/2
cases were inspected in source only. The dictionary comparison used
[boQwI' at 62007fe](https://github.com/De7vID/klingon-assistant-data/tree/62007fec5d29cb13d9189cb2a406287c131bcf56),
XML fragments 01 through 26. The [Perl glossary](../data/perl.tsv)
lists exact spellings and optional explanations. Automated checks
compare those spellings and placeholders across each pair of templates.
They cannot judge Klingon usage or identify every future Perl literal.

## Packing and formatting

In the [format diagnostics](diagnostics/pack.tsv), letter case is part
of the instruction. A signed `c` wraps 128 to −128 and unsigned `C`
wraps 256 to zero. Check the two paths with XPerl.

```sh
./perl -Ilib -we 'for my $format (qw(c C)) {
    my $n = $format eq "c" ? 128 : 256;
    print unpack($format, pack($format, $n)), "\n";
}'
```

Chinese 2207 describes truncation to one byte. German *umgebrochen*
could suggest wrapping a line. The conversion to `U8` in `pp_pack.c`
and the examples in `pod/perldiag.pod` resolve this. In 1089 English
capitalizes the first word of the sentence. We use lowercase `pack`
in the message so readers can search for the built-in.

In 1060 Chinese makes the prohibition on an additional count explicit.
In 1132 the same length/code pair requests data beyond the end of the
buffer. Preserve the slash in both messages so readers can identify
the template syntax.
