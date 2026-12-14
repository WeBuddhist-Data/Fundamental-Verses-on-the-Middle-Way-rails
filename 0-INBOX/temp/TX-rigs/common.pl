use strict; use warnings; use utf8; use open qw(:std :utf8);
binmode STDOUT,':utf8';
our $D='0-INBOX/temp/TX-rigs';
sub slurp { my ($f)=@_; my $p=$f; utf8::encode($p) if utf8::is_utf8($p); open my $h,'<:raw',$p or die "open $p: $!"; local $/; my $t=<$h>; close $h; utf8::decode($t); $t }
sub find1 { my ($pat)=@_; my @g=glob($pat); die "glob $pat: @g" unless @g==1; my $p=$g[0]; utf8::decode($p); $p }
our $SRC=find1('1-SOURCES/Commentaries/*'."\xe0\xbd\xa2\xe0\xbd\xb2\xe0\xbd\x82\xe0\xbd\xa6\xe0\xbc\x8b\xe0\xbd\x94\xe0\xbd\xa0\xe0\xbd\xb2\xe0\xbc\x8b\xe0\xbd\xa2".'*.md');
our $ROOT=do { no utf8; find1("1-SOURCES/Text/\xe0\xbd\x91\xe0\xbd\x96\xe0\xbd\xb4*.md") };
our $A=slurp($SRC); our $R=slurp($ROOT);
our @L=split(/\r?\n/,$A,-1);
our (%blocks,@keys,%txt,%stan,@stans);
for my $b (split(/\r?\n[ \t]*\r?\n/,$R)) {
  $b=~s/^\s+|\s+$//g;
  next unless $b=~/\^([0-9ab]+-[0-9a-z]+)$/; my $sid=$1;
  my @ls=grep { !/^#/ } split(/\r?\n/,$b); s/(?:[ \t]*\^[\w-]+)+[ \t]*$// for @ls;
  $blocks{$sid}=[@ls];
  if ($sid=~/^([1-9]\d*)-([1-9]\d*)$/) { my ($c,$s)=($1,$2); my $k=0;
    for my $l (@ls) { $k++; my $key="$c.$s.$k"; push @keys,$key; $txt{$key}=$l; push @stans,$sid unless $stan{$sid}; push @{$stan{$sid}},$key; } }
}
1;
