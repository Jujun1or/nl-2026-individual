use strict; use warnings; use IO::Socket::INET;
my $server = IO::Socket::INET->new(LocalAddr=>'127.0.0.1',LocalPort=>5051,Listen=>5,Reuse=>1) or die $!;
my @plans = (["Разовый",0,120],["Пакет 10",10,800],["Безлимит",999,1500]);
print "Тарифный сервер слушает 127.0.0.1:5051\n";
while (my $client=$server->accept()) { $client->autoflush(1); my $line=<$client> // ''; chomp $line; my $visits=$line =~ /^\d+$/ ? $line : 0;
    my @costs=map { $_->[0].": ".($visits <= $_->[1] ? $visits*$_->[2] : ($_->[0] eq 'Безлимит' ? $_->[2] : $visits*$_->[2])) } @plans;
    my $best=$visits*120; my $label='Разовый'; if($visits*80<$best){$best=$visits*80;$label='Пакет 10';} if(1500<$best){$best=1500;$label='Безлимит';}
    print $client "Посещений: $visits. Выгодный тариф: $label, стоимость $best руб.\n"; close $client;
}
