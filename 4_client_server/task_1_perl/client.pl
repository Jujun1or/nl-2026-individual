use strict; use warnings; use IO::Socket::INET;
my $visits=shift // 12;
my $s=IO::Socket::INET->new(PeerAddr=>'127.0.0.1',PeerPort=>5051,Proto=>'tcp') or die "Запустите сервер: $!";
print $s "$visits\n"; print while <$s>;
