set ns [new Simulator]
set nf [open out.nam w]
$ns namtrace-all $nf

proc finish {} {
global ns nf
$ns flush-trace
close $nf

exec nam out.nam &
exit 0
}

set n0 [$ns node]
set n1 [$ns node]

$ns duplex-link $n0 $n1 1Mb 10ms DropTail

set tcp [new Agent/TCP]
$ns attach-agent $n0 $tcp

set sink [new Agent/TCPSink]
$ns attach-agent $n1 $sink

$ns connect $tcp $sink

$tcp set fid 1
$tcp set packetsize 552


set ftp [new Application/FTP]
$ftp attach-agent $tcp


$ns at 1.0 "$ftp start"
$ns at 5.0 "$ftp stop"

$ns at 5.5 "finish"
$ns run
