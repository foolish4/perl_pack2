#!/usr/bin/env perl

use strict;
use warnings;
use Tk;

my ($WIDTH,$HEIGHT)=(800,600);

my $window=MainWindow->new;
$window->title("My window!!");
$window->geometry("${WIDTH}x${HEIGHT}");
$window->resizable(0,0);

my $canvas=$window->Canvas(-width=>$WIDTH,-height=>$HEIGHT)->pack();
$canvas->createRectangle(0,0,$WIDTH,$HEIGHT,-fill=>"#181818",-outline=>undef);

my $game_loop=$window->repeat(int(1000/60),\&game_step);

my ($x,$y)=(100,100);
my ($vx,$vy)=(3,3);
my $rect_id=$canvas->createRectangle($x,$y,$x+100,$y+100,-fill=>"red",-outline=>undef);

MainLoop();

sub game_step {
	$x+=$vx;
	$y+=$vy;
	
	if ($x<0 || $x>$WIDTH-100) {
		$vx*=-1;
	}
	if ($y<0 || $y>$HEIGHT-100) {
		$vy*=-1;
	}
	
	$canvas->coords($rect_id,$x,$y,$x+100,$y+100);
}
