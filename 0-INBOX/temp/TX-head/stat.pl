use strict; use warnings; use utf8; use open qw(:std :utf8);
for my $k (qw(tshig rigs thad)) {
  open my $h,'<:utf8',"$k-report.tsv" or die; my @r=map { chomp; [split /\t/] } <$h>;
  my ($sib,$weak,$runs,$mid)=(0,0,0,0); my $prevweak=0;
  for my $i (0..$#r) { my ($num,$how,$ln,$t,$ctx)=@{$r[$i]}; my ($pre)=split / ‖ /,$ctx,2;
    if($k eq 'tshig') { if($how eq 'same'){ my $p=$r[$i-1][0]; my $child=index($num,"$p.")==0; $sib++ unless $child }
       elsif($pre!~/⏎\s*⏎\s*$/ && length $pre) { $mid++ } next }
    my $w=$how=~/^(P3|linestart|stack)$/?1:0; $weak+=$w; $runs++ if $w && !$prevweak; $prevweak=$w }
  print "$k: nodes=",scalar @r," sibling_stacked=$sib not_at_paragraph_start=$mid weak=$weak runs=$runs\n";
}
