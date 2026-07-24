---@diagnostic disable: lowercase-global, param-type-mismatch, redundant-parameter, cast-local-type, inject-field --,undefined-global
-- scull.lua
--
-- module script to create effects on text actor for [castlexyz](https://docs.castle.xyz)
-- parsing tags, creating proxy actors, implementing effect & font datas
--

--[ castle doesn't natively support 'require', using Actor instead of script ]
local function require (name); local Actor = castle.createActor (name,0,0)
 assert (Actor, "No Blueprint Can Be Found:",name); castle.sleep (.0167)
 local t = {}; for k,v in Actor do; t[k] = v; end; t.actorId = nil
 castle:destroyActor(Actor); return t; end --]

-- * declarations [1] *

local scull = {} -- the module

local list = {}
local data = {}
local util = {}
local core = {}
list.initHost = {}
list.connection = {}
util.str = {}
util.getTags = {}
core.create = {}
local strUtil = util.str
local getTags = util.getTags
local create = core.create

-- * datastores [2] *

data.effect = {}
data.font_data = require 'scull:font-data'
data.tagSymbols = {
 backlash = "\\[]",
 html_style = "<>",
 ss = "§",
 colon2 = "::"
}

-- * state variables [3] *

--  none

-- * local functions [4] *

-- =======================================
-- helper functions
-- =======================================

strUtil.nextChar = function (str)
 return function (pos); return utf8.offset (str, 2, pos or #str); end; end

strUtil.extractComma = function (str)
 local len, start, result = #str, 1, {}
 while start <= len do; local comma = str:find(",", start, true)
	table.insert(result, str:sub(start, (comma and comma - 1 or len)))
	if not comma then	break	end
 start = comma + 1; end; return result; end

strUtil.scanTagInput = function (str)
 local eq, name, args, nextChar = str:find ("=",1,true),"",{},strUtil.nextChar(str)
 if eq then; local field = str:sub(nextChar(eq))
  name, args = str:sub (1,eq-1), strUtil.extractComma(field)
 else name = str end; return name, args; end

strUtil.scanFlatTag = function (str)
 -- check if it has ';'
 if str:find (";",1,true) then -- grouped tag
  local len, start, nextChar = #str, 1, strUtil.nextChar(str); local group = {name={},args={}}
  while start <= len do; local smcol = str:find (";",1,true)
   local name, args, tag = "", {}, str:sub (start,(smcol and smcol-1 or len))
   name, args = strUtil.scanTagInput (tag); local In = table.insert
   In(group.name,name); In(group.args,args);
   if not smcol then break end; start = nextChar(smcol)
   end; return nil, nil, group
 else -- normal tag
  return strUtil.scanTagInput (str), nil; end; end

-- =======================================
-- different styles of tagging
-- =======================================

getTags.backlash = function (str) -- can only contain 1 tag
 local tags, pos, nextChar = {}, 1, strUtil.nextChar (str)
 while true do
  -- find backlashes
  local pos1st = str:find ("\\",nextChar(pos),true); if not pos1st then break end
  local pos2nd = nextChar(pos1st)
  -- find the bracket
  pos = str:find ("[",pos2nd,true); if not pos then break end
  local posEnd = str:find ("]",pos+1,true); if not posEnd then break end
  -- check arg
  local field, args = str:sub (nextChar(pos),posEnd-1), {}
  if field~=""then args = strUtil.extractComma (field) end
		table.insert(tags,{pos1st=pos1st,posEnd=posEnd,name=str:sub(pos2nd,pos-1),args=args})
  pos = posEnd end; return tags; end

getTags.html_style = function (str) -- can have multiple tags
 local tags, pos, nextChar = {}, 1, strUtil.nextChar (str)
 while true do
  -- find back arrow
  local pos1st = str:find ("<",nextChar(pos),true) if not pos1st then break end
  local pos2nd = nextChar (pos1st)
  -- find the end
  local posEnd = str:find (">",pos2nd,true) if not posEnd then break end
  -- check tags
  local name, args, group = "", {}, {}
  local field = str:sub (pos2nd,posEnd-1)
  if field ~= "" then; name, args, group = strUtil.scanFlatTag(field)
  end; pos = posEnd
  table.insert(tags,{pos1st=pos1st,posEnd=posEnd,name=name,args=args,group=group}); end; return tags; end

getTags.ss = function (str) -- one character only
 local tags, pos, nextChar = {}, 1, strUtil.nextChar (str)
 while true do
  -- find section sign
  local pos1st = str:find ("§",nextChar(pos),true); if not pos1st then break end
  -- find the character next to it
  local posEnd = nextChar(pos1st); if not posEnd then break end; pos = posEnd
  -- insert to tag list
  table.insert (tags,{pos1st=pos1st,posEnd=posEnd,name=str:sub(posEnd,posEnd)})
 end; return tags; end

getTags.colon2 = function (str) -- can have multiple tags
 local tags, nextChar = {}, strUtil.nextChar (str)
 repeat -- run once
  -- find the first
  local pos1st = str:find (":",1,true); if not pos1st then break end
  -- find the end
  local posEnd = str:find (":",nextChar(pos1st),true); if not posEnd then break end
  -- do loop
  while posEnd do local tag = str:sub (nextChar(pos1st),posEnd-1)
   if not (tag:find (" ",1,true) or tag:find ("\n",1,true)) then
    local name, args, group = strUtil.scanFlatTag (tag)
    table.insert (tags, {pos1st=pos1st,posEnd=posEnd,name=name,args=args,group=group}); end
   pos1st = str:find (":",nextChar(posEnd),true)
   posEnd = str:find (":",nextChar(pos1st),true)
  end; until true; return tags end

-- =======================================
-- core functions
-- =======================================

create.initProp = function (str, tags)
 
end

create.proxy = function (initProp, host)
 
end

create.connection = function (proxyList, host)
 
end

core.scanInstances = function (self)
 
end

core.updateConnection = function (self, dt)
 
end

scull.list = list
scull.data = data
scull.util = util
scull.core = core

--[ * execution [5] *
onCreate = function () -- castle equivalent of love.draw()
 
end

onUpdate = function (dt) -- castle equivalent of love.update(dt)
 
end--]

my.scull = scull

--[[personal:
 - you do liked scope creep, right?
 - check the obsidian notes
]]