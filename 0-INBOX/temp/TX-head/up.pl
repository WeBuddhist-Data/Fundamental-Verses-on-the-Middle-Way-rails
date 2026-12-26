use strict; use warnings; use utf8;
my $H=do { local $/; open my $h,'<:utf8','head2.pl' or die; <$h> };
$H=~s/my \$m=\$lnend-1\+3;/my \$m=\$lnend-1+(\$k eq 'thad'?16:3);/ or die 1;
$H=~s/push \@tries,\['P1',4,qr\/\$or\$T\?\(\?:ནི\|ལ\)\(\?:\$T\|\[།\\s\]\)\/\]; \}/push \@tries,['P1',4,qr\/\$or\$T?(?:ནི|ལ)(?:\$T|[།\\s])\/]; push \@tries,['P1b',3,qr\/\$or\$T(?:(?![།༎]).){0,90}?\$T(?:ནི|ལ)(?=[་༌།])\/s]; }/ or die 2;
$H=~s/push \@tries,\['P3',2\.5,qr\/\@\{\[rx\(\$short\)\]\}\/\] if \@syl>1;/if(\@syl>1){ my \$full=rx(\$core); push \@tries,['P4',4.5,qr\/\$full\$T?(?:ནི|ལ)(?=[་༌།\\s])\/]; push \@tries,['P3',2,qr\/\@{[rx(\$short)]}\/] }/ or die 3;
$H=~s/my \$v=\$sc-0\.6\*\$off;/my \$v=\$sc-(\$k eq 'thad'?0.08:0.6)*\$off; if(\$how eq 'P3'){ my \$after=substr(\$C,\$at,90); \$v=0.8 if \$after=~\/^(?:(?!ནི[་༌།]|ལ[་༌།]).)*?(?:དང[་༌]?།|འོ། །)\/s }/ or die 4;
open my $o,'>:utf8','head3.pl' or die; print $o $H;
