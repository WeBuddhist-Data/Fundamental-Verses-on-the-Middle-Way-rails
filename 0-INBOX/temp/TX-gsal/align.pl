require './0-INBOX/temp/TX-gsal/common.pl';
use strict; use warnings; use utf8; our ($D,@L,@keys,%txt);
my @starts=(1,687,964,1117,1206,1339,1414,1884,2075,2202,2417,2546,2664,2780,2903,3128,3291,3626,4091,4219,4482,4753,5006,5350,5891,6221,6342);
# recompute chapter starts from the colophons of the current file
{ my @s=(1); my $need=0; for my $n (1..@L) { my $l=$L[$n-1]; if ($need && $l=~/\S/) { push @s,$n; $need=0 } $need=1 if $l=~/སྦྱར་བ/ && $l=~/བརྟག་པ་ཞེས་བྱ་བ/ } pop @s if @s>27; die "chapters ".scalar(@s) unless @s==27; @starts=@s }
sub syl { my $s=shift; return [ grep { length } split /[་༌།༎༔\s\xa0༄༅༑]+/,$s ] }
sub sim { my ($a,$b)=@_; my @p=(0)x(@$b+1); for my $x (@$a) { my $d=0; for my $j (1..@$b) { my $t=$p[$j]; $p[$j]= $x eq $b->[$j-1] ? $d+1 : ($p[$j]>$p[$j-1]?$p[$j]:$p[$j-1]); $d=$t } } 2*$p[-1]/(@$a+@$b) }
open my $out,'>:utf8',"$D/matches.tsv" or die;
my ($tot,$hit)=(0,0);
for my $c (1..27) {
  my @rk=grep { /^$c\./ } @keys; my @rs=map { syl($txt{$_}) } @rk;
  my $s=$starts[$c-1]; my $e=$c<27?$starts[$c]-1:scalar(@L);
  my (@ln,@cs); for my $n ($s..$e) { my $y=syl($L[$n-1]); next unless @$y>=4 && @$y<=12; push @ln,$n; push @cs,$y }
  my (@dp,@bk,@pm,@pa);
  for my $i (0..$#rk) { for my $j (0..$#ln) {
      my $sc=sim($rs[$i],$cs[$j]); my ($v,$b)=(undef,undef);
      if ($sc>=0.55) { my ($best,$from)=(0,undef);
        if ($i && $j && $pm[$i-1][$j-1]>$best) { $best=$pm[$i-1][$j-1]; $from=$pa[$i-1][$j-1] }
        if ($i && $j && defined $dp[$i-1][$j-1] && $ln[$j]==$ln[$j-1]+1 && $dp[$i-1][$j-1]+0.3>$best) { $best=$dp[$i-1][$j-1]+0.3; $from=[$i-1,$j-1] }
        $v=$best+($sc-0.5)*2; $b=$from; }
      $dp[$i][$j]=$v; $bk[$i][$j]=$b;
      my ($m,$a)=(0,undef);
      if ($i && $pm[$i-1][$j]>$m) { $m=$pm[$i-1][$j]; $a=$pa[$i-1][$j] }
      if ($j && $pm[$i][$j-1]>=$m && $pa[$i][$j-1]) { $m=$pm[$i][$j-1]; $a=$pa[$i][$j-1] }
      if (defined $v && $v>$m+1e-9) { $m=$v; $a=[$i,$j] }
      $pm[$i][$j]=$m; $pa[$i][$j]=$a; } }
  my %got; my $p=$pa[$#rk][$#ln]; while ($p) { my ($i,$j)=@$p; $got{$i}=[$ln[$j],sim($rs[$i],$cs[$j])]; $p=$bk[$i][$j] }
  for my $i (0..$#rk) { $tot++; my $g=$got{$i}; $hit++ if $g;
    printf $out "%s\t%s\t%.2f\t%s\t%s\n",$rk[$i],$g?$g->[0]:'-',$g?$g->[1]:0,$txt{$rk[$i]},$g?$L[$g->[0]-1]:'' }
}
print "matched $hit of $tot\n";
