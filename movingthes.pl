#!/usr/bin/env perl

# the 'S' character is moving!

use strict;
use warnings;
use Term::ReadKey;
use Time::HiRes qw(sleep);

my ($height,$width)=(24,40);
my @screen;
for my $i (0..$height-1) {
	for my $j (0..$width-1) {
		$screen[$i][$j]=' ';
	}	
}

my $x=20;
my $y=12;

sub main {
	for (;;) {
		home();
		
		clearxy($x,$y);

		$x=($x+1)%$width;
		$y=($y+1)%$height;


		plotxysym($x,$y,'S');
		drawscreen();
		
		sleep(1/2);
	}
}
main();

sub home {
	system "clear";
}

sub drawscreen {
	for my $i (0..$height-1) {
		for my $j (0..$width-1) {
			print $screen[$i][$j];
		}
		print "\n";
	}
}

sub plotxysym {
	my ($x,$y,$sym)=@_;
	$screen[$y][$x]=$sym;
}

sub clearxy {
	my ($x,$y)=@_;
	$screen[$y][$x]=' ';
}

sub keypress {
	ReadMode("cbreak");
	my $value=ReadKey(0);
	ReadMode("normal");
	return $value;
}
