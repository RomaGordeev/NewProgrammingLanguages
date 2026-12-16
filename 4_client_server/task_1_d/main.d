import std.socket, std.stdio, std.string, std.conv, std.array;
string readLine(Socket s) {
    char[1] b; string r;
    while (true) {
        auto n = s.receive(b[]);
        if (n <= 0) return r;
        if (b[0] == '\n') return r;
        if (r.length >= 4096) throw new Exception("line too long");
        r ~= b[0];
    }
}
void sendLine(Socket s, string text) {
    auto data = text ~ "\n";
    while (data.length) {
        auto n = s.send(data);
        if (n <= 0) throw new Exception("send failed");
        data = data[n..$];
    }
}
string calculate(string request) {
    auto p = request.split();
    if (p.length != 3) return "ERR syntax";
    try {
        double a = to!double(p[1]), b = to!double(p[2]), c;
        switch (p[0]) {
            case "ADD": c=a+b; break;
            case "SUB": c=a-b; break;
            case "MUL": c=a*b; break;
            case "DIV": if (b==0) return "ERR division by zero"; c=a/b; break;
            default: return "ERR operator";
        }
        return "OK " ~ to!string(c);
    } catch (Exception e) { return "ERR number"; }
}
void main(string[] args) {
    if (args.length > 1 && args[1] == "server") {
        auto listener = new TcpSocket();
        listener.setOption(SocketOptionLevel.SOCKET, SocketOption.REUSEADDR, true);
        listener.bind(new InternetAddress("127.0.0.1", 9101)); listener.listen(8);
        writeln("Calculator listening on 9101");
        while (true) {
            auto client = listener.accept();
            try { sendLine(client, calculate(readLine(client))); }
            catch (Exception e) { stderr.writeln(e.msg); }
            finally { client.close(); }
        }
    } else if (args.length == 5 && args[1] == "client") {
        auto s = new TcpSocket(); scope(exit) s.close();
        s.connect(new InternetAddress("127.0.0.1",9101));
        sendLine(s,args[2..$].join(" ")); writeln(readLine(s));
    } else writeln("server | client ADD 7 5");
}
