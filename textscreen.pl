use strict;
use warnings;
use Time::HiRes qw(sleep);

# i am very bad at naming, sorry!
# this is inspired by AppleSoft BASIC!
# totally in the terminal, with no 3rd party library!

$|=1;

my $BLANK = ' ';
my $BLOCK = '◼';

my $WIDTH = 40;
my $HEIGHT = 24;
my @screen = map( { [ (' ') x $WIDTH ] } 0..$HEIGHT-1 );

my $FPS = 5;

sub clear_screen {
	for ( my $i = 0; $i < $HEIGHT; $i++ ) {
		for ( my $j = 0; $j < $WIDTH; $j++ ) {
			$screen[ $i ][ $j ] = $BLANK;
		}
	}
}

sub draw_screen {
	for ( my $i = 0; $i < $HEIGHT; $i++ ) {
		for ( my $j = 0; $j < $WIDTH; $j++ ) {
			print( $screen[ $i ][ $j ] );
		}
		print( "\n" );
	}
}

sub put_character {
	my ( $character, $x, $y ) = @_;
	$screen[ $y ][ $x ] = $character;
}

sub plot {
	my ( $x, $y ) = @_;
	put_character( $BLOCK, $x, $y )
}

sub put_horizontal_line {
	my ( $x0, $x1, $y ) = @_;
	for ( my $i = $x0; $i <= $x1; $i++ ) {
		put_character( $BLOCK, $i, $y );
	}
}

sub put_vertical_line {
	my ( $y0, $y1, $x ) = @_;
	for ( my $i = $y0; $i <= $y1; $i++ ) {
		put_character( $BLOCK, $x, $i );
	}
}

my $x=20;
my $y=12;

sub screen_update {
	$x = ( $x + 1 ) % $WIDTH;
	$y = ( $y + 1 ) % $HEIGHT;
}

sub screen_draw {
	put_character( 'S', $x, $y );
	put_horizontal_line( 0, 39, 0 );
	put_vertical_line( 0, 23, 0 );
	plot( 20, 20 );
}

sub screen_debug {
	print( "x=${x},y=${y}\n" );
}

sub main {
	for ( ;; ) {
		system("clear");
		clear_screen;

		screen_update;
		screen_draw;

		draw_screen;

		screen_debug;

		sleep(1/$FPS);
	}
}

main;
