import java.net.ServerSocket

def routes = [
    [name: 'R1', stops: ['A', 'B', 'C'], time: '08:10'],
    [name: 'R2', stops: ['A', 'D', 'C'], time: '08:30'],
    [name: 'R3', stops: ['B', 'C'], time: '09:00']
]

def server = new ServerSocket(5052, 10, InetAddress.getByName('0.0.0.0'))
println 'Сервер расписания слушает порт 5052'

while (true) {
    def socket = server.accept()
    socket.withCloseable {
        def request = socket.getInputStream().newReader('UTF-8').readLine()
        def writer = socket.getOutputStream().newWriter('UTF-8')
        def stops = request?.split('\\|', -1)

        if (stops == null || stops.length != 2 || stops.any { it.isBlank() }) {
            writer.write('Ошибка: отправьте остановки в формате ОТКУДА|КУДА\n')
        } else {
            def from = stops[0].trim()
            def to = stops[1].trim()
            def matches = routes.findAll { route ->
                def fromIndex = route.stops.indexOf(from)
                def toIndex = route.stops.indexOf(to)
                fromIndex >= 0 && toIndex > fromIndex
            }

            if (matches.isEmpty()) {
                writer.write("Для маршрута ${from} → ${to} рейсов не найдено.\n")
            } else {
                matches.each { route ->
                    writer.write("${route.name}: ${from} → ${to}, отправление ${route.time}\n")
                }
            }
        }
        writer.flush()
    }
}
