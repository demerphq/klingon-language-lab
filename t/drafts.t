use strict;
use warnings;
use Test::More;
use File::Temp qw(tempdir);
use lib 'lib';
use Klingon::Drafts;

my $tmp = tempdir(CLEANUP => 1);
mkdir "$tmp/diagnostics" or die $!;
sub batch {
    my ($name, @rows) = @_;
    open my $fh, '>', "$tmp/diagnostics/$name.tsv" or die $!;
    print $fh "id\tcase\tstatus\tproposal\n";
    print $fh "$_\n" for @rows;
    close $fh or die $!;
}
batch('first', "123\ta/b\tretain\ttext\\n", "124\t.\tproposed\tname\\\\new");
my $rows = Klingon::Drafts::read_cases($tmp);
is $rows->{123}{'a/b'}{text}, "text\n", 'final newline';
is $rows->{124}{'.'}{text}, "name\\new", 'literal backslash';
batch('second', "123\ta/b\tproposed\tother");
eval { Klingon::Drafts::read_cases($tmp) };
like $@, qr/Duplicate 123/, 'one decision per case';
batch('second', "123\tb\tunread\tother");
eval { Klingon::Drafts::read_cases($tmp) };
like $@, qr/invalid proposal/, 'unknown status';

my $drafts = Klingon::Drafts::read_cases('research');
my @wide;
for my $id (sort keys %$drafts) {
    for my $case (sort keys %{$drafts->{$id}}) {
        push @wide, "$id/$case" if $drafts->{$id}{$case}{text} =~ /[^\x00-\x7f]/;
    }
}
is_deeply \@wide, [], 'Klingon templates work on byte-oriented stderr';
like $drafts->{2440}{'.'}{text}, qr/"%\{var_name\}".*"my %\{var_name\}"/,
    'strict vars identifies the variable twice';
like $drafts->{2268}{'.'}{text}, qr/!=~ .* !~/, 'mistyped and suggested operators';
done_testing;
