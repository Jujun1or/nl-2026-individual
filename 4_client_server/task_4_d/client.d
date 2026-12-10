import std.stdio;
import std.socket;

void main(string[] args)
{
    const page = args.length > 1 ? args[1] : "1";
    const pageSize = args.length > 2 ? args[2] : "2";

    auto socket = new TcpSocket();
    socket.connect(new InternetAddress("127.0.0.1", 5054));
    scope (exit)
        socket.close();

    const request = page ~ " " ~ pageSize ~ "\n";
    socket.send(request);

    char[1024] buffer;
    const received = socket.receive(buffer[]);
    if (received > 0)
    {
        write(buffer[0 .. received]);
    }
}
