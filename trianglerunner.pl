use strict;
use warnings;
use Time::HiRes qw(sleep);

my $dot='·';
my $player='▷';

my $line_width=40;
my @line;
for (0..$line_width-1) {
	$line[$_]=$dot;
}

sub main {
	my $x=0;
	my $prev_x=$x;
	
	while (1) {
		system "clear";
		
		# setting positions
		$line[$prev_x]=$dot;
		$line[$x]=$player;
		
		# store to previous
		$prev_x=$x;
		
		# logic
		$x=($x+1)%($line_width);

		# drawing everything
		print "RUNNER MAN\n";
		print "[START]";
		for (0..scalar(@line)-1) {
			print $line[$_];
		}
		print "[END]";
		print "\n";
		
		sleep(1/5);
	}
}

main;
