use strict;
use warnings;
use Test::More;
use JSON::PP;
use File::Temp qw(tempdir);
use File::Copy qw(copy);

my $tmp = tempdir(CLEANUP => 1);
mkdir "$tmp/$_" or die $! for qw(bin research);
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

SKIP: {
    skip 'extract XPerl first', 1 unless -f 'research/xperl.jsonl';
    open my $tsv, '<:encoding(UTF-8)', 'research/arity.tsv' or die $!;
    scalar <$tsv>;
    my %proposals;
    while (<$tsv>) {
        chomp;
        my ($id, $case, $status, $text) = split /\t/;
        $proposals{$id}{$case} = $text;
    }
    open my $file, '<:raw', 'research/xperl.jsonl' or die $!;
    while (<$file>) {
        my $d = decode_json($_);
        my $id = $d->{number} // next;
        next unless exists $proposals{$id};
        my $en = $d->{message}{templates}{en};
        for my $case (keys %{$proposals{$id}}) {
            my $source = $case eq '.' ? $en : $en->{$case};
            my $text = $proposals{$id}{$case};
            is_deeply([sort ($text =~ /%\{[^}]+\}/g)], [sort ($source =~ /%\{[^}]+\}/g)],
                "$id/$case placeholders");
            like $text, ($source =~ /^Too many/ ? qr/'Iq/ : qr/yapbe'/), "$id/$case direction";
        }
        delete $proposals{$id};
    }
    is_deeply \%proposals, {}, 'matched every proposed diagnostic';
}
done_testing;
