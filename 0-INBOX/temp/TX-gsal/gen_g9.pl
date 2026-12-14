require './0-INBOX/temp/TX-gsal/common.pl';
use strict; use warnings; use utf8; use JSON::PP; our ($D,@L);
my $T=do { no utf8; find1("0-INBOX/*/*ཚིག་གསལ*TOC?Tree.md") };
my @toc; for (split /\n/,slurp($T)) { push @toc,[$2,$1] if /^\s*\* ([\d.]+?)\.? .*\[\[(\d+)\]\]/ }
sub toc { my $n=shift; my $r=''; for (@toc) { $r=$_->[1] if $_->[0]<=$n } $r }
my @U;
sub u { my ($f,$l,$n,$p,$note)=@_; push @U,{first=>$f,last=>$l,line=>$n,phrase=>$p,toc=>toc($n),note=>$note//''} }
sub b { my ($b,$n,$p,$note,$ooo)=@_; push @U,{block=>$b,line=>$n,phrase=>$p,note=>$note//'',($ooo?(ooo=>JSON::PP::true):())} }
sub s4 { my ($s,$n,$p,$note)=@_; my $k=grep { /^\Q$s\E\./ } our @keys; u("$s.1","$s.$k",$n,$p,$note) }
s4('25.1',5893); s4('25.2',5918); s4('25.3',5925); s4('25.4',5969); s4('25.5',5988); s4('25.6',6002);
s4('25.7',6016); s4('25.8',6032); s4('25.9',6067);
s4('25.10',6076,'འབྱུང་བ་དང་ནི་འཇིག་པ་དག །སྤང','quoted inline in prose');
s4('25.11',6080); s4('25.12',6087); s4('25.13',6096);
s4('25.14',6103,'ཇི་ལྟར་མྱ་ངན་འདས་པ་ལ། ། དངོས་དང་དངོས་མེད་གཉིས་ཡོད་དེ། ། དངོས་དང་དངོས་པོ་མེད་པ་ཕན་ཚུན','lines 1-2 quoted inline here (and again later in same line), lines 3-4 at 6107; kept whole');
for my $x (['25.15',6112],['25.16',6121],['25.17',6132],['25.18',6146],['25.19',6153],['25.20',6160],['25.21',6167],['25.22',6178],['25.23',6183],['25.24',6192]) { s4(@$x) }
b('25-a',6219,'སློབ་དཔོན་ཟླ་བ་གྲགས་པའི་ཞལ་སྔ་ནས་');
s4('26.1',6237);
u('26.2.1','26.2.2',6244,'འདུ་བྱེད་རྐྱེན་ཅན་རྣམ་པར་ཤེས།');
u('26.2.3','26.2.4',6244,'རྣམ་པར་ཤེས་པ་ཞུགས་གྱུར་ན། །');
u('26.3.1','26.3.2',6248,'མིང་དང་གཟུགས་ནི་ཆགས་གྱུར་ན།');
u('26.3.3','26.3.4',6248,'སྐྱེ་མཆེད་དྲུག་ལ་བརྟེན་ནས་ནི།');
s4('26.4',6250);
s4('26.5',6255,undef,'lines 3-4 are split by prose in 6258; kept whole');
u('26.6.1','26.6.2',6260,'ཚོར་བའི་རྐྱེན་གྱིས་སྲེད་པ་སྟེ། །','line 1 at end of 6260, line 2 in 6262');
u('26.6.3','26.6.4',6262,'སྲེད་པར་འགྱུར་ན་ཉེ་བར་ལེན།');
s4('26.7',6264);
u('26.8.1','26.8.2',6268,undef,'line 2 not quoted; explained in prose 6272');
u('26.8.3','26.9.2',6274,undef,'quoted together');
u('26.9.3','26.9.4',6279,'ད་ལྟར་སྡུག་བསྔལ་ཕུང་པོ་ནི།','quotation reads da ltar for de ltar');
s4('26.10',6283);
u('26.11.1','26.11.2',6290,'མ་རིག་འགགས་པར་གྱུར་ན་ནི། ། འདུ་བྱེད');
u('26.11.3','26.11.4',6290,'མ་རིག་འགགས་པར་གྱུར་ན་ནི། ། ཤེས་པས');
s4('26.12',6292,'དེ་དང་དེ་ནི་འགགས་གྱུར་པས།');
b('26-a',6340);
s4('27.1',6344); s4('27.2',6359);
s4('27.3',6366,'འདས་པའི་དུས་ན་བྱུང་གྱུར་ཞེས།','lines 1-2 inline, 3-4 at 6368');
u('27.4.1','27.4.1',6375,'དེ་ཉིད་བདག་ཏུ་འགྱུར་སྙམ་ན།','commentary quotes an extra second line not in the root');
u('27.4.2','27.4.3',6377,'ཉེ་བར་ལེན་པ་མ་གཏོགས་པར། ། ཁྱོད');
s4('27.5',6381);
s4('27.6',6386,'ཉེ་བར་ལེན་ཉིད་བདག་མ་ཡིན།');
s4('27.7',6395); s4('27.8',6402);
s4('27.9',6408,'འདས་པའི་དུས་ན་མ་བྱུང་ཞེས། །');
for my $x (['27.10',6412],['27.11',6425],['27.12',6437],['27.13',6446],['27.14',6453],['27.15',6460],['27.16',6467],['27.17',6474],['27.18',6481],['27.19',6488],['27.20',6497],['27.21',6504],['27.22',6511],['27.23',6518],['27.24',6525],['27.25',6532],['27.26',6539],['27.27',6548],['27.28',6555],['27.29',6562]) { s4(@$x) }
b('a-1',6579,undef,'');
b('27-a',6584,'སློབ་དཔོན་ཟླ་བ་གྲགས་པའི་ཞལ་སྔ་ནས་');
b('a-2',6586,undef,'root author colophon not quoted or treated by the commentary; placed before its concluding verses');
b('b-1',6586,undef,'root translators colophon not quoted (6663 is the commentary own translators colophon); placed before the concluding verses');
open my $h,'>:raw',"$D/units_g9.json" or die $!;
my $js=JSON::PP->new->utf8->canonical(0);
print $h "[\n",join(",\n",map { my $u=$_; my @k=grep { exists $u->{$_} } qw(block first last line phrase toc note ooo); "{".join(",",map { JSON::PP->new->utf8->allow_nonref->encode($_).":".JSON::PP->new->utf8->allow_nonref->encode($u->{$_}) } @k)."}" } @U),"\n]\n";
close $h; print scalar(@U),"\n";
