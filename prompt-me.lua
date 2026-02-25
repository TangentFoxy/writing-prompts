#!/usr/bin/env luajit

package.path = (arg[0]:match("@?(.*/)") or arg[0]:match("@?(.*\\)")) .. "lib" .. package.config:sub(1, 1) .. "?.lua;" .. package.path
local utility = require "utility"

local id_length = 4 -- generates IDs with up to N digits in hexadecimal

local library = {}

local prompts = utility.load_json("data.json")
if not prompts then
  prompts = {}
  if not prompts.by_id then
    prompts.by_id = {}
  end
end



local function generate_id()
  local new_id

  repeat
    new_id = utility.to_hex(math.floor(math.random() * 16^id_length))
    -- print(new_id)
  until not prompts.by_id[new_id]

  return new_id
end



function library.add(text)
  local new_id = generate_id()
  prompts.by_id[new_id] = text
end

function library.add_list(file_name)
  for line in io.lines(file_name) do
    if #line > 0 then
      library.add(line)
    end
  end
end

function library.deduplicate()
  local duplicates = {}
  for k,v in pairs(prompts.by_id) do
    if duplicates[v] then
      print(k .. " is a duplicate of " .. duplicates[v] .. " and will be removed.")
      prompts.by_id[k] = nil
    else
      duplicates[v] = k
    end
  end
end

function library.remove(id)
  prompts.by_id[id] = nil
  print(id .. " removed.")
end

function library.random()
  local list = {}
  for k,v in pairs(prompts.by_id) do
    list[#list+1] = v
  end
  local choice = math.random(1, #list)
  print(list[choice])
end



local func = arg[1]
if func then
  local text = arg[2]
  if #arg > 2 then
    table.remove(arg, 1)
    text = table.concat(arg, " ")
  end
  library[func](text)
else
  library.random()
  os.exit(0)
end

utility.save_json(prompts, "data.json")
