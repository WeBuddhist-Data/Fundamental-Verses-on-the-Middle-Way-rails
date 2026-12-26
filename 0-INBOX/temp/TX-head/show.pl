# usage: perl show.pl <k> : print the start of each run of FAILs
use strict; use warnings; use utf8; use open qw(:std :utf8);
my $k=shift; open my $h,'<:utf8',"$k-report.tsv" or die; my @r=<$h>; chomp @r; my $n=0;
for my $i (0..$#r) { my @f=split /\t/,$r[$i]; next unless $f[1] eq 'FAIL'; next if $i && (split /\t/,$r[$i-1])[1] eq 'FAIL';
  print "----\n"; for my $j ($i-3..$i) { my @g=split /\t/,$r[$j]; print "$g[0] $g[1] ln=$g[2] $g[3]\n     $g[4]\n" } last if ++$n==4 }
