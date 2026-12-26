# usage: perl head.pl <thad|rigs|tshig> [--write]   (run from the vault root)
use strict; use warnings; use utf8; use open qw(:std :utf8);
my $k=shift; my $write=@ARGV && $ARGV[0] eq '--write';
my %cfg=(
 thad =>['འཐད་པའི་རྒྱན','འཐད་པའི་རྒྱན། TOC Tree.md','TOC-thad-pa-rgyan','toc-tree-thad-pa-rgyan.md'],
 rigs =>['རིགས་པའི་རྒྱ་མཚོ','རིགས་པའི་རྒྱ་མཚོ། TOC Tree.md','TOC-rigs-rgya-mtsho',''],
 tshig=>['ཚིག་གསལ','ཚིག་གསལ། TOC Tree.md','TOC-tshig-gsal',''],
);
my ($key,$tree,$snapdir,$ptr)=@{$cfg{$k}};
sub enc { my $p=shift; utf8::encode($p); $p }
sub rd { my $p=enc(shift); open my $h,'<:raw',$p or die "no $p"; local $/; my $x=<$h>; utf8::decode($x); $x=~s/\r//g; $x }
opendir my $d,'1-SOURCES/Commentaries' or die;
my ($name)=grep { index($_,$key)>=0 } map { my $u=$_; utf8::decode($u); $u } grep {/\.md$/} readdir $d;
my $cpath="1-SOURCES/Commentaries/$name";
my $C=rd($cpath); die "already has headings\n" if $C=~/^#/m;
my $S=rd("0-INBOX/temp/$snapdir/source-snapshot.md");
# stripped text of current file (embed lines masked)
my ($cs,@map)=('');
{ my $off=0; for my $line (split /^/,$C) { if($line!~/^!\[\[/) { while($line=~/\S/g){ $cs.=$&; push @map,$off+$-[0] } } $off+=length $line } }
my ($ss,@ls)=('');
for my $line (split /^/,$S) { push @ls,length $ss; (my $t=$line)=~s/\s+//g; $ss.=$t unless $line=~/^!\[\[/ }
# map every snapshot line start into the current file
my @cur; { my $delta=0; my $last=0;
  for my $i (0..$#ls) { my $q=$ls[$i]; my $found=-1;
    for my $try ([0,40],[0,20],[12,30],[40,30],[0,10]) { my ($sk,$len)=@$try; next if $q+$sk+$len>length $ss;
      my $key=substr($ss,$q+$sk,$len); my $from=$q+$sk+$delta-1500; $from=$last if $from<$last;
      my $j=index($cs,$key,$from); if($j>=0 && abs($j-($q+$sk+$delta))<3000){ $found=$j-$sk; last } }
    if($found>=0){ $found=$last if $found<$last; $delta=$found-$q; $last=$found } else { $found=$q+$delta; $found=$last if $found<$last }
    $cur[$i]=$found<@map?$found:$#map } }
# tree
my (@n,%ptr);
if($ptr){ for (split /\n/,rd("0-INBOX/temp/$ptr")) { $ptr{$1}=[$2,$3] if /^\s*\* ([\d.]+?)\.? (.*?) \[\[(\d+)\]\]\s*$/ } }
for (split /\n/,rd("0-INBOX/TOC TREE/$tree")) {
  next unless /^\s*\* (\d+(?:\.\d+)*)\.? (.*?)\s*$/; my ($num,$t)=($1,$2); my $ln;
  $ln=$1 if $t=~s/\s*\[\[(\d+)\]\]//; $t=~s/\s*\^toc-\S+//;
  if(!defined $ln && $ptr{$num}) { $ln=$ptr{$num}[0]; (my $x=$ptr{$num}[1])=~s/\s//g;
     $ln=$ptr{$num}[1] }
  push @n,{num=>$num,t=>$t,ln=>$ln}; }
if($ptr){
  my @p; for (split /\n/,rd("0-INBOX/temp/$ptr")) { push @p,[$2,$3] if /^\s*\* ([\d.]+?)\.? (.*?) \[\[(\d+)\]\]\s*$/ }
  my $norm=sub { my $x=shift; $x=~s/[\s།༌་]//g; $x=~s/^(?:དངཔ|དངཔོ|གཉིསཔ|གསུམཔ|བཞིཔ|ལྔཔ)//; $x };
  my @A=map { $norm->($_->{t}) } @n; my @B=map { $norm->($_->[0]) } @p; my @L;
  for(my $i=$#A;$i>=0;$i--){ for(my $j=$#B;$j>=0;$j--){ my $best=($L[$i+1][$j]//0); my $r=($L[$i][$j+1]//0); $best=$r if $r>$best;
      if($A[$i] eq $B[$j]){ my $m=1+($L[$i+1][$j+1]//0); $best=$m if $m>$best } $L[$i][$j]=$best } }
  $_->{ln}=undef for @n; my ($i,$j)=(0,0);
  while($i<@A && $j<@B){ if($A[$i] eq $B[$j] && $L[$i][$j]==1+($L[$i+1][$j+1]//0)){ $n[$i]{ln}=$p[$j][1]; $i++;$j++ } elsif(($L[$i+1][$j]//0)>=($L[$i][$j+1]//0)){$i++} else {$j++} }
  print "pointer titles unmatched=",scalar(grep {!defined $_->{ln}} @n),"\n"; }
{ my $prev=1; for my $x (@n) { if(!defined $x->{ln}){ $x->{ln}=$prev; $x->{noptr}=1 } $prev=$x->{ln} } }
my @ord=('དང་པོ','གཉིས་པ','གསུམ་པ','བཞི་པ','ལྔ་པ','དྲུག་པ','བདུན་པ','བརྒྱད་པ','དགུ་པ','བཅུ་པ','བཅུ་གཅིག་པ','བཅུ་གཉིས་པ','བཅུ་གསུམ་པ','བཅུ་བཞི་པ','བཅོ་ལྔ་པ','བཅུ་དྲུག་པ','བཅུ་བདུན་པ','བཅོ་བརྒྱད་པ','བཅུ་དགུ་པ','ཉི་ཤུ་པ');
my $T='[་༌]';
sub rx { my $x=shift; my @s=split /[་༌]+/,$x; join $T,map {quotemeta} @s }
my $p=0; my %stat;
sub okbefore { my $a=shift; return 1 if $a==0; my $b=substr($C,($a>6?$a-6:0),$a>6?6:$a); return $b=~/(?:[།༎༑]|[གཀཤ]\s)\s*\z/ || $b=~/\n\s*\z/ }
sub find { my ($re,$from,$to)=@_; return undef if $to<=$from; my $seg=substr($C,$from,$to-$from);
  while($seg=~/$re/g){ my $a=$from+$-[0]; my $ls=rindex($C,"\n",$a)+1; next if substr($C,$ls,3) eq '![['; return $a if okbefore($a) } return undef }

my %tfix; { my @ls2=(0); push @ls2,$+[0] while $C=~/\n/g; if(open my $fh,'<:utf8',"0-INBOX/temp/TX-head/fix-$k.tsv"){ while(<$fh>){ chomp; s/\r//; my($num,$l,$anc)=split /\t/; next unless $k eq 'tshig' && defined $anc && $l=~/^\d+$/; my $j=index($C,$anc,$ls2[$l-1]); if($j>=0 && $j<($ls2[$l]//length $C)){ $tfix{$num}=$j } else { print "  anchor not found $num L$l\n" } } } }
if($k eq 'tshig') { my $p=0; for my $x (@n) { my $at=$tfix{$x->{num}}//$map[$cur[$x->{ln}-1]//$#map]; my $how=exists $tfix{$x->{num}}?'manual':$at>$p?'line':'same'; print "  order conflict $x->{num}\n" if exists $tfix{$x->{num}} && $at<$p; $at=$p if $at<$p; $x->{a}=$at; $x->{how}=$how; $p=$at; $stat{$how}++ } }
else {
  my @lnstart=(0); push @lnstart,$+[0] while $C=~/\n/g;
  my $lineof=sub { my $a=shift; my ($lo,$hi)=(0,$#cur); while($lo<$hi){ my $m=int(($lo+$hi+1)/2); if($map[$cur[$m]]<=$a){$lo=$m}else{$hi=$m-1} } $lo+1 };
  my @states; my %fix; if(open my $fh,'<:utf8',"0-INBOX/temp/TX-head/fix-$k.tsv"){ while(<$fh>){ chomp; s/\r//; my($num,$l,$anc)=split /\t/; next unless defined $anc && $l=~/^\d+$/; my $s=$lnstart[$l-1]; my $j=index($C,$anc,$s); if($j>=0 && $j<($lnstart[$l]//length $C)){ $fix{$num}=$j } else { print "  anchor not found $num L$l\n" } } } print "manual=",scalar(keys %fix),"\n";
  for my $i (0..$#n) { my $x=$n[$i]; my $ln=$x->{ln}; my $lnend=$ln;
    if($x->{noptr}) { my $j=$i; $j++ while $j<$#n && $n[$j]{noptr}; $lnend=$n[$j]{ln}>$ln?$n[$j]{ln}:$ln+3 }
    my $from=$map[$cur[$ln-1]//$#map]; my $m=$lnend-1+($k eq 'thad'?16:9); my $to=$m<=$#cur?$map[$cur[$m]]:length $C;
    my @seg=split /\./,$x->{num};
    my $title=$x->{t}; my $o; for my $w (sort {length $b<=>length $a} @ord) { if(index($title,$w)==0){ $o=$w; last } }
    my $core=$title; if($o){ $core=substr($core,length $o); $core=~s{^[་༌]}{} } $core=~s/[།\s་༌]+$//;
    if(!$o){ $o=$ord[$seg[-1]-1] if @seg>1 && $seg[-1]<=@ord }
    my @syl=split /[་༌]+/,$core; my $short=join '་',@syl[0..($#syl<2?$#syl:2)];
    my @tries;
    if($o){ my $or=rx($o); if(@syl){ my $s=rx($short); push @tries,['P2',5,qr/$or$T?$s/] } push @tries,['P1',4,qr/$or$T?(?:ནི|ལ)(?:$T|[།\s])/]; push @tries,['P1b',3,qr/$or$T(?:(?![།༎]).){0,90}?$T(?:ནི|ལ)(?=[་༌།])/s]; }
    if(@syl>1){ my $full=rx($core); push @tries,['P4',4.5,qr/$full$T?(?:ནི|ལ)(?=[་༌།\s])/]; push @tries,['P3',2,qr/@{[rx($short)]}/] }
    if($i<$#n && index($n[$i+1]{num},"$x->{num}.")==0){ my $ct=$n[$i+1]{t}; for my $w (sort {length $b<=>length $a} @ord) { if(index($ct,$w)==0){ $ct=substr($ct,length $w); $ct=~s{^[་༌]}{}; last } }
      $ct=~s/[།\s་༌]+$//; my @cs=split /[་༌]+/,$ct; if(@cs){ my $c=rx(join '་',@cs[0..($#cs<2?$#cs:2)]); my $head=$o?rx($o):'(?!)';
        push @tries,['P5',6,qr/$head$T?ལ(?:འང|$T(?:ཡང|འང))?(?:$T[^།]{0,30})?།[\s།]{0,4}(?:(?:དང་པོ)$T)?$c/]; push @tries,['P5d',3.5,qr/(?:འདི|དེ)$T?ལ(?:འང|$T(?:ཡང|འང))?(?:$T[^།]{0,30})?།[\s།]{0,4}(?:(?:དང་པོ)$T)?$c/] } }
    my %c;
    if($to>$from){ my $sg=substr($C,$from,$to-$from);
      for my $t (@tries){ my ($how,$sc,$re)=@$t; my $cnt=0; while($sg=~/$re/g){ my $at=$from+$-[0]; my $ls=rindex($C,"\n",$at)+1; next if substr($C,$ls,3) eq '![['; next unless okbefore($at);
          my $off=$lineof->($at)-$lnend; $off=0 if $off<0; my $v=$sc-($k eq 'thad'?0.08:0.6)*$off; if($how eq 'P3'){ my $after=substr($C,$at,90); $v=0.8 if $after=~/^(?:(?!ནི[་༌།]|ལ[་༌།]).)*?(?:དང[་༌]?།|འོ། །)/s } $c{$at}=[$v,$how] if !exists $c{$at} || $c{$at}[0]<$v; last if ++$cnt>=8 } } }
    for my $l ($ln..($lnend+1)) { next if $l-1>$#cur; my $at=$map[$cur[$l-1]]; my $v=$l==$ln?1:0.3; $c{$at}=[$v,'linestart'] if !exists $c{$at} }
    if(exists $fix{$x->{num}}){ %c=($fix{$x->{num}}=>[20,'manual']) }
    my %st;
    if(!$i) { $st{$_}={v=>$c{$_}[0],how=>$c{$_}[1],prev=>undef} for keys %c }
    else { my $P=$states[$i-1]; my @pp=sort {$a<=>$b} keys %$P;
      my $child=@seg==(()=$n[$i-1]{num}=~/\d+/g)+1;
      my ($bv,$bp,$j)=(-9e9,undef,0);
      for my $at (sort {$a<=>$b} keys %c) { while($j<@pp && $pp[$j]<$at){ if($P->{$pp[$j]}{v}>$bv){ $bv=$P->{$pp[$j]}{v}; $bp=$pp[$j] } $j++ }
        $st{$at}={v=>$bv+$c{$at}[0],how=>$c{$at}[1],prev=>$bp} if defined $bp }
      for my $q (exists $fix{$x->{num}}?(grep {$_==$fix{$x->{num}}} @pp):@pp) { my $v=$P->{$q}{v}+($child?-0.5:-6); $st{$q}={v=>$v,how=>(exists $fix{$x->{num}}?'manual':'stack'),prev=>$q} if !exists $st{$q} || $st{$q}{v}<$v } }
    if(!%st){ print "  order conflict $x->{num}\n"; for my $q (keys %{$states[$i-1]}){ $st{$q}={v=>$states[$i-1]{$q}{v}-6,how=>'conflict',prev=>$q} } }
    # keep the state set small: drop dominated states
    my @keys=sort {$a<=>$b} keys %st; my $best=-9e9; for my $q (@keys){ if($st{$q}{v}<$best-25){ delete $st{$q} } else { $best=$st{$q}{v} if $st{$q}{v}>$best } }
    $states[$i]=\%st; }
  my $last=$states[-1]; my ($at)=sort { $last->{$b}{v}<=>$last->{$a}{v} || $a<=>$b } keys %$last;
  for(my $i=$#n;$i>=0;$i--){ my $s=$states[$i]{$at}; $n[$i]{a}=$at; $n[$i]{how}=$s->{how}; $stat{$s->{how}}++; $at=$s->{prev} }
}
print "nodes=",scalar(@n),"  ",join(' ',map {"$_=$stat{$_}"} sort keys %stat),"\n";
open my $rep,'>:utf8',"0-INBOX/temp/TX-head/$k-report.tsv" or die;
for my $x (@n) { my $a=$x->{a}; my $pre=substr($C,($a>50?$a-50:0),$a>50?50:$a); my $post=substr($C,$a,70); s/\n/⏎/g for $pre,$post;
  print $rep join("\t",$x->{num},$x->{how},($x->{noptr}?'noptr':$x->{ln}),$x->{t},"$pre ‖ $post",1+(substr($C,0,$a)=~tr{\n}{})),"\n" }
# build output
my %at; my $prevpos=0;
for my $x (@n) { my $a=$x->{a}; my $ls=rindex($C,"\n",$a)+1; my $pos=$a;
  if(substr($C,$ls,$a-$ls)=~/^\s*$/) { $pos=$ls;
    while($pos>0) { my $q=rindex($C,"\n",$pos-2)+1; my $l=substr($C,$q,$pos-$q); last unless $l=~/^\s*$/ || $l=~/^!\[\[/; last if $q<$prevpos; $pos=$q } }
  $pos=$prevpos if $pos<$prevpos; $prevpos=$pos;
  my @seg=split /\./,$x->{num}; my $lv=1+@seg; $lv=6 if $lv>6; my $t=$x->{t}; $t="**$t**" if @seg>5;
  push @{$at{$pos}},('#' x $lv)." $t ^".join('-',@seg)."-0"; }
my $out=''; my $last=0;
for my $pos (sort {$a<=>$b} keys %at) { $out.=substr($C,$last,$pos-$last); $last=$pos;
  $out=~s/[ \t\n]+\z//; $out.="\n\n" if length $out; $out.=join("\n\n",@{$at{$pos}})."\n\n";
  if(substr($C,$pos)=~/\A(\s+)/){ $last=$pos+length $1 } }
$out.=substr($C,$last);
# verify: nothing but headings and line breaks changed
(my $x1=$C)=~s/\s+//g; (my $x2=$out)=~s/^#{2,6} .* \^[\d-]+-0\n//mg; $x2=~s/\s+//g;
my $heads=()=$out=~/^#{2,6} .* \^[\d-]+-0$/mg; my %ids; my $dup=grep { $ids{$_}++ } $out=~/\^([\d-]+-0)$/mg;
print "text_unchanged=",($x1 eq $x2?1:0)," headings=$heads dup_ids=",$dup+0,"\n";
my $dest=$write?$cpath:"0-INBOX/temp/TX-head/$k-preview.md";
if($write){ die "not safe\n" unless $x1 eq $x2 && $heads==@n }
open my $o,'>:raw',enc($dest) or die; print {$o} enc($out); close $o; print "written $dest\n";
