# Procedure to check if a number is prime
proc is_prime {m} {
if { $m <= 1 } {
return 0
}
for {set i 2} {$i <= [expr {sqrt($m)}]} {incr i} {
if { [expr {$m % $i}] == 0 } {
return 0
}
}
return 1
}

# Input upper limit
set j 20

# Find and count primes
set count 0
puts "Prime numbers up to $j are:"
for {set num 2} {$num <= $j} {incr num} {
if { [is_prime $num] } {
puts -nonewline "$num "
incr count
}
}
puts "\nTotal primes found: $count"
