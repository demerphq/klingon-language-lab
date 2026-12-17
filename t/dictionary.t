use strict;
use warnings;
use Test::More;
use File::Temp qw(tempdir);
use File::Copy qw(copy);

my $tmp = tempdir(CLEANUP => 1);
mkdir "$tmp/$_" or die $! for qw(bin data);
copy($_, "$tmp/$_") or die $! for qw(bin/lookup bin/import-boqwi data/local.tsv data/computing.tsv data/perl.tsv);

sub lookup {
    open my $fh, '-|', $^X, "$tmp/bin/lookup", @_ or die $!;
    my @rows = <$fh>;
    close $fh;
    is($?, (@rows ? 0 : 256), "exit status for @_");
    return join '', @rows;
}

like lookup('tlh', 'mu’ghom'), qr/\tdictionary\t/, 'curly apostrophe';
like lookup('en', 'DICTION'), qr/^mu'ghom\t/m, 'English substring';
like lookup('tlh', 'Qap'), qr/succeed.*win/s, 'distinct senses';
like lookup('tlh', 'QalwI\' Sut'), qr/swimsuit/, 'phrase';
is lookup("tlh", "Hut'on mIr"), "", "drafts are opt-in";
like lookup("--computing", "en", "byte string"), qr/Hut'on mIr.*Proposed/, "proposal attributed";
like lookup('perl', 'pack'), qr/^pack \(De' mIr chenmoH\)/, 'literal with proposed gloss';
like lookup('perl', '$/'), qr/^\$\/ \(/, 'special variable';
is lookup('perl', 'fetchsize'), '', 'method spelling is case-sensitive';
my $xml = "$tmp/mem-01-b.xml";
open my $fh, '>', $xml or die $!;
for my $word (qw(Qa qa ngab nob)) {
    print $fh qq{<table name="mem">
      <column name="entry_name">$word</column>
      <column name="part_of_speech">n:test</column>
      <column name="definition">test &amp; example</column>
      <column name="source">fixture</column>
    </table>};
}
close $fh or die $!;
is system($^X, "$tmp/bin/import-boqwi", $xml), 0, 'import XML fragments';
my $rows = lookup('en', 'test & example');
like $rows, qr/^nob\t.*\nngab\t.*\nqa\t.*\nQa\t/, 'Klingon order';
like $rows, qr/n:test\t.*mem-01-b.xml fixture/, 'tags and source';
unlike lookup('tlh', 'Qa'), qr/^qa\t/m, 'case matters';
like lookup('tlh', 'Qap'), qr/succeed/, 'local entries survive import';
is lookup('tlh', '12345'), '', 'no match';
done_testing;
