import java.net.{ServerSocket, Socket, InetAddress}
import java.io.{BufferedReader, InputStreamReader, PrintWriter}
import java.nio.charset.StandardCharsets.UTF_8
import scala.collection.mutable.ArrayBuffer

object Main {
  val port = 9102
  def reader(s: Socket) = new BufferedReader(new InputStreamReader(s.getInputStream, UTF_8))
  def writer(s: Socket) = new PrintWriter(new java.io.OutputStreamWriter(s.getOutputStream, UTF_8), true)
  def server(): Unit = {
    val history = ArrayBuffer.empty[String]
    val listener = new ServerSocket(port, 16, InetAddress.getByName("127.0.0.1"))
    println("Chat listening on " + port)
    while (true) {
      val s = listener.accept()
      try {
        val in = reader(s); val out = writer(s)
        val line = Option(in.readLine()).getOrElse("")
        if (line == "HISTORY") out.println(if (history.isEmpty) "EMPTY" else history.mkString(" | "))
        else if (line.startsWith("SEND ") && line.drop(5).contains(":")) {
          val msg = line.drop(5); history += msg
          if (history.size > 20) history.remove(0)
          out.println("OK")
        } else out.println("ERR command")
      } catch { case e: java.io.IOException => System.err.println(e.getMessage) }
      finally s.close()
    }
  }
  def client(command: String): Unit = {
    val s = new Socket("127.0.0.1", port)
    try { writer(s).println(command); println(reader(s).readLine()) } finally s.close()
  }
  def main(args: Array[String]): Unit = {
    if (args.headOption.contains("server")) server()
    else if (args.headOption.contains("client")) client(args.drop(1).mkString(" "))
    else println("server | client SEND Alice: hello | client HISTORY")
  }
}
