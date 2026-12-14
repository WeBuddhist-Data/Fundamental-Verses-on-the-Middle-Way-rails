require './0-INBOX/temp/TX-rigs/common.pl';
use strict; use warnings; use utf8; use JSON::PP;
our ($D,$A,$R,$ROOT,@L,@keys,%txt,%stan,@stans);
die "commentary changed since placement\n" unless $A eq slurp("$D/source-snapshot.md");
my $d='0-INBOX/དབུ་མ་རྩ་བའི་ཚིག་ལེའུར་བྱས་པ་ཤེས་རབ་ཅེས་བྱ་བའི་རྣམ་བཤད་རིགས་པའི་རྒྱ་མཚོ།';
my $out="$d/རིགས་པའི་རྒྱ་མཚོ།-transcluded.md";
my $copy="$d/རྩ་བ། རིགས་པའི་རྒྱ་མཚོའི་ཚིགས་བཅད་ཕྱེད།.md";
my $rev="$d/རིགས་པའི་རྒྱ་མཚོ།-transclusion-notes.md";
sub enc { my $p=shift; utf8::encode($p); $p }
for ($out,$copy,$rev) { die "exists: ".enc($_)."\n" if -e enc($_) }
sub spew { my ($f,$t)=@_; open my $h,'>:raw',enc($f) or die "write: $!"; utf8::encode($t); print $h $t; close $h }

my @U=map { @{ JSON::PP->new->decode(slurp("$D/units_g$_.json")) } } 1..9;
my $nl=$A=~/\r\n/?"\r\n":"\n";
my %kix; $kix{$keys[$_]}=$_ for 0..$#keys;
my %rank=('0-1'=>0,'0-2'=>1,'0-3'=>2,'a-1'=>10**6,'a-2'=>10**6+1,'b-1'=>10**6+2);
$rank{$keys[$_]}=10+$_*10 for 0..$#keys;
for my $c (1..27) { my @k=grep { /^$c\./ } @keys; $rank{"$c-a"}=$rank{$k[-1]}+1 }

sub pos_of { my $u=shift; my $n=$u->{line}; my $col=0;
  if ($u->{phrase}) { (my $l=$L[$n-1])=~s/\xa0/ /g; (my $p=$u->{phrase})=~s/\xa0/ /g;
    my @m=($l=~/\Q$p\E/g); die "phrase $n\n" unless @m==1; $col=index($l,$p);
    $col=0 unless substr($L[$n-1],0,$col)=~/\S/;
    die "no shad before cut, line $n\n" if $col && substr($L[$n-1],0,$col)!~/།[\s\xa0]*$/; }
  die "blank line $n\n" unless $L[$n-1]=~/\S/; ($n,$col) }

my (@items,%seen,@blks);
for my $u (@U) { my ($n,$col)=pos_of($u);
  if ($u->{block}) { push @blks,$u->{block}; push @items,[$n,$col,$rank{$u->{block}},'block',$u->{block},$u] }
  else { my ($i,$j)=($kix{$u->{first}},$kix{$u->{last}}); die "range $u->{first}\n" unless defined $i && defined $j && $i<=$j;
    my @ks=@keys[$i..$j]; $seen{$_}++ for @ks; push @items,[$n,$col,$rank{$ks[0]},'verse',\@ks,$u] } }
for (@keys) { die "coverage $_ ".($seen{$_}//0)."\n" unless ($seen{$_}//0)==1 }
my @want=('0-1','0-2','0-3',(map {"$_-a"} 1..27),'a-1','a-2','b-1');
die "blocks: @blks\n" unless join(' ',sort @blks) eq join(' ',sort @want);
for my $b (@want) { die "no block ^$b in root\n" unless $R=~/\^\Q$b\E[ \t]*\r?$/m }
@items=sort { $a->[0]<=>$b->[0] || $a->[1]<=>$b->[1] || $a->[2]<=>$b->[2] } @items;

my @merged;
for my $it (@items) {
  my $m=@merged?$merged[-1]:undef;
  if ($m && $it->[3] eq 'verse' && $m->[3] eq 'verse' && $m->[0]==$it->[0] && $m->[1]==$it->[1] && $kix{$it->[4][0]}==$kix{$m->[4][-1]}+1) {
    $merged[-1]=[@{$m}[0..3],[@{$m->[4]},@{$it->[4]}],$m->[5]] }
  else { push @merged,$it } }

sub sid_of { my $k=shift; $k=~s/\.\d+$//; $k=~s/\./-/; $k }
my (%pieces,@parts);
for my $m (@merged) { my ($n,$col,undef,$kind,$val)=@$m;
  if ($kind eq 'block') { push @parts,[$n,$col,[['root',$val]]]; next }
  my @runs;
  for my $k (@$val) { my $s=sid_of($k);
    if (@runs && $runs[-1][0] eq $s) { push @{$runs[-1][1]},$k } else { push @runs,[$s,[$k]] } }
  my @ll;
  for (@runs) { my ($s,$ks)=@$_;
    if (@$ks==@{$stan{$s}}) { push @ll,['root',$s] } else { push @{$pieces{$s}},$ks; push @ll,['copy',"$s|@$ks"] } }
  push @parts,[$n,$col,\@ll] }

my (%pid,%cm,@cb);
for my $s (@stans) { next unless $pieces{$s}; my @letters=('a'..'h'); my $n=0;
  for my $ks (sort { $kix{$a->[0]} <=> $kix{$b->[0]} } @{$pieces{$s}}) {
    my $id=$s.$letters[$n++]; $pid{"$s|@$ks"}=$id; $cm{$id}=$ks;
    my @ls=map { $txt{$_} } @$ks; $ls[-1]=~s/\s+$//; $ls[-1].=" ^$id"; push @cb,join("\n",@ls) } }

my %ins;
for (@parts) { my ($n,$col,$ll)=@$_;
  push @{$ins{$n}{$col}}, map { $_->[0] eq 'root' ? "![[$ROOT#^$_->[1]]]" : "![[$copy#^$pid{$_->[1]}]]" } @$ll }

sub rs { my $s=shift; $s=~s/[\s\xa0]+$//; $s }
my @res;
for my $i (1..@L) { my $l=$L[$i-1];
  unless ($ins{$i}) { push @res,$l; next }
  my @cols=sort { $a<=>$b } keys %{$ins{$i}}; my @cuts=(@cols,length $l);
  push @res,rs(substr($l,0,$cols[0])) if $cols[0]>0;
  for my $n (0..$#cols) { my $col=$cols[$n];
    push @res,'' if @res && $res[-1]=~/\S/;
    push @res,@{$ins{$i}{$col}},'',rs(substr($l,$col,$cuts[$n+1]-$col)) } }
my $t=join($nl,@res);

sub bare { my $s=shift; $s=~s/!\[\[[^\]]*\]\]//g; $s=~s/[\s\xa0]+//g; $s }
die "commentary text changed\n" unless bare($t) eq bare($A);
my @got; my $emb=0;
while ($t=~/!\[\[([^\]#]*)#\^([\w-]+)\]\]/g) { $emb++; my ($f,$b)=($1,$2);
  push @got, $f eq $ROOT ? @{$stan{$b}//[]} : @{$cm{$b}} }
die "embed coverage\n" unless join(' ',sort { $kix{$a}<=>$kix{$b} } @got) eq join(' ',@keys);

my $fm="---\nderived_from: $ROOT\nnote: only the stanzas that the commentary explains in separate places, split into pieces; every other stanza is transcluded from the source file itself\nstatus: draft\n---\n\n";
spew($copy,$fm.join("\n\n",@cb)."\n") if @cb;
spew($out,$t);
sub esc { my $s=shift//''; $s=~s/\|/\//g; $s=~s/\n/ /g; $s }
sub rows { join("\n",map { "| ".($_->{block}//"$_->{first}–$_->{last}")." | $_->{line} | ".esc($_->{note})." |" } @_) }
my @ooo=grep { $_->{ooo} } @U; my @noted=grep { $_->{note} && !$_->{ooo} } @U;
spew($rev,"# Transclusion notes — རིགས་པའི་རྒྱ་མཚོ།\n\nPlaced by reading the commentary against the root and the TOC tree. Not checked by a human. Line numbers refer to the commentary in `1-SOURCES/Commentaries/` as of this build.\n\n## Placed out of root order\n\n| Root | Line | Note |\n|---|---|---|\n".rows(@ooo)."\n\n## Doubtful placements\n\n| Root | Line | Note |\n|---|---|---|\n".rows(@noted)."\n");
print "units ",scalar(@U)," embeds $emb root lines ",scalar(@got)," split stanzas ",scalar(keys %pieces)," pieces ",scalar(@cb)," ooo ",scalar(@ooo)," noted ",scalar(@noted),"\n";
