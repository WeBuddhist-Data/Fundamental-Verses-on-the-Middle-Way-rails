require './0-INBOX/temp/TX-rigs/common.pl';
use strict; use warnings; use utf8; our ($D,@L,@keys,%txt,%blocks);
my @g=([g1=>1,1,1,813],[g2=>2,5,814,1268],[g3=>6,7,1269,1686],[g4=>8,11,1687,2083],[g5=>12,16,2084,2519],[g6=>17,19,2520,2999],[g7=>20,23,3000,3362],[g8=>24,24,3363,3708],[g9=>25,27,3709,scalar(@L)]);
for (@g) { my ($n,$a,$b,$s,$e)=@$_; open my $h,'>:utf8',"$D/root_$n.txt" or die $!;
  print $h "# group $n: chapters $a-$b; commentary lines $s-$e (colophon of chapter $b ends near line $e)\n";
  for my $k (@keys) { my ($c)=split /\./,$k; print $h "$k\t$txt{$k}\n" if $c>=$a && $c<=$b }
  close $h; print "$n ",scalar(grep { my ($c)=split /\./; $c>=$a && $c<=$b } @keys),"\n"; }
print "lines ",scalar(@L)," keys ",scalar(@keys),"\n";
for my $x (qw(0-1 0-2 0-3 a-1 a-2 b-1), map {"$_-a"} 1..27) { print "MISSING $x\n" unless $blocks{$x} }
