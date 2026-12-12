use strict;
use warnings;
use Time::HiRes qw(sleep);
use Term::ReadKey;

# still playable ;)

$|=1;

my $SCREEN_SPEED = 5;

my $BLANK = '·';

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

my @x = ( 0 ) x 100;
my @y = ( 0 ) x 100;
my @dx = ( 0 ) x 100;
my @dy = ( 0 ) x 100;
my $length = 1;
$x[ $length ] = 20;
$y[ $length ] = 12;
$dx[ $length ] = 0;
$dy[ $length ] = 0;

my $food_x = int( rand() * $WIDTH );
my $food_y = int( rand() * $HEIGHT );

my $score = 0;

sub draw_game {
    put_character( '▶', $food_x, $food_y );

    for ( my $i = 1; $i <= $length; $i++ ) {
	put_character( '■', $x[ $i ], $y[ $i ] );
    }

    print( "PRESS W, A, S, D TO MOVE\n" );
    print( "SCORE ${score}\n" );
}

sub logic_game {
    my $key = read_key;
    if ( defined( $key ) ) {
	if ( $key eq 'd' ) { $dx[ $length ] = 1; $dy[ $length ] = 0; }
	elsif ( $key eq 'a' ) { $dx[ $length ] = -1; $dy[ $length ] = 0; }
	elsif ( $key eq 's' ) { $dx[ $length ] = 0; $dy[ $length ] = 1; }
	elsif ( $key eq 'w' ) { $dx[ $length ] = 0; $dy[ $length ] = -1;  }
	elsif ( $key eq 'q' ) { print( "GOODBYE!\n" ); print( "\e[?25h" ); exit( 0 ); }
    }

    for ( my $i = 1; $i < $length; $i++ ) {
	$x[ $i ] = $x[ $i + 1 ];
	$y[ $i ] = $y[ $i + 1 ];
	$dx[ $i ] = $dx[ $i + 1 ];
	$dy[ $i ] = $dy[ $i + 1 ];
    }

    $x[ $length ] = ( $x[ $length ] + $dx[ $length ] ) % $WIDTH;
    $y[ $length ] = ( $y[ $length ] + $dy[ $length ] ) % $HEIGHT;

    if ( $x[ $length ] == $food_x && $y[ $length ] == $food_y ) {
	$length++;
	$x[ $length ] = $x[ $length - 1 ];
	$y[ $length ] = $y[ $length - 1 ];
	$dx[ $length ] = $dx[ $length - 1 ];
	$dy[ $length ] = $dy[ $length - 1 ];

	$food_x = int( rand() * $WIDTH );
	$food_y = int( rand() * $HEIGHT );

	$score++;
    }
}

sub main {
    clear_screen;

    print( "\e[?25l" ); 
    
    for ( ;; ) {
	system( "clear" );

	clear_screen;
	draw_game;
	draw_screen;

	logic_game;
	
	sleep( 1 / $SCREEN_SPEED );
    }

    print( "\e[?25h" );
}

main;
