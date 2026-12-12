use strict;
use warnings;
use Time::HiRes qw(sleep);
use Term::ReadKey;

# i don't understand why the code looks so weird, i code in vanilla emacs
# anyways, HUGE HAPPINESS RIGHT NOW!
# we can draw a spiral!!

$|=1;

my $SCREEN_SPEED = 20;

my $BLANK = ' ';

my $WIDTH = 40;
my $HEIGHT = 24;
my @screen;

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
	    print($screen[ $i ][ $j ]);
	}
	print("\n");
    }
}

sub put_character {
    my ( $character, $x, $y ) = @_;
    $screen[ $y ][ $x ] = $character;
}

sub read_key {
    ReadMode( "cbreak" );
    my $key = ReadKey( -1 );
    ReadMode( "normal" );
    return $key;
}

my $x = 20;
my $y = 12;
my $dx = 0;
my $dy = 0;

sub draw_game {
    put_character( 'S', $x, $y );
    print( "PRESS W, A, S, D TO MOVE!!\n" );
}

sub logic_game {
    my $key = read_key;
    if ( defined( $key ) ) {
	if ( $key eq 'd' ) { $dx = 1; $dy = 0; }
	elsif ( $key eq 'a' ) { $dx = -1; $dy = 0; }
	elsif ( $key eq 's' ) { $dx = 0; $dy = 1; }
	elsif ( $key eq 'w' ) { $dx = 0; $dy = -1;  }
    }
    
    $x += $dx;
    $y += $dy;
}

sub main {
    clear_screen;
    
    for ( ;; ) {
	system( "clear" );

	#clear_screen;
	draw_game;
	draw_screen;

	logic_game;
	
	sleep( 1 / $SCREEN_SPEED );
    }
}

main;
