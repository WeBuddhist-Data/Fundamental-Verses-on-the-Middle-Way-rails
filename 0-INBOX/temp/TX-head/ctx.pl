# for each listed entry print the neighbours and the lines around its position
use strict; use warnings; use utf8; use open qw(:std :utf8);
my $k=shift; my %cfg=(rigs=>'རིགས་པའི་རྒྱ་མཚོ',tshig=>'ཚིག་གསལ',thad=>'འཐད་པའི་རྒྱན');
opendir my $d,'../../../1-SOURCES/Commentaries' or die; my ($n)=grep { my $u=$_; utf8::decode($u); index($u,$cfg{$k})>=0 } readdir $d; utf8::decode($n);
my $p="../../../1-SOURCES/Commentaries/$n"; utf8::encode($p); open my $f,'<:utf8',$p or die; my @L=<$f>; chomp @L;
open my $h,'<:utf8',"$k-report.tsv" or die; my @r=map { chomp; [split /\t/] } <$h>;
for my $i (0..$#r) { my ($num,$how,$ln,$t,$ctx,$at)=@{$r[$i]}; my $sel;
  if($k eq 'tshig'){ my ($pre)=split / ‖ /,$ctx,2; if($how eq 'same'){ $sel='sib' if index($num,"$r[$i-1][0].")!=0 } elsif(length $pre && $pre!~/⏎\s*⏎\s*$/){ $sel='mid' } }
  else { $sel=$how if $how=~/^(P3|linestart|stack)$/ }
  next unless $sel;
  print "\n#$num [$sel] L$at $t\n  prev: $r[$i-1][0] L$r[$i-1][5] $r[$i-1][3]\n";
  print "  next: $r[$i+1][0] L$r[$i+1][5] $r[$i+1][3]\n" if $i<$#r;
  my $from=$at-1; $from=1 if $from<1;
  for my $l ($from..$at) { my $x=$L[$l-1]; next unless $x=~/\S/; $x='![[..'.substr($x,-10) if $x=~/^!\[\[/; if(length($x)>190){ $x = $l<$at ? '…'.substr($x,-90) : substr($x,0,190).'…' } print "  $l: $x\n" }
}
