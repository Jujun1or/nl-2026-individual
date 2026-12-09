import scala.concurrent.{Await, ExecutionContext, Future}
import scala.concurrent.duration.Duration

object Main {
  implicit val ec: ExecutionContext = ExecutionContext.global
  case class Point(x: Double, y: Double, mass: Double)
  case class Center(x: Double, y: Double)

  def center(points: Seq[Point]): Future[Center] = {
    val parts = points.grouped(math.max(1, (points.size + 3) / 4)).toSeq
    val partials = Future.sequence(parts.map { part => Future {
      (part.map(p => p.x * p.mass).sum, part.map(p => p.y * p.mass).sum, part.map(_.mass).sum)
    }})
    partials.map { values =>
      val (sx, sy, sm) = values.foldLeft((0.0, 0.0, 0.0)) { case ((ax, ay, am), (x, y, m)) => (ax+x, ay+y, am+m) }
      require(sm > 0, "Суммарная масса должна быть положительной")
      Center(sx / sm, sy / sm)
    }
  }

  def main(args: Array[String]): Unit = {
    val samples = Seq(
      Seq(Point(0, 0, 2), Point(4, 0, 1), Point(0, 3, 3)),
      Seq(Point(-2, 1, 2), Point(2, 1, 2), Point(0, 5, 4)),
      Seq(Point(1, 1, 1), Point(5, 1, 3), Point(3, 5, 2))
    )
    val results = Await.result(Future.sequence(samples.map(center)), Duration.Inf)
    results.zipWithIndex.foreach { case (c, i) => println(f"Набор ${i+1}: центр масс (${c.x}%.2f, ${c.y}%.2f)") }
  }
}
