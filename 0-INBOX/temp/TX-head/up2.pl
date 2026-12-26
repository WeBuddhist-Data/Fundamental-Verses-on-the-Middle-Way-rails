use strict; use warnings; use utf8;
my $H=do { local $/; open my $h,'<:utf8','head3.pl' or die; <$h> };
# P5: a division marker followed by the FIRST CHILD title belongs to this node
my $p5=<<'X';
    if($i<$#n && index($n[$i+1]{num},"$x->{num}.")==0){ my $ct=$n[$i+1]{t}; for my $w (sort {length $b<=>length $a} @ord) { if(index($ct,$w)==0){ $ct=substr($ct,length $w); $ct=~s{^[་༌]}{}; last } }
      $ct=~s/[།\s་༌]+$//; my @cs=split /[་༌]+/,$ct; if(@cs){ my $c=rx(join '་',@cs[0..($#cs<2?$#cs:2)]); my $head=$o?rx($o):'(?!)';
        push @tries,['P5',6,qr/(?:$head|འདི|དེ)$T?ལ(?:འང|$T(?:ཡང|འང))?(?:$T[^།]{0,30})?།[\s།]{0,4}(?:(?:དང་པོ)$T)?$c/] } }
    my %c;
X
$H=~s/^    my %c;\n/$p5/m or die 1;
# manual positions
$H=~s/my \@states; my \$nextptr;/my \@states; my %fix; if(open my \$fh,'<:utf8',"0-INBOX\/temp\/TX-head\/fix-\$k.tsv"){ while(<\$fh>){ chomp; s\/\\r\/\/; my(\$num,\$l,\$anc)=split \/\\t\/; next unless defined \$anc && \$l=~\/^\\d+\$\/; my \$s=\$lnstart[\$l-1]; my \$j=index(\$C,\$anc,\$s); if(\$j>=0 && \$j<(\$lnstart[\$l]\/\/length \$C)){ \$fix{\$num}=\$j } else { print "  anchor not found \$num L\$l\\n" } } } print "manual=",scalar(keys %fix),"\\n";/ or die 2;
$H=~s/my %st;\n    if\(!\$i\)/if(exists \$fix{\$x->{num}}){ %c=(\$fix{\$x->{num}}=>[20,'manual']) }\n    my %st;\n    if(!\$i)/ or die 3;
$H=~s/for my \$q \(\@pp\) \{ my \$v=/for my \$q (exists \$fix{\$x->{num}}?():\@pp) { my \$v=/ or die 4;
# a manual position that would break the order is reported, not forced
$H=~s/# keep the state set small/if(!%st){ print "  order conflict \$x->{num}\\n"; for my \$q (keys %{\$states[\$i-1]}){ \$st{\$q}={v=>\$states[\$i-1]{\$q}{v}-6,how=>'conflict',prev=>\$q} } }\n    # keep the state set small/ or die 5;
open my $o,'>:utf8','head4.pl' or die; print $o $H;
