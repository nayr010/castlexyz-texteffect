-- using castle-games's library: https://docs.castle.xyz

-- * domain declaration [1] *
local scull = {}

-- * configure constants [2] *
scull.effectDatabase = {}

-- * state variables [3] *
scull.initHost = {}
scull.connections = {}

-- * local functions [4] *
local getTags = {}
local create_logic = {}

local function nextByteOnStr (str)
	return function (byte); return utf8.offset (str, 2, byte); end; end

local function extractComma (str)
 local len, start, result = #str, 1, {}
	while start <= len do; local comma = str:find(",", start, true)
		table.insert(result, str:sub(start, (comma and comma - 1 or len)))
		if not comma then	break	end
  start = comma + 1; end; return result; end

local function scanInputOnTag (tag)
 local eq, name, args, nextByte = tag:find ("=",1,true),"",{},nextByteOnStr(tag)
 if eq then; local field = tag:sub(nextByte(eq))
  name, args = tag:sub (1,eq-1), extractComma(field)
 else name = tag end; return name, args; end

--is the field byte perfect or not??
getTags.backlashes = function (str)
 local tags, pos, nextByte = {}, 1, nextByteOnStr (str)
 while true do 
  -- find backlashes
  local pos1st = str:find ("\\",nextByte(pos),true); if not pos1st then break end
  local p1st2 = nextByte(pos1st)
  -- find the bracket
  pos = str:find ("[",p1st2,true); if not pos then break end
  local posEnd = str:find ("]",pos+1,true); if not posEnd then break end
  -- check arg
  local field, args = str:sub (nextByte(pos),posEnd-1), {}
  if field~=""then args = extractComma (field) end
		table.insert(tags, { pos1st = pos1st, posEnd = posEnd, name = str:sub(p1st2, pos - 1), args = args })
  pos = posEnd end
 return tags
end

getTags.html_style = function (str)
 local tags, pos, nextByte = {}, 1, nextByteOnStr (str)
 while true do 
  -- find back arrow
  local pos1st = str:find ("<",nextByte(pos),true) if not pos1st then break end
  local p1st2 = nextByte (pos1st)
  -- find the end
  local posEnd = str:find (">",p1st2,true) if not posEnd then break end
  -- check tags
  local name, args, group = "", {}, nil ---@type ...
  local field = str:sub (p1st2,posEnd-1)
  if field ~= "" then 
   -- check if it has ';'
   if field:find (";",1,true) then -- group tag
    local len, start = #field, 1; group = {name={},args={}}
    while start <= len do; local smcol = field:find (";",1,true)
    local tag = field:sub (start,(smcol and smcol-1 or len))
     name, args = scanInputOnTag (tag); local In = table.insert
     In(group.name,name); In(group.args,args);
     if not smcol then break end; start,name,args = nextByte(smcol),"",{}
    end; name, args = nil, nil
   else -- normal tag
   end
  end
  pos = posEnd
  table.insert(tags,{pos1st=pos1st,posEnd=posEnd,name=name,args=args,group=group})
 end
end

getTags.ss = function (str)
 
end

getTags.shortcode = function (str)
 
end

create_logic.initProp = function (str, tags)
 
end

create_logic.proxy = function (initProp, host)
 
end

create_logic.connection = function (proxyList, host)
 
end

scull.initHost.scan = function (self)
 
end

scull.connections.update = function (self, dt)
 
end

-- * execution [5] *
onCreate = function ()
 
end

onUpdate = function (dt)
 
end
