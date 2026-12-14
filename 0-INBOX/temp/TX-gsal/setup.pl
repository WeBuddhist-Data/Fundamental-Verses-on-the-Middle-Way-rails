require './0-INBOX/temp/TX-gsal/common.pl';
use strict; use warnings; use utf8; our ($D,@L,@keys,%txt);
my %m; for (split /\n/,slurp("$D/matches.tsv")) { my @f=split /\t/; $m{$f[0]}=[$f[1],$f[2]] }
my @g=([g1=>1,1,1,686],[g2=>2,6,687,1413],[g3=>7,9,1414,2201],[g4=>10,14,2202,2902],[g5=>15,17,2903,3625],[g6=>18,20,3626,4481],[g7=>21,23,4482,5349],[g8=>24,24,5350,5890],[g9=>25,27,5891,scalar(@L)]);
for (@g) { my ($n,$a,$b,$s,$e)=@$_; open my $h,'>:utf8',"$D/root_$n.txt" or die $!;
  print $h "# group $n: chapters $a-$b; commentary lines $s-$e\n# key<TAB>root line<TAB>(column 3+4: script's guess of the commentary line quoting it, and similarity; - = not found)\n";
  for my $k (@keys) { my ($c)=split /\./,$k; next unless $c>=$a && $c<=$b; print $h "$k\t$txt{$k}\t$m{$k}[0]\t$m{$k}[1]\n" }
  close $h }
print scalar(@L),"\n";
