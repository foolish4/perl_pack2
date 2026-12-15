use strict;
use warnings;

#this is awesome!

$| = 1;

sub string_color {
    my ( $string, $r, $g, $b ) = @_; 
    return "\033[38;2;${r};${g};${b}m${string}\033[0m";
}

sub main {
    my $text = string_color( "Hello, World!", 255, 0, 0 );
    my $character = string_color( '@', 0, 255, 0 );
    print( "$text\n" );
    print( "$character\n" );
}

main;
