use strict;
use warnings;
use Time::HiRes qw( sleep );

# awesome line animation!

$| = 1;

my $SPEED = 40;

my $WIDTH = 280;
my $HEIGHT = 160;
my @screen;

sub clear_screen {
	for ( my $i = 0; $i < $HEIGHT; $i++ ) {
		for ( my $j = 0; $j < $WIDTH; $j++ ) {
			$screen[ $i ][ $j ] = ' ';
		}
	}
}

sub print_screen {
	my $buffer = "\e[H";

	for ( my $i = 0; $i < $HEIGHT; $i++ ) {
		for ( my $j = 0; $j < $WIDTH; $j++ ) {
			$buffer .= $screen[ $i ][ $j ];
		}
		$buffer .= "\n";
	}

	print( $buffer );
}

sub plot {
	my ( $x, $y ) = @_;
	$screen[ $y ][ $x ] = '#';
}

sub hplot {
	my ( $x0, $y0, $x1, $y1 ) = @_;
	
	my $dx = abs( $x1 - $x0 );
	my $dy = abs( $y1 - $y0 ) * ( -1 );
	my $sx = ( $x1 > $x0 ) ? 1 : -1;
	my $sy = ( $y1 > $y0 ) ? 1 : -1;

	my $err = $dx + $dy;

	while ( 1 ) {
		plot( $x0, $y0 );
		if ( $x0 == $x1 && $y0 == $y1 ) {
			last;
		}
		my $e2 = $err * 2;
		if ( $e2 >= $dy ) {
			$err += $dy;
			$x0 += $sx;
		}
		if ( $e2 <= $dx ) {
			$err += $dx;
			$y0 += $sy;
		}
	}
}

my $x = 0;

sub main {
	system( "clear" );
	clear_screen;
	
	while ( 1 ) {
		while ( $x <= $WIDTH - 1 ) {
			hplot( $x, 0, $WIDTH - 1 - $x, $HEIGHT - 1 );
			print_screen;
			$x += 2; #try changing the step :)
		}
		
		sleep( 1 / $SPEED );
	}
}

main;
