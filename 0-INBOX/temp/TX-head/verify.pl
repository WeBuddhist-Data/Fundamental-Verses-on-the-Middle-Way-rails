use strict; use warnings; use utf8; use open qw(:std :utf8);
my $B=shift;
opendir my $d,'1-SOURCES/Commentaries' or die;
for my $raw (grep {/\.md$/} readdir $d) { my $n=$raw; utf8::decode($n);
  my @t; for my $p ("$B/$raw","1-SOURCES/Commentaries/$raw") { open my $h,'<:raw',$p or die $p; local $/; my $x=<$h>; utf8::decode($x); $x=~s/\r//g; push @t,$x }
  my ($old,$new)=@t; my @h=$new=~/^(#{2,6}) (.*) \^([\d-]+)-0$/mg; (my $s=$new)=~s/^#{2,6} .* \^[\d-]+-0\n//mg;
  (my $a=$old)=~s/\s+//g; (my $b=$s)=~s/\s+//g;
  my %tree; my $key=$n=~/འཐད/?'འཐད་པའི་རྒྱན། TOC Tree.md':$n=~/རིགས་པའི་རྒྱ/?'རིགས་པའི་རྒྱ་མཚོ། TOC Tree.md':'ཚིག་གསལ། TOC Tree.md';
  my $tp="0-INBOX/TOC TREE/$key"; utf8::encode($tp); open my $th,'<:utf8',$tp or die; my @tn; my @tt; while(<$th>){ if(/^\s*\* (\d+(?:\.\d+)*)\.? (.*?)\s*$/){ my($x,$y)=($1,$2); $y=~s/\s*\[\[\d+\]\]//; $y=~s/\s*\^toc-\S+//; (my $j=$x)=~s/\./-/g; push @tn,$j; push @tt,$y } }
  my @ids; my @titles; while(@h){ my($l,$t,$id)=splice @h,0,3; $t=~s/^\*\*(.*)\*\*$/$1/; push @ids,$id; push @titles,$t }
  my %seen; my $dup=grep { $seen{$_}++ } @ids;
  my $e1=()=$old=~/^!\[\[/mg; my $e2=()=$new=~/^!\[\[/mg;
  print "$n\n  text_same=",($a eq $b?1:0)," headings=",scalar(@ids)," tree=",scalar(@tn)," ids_in_tree_order=",("@ids" eq "@tn"?1:0)," titles_same=",("@titles" eq "@tt"?1:0)," dup=",$dup+0," embeds=$e1/$e2\n";
}
