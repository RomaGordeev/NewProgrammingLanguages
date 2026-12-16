# CSV dialect: comma, double-quoted fields, doubled quotes, one record per line.
function parsecsv(line)
    cells = String[]; buf = IOBuffer(); state = :start
    for ch in line
        if state == :quoted
            if ch == '"'; state = :closed; else; print(buf,ch); end
        elseif state == :closed && ch == '"'
            print(buf,'"'); state = :quoted
        elseif ch == ','
            push!(cells,String(take!(buf))); state = :start
        elseif state == :start && ch == '"'
            state = :quoted
        elseif state == :closed || ch == '"'
            error("Malformed CSV field")
        else
            print(buf,ch); state = :plain
        end
    end
    state == :quoted && error("Unclosed quote (multiline fields unsupported)")
    push!(cells,String(take!(buf))); cells
end
function html(s)
    s = replace(s,"&"=>"&amp;")
    replace(s,"<"=>"&lt;",">"=>"&gt;","\""=>"&quot;","'"=>"&#39;")
end
function convertfile(src,dst)
    rows = parsecsv.(readlines(src))
    isempty(rows) && error("CSV is empty")
    width = length(rows[1]); all(r->length(r)==width,rows) || error("Unequal row lengths")
    open(dst,"w") do io
        println(io,"<!doctype html><html><head><meta charset=\"utf-8\"><title>Lab results</title></head><body><table border=\"1\">")
        for (i,row) in enumerate(rows)
            tag = i==1 ? "th" : "td"
            println(io,"<tr>",join(["<$tag>$(html(cell))</$tag>" for cell in row]),"</tr>")
        end
        println(io,"</table></body></html>")
    end
    println("Converted $(length(rows)-1) records to $dst")
end
convertfile(length(ARGS)>0 ? ARGS[1] : "input.csv", length(ARGS)>1 ? ARGS[2] : "output.html")
