# Iteration, declarations and dispatch

This [batch](diagnostics/iteration.tsv) covers 2942 through 2964.
Nineteen entries had only an English template. The other four had
Klingon drafts. Compare `bin/compare-xperl show 2947 2948 2949 2954`.

## Iteration

In `run.c`, the method `step` first drains the items left by an earlier
call. At that point the iterator cannot accept additional input.
This motivates `chuvtaH` (still left over) in 2946. An iterator that
has failed is a separate case. French *reprendre*
in 1053 and Chinese 恢复 both suggest checking whether
a failed iterator can resume. XPerl's tests in `t/op/iterator_step.t`
exercise these cases. We use `DuvwI'` (one that advances) and
`lIngwI'` (producer) to distinguish iterators and generators.

For 2947–2949 Chinese explicitly labels the failures as internal errors,
while French preserves the panic label. We follow the existing Klingon
`Qugh` for panic. `wa'chaw` has the tabular sense of table. In 2954
French makes the missing observer explicit. `not ... vay'` expresses
that no one ever noticed the failure.

## Names that have to work in code

The English for 2957 begins with ` =>accept_blessed`. The current
XPerl binary prints that spelling for this input.

```sh
./perl -Ilib -e 'use feature "class"; no warnings "experimental::class"; class Twice :accept_blessed :accept_blessed {}'
```

The parser registers `accept_blessed` as a class attribute in `class.c`.
The example in `t/class/constructor.t` uses the colon. We preserve
`:accept_blessed` in 2955 and 2957–2959. The literal check corrects
only that exact prefix in the English of 2957.

In 2956, `sv_reftype_id(referent)` examines the target of the
reference. `DoS` means target. In 2958 we try `class tuq`, literally
a house or lineage of classes, for an inheritance hierarchy.

For 2961 a script is a Unicode writing system. The related section of
`pod/perlre.pod` illustrates this with Latin and Cyrillic. We use
`ghItlhmeH Ho'DoS` for a writing system. `pIqaD` would narrow the
sense to Klingon writing. Keep the two occurrences of the position
marker so the reader can find the boundary in the pattern.

For 2962 the name of the first parameter triggers the deprecated
inference. The action is to declare the predicate explicitly. In 2963
an earlier clause accepts everything. In 2964 the diagnostic identifies
an earlier clause without asserting that it accepts every input.

## Counts and resumption

The [numeric and iterator cases](diagnostics/counts.tsv) use the
operators to distinguish division by zero from a modulus of zero.
Finnish makes the calculation of a remainder explicit in 1002. XPerl
requires `%%` in a template to produce a literal percent sign.

In 2187, infinity alone would miss a case. The repetition operator
also accepts NaN as an operand and warns that it has no effect.
See *Non-finite repeat count does nothing* in `pod/perldiag.pod`.
The German and French versions of 2373 specify loss of precision,
which is the intended reading of `qarHa'choH mI'`.

For 2812 the Finnish wording uses `tuettu` (supported), whereas
Turkish and Chinese use the negative. XPerl reports a match it
cannot suspend. Retaining that restriction matters because it keeps
the diagnostic from condemning every active match. The draft uses
`lajlaHbe'bogh Perl` (which Perl cannot accept).

## Tasks and deadlines

In the [async drafts](diagnostics/async.tsv) the stream is a
`ghoqchuy`, attested as a data stream or feed. We propose `De' 'och`
for a channel. Keep the two separate. A stream may already have a
reader or writer, whereas a channel can impose a limit on the bytes
it accepts.

French 2805 makes the role of the exception clear. A caller wants to
resume execution with an exception. The German adjective could also
mean extraordinary. In 2842 German distinguishes a run from a task,
which the Chinese wording obscures. We keep `run` visible.

XPerl's catalogue lists `pp_ctl.c` for several exceptions raised via
a generic constructor. The conditions for 2865–2867 are in
`lib/XPerl/Task.pm`. The return from `prepare_expiry` may be undef.
Otherwise it must be a hash reference. Its keys must identify members
of the current batch, and each replacement exception must be defined.
Those checks motivate the name and the three separate failure messages.
For 2862, `_with_progress` in `lib/XPerl/Async/IO.pm` checks the exact
diagnostic code and rejects evidence that the exception was thrown.
