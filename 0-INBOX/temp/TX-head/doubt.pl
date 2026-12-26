use strict; use warnings; use utf8; use open qw(:std :utf8);
opendir my $d,'1-SOURCES/Commentaries' or die; my @n=map { my $x=$_; utf8::decode($x); $x } grep {/\.md$/} readdir $d;
my %L=( thad=>['འཐད་པའི','འཐད་པའི་རྒྱན།',[qw(1.1.3.3.2.1.2 1.1.3.3.2.1.3 2.2.2.6.3 2.2.2.10.2.1.1.2.2 2.2.2.10.3 2.2.2.11.3 2.2.2.13.3 2.2.2.15.2.1.1.1.1.1 2.2.2.15.3 2.2.2.16.2.1.1.1.2.2 2.2.2.16.3 2.2.2.18.3 2.2.2.19.1 2.2.2.19.3 2.2.2.20.3 2.2.2.21.2.2.1 2.2.2.22.3 2.2.2.23.2.1.2.1.1.2 2.2.2.23.3 2.2.2.24 2.2.2.25.2.2.2.2.1.1 2.2.2.26.2.2.1.2.1.2 2.2.2.26.3 2.2.2.27.3)]],
  rigs=>['རིགས་པའི་རྒྱ','རིགས་པའི་རྒྱ་མཚོ།',[qw(2.2.2.2.1.1.2.5.2.1.1.5.2)]],
  tshig=>['ཚིག་གསལ','ཚིག་གསལ།',[qw(1.2.2.2 7.3.2 9.3 9.3.2 17.5.4 18.8.1 20.6.2 24.1.1.1 24.1.3.1 24.3.4.3)]]);
open my $o,'>:utf8','0-INBOX/temp/TX-head/ས་བཅད་ཐེ་ཚོམ་ཅན།.md' or die;
print $o "# ས་བཅད་ཀྱི་གནས་ཐེ་ཚོམ་ཅན།\n\nསྦྲེལ་ཐག་མནན་ན་འགྲེལ་པའི་ནང་གི་ས་བཅད་དེར་འགྲོ།\n";
for my $k (qw(thad rigs tshig)) { my ($key,$name,$list)=@{$L{$k}}; my ($f)=grep { index($_,$key)>=0 } @n; (my $base=$f)=~s/\.md$//;
  my $p="1-SOURCES/Commentaries/$f"; utf8::encode($p); open my $h,'<:utf8',$p or die; my %t; while(<$h>){ $t{$2}=$1 if /^#{2,6} (.*) \^([\d-]+-0)$/ }
  print $o "\n## $name\n\n";
  for my $num (@$list) { (my $id=$num)=~s/\./-/g; $id.='-0'; my $t=$t{$id}; unless(defined $t){ print "missing $k $num\n"; next } $t=~s/\*\*//g;
    print $o "- [[1-SOURCES/Commentaries/$base#^$id|$num $t]]\n" } }
