import java.io.File

fun main(args: Array<String>) {
    val input = File(args.getOrElse(0) { "3_io/task_3_kotlin/journal.txt" })
    val output = File(args.getOrElse(1) { "3_io/task_3_kotlin/report.txt" })
    val previous = mutableMapOf<String,String>()
    val violations = mutableListOf<String>()
    input.readLines().forEachIndexed { index, line ->
        if (line.isBlank() || line.startsWith("#")) return@forEachIndexed
        val parts = line.split("|", limit=2)
        if (parts.size != 2) return@forEachIndexed
        val time = parts[0]; val source = parts[1]
        val old = previous[source]
        if (old != null && time < old) violations += "Строка ${index+1}, источник $source: $time раньше $old"
        previous[source] = time
    }
    val text = if (violations.isEmpty()) "Нарушений хронологии нет.\n" else violations.joinToString("\n", postfix="\n")
    print(text); output.writeText(text)
}
