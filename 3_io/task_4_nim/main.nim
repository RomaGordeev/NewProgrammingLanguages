import std/[os, strutils]
type Contact = tuple[name, phone: string]
let path = if paramCount() > 0: paramStr(1) else: "contacts.tsv"
var contacts: seq[Contact] = @[]
if fileExists(path):
  for line in lines(path):
    let parts = line.split('\t')
    if parts.len == 2: contacts.add((parts[0],parts[1]))
proc save() =
  var output = ""
  for c in contacts: output.add(c.name & "\t" & c.phone & "\n")
  writeFile(path,output)
while true:
  echo "add <name>|<phone> ; find <name> ; quit"
  var line: string
  if not stdin.readLine(line) or line == "quit": break
  if line.startsWith("add "):
    let fields = line[4..^1].split('|')
    if fields.len != 2 or fields[0].strip().len == 0 or fields[1].strip().len == 0 or '\t' in line:
      echo "Invalid contact"
    else:
      contacts.add((fields[0].strip(),fields[1].strip()))
      save()
  elif line.startsWith("find "):
    let query = line[5..^1].toLowerAscii()
    var found = false
    for c in contacts:
      if query in c.name.toLowerAscii():
        echo c.name, ": ", c.phone
        found = true
    if not found: echo "Not found"
  else: echo "Invalid command"
