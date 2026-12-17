use strict;
use warnings;
use Test::More;
use JSON::PP;
use File::Temp qw(tempdir);
use File::Copy qw(copy);

my $tmp = tempdir(CLEANUP => 1);
mkdir "$tmp/$_" or die $! for qw(bin research lib lib/Klingon);
copy("lib/Klingon/Drafts.pm", "$tmp/lib/Klingon/Drafts.pm") or die $!;
copy('bin/compare-xperl', "$tmp/bin/compare-xperl") or die $!;
open my $out, '>', "$tmp/research/xperl.jsonl" or die $!;
print $out encode_json({revision => 'test'}), "\n";
my $pair = {en => {a => {min => 'Missing string %{name}', max => 'Usage: %{name}'}},
            tlh => {a => {min => "string Hutlh %{name}", max => 'Usage: %{name}'}}};
$pair->{$_} = {a => {min => 'x'}} for 1..10;
for my $entry ([1, $pair], [2, {en => 'Missing string %{other}', tlh => {'*' => 'x'}}],
               [3, {en => '%{name}', tlh => '%{name}'}], [4, {en => 'Test'}]) {
    print $out encode_json({type => 'diagnostic', number => $entry->[0],
        code => 'T', message => {templates => $entry->[1]}}), "\n";
}
close $out or die $!;
sub compare {
    open my $cmd, '-|', $^X, "$tmp/bin/compare-xperl", @_ or die $!;
    local $/;
    my $text = <$cmd>;
    close $cmd or die "compare failed";
    return $text;
}
like compare('queue'), qr/^1\ta\/min\tdifferent\tstring\t/m, 'nested path and shared term';
like compare('terms'), qr/^string\t1\t1$/m, 'compare corresponding peer translations';
like compare('groups'), qr/1\/a\/min.*2\//s, 'group by placeholder-independent English';
like compare('show', 2), qr/tlh\s+\{"\*":"x"\}/, 'keep wildcard intact';
my $summary = compare('summary');
like $summary, qr/^missing_language 1$/m, 'wildcard is not a missing language';
like $summary, qr/^diagnostic.identical-other 1$/m, 'pure placeholder';
like $summary, qr/^diagnostic.identical-words 1$/m, 'unchanged prose';

my @literals;
open my $glossary, '<:encoding(UTF-8)', 'data/perl.tsv' or die $!;
scalar <$glossary>;
while (<$glossary>) {
    chomp;
    my @columns = split /\t/;
    is scalar @columns, 5, "gloss for $columns[0]";
    push @literals, $columns[0];
}
my $literal = join '|', map { quotemeta } sort { length($b) <=> length($a) } @literals;
sub protected {
    my ($line) = @_;
    return [sort ($line =~ /(%\{[^}]+\}|(?<!\w)(?:$literal)(?!\w))/g)];
}
is_deeply protected('unpack packDaq pack() $/'), [qw($/ pack unpack)], 'whole spellings only';
is_deeply protected('FETCHSIZE %{a} %{a}'), ['%{a}', '%{a}', 'FETCHSIZE'], 'preserve repeats';

for my $name (qw(arity data)) {
    open my $fh, '>', "$tmp/research/$name.tsv" or die $!;
    print $fh "id\tcase\tstatus\tproposal\n";
    print $fh "1\ta/min\tproposed\t%{name} choH\n" if $name eq 'data';
    close $fh or die $!;
}
like compare('drafts'), qr/^1\ta\/min\tMissing string %\{name\}\tstring Hutlh %\{name\}\t%\{name\} choH$/m,
    'review nested case alongside its original';

SKIP: {
    skip 'extract XPerl first', 1 unless -f 'research/xperl.jsonl';
    open my $rows, '-|', $^X, 'bin/compare-xperl', 'drafts' or die $!;
    binmode $rows, ':encoding(UTF-8)';
    scalar <$rows>;
    while (<$rows>) {
        chomp;
        my ($id, $case, $source, $original, $text) = split /\t/;
        $source =~ s/^Multi-(method|sub) /multi $1 / if $id == 2793;
        $source =~ s/^Pack /pack / if $id == 1089;
        $source =~ s/language pack/language bundle/ if $id == 2745;
        $source =~ s/multi-(character|line)/several $1s/ if $id == 2603 || $id == 2502;
        like $text, qr{\Qm/%{before} <-- HERE %{after}/\E}, "$id/$case marker"
            if index($source, 'm/%{before} <-- HERE %{after}/') >= 0;
        $source =~ s/^ =>accept_blessed /:accept_blessed / if $id == 2957;
        is_deeply protected($text), protected($source), "$id/$case literals and placeholders";
        my @tails = ($source, $text);
        for (@tails) {
            s/.*?((?:\\[nt]| )*)\z/$1/;
        }
        is $tails[1], $tails[0], "$id/$case final spacing";
        next unless $id == 1404 || $id == 1405 || $id == 1500 || $id == 2431;
        like $text, ($source =~ /^Too many/ ? qr/'Iq/ : qr/yapbe'/), "$id/$case direction";
        next unless $id == 2431;
        my $bound = $case =~ /minimum/ ? qr/rav %\{expected_count\}/
                  : $case =~ /maximum/ ? qr/'aqroS %\{expected_count\}/
                  : qr/%\{expected_count\} poQlu'/;
        like $text, $bound, "$id/$case bound";
    }
    ok close($rows), 'matched every proposed diagnostic';
}
done_testing;
