use strict; use warnings; use utf8; use JSON::PP;
my @toc; use File::Glob qw(bsd_glob); my ($t)=grep { open my $f,"<",$_; local $/; <$f>=~/\[\[4482\]\]/ } bsd_glob("0-INBOX/*/*TOC Tree.md");
open my $h,'<:utf8',$t or die; while(<$h>){ push @toc,[$1,$2] if /^\s*\* (\d+(?:\.\d+)*)\.? .*\[\[(\d+)\]\]/ } close $h;
my @u;
sub toc { my $n=shift; my $r=''; for(@toc){ $r=$_->[0] if $_->[1]<=$n } $r }
sub u { my ($f,$l,$n,$p,$note)=@_; push @u,{first=>$f,last=>$l,line=>$n+0,phrase=>$p,toc=>toc($n),note=>$note//''} }
sub st { my ($c,$v,$n,$p,$note)=@_; u("$c.$v.1","$c.$v.4",$n,$p,$note) }
sub ab { my ($c,$v,$n,$p,$note)=@_; u("$c.$v.1","$c.$v.2",$n,$p,$note) }
sub cd { my ($c,$v,$n,$p,$note)=@_; u("$c.$v.3","$c.$v.4",$n,$p,$note) }
sub blk { my ($b,$n,$p)=@_; push @u,{block=>$b,line=>$n,phrase=>$p} }
st(21,1,4484); st(21,2,4491); st(21,3,4498); st(21,4,4505); st(21,5,4539);
st(21,6,4546,'གང་དག་ཕན་ཚུན་ལྷན་ཅིག་གམ།','Quoted inline in prose; mid-line cut.');
st(21,7,4550); ab(21,8,4559); cd(21,8,4564); ab(21,9,4578); cd(21,9,4583);
ab(21,10,4588); cd(21,10,4593); ab(21,11,4605); cd(21,11,4610);
st(21,12,4617); st(21,13,4640);
st(21,14,4647,undef,'cd is woven into the following prose.');
ab(21,15,4652); cd(21,15,4657); ab(21,16,4664); cd(21,16,4669); ab(21,17,4681); cd(21,17,4688);
st(21,18,4698); st(21,19,4705);
st(21,20,4712,'གལ་ཏེ་འགག་བཞིན་སྐྱེ་བཞིན་དག','First line of the quote sits at the end of a prose line.');
ab(21,21,4718,'དེ་ལྟར་དུས་གསུམ་དག་ཏུ་ཡང་།','Quoted inline in prose.');
cd(21,21,4720,'དུས་གསུམ་དག་ཏུ་གང་མེད་པ།','Quoted inline in prose.');
blk('21-a',4751,'སློབ་དཔོན་ཟླ་བ་གྲགས་པའི་ཞལ་སྔ་ནས་');
st(22,1,4759); st(22,2,4834); st(22,3,4841); ab(22,4,4850);
cd(22,4,4853,'རང་བཞིན་དང་ནི་གཞན་དངོས་དག','Quoted inline in prose.');
st(22,5,4855);
st(22,6,4860,'ཕུང་པོ་རྣམས་ལ་མ་བརྟེན་པར། ','ab only paraphrased/quoted at end of this prose line, cd quoted at 4862; kept whole.');
ab(22,7,4867); cd(22,7,4872); st(22,8,4877); ab(22,9,4884); cd(22,9,4889);
ab(22,10,4896);
cd(22,10,4899,'སྟོང་པས་དེ་བཞིན་གཤེགས་སྟོང་པ།','cd first explained inline here; whole stanza re-quoted by the opponent at 4905.');
u('22.11.1','22.11.3',4916);
u('22.11.4','22.11.4',4920,'གདགས་པའི་དོན་དུ་བརྗོད་པར་བྱ།','Fourth line quoted inline after the prose.');
st(22,12,4936); st(22,13,4947); st(22,14,4954); st(22,15,4961); st(22,16,4981);
blk('22-a',5004,undef);
st(23,1,5008); st(23,2,5025); st(23,3,5034); st(23,4,5041); st(23,5,5055);
st(23,6,5072,'སྡུག་དང་མི་སྡུག་ཕྱིན་ཅི་ལོག །དེ་དག་ཀྱང་','Stanza quoted only inside prose, in two halves on this line.');
st(23,7,5076); ab(23,8,5086);
cd(23,8,5089,'དྲི་ཟའི་གྲོང་ཁྱེར་ལྟ་བུ་དང་།','Quoted inline in prose.');
st(23,9,5091); st(23,10,5105); st(23,11,5114); st(23,12,5123); st(23,13,5130); st(23,14,5169);
st(23,15,5194); st(23,16,5224);
u('23.17.1','23.18.4',5231,undef,'Two stanzas quoted together.');
st(23,19,5247); st(23,20,5254); st(23,21,5261); st(23,22,5268); st(23,23,5275); st(23,24,5291); st(23,25,5304);
blk('23-a',5348,'སློབ་དཔོན་ཟླ་བ་གྲགས་པའི་ཞལ་སྔ་ནས་');
open my $o,'>:utf8','0-INBOX/temp/TX-gsal/units_g7.json' or die;
my $J=JSON::PP->new->canonical;
print $o "[\n",join(",\n",map{$J->encode($_)}@u),"\n]\n";
