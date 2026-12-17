use strict;
use warnings;
use Test::More;
use IPC::Open3;
use Symbol qw(gensym);
use Cwd qw(abs_path);
use lib 'lib';
use Klingon::Drafts;

my $root = $ENV{XPERL_TLH_BUILD}
    or plan skip_all => 'set XPERL_TLH_BUILD to a build with both worksheets imported';
$root = abs_path($root) or die "Cannot resolve XPERL_TLH_BUILD: $!";

my $catalog = do "$root/diag_conf.pl" or die $@ || $!;
my $words = do "$root/diag_op_conf.pl" or die $@ || $!;
my $drafts = Klingon::Drafts::read_cases('research');

sub check_cases {
    my ($id, $node, @path) = @_;
    if (ref $node) {
        check_cases($id, $node->{$_}, @path, $_) for sort keys %$node;
        return;
    }
    my $path = join('/', @path) || '.';
    my $draft = delete $drafts->{$id}{$path};
    return fail("missing diagnostic $id/$path") unless defined $node && $draft;
    is $node, $draft->{text}, "imported diagnostic $id/$path";
}

my @diagnostics;
for my $severity (values %{$catalog->{diagnostics}}) {
    push @diagnostics, values %$_ for values %$severity;
}
for my $diag (sort { $a->{number} <=> $b->{number} } @diagnostics) {
    next if $diag->{message}{dynamic};
    my $id = $diag->{number};
    check_cases($id, $diag->{message}{templates}{tlh});
    is_deeply delete($drafts->{$id}), {}, "all cases present for $id";
}
is_deeply $drafts, {}, 'all diagnostic IDs present';

open my $labels, '<:encoding(UTF-8)', 'research/operations.tsv' or die $!;
scalar <$labels>;
my %expected;
while (<$labels>) {
    chomp;
    my ($code, $english, $status, $label) = split /\t/;
    $expected{$code} = $label;
}
my $forms = $words->{languages}{tlh}{words};
my %actual = map { $_ => $forms->{$_}{forms}{default} } keys %$forms;
is_deeply \%actual, \%expected, 'all operation labels match the worksheet';

sub render {
    my ($program, $fails) = @_;
    local $ENV{PERL_DIAG_RENDER} = 'tlh:legacy';
    delete local @ENV{qw(PERL5OPT PERL5LIB PERL_UNICODE)};
    my $err = gensym;
    my $pid = open3(undef, my $out, $err, "$root/perl", "-I$root/lib", '-e', $program);
    local $/;
    my $text = <$err> // '';
    waitpid $pid, 0;
    my $status = $?;
    is $status & 127, 0, 'interpreter exited normally';
    is !!($status >> 8), !!$fails, $program;
    return $text;
}

my $errors = render('use strict; $x + $y + + 1 1', 1);
my @errors = split /\n/, $errors;
is scalar @errors, 5, 'two symbols, operator hint, syntax error and abort';
for my $name (qw($x $y)) {
    like shift(@errors), qr/^Degh "\Q$name\E" .*"my \Q$name\E".* -e, tlhegh 1\.$/,
        "name and declaration for $name";
}
like $errors, qr/"1" nungnIS'a' SImmeH Degh\?.*"1 1" retlhDaq/, 'operator hint and source';
like $errors, qr/^pab Qagh .*"1 1" retlhDaq$/m, 'syntax error location';
like $errors, qr/vaj -e chu'be' Perl\.\n\z/, 'compilation prevented execution';

is render('use warnings; $_ = "x"; my $a = 1; my $b = $a !=~ /foo/'),
    "!=~ DaqDaq !~ yIghItlh. -e, tlhegh 1.\n", 'both operators survive rendering';
is render('use warnings; my $a; my $b = $a + 1'),
    "boqmeH mIw (+) - taghlu'pu'be'bogh De' 'ay' \$a lo'lu'. -e, tlhegh 1.\n",
    'localized operation and variable without extra warnings';

done_testing;
