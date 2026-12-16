import java.net.ServerSocket
import java.net.Socket
import java.net.InetAddress

final int port = 9103
if (args && args[0] == 'server') {
    def notes = [:]
    def storage = new File('notes.tsv')
    if (storage.exists()) storage.eachLine('UTF-8') { line ->
        def pair = line.split('\t', 2)
        if (pair.size() == 2) notes[pair[0]] = pair[1]
    }
    def listener = new ServerSocket(port, 16, InetAddress.getByName('127.0.0.1'))
    println "Notes listening on $port"
    while (true) {
        Socket s = listener.accept()
        try {
            def input = s.getInputStream().newReader('UTF-8')
            def out = new PrintWriter(new OutputStreamWriter(s.getOutputStream(), 'UTF-8'), true)
            def p = (input.readLine() ?: '').split(' ', 3)
            def response = 'ERR command'
            if (p.size() == 3 && p[0] == 'PUT' && p[1] ==~ /[A-Za-z0-9_-]+/ && !p[2].contains('\t')) {
                notes[p[1]] = p[2]
                storage.withWriter('UTF-8') { w -> notes.each { k,v -> w.writeLine("${k}\t${v}") } }
                response = 'OK'
            } else if (p.size() == 2 && p[0] == 'GET') {
                response = notes.containsKey(p[1]) ? "OK ${notes[p[1]]}" : 'ERR missing'
            } else if (p.size() == 1 && p[0] == 'LIST') {
                response = 'OK ' + notes.keySet().sort().join(',')
            }
            out.println(response)
        } catch (IOException e) { System.err.println(e.message) }
        finally { s.close() }
    }
} else if (args && args[0] == 'client') {
    new Socket('127.0.0.1', port).withCloseable { s ->
        def out = new PrintWriter(new OutputStreamWriter(s.getOutputStream(), 'UTF-8'), true)
        out.println(args.drop(1).join(' '))
        println s.getInputStream().newReader('UTF-8').readLine()
    }
} else println 'server | client PUT id text | client GET id | client LIST'
