use strict;
use warnings;
use Test::More;
use JSON::PP;

open my $fh, '<:encoding(UTF-8)', 'research/operations.tsv' or die $!;
scalar <$fh>;
my (%seen, @issues);
while (<$fh>) {
    chomp;
    my ($op, $en, $decision, $label, @rest) = split /\t/, $_, -1;
    push @issues, "$op malformed" if @rest || !length($label) || $decision !~ /^(retain|proposed)$/;
    push @issues, "$op duplicate" if exists $seen{$op};
    $seen{$op} = [$en, $decision, $label];
    if ($en =~ /(\([^A-Za-z0-9 ]+\))$/) {
        push @issues, "$op lost $1" if index($label, $1) < 0;
    }
}
is_deeply \@issues, [], 'unique decisions with original punctuation operators';
for my $op (qw(eq ne equ neu lt le gt ge cmp)) {
    like $seen{"s$op"}[2], qr/\(\Q$op\E\)/, "string $op";
}
for my $prefix ('', 'i_') {
    for my $suffix (qw(inc dec)) {
        isnt $seen{"${prefix}pre$suffix"}[2], $seen{"${prefix}post$suffix"}[2],
            "pre and post differ for $prefix$suffix";
    }
}
SKIP: {
    skip 'extract XPerl first', 1 unless -f 'research/xperl.jsonl';
    open my $input, '<:raw', 'research/xperl.jsonl' or die $!;
    my @errors;
    while (<$input>) {
        next unless /"type":"operation"/;
        my $d = decode_json($_);
        next unless $d->{type} eq 'operation';
        my $op = $d->{code};
        my $row = delete $seen{$op};
        push @errors, "$op stale" unless $row && $row->[0] eq $d->{words}{en}{forms}{default}
            && ($row->[1] eq 'retain') == ($row->[2] eq $d->{words}{tlh}{forms}{default});
    }
    is_deeply [@errors, sort keys %seen], [], 'all operation names reviewed against current source';
}
done_testing;
