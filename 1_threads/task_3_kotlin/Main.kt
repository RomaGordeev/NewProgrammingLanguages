import java.util.concurrent.Executors
import java.util.concurrent.Callable
import kotlin.system.measureNanoTime

const val WIDTH = 480
const val HEIGHT = 320
const val MAX_ITER = 150

// Count iterations before |z| > 2, starting with z = 0.
fun escapeIterations(cx: Double, cy: Double): Int {
    var x = 0.0
    var y = 0.0
    var count = 0
    while (count < MAX_ITER && x*x + y*y <= 4.0) {
        val nextX = x*x - y*y + cx
        y = 2*x*y + cy
        x = nextX
        count++
    }
    return count
}
fun computeRows(result: Array<IntArray>, start: Int, end: Int) {
    for (row in start until end) {
        val cy = -1.2 + 2.4 * row / (HEIGHT-1)
        for (col in 0 until WIDTH) {
            val cx = -2.0 + 3.0 * col / (WIDTH-1)
            result[row][col] = escapeIterations(cx, cy)
        }
    }
}
fun main() {
    val serial = Array(HEIGHT) { IntArray(WIDTH) }
    val parallel = Array(HEIGHT) { IntArray(WIDTH) }
    val t1 = measureNanoTime { computeRows(serial, 0, HEIGHT) }
    val pool = Executors.newFixedThreadPool(4)
    val t2 = measureNanoTime {
        try {
            val jobs = (0 until 4).map { w ->
                Callable { computeRows(parallel, w*HEIGHT/4, (w+1)*HEIGHT/4) }
            }
            pool.invokeAll(jobs).forEach { it.get() }
        } finally { pool.shutdown() }
    }
    check(serial.indices.all { serial[it].contentEquals(parallel[it]) })
    val checksum = serial.fold(0L) { total, row -> total + row.sum() }
    println("equal=true checksum=$checksum")
    println("serial_ms=${t1/1e6} parallel_ms=${t2/1e6}")
    // A small console preview: '#' denotes a point still bounded at MAX_ITER.
    for (row in 0 until HEIGHT step 16) {
        println((0 until WIDTH step 8).map { col -> if (parallel[row][col] == MAX_ITER) '#' else '.' }.joinToString(""))
    }
}
