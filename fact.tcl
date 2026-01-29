if { $argc != 1 } {
    puts "Usage: ns factorial.tcl <number>"
    exit 1
} else {
    set f [lindex $argv 0]
}

proc fact {x} {
    set res 1
    for {set i $x} {$i > 1} {incr i -1} {
        set res [expr {$res * $i}]
    }
    return $res
}

set k [fact $f]
puts "Factorial of $f is $k"
