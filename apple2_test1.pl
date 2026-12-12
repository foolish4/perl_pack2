use strict;
use warnings;
use Time::HiRes qw(sleep);

# okay i ran out of name
# try to run it! ;D

$| = 1;

my $SPEED = 5;

my $WIDTH = 40;
my $HEIGHT = 40;
my @screen;

sub clear_screen {
    for ( my $i = 0; $i < $HEIGHT; $i++ ) {
	for ( my $j = 0; $j < $WIDTH; $j++ ) {
	    $screen[ $i ][ $j ] = ' ';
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
	plot( 39, 0 );
	plot( 0, 39 );
	plot( 39, 39 );
	hlin( 0, 39, 20 );
	vlin( 0, 39, 20 );
	draw_screen;
	sleep( 1 / $SPEED );
    }
}
main;

