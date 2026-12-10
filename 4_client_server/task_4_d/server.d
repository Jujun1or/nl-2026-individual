import std.stdio, std.socket, std.string, std.conv, std.algorithm, std.format;
void main() {
    auto listener = new TcpSocket(); listener.bind(new InternetAddress("127.0.0.1", 5054)); listener.listen(10);
    writeln("Каталог слушает 127.0.0.1:5054");
    immutable string[] items = ["1|Чай|120", "2|Кофе|250", "3|Сахар|80", "4|Какао|190"];
    while (true) { auto client = listener.accept(); scope(exit) client.close(); char[128] buf; auto n=client.receive(buf[]); if(n<=0) continue;
      auto req=to!string(buf[0..n]).strip.split(); if(req.length<2) { client.send("Формат: страница размер\n"); continue; }
      auto page=to!int(req[0]); auto size=to!int(req[1]); if(page<1||size<1) {client.send("Параметры должны быть положительными\n");continue;}
      auto start=(page-1)*size; auto end=min(start+size,cast(int)items.length); string response;
      foreach(i;start..end) response~=items[i]~"\n";
      response~=format("Всего товаров: %d; страница %d из %d\n",items.length,page,(items.length+size-1)/size); client.send(response);
    }
}
