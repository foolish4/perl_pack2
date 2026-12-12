use strict;
use warnings;
use Time::HiRes qw(sleep);

# high resolution graphics haha!
# so, newer approach to draw_screen

$| = 1;

my $SPEED = 5;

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
sub draw_screen {
    my $buf = "";
    
    for ( my $i = 0; $i < $HEIGHT; $i++ ) {
	for ( my $j = 0; $j < $WIDTH; $j++ ) {
	    $buf = $buf . $screen[ $i ][ $j ];
	}
	$buf = $buf . "\n";
    }

    print( $buf );
}

sub plot {
    my ( $x, $y ) = @_;
    $screen[ $y ][ $x ] = '◼';
}
sub hlin {
    my ( $x0, $x1, $y ) = @_;
    for ( my $i = $x0; $i <= $x1; $i++ ) {
	plot( $i, $y );
    }
}
sub vlin {
    my ( $y0, $y1, $x ) = @_;
    for ( my $i = $y0; $i <= $y1; $i++ ) {
	plot( $x, $i );
    }
}

sub main {
    clear_screen;
    for ( ;; ) {
	system( "clear" );
	clear_screen;
	plot( 0, 0 );
	plot( $WIDTH - 1, 0 );
	plot( 0, $HEIGHT - 1 );
	plot( $WIDTH - 1, $HEIGHT - 1 );
	hlin( 0, $WIDTH - 1, $HEIGHT / 2 );
	vlin( 0, $HEIGHT - 1, $WIDTH / 2 );
	draw_screen;
	sleep( 1 / $SPEED );
    }
}
main;

