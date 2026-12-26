use strict; use warnings; use utf8;
my $H=do { local $/; open my $h,'<:utf8','head.pl' or die; <$h> };
# 1) align the edited thad tree with the pointer tree (longest common subsequence of titles)
my $lcs=<<'X';
if($ptr){
  my @p; for (split /\n/,rd("0-INBOX/temp/$ptr")) { push @p,[$2,$3] if /^\s*\* ([\d.]+?)\.? (.*?) \[\[(\d+)\]\]\s*$/ }
  my $norm=sub { my $x=shift; $x=~s/[\s།༌་]//g; $x=~s/^(?:དངཔ|དངཔོ|གཉིསཔ|གསུམཔ|བཞིཔ|ལྔཔ)//; $x };
  my @A=map { $norm->($_->{t}) } @n; my @B=map { $norm->($_->[0]) } @p; my @L;
  for(my $i=$#A;$i>=0;$i--){ for(my $j=$#B;$j>=0;$j--){ my $best=($L[$i+1][$j]//0); my $r=($L[$i][$j+1]//0); $best=$r if $r>$best;
      if($A[$i] eq $B[$j]){ my $m=1+($L[$i+1][$j+1]//0); $best=$m if $m>$best } $L[$i][$j]=$best } }
  $_->{ln}=undef for @n; my ($i,$j)=(0,0);
  while($i<@A && $j<@B){ if($A[$i] eq $B[$j] && $L[$i][$j]==1+($L[$i+1][$j+1]//0)){ $n[$i]{ln}=$p[$j][1]; $i++;$j++ } elsif(($L[$i+1][$j]//0)>=($L[$i][$j+1]//0)){$i++} else {$j++} }
  print "pointer titles unmatched=",scalar(grep {!defined $_->{ln}} @n),"\n"; }
X
$H=~s/^if\(\$ptr\)\{ # match user-edited.*?^  print "pointer titles unmatched=\$miss\\n"; \}\n/$lcs/ms or die "a";
# 2) choose positions for all headings together (dynamic programming)
my $dp=<<'X';
if($k eq 'tshig') { my $p=0; for my $x (@n) { my $at=$map[$cur[$x->{ln}-1]//$#map]; my $how=$at>$p?'line':'same'; $at=$p if $at<$p; $x->{a}=$at; $x->{how}=$how; $p=$at; $stat{$how}++ } }
else {
  my @lnstart=(0); push @lnstart,$+[0] while $C=~/\n/g;
  my $lineof=sub { my $a=shift; my ($lo,$hi)=(0,$#cur); while($lo<$hi){ my $m=int(($lo+$hi+1)/2); if($map[$cur[$m]]<=$a){$lo=$m}else{$hi=$m-1} } $lo+1 };
  my @states; my $nextptr;
  for my $i (0..$#n) { my $x=$n[$i]; my $ln=$x->{ln}; my $lnend=$ln;
    if($x->{noptr}) { my $j=$i; $j++ while $j<$#n && $n[$j]{noptr}; $lnend=$n[$j]{ln}>$ln?$n[$j]{ln}:$ln+3 }
    my $from=$map[$cur[$ln-1]//$#map]; my $m=$lnend-1+3; my $to=$m<=$#cur?$map[$cur[$m]]:length $C;
    my @seg=split /\./,$x->{num};
    my $title=$x->{t}; my $o; for my $w (sort {length $b<=>length $a} @ord) { if(index($title,$w)==0){ $o=$w; last } }
    my $core=$title; if($o){ $core=substr($core,length $o); $core=~s{^[་༌]}{} } $core=~s/[།\s་༌]+$//;
    if(!$o){ $o=$ord[$seg[-1]-1] if @seg>1 && $seg[-1]<=@ord }
    my @syl=split /[་༌]+/,$core; my $short=join '་',@syl[0..($#syl<2?$#syl:2)];
    my @tries;
    if($o){ my $or=rx($o); if(@syl){ my $s=rx($short); push @tries,['P2',5,qr/$or$T?$s/] } push @tries,['P1',4,qr/$or$T?(?:ནི|ལ)(?:$T|[།\s])/]; }
    push @tries,['P3',2.5,qr/@{[rx($short)]}/] if @syl>1;
    my %c;
    if($to>$from){ my $sg=substr($C,$from,$to-$from);
      for my $t (@tries){ my ($how,$sc,$re)=@$t; my $cnt=0; while($sg=~/$re/g){ my $at=$from+$-[0]; my $ls=rindex($C,"\n",$at)+1; next if substr($C,$ls,3) eq '![['; next unless okbefore($at);
          my $off=$lineof->($at)-$lnend; $off=0 if $off<0; my $v=$sc-0.6*$off; $c{$at}=[$v,$how] if !exists $c{$at} || $c{$at}[0]<$v; last if ++$cnt>=8 } } }
    for my $l ($ln..($lnend+1)) { next if $l-1>$#cur; my $at=$map[$cur[$l-1]]; my $v=$l==$ln?1:0.3; $c{$at}=[$v,'linestart'] if !exists $c{$at} }
    my %st;
    if(!$i) { $st{$_}={v=>$c{$_}[0],how=>$c{$_}[1],prev=>undef} for keys %c }
    else { my $P=$states[$i-1]; my @pp=sort {$a<=>$b} keys %$P;
      my $child=@seg==(()=$n[$i-1]{num}=~/\d+/g)+1;
      my ($bv,$bp,$j)=(-9e9,undef,0);
      for my $at (sort {$a<=>$b} keys %c) { while($j<@pp && $pp[$j]<$at){ if($P->{$pp[$j]}{v}>$bv){ $bv=$P->{$pp[$j]}{v}; $bp=$pp[$j] } $j++ }
        $st{$at}={v=>$bv+$c{$at}[0],how=>$c{$at}[1],prev=>$bp} if defined $bp }
      for my $q (@pp) { my $v=$P->{$q}{v}+($child?-0.5:-6); $st{$q}={v=>$v,how=>'stack',prev=>$q} if !exists $st{$q} || $st{$q}{v}<$v } }
    # keep the state set small: drop dominated states
    my @keys=sort {$a<=>$b} keys %st; my $best=-9e9; for my $q (@keys){ if($st{$q}{v}<$best-25){ delete $st{$q} } else { $best=$st{$q}{v} if $st{$q}{v}>$best } }
    $states[$i]=\%st; }
  my $last=$states[-1]; my ($at)=sort { $last->{$b}{v}<=>$last->{$a}{v} || $a<=>$b } keys %$last;
  for(my $i=$#n;$i>=0;$i--){ my $s=$states[$i]{$at}; $n[$i]{a}=$at; $n[$i]{how}=$s->{how}; $stat{$s->{how}}++; $at=$s->{prev} }
}
X
$H=~s/^my \$p=0; my %stat;\n(.*?)^(print "nodes=")/my \$p=0; my %stat;\n__SUBS__\n$dp$2/ms or die "b"; my $old=$1;
my ($subs)=$old=~/^(sub okbefore.*?)^for my \$i /ms or die "c"; $H=~s/__SUBS__/$subs/;
open my $o,'>:utf8','head2.pl' or die; print $o $H; close $o;
