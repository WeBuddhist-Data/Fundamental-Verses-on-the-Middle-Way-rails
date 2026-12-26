use strict; use warnings; use utf8; use open qw(:std :utf8);
sub enc { my $p=shift; utf8::encode($p); $p }
sub rd { open my $h,'<:raw',enc(shift) or die "read"; local $/; my $x=<$h>; utf8::decode($x); $x }
my %to=(
 'རྩ་བ། འཐད་པའི་རྒྱན་གྱི་ཚིགས་བཅད་ཕྱེད།.md'=>'0-INBOX/དབུ་མ་རྩ་བ་ཤེས་རབ་ཀྱི་འགྲེལ་བ་འཐད་པའི་རྒྱན།',
 'རྩ་བ། རིགས་པའི་རྒྱ་མཚོའི་ཚིགས་བཅད་ཕྱེད།.md'=>'0-INBOX/དབུ་མ་རྩ་བའི་ཚིག་ལེའུར་བྱས་པ་ཤེས་རབ་ཅེས་བྱ་བའི་རྣམ་བཤད་རིགས་པའི་རྒྱ་མཚོ།',
 'རྩ་བ། ཚིག་གསལ་གྱི་ཚིགས་བཅད་ཕྱེད།.md'=>'0-INBOX/དབུ་མ་རྩ་བའི་འགྲེལ་པ་ཚིག་གསལ་བ་ཞེས་བྱ་བ།');
for my $f (keys %to) { die "missing source $f" unless -f enc("1-SOURCES/Text/$f"); die "dest exists $f" if -e enc("$to{$f}/$f"); die "no dir" unless -d enc($to{$f}) }
for my $f (keys %to) { rename enc("1-SOURCES/Text/$f"), enc("$to{$f}/$f") or die "move $!" }
my @files;
for my $d ('1-SOURCES/Commentaries', map { $to{$_} } keys %to) { opendir my $h,enc($d) or die; for (readdir $h) { my $n=$_; utf8::decode($n); push @files,"$d/$n" if $n=~/\.md$/ && ($d=~/Commentaries/ || $n=~/-transcluded\.md$/) } }
for my $p (@files) { my $x=rd($p); my $y=$x; my $c=0; for my $f (keys %to) { $c+= ($y=~s/\[\[1-SOURCES\/Text\/\Q$f\E/[[$to{$f}\/$f/g) } next unless $c; open my $o,'>:raw',enc($p) or die; print {$o} enc($y); close $o; print "$c  $p\n" }
# verify every embed / link resolves
my %ids; my ($ok,$bad)=(0,0);
for my $p (@files) { my $x=rd($p); while($x=~/!\[\[([^\]#|]+)#\^([\w-]+)\]\]/g) { my ($t,$id)=($1,$2); unless($ids{$t}) { $ids{$t}={}; if(-f enc($t)) { $ids{$t}{$_}=1 for rd($t)=~/\^([\w-]+)[ \t\r]*$/mg } } $ids{$t}{$id}?$ok++:$bad++ } }
print "embeds ok=$ok broken=$bad\n";
