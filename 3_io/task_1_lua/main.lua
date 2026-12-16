local path = arg[1] or 'tasks.txt'
local tasks = {}
local file = io.open(path, 'r')
if file then
  for line in file:lines() do
    local done, text = line:match('^([01])\t(.+)$')
    if done then tasks[#tasks+1] = {done=done=='1', text=text} end
  end
  file:close()
end
local function save()
  local out = assert(io.open(path,'w'))
  for _,t in ipairs(tasks) do assert(out:write(t.done and '1' or '0','\t',t.text,'\n')) end
  assert(out:close())
end
while true do
  io.write('add <text> | done <id> | list | quit\n'); io.flush()
  local line = io.read('*l')
  if not line or line=='quit' then break end
  local text = line:match('^add%s+(.+)$')
  local id = tonumber(line:match('^done%s+(%d+)$'))
  if text then tasks[#tasks+1]={done=false,text=text}; save()
  elseif id and tasks[id] then tasks[id].done=true; save()
  elseif line=='list' then
    for i,t in ipairs(tasks) do print(i .. (t.done and ' [x] ' or ' [ ] ') .. t.text) end
  else print('Invalid command') end
end
