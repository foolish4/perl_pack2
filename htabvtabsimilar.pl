use strict;
use warnings;
use Time::HiRes qw(sleep);

# similar to AppleSoft BASIC HTAB and VTAB

$|=1;

sub main {
	my $x=0;
	my $y=0;
	
	while (1) {
		system "clear";
		print "\033[${x};${y}H";
		print "S";
		
		$x++;
		$y++;
		
		sleep(1/8);
	}
}

main;
