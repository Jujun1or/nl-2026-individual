import java.net.Socket

def from = args.length > 0 ? args[0] : 'A'
def to = args.length > 1 ? args[1] : 'C'

Socket socket = new Socket('127.0.0.1', 5052)
socket.withCloseable {
    def writer = socket.getOutputStream().newWriter('UTF-8')
    writer.write("${from}|${to}\n")
    writer.flush()

    socket.getInputStream().newReader('UTF-8').eachLine { line ->
        println line
    }
}
