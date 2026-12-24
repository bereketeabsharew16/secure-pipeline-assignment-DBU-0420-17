// Deliberately unsafe: request input reaches a shell (for Semgrep to catch)
const http = require("http");
const { exec } = require("child_process");

function ping(host) {
  exec("ping -c 1 " + host);
}

http.createServer((req, res) => {
  ping(new URL(req.url, "http://localhost").searchParams.get("host"));
  res.end("ok");
}).listen(3000);
