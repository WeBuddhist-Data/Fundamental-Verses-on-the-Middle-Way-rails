use strict; use warnings; use utf8; use open qw(:std :utf8);
my ($k,$filter,$max,$step)=@ARGV; utf8::decode($filter);
open my $h,'<:utf8',"$k-report.tsv" or die; my @r=map { chomp; [split /\t/] } <$h>; my ($i,$n)=(0,0);
for(@r){ next unless $_->[1]=~/^(?:$filter)/; next if $i++ % $step; my($pre,$post)=split / ‖ /,$_->[4],2; $pre=substr($pre,-28) if length $pre>28; $post=substr($post//'',0,48);
  print "$_->[0] $_->[1] | $_->[3]\n   $pre ‖ $post\n"; last if ++$n>=$max }
