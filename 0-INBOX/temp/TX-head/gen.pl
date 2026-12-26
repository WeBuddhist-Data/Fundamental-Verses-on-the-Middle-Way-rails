use strict; use warnings; use utf8; use open qw(:std :utf8);
open my $h,'<:utf8','thad-report.tsv' or die; my @r=map { chomp; [split /\t/] } <$h>;
my @weak=grep { $r[$_][1]=~/^(P3|linestart|stack)$/ } 0..$#r;
my $half=int(@weak/2);
# cut between chapters-ish so that each half is one contiguous stretch
while($half<$#weak && $weak[$half]==$weak[$half-1]+1){ $half++ }
my %part=(A=>[@weak[0..$half-1]],B=>[@weak[$half..$#weak]]);
for my $p (qw(A B)) { open my $o,'>:utf8',"review-thad-$p.tsv" or die;
  print $o "num\tcurrent_line\tcurrent_start_text\tprev_heading(num|line|title)\tnext_certain_heading(num|line)\ttitle\n";
  for my $i (@{$part{$p}}) { my $x=$r[$i]; my (undef,$post)=split / ‖ /,$x->[4],2;
    my $j=$i+1; $j++ while $j<$#r && $r[$j][1]=~/^(P3|linestart|stack)$/;
    my $q=$i?$r[$i-1]:undef;
    print $o join("\t",$x->[0],$x->[5],substr($post//'',0,45),($q?"$q->[0]|$q->[5]|$q->[3]":'-'),($j<=$#r?"$r[$j][0]|$r[$j][5]":'-'),$x->[3]),"\n" }
  print "part $p: ",scalar @{$part{$p}},"\n"; }
