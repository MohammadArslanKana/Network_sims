Class Real

Real instproc init {a} {
    $self instvar value_
    set value_ $a
}

Real instproc sum {x} {
    $self instvar value_
    set op "$value_ + [$x set value_]=\t"
    set value_ [expr $value_ + [$x set value_]]
    puts "$op $value_"
}

Real instproc divide {x} {
    $self instvar value_
    set op "$value_ / [$x set value_]=\t"
    set value_ [expr $value_ / [$x set value_]]
    puts "$op $value_"
}

# Derived class
Class Integer -superclass Real

Integer instproc divide {x} {
    $self instvar value_
    set op "$value_ / [$x set value_]=\t"
    set d [expr $value_ / [$x set value_]]
    set value_ [expr round($d)]
    puts "$op $value_ (rounded)"
}

# Creating objects
set A [new Real 12.3]
set B [new Real 0.5]

$A sum $B
$A divide $B

set IntA [new Integer 12]
set IntB [new Integer 5]

$IntA divide $IntB
$IntA sum $IntB

