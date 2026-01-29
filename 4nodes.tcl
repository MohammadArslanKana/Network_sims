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
set n2 [$ns node]
set n3 [$ns node]

$ns duplex-link $n0 $n1 1Mb 10ms DropTail
$ns duplex-link $n1 $n2 1Mb 10ms DropTail
$ns duplex-link $n2 $n3 1Mb 10ms DropTail


#tcp between n0 n1
set tcp [new Agent/TCP]
$ns attach-agent $n0 $tcp
set sink [new Agent/TCPSink]
$ns attach-agent $n1 $sink

$ns connect $tcp $sink

$tcp set fid 1
$tcp set packetsize 552

set ftp [new Application/FTP]
$ftp attach-agent $tcp

#udp between n2 n3
set udp [new Agent/UDP]
$ns attach-agent $n2 $udp

set null [new Agent/Null]
$ns attach-agent $n3 $null

set cbr [new Application/Traffic/CBR]
$cbr set packetsize 500
$cbr set interval 0.005
$cbr attach-agent $udp

$ns connect $udp $null

#tcp between n0 and n3
set tcp [new Agent/TCP]
$ns attach-agent $n0 $tcp
set sink [new Agent/TCPSink]
$ns attach-agent $n3 $sink

$ns connect $tcp $sink

$tcp set fid 1
$tcp set packetsize 552

set ftp [new Application/FTP]
$ftp attach-agent $tcp



$ns at 1.0 "$ftp start"
$ns at 5.0 "$ftp stop"

$ns at 0.5 "$cbr start"
$ns at 4.5 "$cbr stop"


$ns at 5.5 "finish"
$ns run
