require './0-INBOX/temp/TX-rigs/common.pl';
use strict; use warnings; use utf8; use JSON::PP; our ($D,@L,$A);
die "commentary changed\n" unless $A eq slurp("$D/source-snapshot.md");
my $g=$ARGV[0];
my $J=JSON::PP->new->decode(slurp("$D/units_$g.json"));
my @exp=map { (split /\t/)[0] } grep { /\t/ } split /\r?\n/,slurp("$D/root_$g.txt");
my %ix; $ix{$exp[$_]}=$_ for 0..$#exp;
my ($i,$ln,$lc,$bad,%seen)=(0,0,-1,0);
sub err { $bad++; print "ERR @_\n" }
for my $u (@$J) {
  unless ($u->{block}) {
    my ($f,$l)=($ix{$u->{first}},$ix{$u->{last}});
    if (!defined $f || !defined $l || $l<$f) { err("bad range $u->{first} $u->{last}"); next }
    for ($f..$l) { err("dup $exp[$_]") if $seen{$exp[$_]}++ }
    if (!$u->{ooo}) { err("expected first $exp[$i] got $u->{first}") unless $f==$i || $seen{$exp[$i]//''}; }
    $i++ while $i<@exp && $seen{$exp[$i]};
  }
  my $n=$u->{line}; my $s=$L[$n-1]; $s=~s/\xa0/ /g; my $col=0;
  err("blank line $n") unless $s=~/\S/;
  if ($u->{phrase}) { my $p=$u->{phrase}; $p=~s/\xa0/ /g; my @m=($s=~/\Q$p\E/g);
    if (@m!=1) { err("phrase count ".scalar(@m)." line $n: $p"); next }
    $col=index($s,$p); err("not after shad line $n: $p") if $col && substr($s,0,$col)!~/།\s*$/ && substr($s,0,$col)=~/\S/; }
  next if $u->{ooo};
  err("order goes back line $n ".($u->{first}//$u->{block})) if $n<$ln || ($n==$ln && $col<$lc);
  ($ln,$lc)=($n,$col);
}
for (@exp) { err("missing $_") unless $seen{$_} }
print "units ",scalar(@$J)," errors $bad\n";
