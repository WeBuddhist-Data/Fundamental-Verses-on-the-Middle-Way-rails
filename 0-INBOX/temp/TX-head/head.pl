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
if($ptr){ # match user-edited tree to pointer tree by title, in order
  my @p; for (split /\n/,rd("0-INBOX/temp/$ptr")) { push @p,[$2,$3,$1] if /^\s*\* ([\d.]+?)\.? (.*?) \[\[(\d+)\]\]\s*$/ }
  my $norm=sub { my $x=shift; $x=~s/[\s།༌་]//g; $x }; my $j=0; my $miss=0;
  for my $x (@n) { my $want=$norm->($x->{t}); my $hit;
    for my $i ($j..($j+40<$#p?$j+40:$#p)) { if($norm->($p[$i][0]) eq $want){ $hit=$i; last } }
    if(defined $hit){ $x->{ln}=$p[$hit][1]; $j=$hit+1 } else { $x->{ln}=undef; $miss++; print "  unmatched $x->{num} $x->{t}\n" if $miss<=6 } }
  print "pointer titles unmatched=$miss\n"; }
{ my $prev=1; for my $x (@n) { if(!defined $x->{ln}){ $x->{ln}=$prev; $x->{noptr}=1 } $prev=$x->{ln} } }
my @ord=('དང་པོ','གཉིས་པ','གསུམ་པ','བཞི་པ','ལྔ་པ','དྲུག་པ','བདུན་པ','བརྒྱད་པ','དགུ་པ','བཅུ་པ','བཅུ་གཅིག་པ','བཅུ་གཉིས་པ','བཅུ་གསུམ་པ','བཅུ་བཞི་པ','བཅོ་ལྔ་པ','བཅུ་དྲུག་པ','བཅུ་བདུན་པ','བཅོ་བརྒྱད་པ','བཅུ་དགུ་པ','ཉི་ཤུ་པ');
my $T='[་༌]';
sub rx { my $x=shift; my @s=split /[་༌]+/,$x; join $T,map {quotemeta} @s }
my $p=0; my %stat;
sub okbefore { my $a=shift; return 1 if $a==0; my $b=substr($C,($a>6?$a-6:0),$a>6?6:$a); return $b=~/(?:[།༎༑]|[གཀཤ]\s)\s*\z/ || $b=~/\n\s*\z/ }
sub find { my ($re,$from,$to)=@_; return undef if $to<=$from; my $seg=substr($C,$from,$to-$from);
  while($seg=~/$re/g){ my $a=$from+$-[0]; my $ls=rindex($C,"\n",$a)+1; next if substr($C,$ls,3) eq '![['; return $a if okbefore($a) } return undef }
for my $i (0..$#n) { my $x=$n[$i]; my $ln=$x->{ln}; my $depth=()=$x->{num}=~/\d+/g;
  my $rs=$map[$cur[$ln-1]//$#map]; my $from=$rs>$p?$rs:$p;
  my $end=sub { my $m=$ln-1+shift; $m<=$#cur ? $map[$cur[$m]] : length $C };
  my ($at,$how);
  if($k eq 'tshig') { $at=$rs; $how='line'; if($at<$p){ $how='same' ; $at=$p>0?$p-1:0 } }
  else {
    my $title=$x->{t}; my $o; for my $w (sort {length $b<=>length $a} @ord) { if(index($title,"$w")==0){ $o=$w; last } }
    my $core=$title; if($o && index($core,$o)==0){ $core=substr($core,length $o); $core=~s{^[་༌]}{} } $core=~s/[།\s་༌]+$//;
    if(!$o){ my @seg=split /\./,$x->{num}; $o=$ord[$seg[-1]-1] if $depth>1 && $seg[-1]<=@ord }
    my @syl=split /[་༌]+/,$core; my $short=join '་',@syl[0..($#syl<2?$#syl:2)];
    my @tries;
    if($o){ my $or=rx($o); my $s=@syl?rx($short):'';
      push @tries,['P1',qr/$or$T?(?:ནི|ལ)$T?[།\s]/];
      push @tries,['P1',qr/$or$T?ལ$T/];
      push @tries,['P2',qr/$or$T?$s/] if $s; }
    push @tries,['P3',qr/@{[rx($core)]}$T?(?:ནི|ལ)?/] if @syl>1;
    for my $w (1,3) { last if defined $at; my $best;
      for my $t (@tries) { my $f=find($t->[1],$from,$end->($w)); next unless defined $f;
        if(!defined $best || $f<$best){ $best=$f; $how=$t->[0]."w$w" } last if $t->[0] eq 'P1' && $f<$end->(1) }
      $at=$best }
    if(!defined $at) { if($rs>=$p){ $at=$rs; $how='linestart' } else { $at=$p>0?$p-1:0; $how='FAIL' } }
  }
  $x->{a}=$at; $x->{how}=$how; $p=$at+1 unless $how eq 'same' || $how eq 'FAIL'; $stat{$how}++; }
print "nodes=",scalar(@n),"  ",join(' ',map {"$_=$stat{$_}"} sort keys %stat),"\n";
open my $rep,'>:utf8',"0-INBOX/temp/TX-head/$k-report.tsv" or die;
for my $x (@n) { my $a=$x->{a}; my $pre=substr($C,($a>50?$a-50:0),$a>50?50:$a); my $post=substr($C,$a,70); s/\n/⏎/g for $pre,$post;
  print $rep join("\t",$x->{num},$x->{how},($x->{noptr}?'noptr':$x->{ln}),$x->{t},"$pre ‖ $post"),"\n" }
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
