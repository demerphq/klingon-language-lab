use strict;
use warnings;
use Test::More;
use IPC::Open3;
use Symbol qw(gensym);

my $root = $ENV{XPERL_TLH_BUILD}
    or plan skip_all => 'set XPERL_TLH_BUILD to a build with both worksheets imported';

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
