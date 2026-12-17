package Klingon::Drafts;
use v5.20;
use warnings;
use File::Glob qw(bsd_glob);

sub read_cases {
    my ($dir) = @_;
    my %cases;
    for my $path ("$dir/arity.tsv", "$dir/data.tsv", sort(bsd_glob("$dir/diagnostics/*.tsv"))) {
        next unless -f $path;
        open my $fh, '<:encoding(UTF-8)', $path or die "$path: $!";
        my $header = <$fh>;
        die "$path: invalid header\n" unless $header eq "id\tcase\tstatus\tproposal\n";
        while (<$fh>) {
            chomp;
            my ($id, $case, $status, $text, @extra) = split /\t/, $_, -1;
            die "$path line $.: invalid proposal\n"
                unless $id =~ /^\d+$/ && length $case && $status =~ /^(?:proposed|retain)$/
                    && length $text && !@extra;
            die "Duplicate $id/$case\n" if exists $cases{$id}{$case};
            $text =~ s/\\(x20|[nrt\\])/$1 eq 'x20' ? ' ' : $1 eq 'n' ? "\n" : $1 eq 'r' ? "\r" : $1 eq 't' ? "\t" : "\\"/ge;
            $cases{$id}{$case} = { text => $text, status => $status };
        }
    }
    return \%cases;
}
1;
