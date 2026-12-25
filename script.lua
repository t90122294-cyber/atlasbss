--[[
Copyright (C) 2026 Chris12089
SPDX-License-Identifier: AGPL-3.0-only
Licensed strictly under GNU AGPL version 3 (no later version).
Provided without warranty; see LICENSE.
]]
local a={cache={}}do do local function b()

const function c(d)
	const e = game:GetService(d)
	return if cloneref then cloneref(e) else e
end

const d = (c"Players")
const e = (c"RunService")

const function f(g, h)
const i = h or 2
	const j = os.clock() + i

while g() do

if os.clock() >= j then return false end
		e.Heartbeat:Wait()
	end

return true
end

return {
	WaitWhile = f,
	Players = d,
	RunService = e,

LocalPlayer = (d.LocalPlayer ) ,
	ReplicatedStorage = (c"ReplicatedStorage"),
	ReplicatedFirst = (c"ReplicatedFirst"),

CoreGui = (c"CoreGui"),
	TweenService = (c"TweenService"),
	TextService = (c"TextService"),

StarterGui = (c"StarterGui"),
	GuiService = (c"GuiService"),

VirtualUser = (c"VirtualUser"),
	UserInputService = (c"UserInputService"),
	HttpService = (c"HttpService"),
	TeleportService = (c"TeleportService"),
	Lighting = (c"Lighting"),
}
end a.a=function()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()

return true end a.b=function()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end do local function b()

const c = 2
const d= {
	"return function(__renv, __func, ...)",
	"\tsetfenv(0, __renv)",
	`\tlocal function l{c}(...) return __func(...) end`,
}
for e = c - 1, 1, -1 do
	d[#d + 1] = `\tlocal function l{e}(...) return l{e + 1}(...) end`
end
d[#d + 1] = "\treturn l1(...)"
d[#d + 1] = "end"

const e = table.concat(d, "\n")
local f = setmetatable({}, { __mode = "k" })

local function g(h, i)
	local j = h:GetFullName()
	local k, l= pcall(getsenv, h)

if not k or type(l) ~= "table" then
		l = setmetatable({ script = h }, { __index = i, __newindex = i })
	end

local m, n = loadstring(e, `={j}`)
	if not m then
		error(`synthetic sentinel build failed: {n}`, 2)
	end

setfenv(m, l)
	return (m )()
end

return function(h, i, ...)local _=
type(h) == "function", `invalid argument #1 to 'secure_call' (function expected, got {typeof(h)})`local _=

debug.info(h, "s") ~= "[C]"local _=

typeof(i) == "Instance" and i:IsA"LuaSourceContainer",
`invalid argument #2 to 'secure_call' (LuaSourceContainer expected, got {typeof(i)})`

local j= getthreadidentity()
	local k= getrenv()
	local l = f[i]

if not l then
		l = g(i, k)
		f[i] = l
	end

local m = l
	local n= debug.getupvalues(h)

for o = 1, #n do
		local p = n[o]
		if typeof(p) == "Instance" and p:IsA"LuaSourceContainer"then
			debug.setupvalue(h, o, i)
		end
	end

local o, p = pcall(getfenv, 0)
	setthreadidentity(2)

local q = table.pack(...)
	local r = table.pack(pcall(m, k, h, table.unpack(q, 1, q.n)))
	setthreadidentity(j)

if o then
		pcall(setfenv, 0, p)
	end

for s = 1, #n do
		debug.setupvalue(h, s, n[s])
	end

if not r[1] then
		error(r[2], 2)
	end
	return table.unpack(r, 2, r.n)
end
end a.c=function()local c=a.cache.c if not c then c={c=b()}a.cache.c=c end return c.c end end do local function b()a.b()

const d = a.a()
const e = a.c()

const f = game:GetService"ReplicatedStorage"
const g = f.Activatables

const h = f.Events
const i = require(h).ClientCall

const j = require(f.ClientStatCache)
const k = require(f.StatTools)

const l = require(f.Gui.TileDisplay.BuffTile)
const m = require(f.ClientMonsterTools)
const n = require(f.LocalPlanters).CheckForNearbyHarvestablePlanters
local o = false
pcall(function()
	const p = d.ReplicatedFirst:FindFirstChild"IsBeesmas"
if p and p:IsA"ValueBase"then
		o = p.Value == true
	end
end)

const p = require(f.CameraTools)
const q = require(f.LocalFlyingEntity).new

const r = require(f.Quests)

const s = {
	Hives = require(g.Hives),
	NPCs = require(g.NPCs),
	Shops = require(g.Shops),
	Toys = require(g.Toys),
}

const t= function(t, u, ...)
const v = if u then "ButtonText" else "ButtonEffect"
	return e(s[t][v], g, ...)
end

const function u()
return debug.getupvalue(j.Get, 1)
end

const v= (setmetatable({}, {
	__index = function(v, w)
		return function(x, ...)
const y = (k )[w]
			return e(y, f.ClientStatCache, x or u(), ...)
		end
	end,
}) )

const w= (setmetatable({}, {
	__index = function(w, x)
		return function(...)
return e(i, f.ClientStatTools, x, ...)
		end
	end,
}) )

const x = debug.getupvalue(l.GetBuffTile, 1).TilesByTag
const y = debug.getupvalue(l.GetBuffTile, 2).TilesByTag

const function z(A, B)
if B then
		const C = y[A]
		if C then
			return C.TimerStart, C.Combo
		end
	else
		const C = x[A]
		if C then
			return C.TimerStart, C.Combo
		end
	end
	return nil, nil
end

const function A(B)
return x[B]
end

const function B()
return p.PlayerFrozen
end

const function C(D)
const E = e(
		m.GetSpawnerCooldown,
		f.ClientScripts.Listeners.MonsterListener,
		D
	)

if not E then
		return false
	end

const F = u().MonsterTimes[D]
	const G = workspace:GetServerTimeNow()
	return type(F) ~= "number" or G - F > E
end

const function D(
	E,
	F,
	G,
	H
)
return e(
		r.GetProgression,
		f.Quests,
		r.GetProgression,
		E,
		F,
		G,
		H
	)
end

const function E(
	F,
	G,
	H,
	I
)
return e(q, f.LocalFlyingEntity, F, G, H, I)
end

return {
	SecureCall = e,
	IsBeesmas = o,
	Events = h,

Button = t,
	Cache = u,
	StatTools = v,
	Event = w,

GetBuffInfo = z,
	GetBuffTile = A,

IsPlayerFrozen = B,
	IsMobReady = C,

LocalAnimation = f.LocalAnimation,
	CreateLocalFlyingEntity = E,
	FlyingEntitiesByID = debug.getupvalue(require(f.LocalFlyingEntity).new, 1),

LocalPlanters = n,

ClickManager = f.ClickManager,
	LocalCollect = require(f.Collectors.LocalCollect),

CameraTools = require(f.CameraTools),

CameraCutScenes = require(f.CameraTools.CameraCutScenes).ZoomDisplay,

MemoryMatchManager = require(f.MemoryMatchManager).SetActiveGame,
	MemoryMatchGameTypes = require(f.MemoryMatchGameTypes),

StickerTypes = (debug.getupvalue(require(f.Stickers.StickerTypes).GetTypes, 1) ),

Collectors = (debug.getupvalue(require(f.Collectors).SyncStats, 1) ),
	NPCData = (debug.getupvalue(require(f.NPCs).Get, 1) ),
	QuestData = (debug.getupvalue(r.Get, 1) ),
	QuestProgress = D,
}
end a.d=function()local c=a.cache.d if not c then c={c=b()}a.cache.d=c end return c.c end end do local function b()
const c= {}

const function d(e, f)
	const g = c[e]
	c[e] = f

if g then
		pcall(g.Disconnect, g)
	end
end

const function e(f)
return c[f]
end

const function f(g)
	const h = c[g]
	if h then
		pcall(h.Disconnect, h)
		c[g] = nil
	end
end

const function g()
	for h in c do
		f(h)
	end
end

return {
	Add = d,
	Get = e,
	Disconnect = f,
	DisconnectAll = g,
}
end a.e=function()local c=a.cache.e if not c then c={c=b()}a.cache.e=c end return c.c end end do local function b()a.b()

const d = a.a()
.LocalPlayer
const e = a.e()

const f = d.Character or (d.CharacterAdded:Wait() )
const g = (f:WaitForChild"Humanoid")
const h = (f:WaitForChild"HumanoidRootPart")

const i= {
	Context = {},
	Active = true,
	Bees = 0,

Character = f,
	Humanoid = g,
	Root = h,

ActiveConfig = "default",
	SelectedConfig = "default",
	SelectedProfile = {
		UserId = tostring(d.UserId),
		Username = d.Name,
		Autoload = "default",
	},
}

const function j()
	i.SprinklersField = nil
	i.Context.Cancelled = true
end

const function k(l)
	const m = (l:WaitForChild"Humanoid")
const n = (l:WaitForChild"HumanoidRootPart")
e.Add("died", m.Died:Connect(j))

i.Character = l
	i.Humanoid = m
	i.Root = n
end

e.Add("died", g.Died:Connect(j))
e.Add("character", d.CharacterAdded:Connect(k))
return i
end a.f=function()local c=a.cache.f if not c then c={c=b()}a.cache.f=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = d.Context

const f= {}
const g= {}
const h= {}

const i= {}
local j = 0

const function k(l, m, n, o)
local p = 1

while p <= n do
		const q = bit32.rshift(p + n, 1)
		const r = l[q].Priority

if r < m or (o and r == m) then
			p = q + 1
		else
			n = q - 1
		end
	end

return p
end

const function l(
	m,
	n,
	o,
	p,
	q
)
	const r = if o then g else f
	const s = q or (j + 2)

i[m] = s
	j = s

const t = {
		Name = m,
		SkipConditions = p,
		Priority = s,
		FN = n,
	}

const u = #r
	if u == 0 or r[u].Priority <= s then
		r[u + 1] = t
		return
	end

const v = k(r, s, u - 1, true)
	table.insert(r, v, t)
end

const function m(n, o)

const p = i[n]
	if not p then return end

i[n] = nil
	const q= if o then g else f
	const r = k(q, p, #q, false)

for s = r, #q do
		const t = q[s]
		if t.Priority ~= p then
			break
		end

if t.Name == n then
			table.remove(q, s)
			break
		end
	end
end

const function n(o, p, q, r, s)
	if s then
		h[o] = p or nil
	end

if not q or e[r] then
		return
	end

local t
if p then
		const u = i[o]
		t = if u then u <= q.Priority else nil
	else
		t = q.Name == o and i[o] == q.Priority
	end

if t then
		e[r] = true
	end
end

const function o(p)
	const q = d.Task1
	const r = i[p]

if q and r and r < q.Priority then
		e.Cancelled = true
	end
end

const function p(q)
	const r = d.Task2
	const s = i[q]

if r and s and not e.Avoid and s < (e.Priority or r.Priority) then
		e.Cancelled2 = true
	end
end

return {
	Queue = f,
	Fallback = g,
	EnabledTasks = h,
	Priorities = i,

Add = l,
	Remove = m,
	Cancel = n,
	CancelTask1 = o,
	CancelTask2 = p,
}
end a.g=function()local c=a.cache.g if not c then c={c=b()}a.cache.g=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.a()
.HttpService

const f= {}
const g= {}
const h= {}
const i= {}
const j= {}

const function k(l, m)
if l == m then
		return true
	end

if type(l) ~= "table" or type(m) ~= "table" then
		return false
	end

for n, o in l do
		if m[n] ~= o then
			return false
		end
	end

for n in m do
		if l[n] == nil then
			return false
		end
	end
	return true
end

const function l(m, n, o, p)
const q = math.clamp(m, n, o)
	const r = if p then math.floor(q / p + 0.5) * p else math.floor(q)
	return math.clamp(r, n, o)
end

const function m(n)
	for o, p in n do
		const q= {}

for r, s in p.Children do
			if s.Kind == "navbar" then
				for t, u in s.Children do
					table.insert(q, u)
				end
			else
				table.insert(q, s)
			end
		end

for r, s in q do
			if not s.Children then
				continue
			end

for t, u in s.Children do
				local v
local w

if u.Kind == "slider" then
					v = u.ID
					h[v] = u

const x = u.Default or u.Min
					const y = if u.Options then u.Options.Step else nil
					w = l(x, u.Min, u.Max, y)
				elseif u.Kind == "dropdown" then
					v = u.ID
					w = u.Default

if w == nil and u.Options and (u.Options.Multiple or u.Options.Blacklist) then
						w = {}
					end
				elseif u.Kind == "switch" or u.Kind == "textbox" or u.Kind == "colorpicker" then
					v = u.ID
					w = u.Default
				else
					continue
				end

if w ~= nil then
local _=g[v] == nil
f[v] = w
					g[v] = w
				end
			end
		end
	end
end

const function n()
	const o = {}

for p, q in g do
		const r = f[p]

if not k(r, q) then
			o[p] = r
		end
	end

return e:JSONEncode(o)
end

const function o(p, q)
const r, s = pcall(function()

if not isfolder"atlas"then makefolder"atlas"end
		writefile(`atlas/{p}.json`, q or n())
	end)

return r, if r then nil else tostring(s)
end

local p
local q = false

const function r(s, t)
if p then
		task.cancel(p)
		p = nil
	end

if s then

q = q or t == true
		if not q then return true, nil end

const u, v = o(d.ActiveConfig)
		if not u then return false, v end
		q = false
	else
		q = true
		p = task.delay(1, function()
			p = nil
			const u, v = r(true)

if not u and v then
				const w = d.Notify
				if w then
					w("Failed to save config", v, { Type = "error" })
				else
					warn(`Failed to save config: {v}`)
				end
			end
		end)
	end

return true, nil
end

const function s(t, u, v)

const w = i[t]
	if not w then return end

const x, y = pcall(w, u, v)

if not x then
		const z = d.Notify
		if z then
			z(`Action Failed: {t}`, tostring(y), { Type = "error" })
		else
			warn(`Config action failed for {t}: {y}`)
		end
	end
end

const function t(u, v, w)
const x = f[u]
	if k(x, v) then
		return false
	end

f[u] = v
	const y = j[u]

if y then

const z = y.Update
		if z then z(v) end

for A, B in y.Listeners do
			B(v)
		end
	end

if not w then
		s(u, v, x)

if g[u] ~= nil then
			r()
		end
	end
	return true
end

const function u(v)
const w = j[v]
	return w and w.Update
end

const function v(w)
local x = j[w]
	if x then
		return x
	else
		const y= { Listeners = {} }
		j[w] = y
		return y
	end
end

const function w(x, y, z)
	const A = v(y)
	A.Update = z

x.Destroying:Once(function()
		A.Update = nil
	end)
end

const function x(y, z)
	i[y] = z
end

const function y(z, A)
	const B = v(z).Listeners
	table.insert(B, A)

return function()
		const C = table.find(B, A)
		if C then
			table.remove(B, C)
		end
	end
end

return {
	State = f ,
	Values = f,
	Defaults = g,
	Sliders = h,
	Events = j,

GenerateDefaults = m,
	GetSliderValue = l,
	SaveConfig = r,
	WriteConfig = o,
	Export = n,

RunAction = s,
	Set = t,

GetUpdateEvent = u,
	GetEvents = v,
	BindUpdate = w,
	OnChange = x,
	Subscribe = y,
}
end a.h=function()local c=a.cache.h if not c then c={c=b()}a.cache.h=c end return c.c end end do local function b()
const c = a.f()
const d = a.d()

const e = workspace.FlowerZones
const f= {}

const g

= {}

const h= {}
const i= {}
const j= {}
const k= {}

const l = Vector3.new(-5, 0, -5)
const m= {
	["Ant Field"] = Vector3.new(1, 0, 9),
	["Bamboo Field"] = Vector3.new(-11, 0, -13),
	["Clover Field"] = Vector3.new(-10, 0, -10),
	["Coconut Field"] = Vector3.new(-10, 0, -10),
	["Dandelion Field"] = Vector3.new(-10, 0, -10),
	["Mountain Top Field"] = Vector3.new(-10, 0, -10),
	["Mushroom Field"] = Vector3.new(-10, 0, -10),
	["Pine Tree Forest"] = Vector3.new(-10, 0, -10),
	["Pineapple Patch"] = Vector3.new(-10, 0, -10),
	["Pumpkin Patch"] = Vector3.new(-10, 0, -10),
	["Rose Field"] = Vector3.new(-10, 0, -10),
	["Spider Field"] = Vector3.new(-10, 0, -10),
	["Strawberry Field"] = Vector3.new(-10, 0, -10),
	["Stump Field"] = Vector3.new(-25, 0, -25),
	["Sunflower Field"] = Vector3.new(-10, 0, -10),
}

const n = Vector3.new(5, 100, 5)
const o= {
	["Clover Field"] = Vector3.new(0, 100, 5),
	["Blue Flower Field"] = Vector3.new(5, 100, 0),
	["Stump Field"] = Vector3.new(-5, 100, -5),
	["Pepper Patch"] = Vector3.new(5, 100, 15),
}

const p= {
	["Clover Field"] = true,
	["Cactus Field"] = true,
	["Mountain Top Field"] = true,
}

const q = {
	{ req = 0, fields = { "Blue Flower Field", "Clover Field", "Dandelion Field", "Sunflower Field", "Mushroom Field" } },
	{ req = 5, fields = { "Bamboo Field", "Spider Field", "Strawberry Field" } },
	{ req = 10, fields = { "Pineapple Patch", "Stump Field" } },
	{ req = 15, fields = { "Pine Tree Forest", "Rose Field", "Cactus Field", "Pumpkin Patch" } },
	{ req = 25, fields = { "Mountain Top Field" } },
	{ req = 35, fields = { "Coconut Field", "Pepper Patch" } },
}

const function r(s, t, u)
	const v = m[s] or l
	const w = e[s]
	const x = w.Size

c.Field = w
	c.FieldPosition = w.Position
	c.FieldName = s
	c.FieldSize = Vector3.new(x.X + v.X, 0, x.Z + v.Z)

if t then
		c.FarmingField = w
		c.FarmingFieldName = s
	end
end

const function s(t)
const u, v, w = t.X, t.Y, t.Z
	for x, y in g do
		const z, A = y.min, y.max
		if u >= z.X and u <= A.X and v >= z.Y and v <= A.Y and w >= z.Z and w <= A.Z then
			return y.name
		end
	end
	return nil
end

const function t()
	table.clear(g)
	table.clear(h)

table.clear(i)
	table.clear(j)
	table.clear(k)

const u = d.StatTools.CountBees() or 0
	c.Bees = u

for v, w in q do
		table.move(w.fields, 1, #w.fields, #h + 1, h)
		const x = w.req

if u < x then
			break
		end

for y, z in w.fields do
			f[z] = true

if not p[z] then
				const A= e[z]:FindFirstChild"ColorGroup"
const B = if A then A.Value else nil

if B == "Blue" then
					table.insert(i, z)
				elseif B == "Red" then
					table.insert(j, z)
				else
					table.insert(k, z)
				end
			end
		end
	end

for v in f do
		const w = e[v]
		const x = w.Size * 0.5 + (o[v] or n)
		const y = w.Position

table.insert(g, {
			name = v,
			min = y - x,
			max = y + x,
		})
	end
end

return {
	FieldSearch = g,
	FieldNames = f,
	AllFields = h,

Set = r,
	Find = s,
	Load = t,

List = function() return f end,
	ListBlue = function() return i end,
	ListRed = function() return j end,
	ListWhite = function() return k end,
}
end a.i=function()local c=a.cache.i if not c then c={c=b()}a.cache.i=c end return c.c end end do local function b()

return nil
end a.j=function()local c=a.cache.j if not c then c={c=b()}a.cache.j=c end return c.c end end do local function b()a.b()

return function(d)
	d.FieldAnomaly = {}
	d.AnomalyEvent = nil
end
end a.k=function()local c=a.cache.k if not c then c={c=b()}a.cache.k=c end return c.c end end do local function b()a.b()

return function(d)
	d.Balloon = {}
end
end a.l=function()local c=a.cache.l if not c then c={c=b()}a.cache.l=c end return c.c end end do local function b()a.b()

return function(d)
	d.Bloom = {}
end
end a.m=function()local c=a.cache.m if not c then c={c=b()}a.cache.m=c end return c.c end end do local function b()a.b()

return function(d)
	d.Cloud = {}
end
end a.n=function()local c=a.cache.n if not c then c={c=b()}a.cache.n=c end return c.c end end do local function b()a.b()

return function(d)
	d.DupedIdMap = {}
	d.DupedTokens = {}
	d.DupedBear = {}
	d.DupedSmiley = {}
end
end a.o=function()local c=a.cache.o if not c then c={c=b()}a.cache.o=c end return c.c end end do local function b()a.b()

return function(d)
	d.Leaves = {}
	d.Sparkles = {}
	d.AntFire = {}
end
end a.p=function()local c=a.cache.p if not c then c={c=b()}a.cache.p=c end return c.c end end do local function b()a.b()

return function(d)
	d.Mark = {}
	d.PreciseMark = {}
end
end a.q=function()local c=a.cache.q if not c then c={c=b()}a.cache.q=c end return c.c end end do local function b()a.b()

return function(d)
	d.KillTime = {}
	d.Mob = {}

d.Aphid = {}
	d.StickBug = {}
	d.Snowbear = {}
	d.WindyMob = {}
	d.Commando = {}
end
end a.r=function()local c=a.cache.r if not c then c={c=b()}a.cache.r=c end return c.c end end do local function b()a.b()

return function(d)
	d.Avoid = {}

d.Shower = {}
	d.Bubble = {}
	d.CogSaw = {}
	d.Flame = {}

d.CrabCoconut = {}
	d.ComboCoconut = {}
	d.Coconut = {}

d.Precise = {}
	d.PreciseGroup = {}
	d.PreciseCollected = {}

d.Guiding = {}
	d.Fuzzbomb = {}
end
end a.s=function()local c=a.cache.s if not c then c={c=b()}a.cache.s=c end return c.c end end do local function b()a.b()

const function d()
return (setmetatable({}, { __mode = "v" }) )
end

return function(e)
	e.RbcMobsIdToBucket = d()
	e.GoldCog = d()

e.Cog = d()
	e.CogTurret = d()
	e.Mech = d()
	e.MegaMech = d()

e.PartyCog = d()
	e.PartyCogTurret = d()
	e.PartyMech = d()
	e.PartyMegaMech = d()
end
end a.t=function()local c=a.cache.t if not c then c={c=b()}a.cache.t=c end return c.c end end do local function b()a.b()

return function(d)
	d.Rune = {}
	d.RuneEntry = {}
	d.RuneEvent = nil
end
end a.u=function()local c=a.cache.u if not c then c={c=b()}a.cache.u=c end return c.c end end do local function b()a.b()

return function(d)
	d.Seasonal = {}
	d.SeasonalEvent = nil
	d.IsBeesmas = false
	d.BeesmasDeadline = nil
end
end a.v=function()local c=a.cache.v if not c then c={c=b()}a.cache.v=c end return c.c end end do local function b()a.b()

return function(d)
	d.Sprout = {}
end
end a.w=function()local c=a.cache.w if not c then c={c=b()}a.cache.w=c end return c.c end end do local function b()a.b()

const function d()
return {
		Token = {},
		PriorityToken = {},
		PriorityTokenLoot = {},
		TreatToken = {},
		TokenLink = {},

BuffToken = {},
		Petal = {},
	}
end

return function(e)
	const f = { None = d() }
	for g, h in workspace.FlowerZones:GetChildren() do
		f[h.Name] = d()
	end

e.Field = f
	e.TokensIdMap = {}
	e.Rare = {}
end
end a.x=function()local c=a.cache.x if not c then c={c=b()}a.cache.x=c end return c.c end end do local function b()a.b()

const d= (setmetatable({}, { __mode = "k" }) )

const e= {}

const f = {
a.j(),
a.k(),
a.l(),
a.m(),
a.n(),
a.o(),
a.p(),
a.q(),
a.r(),
a.s(),
a.t(),
a.u(),
a.v(),
a.w(),
a.x(),
}

for g, h in f do
	h(e)
end

return {
	Items = e,
	List = d,
}
end a.y=function()local c=a.cache.y if not c then c={c=b()}a.cache.y=c end return c.c end end do local function b()a.b()

const d = a.h().State
const e = a.i().FieldNames
const f = a.y().Items

const g = a.c()
const h = a.a()
.ReplicatedStorage

const i = a.d()
const j = i.Cache

const k= {
	List = {},
	Priority = {},
	Planters = {},
	Puffshrooms = {},
}

const function l(m, n)
	return m == "Black Bear" and not n and d.quest_blackbear
		or m == "Mother Bear" and d.quest_motherbear
		or m == "Panda Bear" and d.quest_pandabear
		or m == "Science Bear" and d.quest_sciencebear
		or m == "Dapper Bear" and d.quest_dapperbear
		or m == "Onett" and d.quest_onett
		or m == "Spirit Bear" and d.quest_spiritbear
		or m == "Black Bear" and n and d.quest_blackbear2
		or m == "Brown Bear" and d.quest_brownbear
		or m == "Bucko Bee" and d.quest_buckobee
		or m == "Riley Bee" and d.quest_rileybee
		or m == "Honey Bee" and d.quest_honeybee
		or m == "Polar Bear" and d.quest_polarbear

or string.find(m, "Gummy Bear", 1, true) and d.quest_gummybear
		or string.find(m, "Bee Bear", 1, true) and d.quest_beebear
end

const function m(n)
if n.Type == "Collect Pollen" then
		if n.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_pollen then "Farm" else nil
		end
	elseif n.Type == "Collect Goo" then
		if n.Zone == "Ant Field" then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_goo then "Goo" else nil
		end
	elseif n.Type == "Defeat Monsters" then
		if string.find(n.MonsterType, "Ant", 1, true) then
			return d.quest_ants and "Ant" or nil
		else
			return if d.quest_mobs then "Mob" else nil
		end
	elseif n.Type == "Collect Tokens" then
		if d.quest_duped_tokens and n.Tag == "Duped Ability" then
			return "Duped"
		elseif d.quest_rage_tokens and n.Tag == "Rage" then
			return "Rage"
		elseif d.quest_planters and string.find(n.Tag, "Planter", 1, true) then
			return "Planter Tokens"
		end
	elseif n.Type == "Use Toy" then
		return if d.quest_toys then "Toy" else nil
	elseif n.Type == "Match Pairs" then
		return if d.quest_memory_match then "Match" else nil
	elseif n.Type == "Donate To Wind Shrine" then
		return if d.quest_windshrine then "Donate" else nil
	elseif n.Type == "Craft Ingredients" then
		return if d.quest_craft then "Craft" else nil
	elseif n.Type == "Share Jelly Beans" then
		return if d.quest_share_beans then "Share" else nil
	elseif n.Type == "Defeat Puffshrooms" then
		return if d.quest_puffs then "Puffshrooms" else nil
	elseif n.Type == "Have Total" then
		const o = n.Tag
		if d.quest_near_blooms and type(o) == "table" and o[1] == "Petals" then
			return "Blooms"
		end
	elseif n.Type == "Use Items" then
		if n.Item == "RoyalJelly" then
			return if d.quest_rj then "RJ" else nil
		else
			return if d.quest_items then "Items" else nil
		end
	elseif n.Type == "Have Bees" then
		return if d.quest_level_bees and n.Level then "Level" else nil
	elseif n.Type == "Collect Items" then
		return if d.quest_planters and n.Source == "Planter" then "Planter Items" else nil
	elseif n.Type == "Collect Nectar" then
		return if d.quest_planters and n.NectarType then "Planter Nectar" else nil
	end

return nil
end

const function n()
	const o = j()
	const p, q = k.List, k.Priority
	const r, s = k.Planters, k.Puffshrooms

table.clear(p)
	table.clear(q)
	table.clear(r)
	table.clear(s)

for t, u in o.Quests.Active do
		const v = i.QuestData[u.Name]

if
			v
			and v.NPC
			and not v.Hidden
			and (d.quest_xmas and v.Theme == "Xmas" or v.Theme ~= "Xmas")
			and l(v.NPC, v.Repeatable)
		then
			local w = v.Tasks
			const x = i.QuestProgress(w, o, u.StartValues, v.Name)

if type(w) == "function" then
				w = g(w, h.Quests, o)
			end

if type(w) == "table" then
				for y, z in x do
					if z[1] >= 1 then
						continue
					end

const A = w[y]
					const B = m(A)

if not B then
						continue
					end

local C = A.Description
					if type(C) ~= "string" then
						C = g(C, h.Gui.QuestMenu.QuestMenuData, o)
					end
					if type(C) ~= "string" then
						continue
					end

local D = v.DisplayName
					if D then
						if type(D) ~= "string" then
							D = g(D, h.Gui.QuestMenu.QuestMenuData, o)
						end
						if type(D) ~= "string" then
							continue
						end
					end

const E= {
						Type = B,
						Title = D or v.Name,
						Description = C,
						Theme = v.Theme,
					}

if B == "Farm" or B == "Goo" then
						if d.quest_tools and A.Tag then
							const F = i.Collectors[A.Tag]
							if not F or F.Restricted then
								continue
							end

E.Type = "Tool"
							E.Tool = A.Tag
							table.insert(q, E)
							continue
						end

const F = A.Zone and e[A.Zone] ~= nil
						const G = A.Color

if not F and not G then
							continue
						end

local H = A.Amount
						if type(H) == "function" then
							H = g(H, h.Quests, o)
						end
						if type(H) ~= "number" then
							continue
						end

E.Amount = H
						E.NPC = v.NPC

if F then
							E.Type2 = "Field"
							E.Field = A.Zone
						elseif G then
							E.Type2 = "Color"
							E.Color = G
						end

table.insert(p, E)
					elseif B == "Duped" then
						const F = f.CorruptedField
						if not F then
							continue
						end

E.NPC = v.NPC
						E.Field = F
						table.insert(p, E)
					elseif B == "Blooms" then
						const F = if (A.Tag[3] == "InByColor" or A.Tag[3] == "In")
							then A.Tag[4]
							else nil

const G = if F then A.Tag[5] else A.Tag[3]

if F and e[F] then
							E.Field = F
							E.NPC = v.NPC
							table.insert(p, E)
						elseif not F and G then
							E.Color = G
							E.NPC = v.NPC
							table.insert(p, E)
						end
					elseif B == "Items" and string.find(E.Description, "Feed", 1, true) then
						E.Type = "Feed"
						E.Progress = z
						table.insert(q, E)
					elseif
						B == "Craft"
						or B == "Share"
						or B == "RJ"
						or B == "Donate"
					then
						E.Progress = z
						table.insert(q, E)
					elseif B == "Puffshrooms" then
						E.Field = A.Zone
						table.insert(s, E)
					elseif B == "Ant" or B == "Rage" or B == "Match" then
						table.insert(q, E)
					elseif B == "Mob" then
						E.MonsterType = A.MonsterType
						table.insert(q, E)
					elseif B == "Toy" then
						E.Toy = A.Toy
						table.insert(q, E)
					elseif B == "Planter Tokens" then
						const F, G = string.gsub(A.Tag, "Planter In ", "")
						if e[F] then
							E.Field = F
						elseif G == 0 then
							E.Planter = A.Tag
						end

if E.Field or E.Planter then
							table.insert(r, E)
						end
					elseif B == "Planter Items" then
						E.Item = A.Item
						table.insert(r, E)
					elseif B == "Planter Nectar" then
						E.NectarType = A.NectarType
						E.Progress = z
						table.insert(r, E)
					end
				end
			end
		end
	end
end

return {
	State = k,
	Refresh = n,
}
end a.z=function()local c=a.cache.z if not c then c={c=b()}a.cache.z=c end return c.c end end do local function b()a.b()

const d = a.h().Values

const e = a.f()
const f = e.Context

const g = a.a()
const h = g.WaitWhile

const i = a.d()
const j = a.c()
const k = g.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile

const l = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const function m(n)
const o = n.Grid.SlotArray
	const p = n.MatchedTiles
	const q = n.RevealedTiles

for r, s in o do
		if p[r] then
			continue
		end

const t = q[r]
		if not t then
			continue
		end

const u = d[`memorymatch_bl_{n.GameType.Name}`]
local _=type(u) == "table"

if u[t] then
			continue
		end

for v, w in o do
			if r == v or p[v] then
				continue
			end

const x = q[v]
			if not x then
				continue
			end

if t == x then
				const y = (table.create(2) )

if s.Tile.Flipped then
					table.insert(y, s)
				elseif w.Tile.Flipped then
					table.insert(y, w)
				end

return y
			end
		end
	end

return nil
end

return function()
const n = e.Console
const o = (debug.getupvalue(i.MemoryMatchManager, 2) )
const p = if o then o.Grid else nil

if not o or not p then
		n.Error"No active memory match game found"
return false
	end

n.Status(true, `Doing {l[o.GameType.Name]}: {o.Chances} chances remaining`)

h(function()
		return not f.Cancelled and not p.InputActive
	end, 4)

if f.Cancelled then
		return false
	end

const q = o.NumTiles
	const r = p.SlotArray

while not f.Cancelled and o.Chances > 0 and p.Alive do
		n.Status(true, `Doing {l[o.GameType.Name]}: {o.Chances} chances remaining`)
		const s = m(o)

if s then
			for t, u in s do
				const v = u.Tile.Button

if not v:IsA"ImageButton"then
					n.Error"Invalid slot button"
return false
				end

const w = getconnections(v.Activated)
				for x, y in w do
					const z = y.Function
					if z then
						j(z, k)
					end
				end

h(function()
					return not f.Cancelled and not p.InputActive and not o.Finished
				end, 4)

if f.Cancelled then
					return false
				end

task.wait(0.15)
			end
		else
			const t = o.MatchedTiles
			const u = o.RevealedTiles
			local v = math.random(q)

while t[v] or u[v] do
				v = math.random(q)
			end

const w = r[v]
			const x = w.Tile.Button

if not x:IsA"ImageButton"then
				n.Error"Invalid slot button"
return false
			end

const y = getconnections(x.Activated)
			for z, A in y do
				const B = A.Function
				if B then
					j(B, k)
				end
			end

h(function()
				return not f.Cancelled and not p.InputActive and not o.Finished
			end, 4)

if f.Cancelled then
				return false
			end

task.wait(0.15)
		end
	end

if f.Cancelled then
		return false
	end

const s = {}
	const t = table.create(#o.MatchedTiles / 2)

for u in o.MatchedTiles do
		const v = o.RevealedTiles[u]
		s[v] = true
	end

for u in s do
		table.insert(t, u)
	end

n.Status(true, `{l[o.GameType.Name]} Rewards: {table.concat(t, ", ")}`)
	return true
end
end a.A=function()local c=a.cache.A if not c then c={c=b()}a.cache.A=c end return c.c end end do local function b()a.b()

const d = a.g()
local _=a.h().State
local _=a.z().State
a.i()

const h = a.f()
const i = h.Context

const j = a.a()
const k = j.RunService
const l = j.LocalPlayer

const m = a.A()
const n = l.PlayerGui.ScreenGui.MinigameLayer

const o = l.PlayerGui.ScreenGui.NPC
const p = o.OptionFrame

const q = a.c()
const r = l.PlayerGui.Camera.Controllers.NPC

const function s()

const t = false
	local u = not t
	local v = t

while o.Visible and k.Heartbeat:Wait() do
		if i.Cancelled then
			return false
		end

if p.Visible then
			local w = p.Option1
			local x = false

if u then
				for y, z in p:GetChildren() do
					if z:IsA"TextButton"and z.Visible and string.find(z.Text, "Cancel", 1, true) then
						x = true
						w = z
						break
					end
				end
			elseif v and string.find(w.Text, "Present", 1, true) and p.Option2.Visible then
				w = p.Option2
			end

if not v or not x then
				const y = if p.Option3.Visible
					then p.Option3
					elseif p.Option2.Visible then p.Option2
					else nil

if y then
					w = y
				end
			end

const y = getconnections(w.MouseButton1Click)
			for z, A in y do
				const B = A.Function
				if B then
					q(B, r)
				end
			end
		else
			const w = getconnections(o.ButtonOverlay.MouseButton1Click)
			for x, y in w do
				const z = y.Function
				if z then
					q(z, r)
				end
			end
		end
	end

return true
end

d.Add("menus", function(t)

if o.Visible then

const u = s()
		task.wait(0.25)

if not u then
			return false
		end
	end

if n.Visible then
		for u, v in n:GetChildren() do
			if not v:IsA"ImageLabel"then
				continue
			end

const w = v:FindFirstChild"GuiGrid"
const x = v:FindFirstChild"ChancesFrame"
const y = if x then x:FindFirstChild"CountLabel"else nil

if
				w
				and y
				and v.Position.Y.Scale ~= 1
				and y:IsA"TextLabel"
and y.Text ~= "0"
			then
				for z, A in ipairs(w:GetChildren()) do
					if A:FindFirstChild"MemoryMatchGuiSlot"then
						m()

return false
					end
				end
			end
		end
	end

return true
end)
d.EnabledTasks.menus = true

return {
	Dialog = o,
	DoDialog = s,
}
end a.B=function()local c=a.cache.B if not c then c={c=b()}a.cache.B=c end return c.c end end do local function b()
const c = a.d()
const d = a.a()
.StarterGui
const e = a.B().Dialog

return function()	if
		not c.Cache()
		or type(debug.getupvalue(c.LocalPlanters, 1)) ~= "table"
		or not getconnections(e.ButtonOverlay.MouseButton1Click)[1].Function
	then
		d:SetCore("SendNotification", {
			Title = "Warning",
			Text = "Your executor is not supported.",
			Duration = 10,
		})
		return false
	end

return true
end
end a.C=function()local c=a.cache.C if not c then c={c=b()}a.cache.C=c end return c.c end end do local function b()

local function c(d, e)
local f, g = pcall(function()
		const f = d:FindFirstChild(e)
		if f and f:IsA"ValueBase"then
			return f.Value
		end
		return nil
	end)
	if f then
		return g
	end
	return nil
end

const function d()
pcall(function()
		const e = game.PlaceVersion
		const f = c(workspace, "ServerVersion")
		warn(`[Atlas 1.3 RU] PlaceVersion: {tostring(e)} | ServerVersion: {tostring(f)}`)
	end)

return true
end

return d
end a.D=function()local c=a.cache.D if not c then c={c=b()}a.cache.D=c end return c.c end end do local function b()

const c= {
Enable=
"Включить",
Disable="Отключить",
Enabled="Включено",
Disabled="Отключено",
On="Вкл",
Off="Выкл",
None="Нет",
All="Все",
Auto="Авто",
Back="Назад",
Close="Закрыть",
Copy="Копировать",
Clear="Очистить",
Reset="Сброс",
	["Reset stats"] = "Сбросить статистику",
Load="Загрузить",
	["Save to config"] = "Сохранить в конфиг",
Filter="Фильтр",
Search="Поиск",
	["Search..."] = "Поиск...",
	["Search Results"] = "Результаты поиска",
	["Search settings by name or section"] = "Поиск настроек по названию или разделу",
	["Search settings by name or section."] = "Поиск настроек по названию или разделу.",
	["No matching pages or settings"] = "Страницы или настройки не найдены",
Share="Поделиться",
	["Share Jelly Beans"] = "Поделиться желешками",
Select="Выбрать",
Create="Создать",
	["Add profile"] = "Добавить профиль",
	["Delete config"] = "Удалить конфиг",
	["Delete profile"] = "Удалить профиль",
	["Duplicate config"] = "Дублировать конфиг",
	["Create new config"] = "Создать новый конфиг",
	["Rename selected config"] = "Переименовать выбранный конфиг",
	["Select config"] = "Выбрать конфиг",
	["Select profile"] = "Выбрать профиль",
	["Load config"] = "Загрузить конфиг",
	["Import config"] = "Импортировать конфиг",
	["Export config to clipboard"] = "Экспортировать конфиг в буфер",
	["Set config for profile"] = "Назначить конфиг профилю",
	["Copy Discord"] = "Копировать Discord",
	["Copy Link"] = "Копировать ссылку",
	["Copy Pos"] = "Копировать позицию",
	["Configure Color"] = "Настроить цвет",
	["Reset Route"] = "Сбросить маршрут",
	["Export Route"] = "Экспортировать маршрут",
	["Import Route"] = "Импортировать маршрут",
	["Open Changelogs"] = "Открыть список изменений",
	["Send Test"] = "Отправить тест",
	["Send Test (Graph)"] = "Отправить тест (график)",
	["Send Balloon Pollen"] = "Отправлять пыльцу шара",
	["Send Nectars"] = "Отправлять нектары",
	["Send Planters"] = "Отправлять плантеры",
	["Send Items"] = "Отправлять предметы",
	["Send Console"] = "Отправлять консоль",
	["Send Quest Done"] = "Отправлять завершение квеста",
	["Send Stickers"] = "Отправлять стикеры",
	["Send Beequips"] = "Отправлять пчелоснаряжение",
	["Send Digital Bee Drives"] = "Отправлять диски Digital Bee",
	["Send Dapper Bear Shop"] = "Отправлять магазин Dapper Bear",
	["Send Disconnect"] = "Отправлять отключение",
	["Send Nectars"] = "Отправлять нектары",
Home=

"Главная",
Farming="Фарм",
Combat="Бой",
Quests="Квесты",
Planters="Плантеры",
Toys="Игрушки",
RBC="RBC",
Webhook="Вебхук",
Settings="Настройки",
Config="Конфиг",
Development="Разработка",
	["Материалы"] = "Материалы",
	["Бисмас 2026"] = "Бисмас 2026",
	["Доп. плюшки"] = "Доп. плюшки",
	["Безопасность и FPS"] = "Безопасность и FPS",
Beesmas="Бисмас",
Materials="Материалы",
Features=

"Функции",
	["Face Settings"] = "Настройки взгляда",
	["Guiding Star Settings"] = "Настройки путеводной звезды",
	["Follow Player"] = "Следовать за игроком",
Badges="Значки",
Tokens="Токены",
	["Farm Settings"] = "Настройки фарма",
Red="Красные",
Blue="Синие",
White="Белые",
	["Coconuts & Showers"] = "Кокосы и ливни",
Convert="Конвертация",
	["Convert Settings"] = "Настройки конвертации",
	["Balloon Settings"] = "Настройки шара",
	["Beesmas Settings"] = "Настройки Бисмаса",
	["Sprouts & Puffs"] = "Ростки и пуффшрумы",
	["Sprout Settings"] = "Настройки ростков",
Puffshrooms="Пуффшрумы",
	["Boss Timers"] = "Таймеры боссов",
Bosses="Боссы",
Monsters="Монстры",
	["Vicious Bee"] = "Злобная пчела",
	["Windy Bee"] = "Ветреная пчела",
	["Coconut Crab"] = "Кокосовый краб",
	["Mondo Chick"] = "Цыплёнок Мондо",
	["Stump Snail"] = "Улитка-пень",
	["Ant Challenge"] = "Муравьиное испытание",
	["Quest Settings"] = "Настройки квестов",
	["Main Quest Toggles"] = "Переключатели основных квестов",
	["Repeatable Quest Toggles"] = "Переключатели повторяемых квестов",
	["Feed Settings"] = "Настройки кормления",
	["Planter Timers"] = "Таймеры плантеров",
	["Monthly Rewards"] = "Ежемесячные награды",
Miscellaneous="Разное",
Boosters="Бустеры",
	["Gummy Beacon"] = "Мармеладный маяк",
Dispensers="Раздатчики",
	["Memory Match"] = "Поиск пар",
	["Wind Shrine"] = "Алтарь ветра",
Stickers="Стикеры",
Progression="Прогресс",
	["Dapper Bear Shop"] = "Магазин Dapper Bear",
	["Nectar Condenser"] = "Конденсатор нектара",
Hive="Улей",
	["Robo Bear Challenge"] = "Испытание Robo Bear",
	["Upgrade Settings"] = "Настройки улучшений",
	["Equipment Settings"] = "Настройки снаряжения",
	["Amulet Settings"] = "Настройки амулетов",
	["Webhook Settings"] = "Настройки вебхука",
	["Graph Settings"] = "Настройки графика",
Dashboard="Дашборд",
Movement="Передвижение",
	["User Interface"] = "Интерфейс",
	["Anti Lag"] = "Антилаг",
Credits="Благодарности",
	["Create & Rename"] = "Создание и переименование",
Autoload="Автозагрузка",
	["Import & Export"] = "Импорт и экспорт",
Waypoints="Точки маршрута",
	["Live Stats Tracker"] = "Живая статистика",
	["Discord Webhook"] = "Discord-вебхук",
	["Пресеты в 1 клик"] = "Пресеты в 1 клик",
	["Расходники и бустеры"] = "Расходники и бустеры",
	["Охотник на редких мобов"] = "Охотник на редких мобов",
	["Анти-застревание и реконнект"] = "Анти-застревание и реконнект",
Humanizer="Гуманизация",
	["Safe Tween"] = "Безопасный твин",
	["Auto-Break"] = "Авто-перерыв",
	["Admin/Mod Watcher"] = "Слежение за админами/модерами",
	["FPS Boost"] = "Буст FPS",
	["AFK-режим"] = "AFK-режим",
	["Снежинки"] = "Снежинки",
	["Аномалии"] = "Аномалии",
	["Осколки рун"] = "Осколки рун",
	["Праздничные объекты"] = "Праздничные объекты",
	["Статистика"] = "Статистика",
	["Вебхук"] = "Вебхук",
	["Пресеты"] = "Пресеты",
	["Бустеры"] = "Бустеры",
	["Редкие мобы"] = "Редкие мобы",
	["Защита от застревания"] = "Защита от застревания",
	["Общие"] = "Общие",
	["Продвинутые"] = "Продвинутые",

["Anonymous Mode"] = "Анонимный режим",
	["Auto Rejoin"] = "Авто-перезаход",
	["Enable Websocket"] = "Включить Websocket",
	["Slider Text Boxes"] = "Поля ввода у ползунков",
	["Mobile Toggle Button"] = "Мобильная кнопка переключения",
	["Start Minimized"] = "Запускать свёрнутым",
	["Window Title"] = "Заголовок окна",
	["Window Background"] = "Фон окна",
	["Window Scale"] = "Масштаб окна",
	["Масштаб интерфейса"] = "Масштаб интерфейса",
	["Configure Color"] = "Настроить цвет",
	["Hide Tokens"] = "Скрыть токены",
	["Only Hide Honey Tokens"] = "Скрыть только медовые токены",
	["Hide Particles"] = "Скрыть частицы",
	["Hidden Particles"] = "Скрытые частицы",
	["Hide Duped Tokens"] = "Скрыть дублированные токены",
	["Hide Blooms"] = "Скрыть цветы",
	["Hide Marks"] = "Скрыть метки",
	["Hide Bees"] = "Скрыть пчёл",
	["Hide Flowers"] = "Скрыть цветы на поле",
	["Destroy Balloons"] = "Уничтожать шары",
	["Destroy Textures"] = "Уничтожать текстуры",
	["Destroy Decorations"] = "Уничтожать декорации",
	["Disable 3D Rendering"] = "Отключить 3D-рендеринг",
	["Hide Other Players"] = "Скрыть других игроков",
	["Hide BSS UI"] = "Скрыть интерфейс BSS",
	["Anti Lag"] = "Антилаг",
	["Use Red Cannon"] = "Использовать красную пушку",
	["Use Jump Shortcuts"] = "Использовать прыжковые сокращения",
	["Use Neonberry"] = "Использовать неоновую ягоду",
	["Use Tickets If No Sticker"] = "Использовать билеты без стикера",
	["Use Tools"] = "Использовать инструменты",
	["Use Items"] = "Использовать предметы",
	["Use Toys"] = "Использовать игрушки",
	["Use Toy"] = "Использовать игрушку",
	["Use Coconuts"] = "Использовать кокосы",
	["Use Coconut At"] = "Использовать кокос при",
	["Use Snowflake At"] = "Использовать снежинку при",
	["Use Snowflake To Convert"] = "Использовать снежинку для конвертации",
	["Use Enzymes For Converting Balloon"] = "Использовать ферменты для шара",
	["Auto Rejoin"] = "Авто-перезаход",
Field=

"Поле",
Autofarm="Автофарм",
	["Face Balloons During Tidal Surge"] = "Поворачиваться к шарам во время прилива",
	["Face Golden Balloons During Tidal Surge"] = "Поворачиваться к золотым шарам во время прилива",
	["Face Bubbles"] = "Поворачиваться к пузырям",
	["Face Golden Bubbles"] = "Поворачиваться к золотым пузырям",
	["Face Blooms"] = "Поворачиваться к цветам",
	["Face Center"] = "Поворачиваться к центру",
	["Face Fires"] = "Поворачиваться к огням",
	["Refresh Flames"] = "Обновлять огни",
	["Face Method"] = "Метод поворота",
	["Shift Lock"] = "Shift Lock",
BodyGyro="BodyGyro",
	["Farm Guiding Star"] = "Фармить путеводную звезду",
	["Allowed Fields"] = "Разрешённые поля",
Whitelist="Белый список",
Blacklist="Чёрный список",
	["Priority Fields"] = "Приоритетные поля",
Priority="Приоритет",
	["Priority 1 is more important"] = "Приоритет 1 важнее",
	["Change Field (Alt)"] = "Сменить поле (альт.)",
	["Follow PlayerField"] = "Поле игрока",
	["Farm Badges"] = "Фармить значки",
	["Allowed Badges"] = "Разрешённые значки",
	["Badges Priority"] = "Приоритет значков",
	["Highest Level"] = "Наибольший уровень",
	["Lowest Level"] = "Наименьший уровень",
	["Lowest Pollen Needed"] = "Наименьшая нужная пыльца",
	["Auto Claim Badges"] = "Авто-получение значков",
	["Farm Honey Tokens"] = "Фармить медовые токены",
	["Farm Digital Duped Tokens"] = "Фармить цифровые дублированные токены",
	["Farm Digital Smiley"] = "Фармить цифровые смайлы",
	["Farm Marks"] = "Фармить метки",
	["Farm Combo Coconuts"] = "Фармить комбо-кокосы",
	["Farm Coconuts"] = "Фармить кокосы",
	["Farm Showers"] = "Фармить ливни",
	["Farm Petals"] = "Фармить лепестки",
	["Farm Leaves"] = "Фармить листья",
	["Farm Fuzz Bombs"] = "Фармить пушистые бомбы",
	["Farm Bubbles"] = "Фармить пузыри",
	["Farm Clouds"] = "Фармить облака",
	["Farm Blooms"] = "Фармить цветы",
	["Farm Sprouts"] = "Фармить ростки",
	["Farm Pollen"] = "Фармить пыльцу",
	["Farm Mobs"] = "Фармить мобов",
	["Farm Rage Tokens"] = "Фармить токены ярости",
	["Farm Ants"] = "Фармить муравьёв",
	["Farm Winds"] = "Фармить ветра",
	["Farm Goo"] = "Фармить слизь",
	["Farm Precise"] = "Фармить точность",
	["Farm Precise Mark"] = "Фармить точную метку",
	["Farm Under Clouds"] = "Фармить под облаками",
	["Farm Under Balloons"] = "Фармить под шарами",
	["Farm Baby Love"] = "Фармить детскую любовь",
	["Farm Near Blooms"] = "Фармить рядом с цветами",
	["Farm Caustic Wax"] = "Фармить едкий воск",
	["Farm Swirled Wax"] = "Фармить витой воск",
	["Farm In Field"] = "Фармить в поле",
	["Farm Puffshrooms"] = "Фармить пуффшрумы",
	["Farm Precise"] = "Фармить точность",
	["Collect Tokens"] = "Собирать токены",
	["Collect Festive Blessing"] = "Собирать праздничное благословение",
	["Collect Goo"] = "Собирать слизь",
	["Collect Items"] = "Собирать предметы",
	["Collect Mondo Chick Loot"] = "Собирать добычу цыплёнка Мондо",
	["Collect Nectar"] = "Собирать нектар",
	["Collect Pollen"] = "Собирать пыльцу",
	["Defeat Monsters"] = "Побеждать монстров",
	["Defeat Puffshrooms"] = "Побеждать пуффшрумы",
	["Auto Kill Mondo Chick"] = "Авто-убийство цыплёнка Мондо",
	["Prepare To Kill Mondo Chick"] = "Подготовка к убийству цыплёнка Мондо",
	["Time To Kill Mondo Chick At (minutes)"] = "Время убийства цыплёнка Мондо (мин)",
	["Auto Kill Coconut Crab"] = "Авто-убийство кокосового краба",
	["Auto Kill King Beetle"] = "Авто-убийство жука-короля",
	["Auto Kill Stump Snail"] = "Авто-убийство улитки-пня",
	["Auto Kill Tunnel Bear"] = "Авто-убийство туннельного медведя",
	["Auto Kill Vicious Bee"] = "Авто-убийство злобной пчелы",
	["Auto Kill Windy Bee"] = "Авто-убийство ветреной пчелы",
	["Auto Kill Commando Chick"] = "Авто-убийство цыплёнка-коммандо",
	["Auto Kill Ladybug"] = "Авто-убийство божьей коровки",
	["Auto Kill Rhino Beetle"] = "Авто-убийство жука-носорога",
	["Auto Kill Spider"] = "Авто-убийство паука",
	["Auto Kill Mantis"] = "Авто-убийство богомола",
	["Auto Kill Scorpion"] = "Авто-убийство скорпиона",
	["Auto Kill Werewolf"] = "Авто-убийство оборотня",
	["Auto Kill Aphid"] = "Авто-убийство тли",
	["Auto Avoid Mobs"] = "Избегать мобов",
	["Auto Stick Bug"] = "Авто-палочник",
	["Auto Snowbear"] = "Авто-снежный медведь",
	["Auto Robo Party"] = "Авто-вечеринка Robo",
	["Auto Spawn Robo Party"] = "Авто-вызов вечеринки Robo",
	["Auto Coconut Dispenser"] = "Авто-раздатчик кокосов",
	["Auto Blueberry Dispenser"] = "Авто-раздатчик черники",
	["Auto Strawberry Dispenser"] = "Авто-раздатчик клубники",
	["Auto Honey Dispenser"] = "Авто-раздатчик мёда",
	["Auto Treat Dispenser"] = "Авто-раздатчик угощений",
	["Auto Ant Pass Dispenser"] = "Авто-раздатчик муравьиных пропусков",
	["Auto Robo Pass Dispenser"] = "Авто-раздатчик пропусков Robo",
	["Auto Royal Jelly Dispenser"] = "Авто-раздатчик королевского желе",
	["Auto Glue Dispenser"] = "Авто-раздатчик клея",
	["Auto Blueberry Dispenser"] = "Авто-раздатчик черники",
	["Auto Buy Ant Pass"] = "Авто-покупка муравьиного пропуска",
	["Auto Buy Robo Pass"] = "Авто-покупка пропуска Robo",
	["Auto Buy Treats"] = "Авто-покупка угощений",
	["Auto Buy Beequips"] = "Авто-покупка пчелоснаряжения",
	["Auto Delete Beequips"] = "Авто-удаление пчелоснаряжения",
	["Auto Equip Mask"] = "Авто-экипировка маски",
	["Auto Equip Tool"] = "Авто-экипировка инструмента",
	["Auto Gummy Star"] = "Авто-мармеладная звезда",
	["Auto Pop Star"] = "Авто-поп-звезда",
	["Auto Scorching Star (0 = no limit)"] = "Авто-палящая звезда (0 = без лимита)",
	["Auto Honey Mask For Balloon"] = "Авто-медовая маска для шара",
	["Auto Honey Mask For Honey Wreath"] = "Авто-медовая маска для медового венка",
	["Auto Line Up X-Flame (When >= 18)"] = "Авто-выравнивание X-Flame (при >= 18)",
	["Maintain 100x Blessing"] = "Поддерживать 100x благословение",
	["Maintain Cool Breeze When Converting"] = "Поддерживать прохладный ветерок при конвертации",
	["Convert Hive Balloon"] = "Конвертировать шар улья",
	["Convert Balloon At (blessing minutes)"] = "Конвертировать шар при (мин благословения)",
	["Convert Balloon When Bag Full"] = "Конвертировать шар при полном рюкзаке",
	["Require Max Bubble Bloat"] = "Требовать макс. надутость пузыря",
	["Convert Honey"] = "Конвертировать мёд",
	["Convert Honey At"] = "Конвертировать мёд при",
	["Convert Only When In Field"] = "Конвертировать только в поле",
	["Convert Settings"] = "Настройки конвертации",
Convert="Конвертировать",
	["Default Mask"] = "Маска по умолчанию",
	["Set this to 100 to always farm"] = "Поставьте 100, чтобы фармить всегда",
	["Instant Convert"] = "Мгновенная конвертация",
	["Instant Convert Type"] = "Тип мгновенной конвертации",
	["Ticket Converters"] = "Конвертеры билетов",
	["Micro Converter"] = "Микро-конвертер",
	["Reset When Converting"] = "Сбрасывать при конвертации",
	["Wait Before Converting"] = "Ждать перед конвертацией",
	["Time To Wait (seconds)"] = "Время ожидания (сек)",
	["Stand In Precise Crosshair"] = "Встать на точный прицел",
	["Stand In Precise Crosshair At"] = "Встать на точный прицел при",
	["Stand In Coconut To Convert"] = "Встать на кокос для конвертации",
	["Stand In Coconut At"] = "Встать на кокос при",
	["Stand In Mark To Build Scorching Boost Tokens"] = "Встать на метку для токенов палящего буста",
	["Wait For Baby Love"] = "Ждать детскую любовь",
	["Use Coconut At"] = "Использовать кокос при",
	["Use Coconuts"] = "Использовать кокосы",
	["Use Snowflake To Convert"] = "Использовать снежинку для конвертации",
	["Use Snowflake At"] = "Использовать снежинку при",
	["Use Enzymes For Converting Balloon"] = "Использовать ферменты для шара",
	["Use Snowflake At"] = "Использовать снежинку при",
	["Reroll After Buying"] = "Перебросить после покупки",
	["Reroll Bees For Digital"] = "Перебросить пчёл на цифровых",
	["Reroll If Hive Color Not Met"] = "Перебросить, если цвет улья не подходит",
	["Roll Double Passive"] = "Бросок двойной пассивки",
	["Refresh Available Rolls"] = "Обновить доступные броски",
	["Refresh Honey"] = "Обновить мёд",
Refreshing="Обновление",
	["Show Real Potential"] = "Показывать реальный потенциал",
	["Show Wax Predictor"] = "Показывать прогноз воска",
	["Available Rolls: 0?"] = "Доступно бросков: 0?",
	["Auto Plant"] = "Авто-посадка",
	["Auto Plant Sprouts"] = "Авто-посадка ростков",
	["Amount To Plant"] = "Сколько посадить",
	["Amount Left: 0?"] = "Осталось: 0?",
	["Maximum Level"] = "Максимальный уровень",
	["Minimum Level"] = "Минимальный уровень",
	["Minimum Rarity"] = "Минимальная редкость",
	["Minimum Time (seconds)"] = "Минимальное время (сек)",
	["Sprout Rarity"] = "Редкость ростка",
	["High Level Priority"] = "Приоритет высокого уровня",
	["Auto Planters"] = "Авто-плантеры",
	["Auto Harvest"] = "Авто-сбор",
	["Harvest At"] = "Собирать при",
	["Harvest At Percentage"] = "Собирать при проценте",
	["Harvest After Time"] = "Собирать после времени",
	["Time To Harvest (hours)"] = "Время до сбора (часы)",
	["Minimum (hours)"] = "Минимум (часы)",
	["Plant Planters"] = "Сажать плантеры",
Planters="Плантеры",
	["Planter Items"] = "Предметы плантера",
	["Planter Nectar"] = "Нектар плантера",
	["Planter Tokens"] = "Токены плантера",
	["Auto Nectar Condenser"] = "Авто-конденсатор нектара",
	["Do Wind Shrine"] = "Посещать алтарь ветра",
	["Donate To Wind Shrine"] = "Жертвовать алтарю ветра",
	["Donate To Wind Shrine"] = "Жертвовать алтарю ветра",
	["Min Amount To Donate"] = "Мин. сумма пожертвования",
Donate="Пожертвовать",
	["Wind Shrine"] = "Алтарь ветра",
	["Auto Donate Cloud Vials"] = "Авто-жертвовать облачные флаконы",
	["Auto Wind Shrine"] = "Авто-алтарь ветра",
	["Auto Stick Bug"] = "Авто-палочник",
	["Auto Toys"] = "Авто-игрушки",
	["Allow Gather Interrupt"] = "Разрешить прерывание сбора",
	["Gather Interrupt Whitelist"] = "Белый список прерываний",
	["Auto Honeystorm"] = "Авто-медовый шторм",
	["Auto Wealth Clock"] = "Авто-часы богатства",
	["Auto Sprout Summoner"] = "Авто-призыватель ростков",
	["Auto Meteor Shower"] = "Авто-метеорный дождь",
	["Auto Boosters"] = "Авто-бустеры",
	["Require Field Booster"] = "Требовать бустер поля",
	["Allowed Boosters"] = "Разрешённые бустеры",
	["Minimum Field Boost To Farm"] = "Мин. буст поля для фарма",
	["Wanted Field Boost"] = "Желаемый буст поля",
	["Min Time Left To Roll Dice"] = "Мин. время костей",
	["Auto Beesmas Feast"] = "Авто-пир Бисмаса",
	["Auto Candles"] = "Авто-свечи",
	["Auto Gingerbread House"] = "Авто-пряничный домик",
	["Auto Onett's Lid Art"] = "Авто-арт крышки Onett",
	["Auto Samovar"] = "Авто-самовар",
	["Auto Stockings"] = "Авто-чулки",
	["Auto Snow Machine"] = "Авто-снежная машина",
	["Check Gingerbread House"] = "Проверить пряничный домик",
	["Auto Gummy Beacon"] = "Авто-мармеладный маяк",
	["Auto Activate"] = "Авто-активация",
	["Auto Memory Match"] = "Авто-поиск пар",
	["Auto Mega Memory Match"] = "Авто-мега поиск пар",
	["Auto Extreme Memory Match"] = "Авто-экстрим поиск пар",
	["Auto Night Memory Match"] = "Авто-ночной поиск пар",
	["Auto Winter Memory Match"] = "Авто-зимний поиск пар",
	["Configure Item Blacklist"] = "Настроить чёрный список",
	["Configure Bee Priority"] = "Настроить приоритет пчёл",
	["Configure Bear Priority"] = "Настроить приоритет медведей",
	["Configure Rewards"] = "Настроить награды",
	["Configure Mutations"] = "Настроить мутации",
	["Configure Stickers"] = "Настроить стикеры",
	["Configure Token Priority"] = "Настроить приоритет токенов",
	["Configure Upgrades"] = "Настроить улучшения",
	["Configure Amulet"] = "Настроить амулет",
	["Configure Materials"] = "Настроить материалы",
	["Configure Materials (RBC)"] = "Настроить материалы (RBC)",
	["Configure Color"] = "Настроить цвет",
	["Configure Delete"] = "Настроить удаление",
	["Buy All At Once"] = "Покупать всё сразу",
	["Buy All At Once (Level)"] = "Покупать всё сразу (уровень)",
	["Buy Cog Upgrades"] = "Покупать улучшения шестерёнок",
	["Buy Custom Upgrades"] = "Покупать кастомные улучшения",
	["Cog Upgrades"] = "Улучшения шестерёнок",
	["Auto Sticker Stacker"] = "Авто-стекинг стикеров",
	["Auto Sticker Printer"] = "Авто-принтер стикеров",
	["Auto Discard Stickers"] = "Авто-выбрасывать стикеры",
	["Use Tickets If No Sticker"] = "Использовать билеты без стикера",
	["Permanently discard unplaced stickers selected in Configure Stickers (Discard)?"] = "Навсегда выбросить выбранные стикеры из настройки выбрасывания?",
	["Stacker Stickers"] = "Стикеры стекинга",
Sticker="Стикер",
Stickers="Стикеры",
	["Blacklisted Items"] = "Запрещённые предметы",
	["Auto Gifted Basic Bee"] = "Авто-одарённая базовая пчела",
	["Gifted Vicious Only"] = "Только одарённая злобная",
	["Ignore Daily If Gifted"] = "Игнорировать ежедневное, если одарённая",
	["Purchase Basic Eggs"] = "Покупка базовых яиц",
	["Purchase Royal Jelly"] = "Покупка королевского желе",
	["Purchase Treats To Level Up"] = "Покупка угощений для уровня",
	["Purchase Cooldown (mins)"] = "Кулдаун покупки (мин)",
	["Amount To Purchase (Eggs)"] = "Кол-во покупок (яйца)",
	["Amount To Purchase (RJ)"] = "Кол-во покупок (кор. желе)",
	["Allowed Bees To RJ"] = "Пчёлы для кор. желе",
	["Feed Bees"] = "Кормить пчёл",
	["Feed Bees"] = "Кормить пчёл",
	["Feed Type"] = "Тип корма",
	["Feed Amount"] = "Кол-во корма",
Feed="Кормить",
	["Level Up Bees"] = "Повышать уровень пчёл",
	["Have Bees"] = "Иметь пчёл",
	["Have Total"] = "Всего иметь",
	["Next hive slot: 0?"] = "Следующий слот улья: 0?",
	["Next item: ?"] = "Следующий предмет: ?",
	["Honey Needed: 0?"] = "Нужно мёда: 0?",
	["Auto Level Up Hive"] = "Авто-прокачка улья",
	["Auto Royal Jelly"] = "Авто-королевское желе",
	["Auto Use Royal Jelly"] = "Авто-использовать королевское желе",
	["Auto Treats"] = "Авто-угощения",
	["Auto Progression"] = "Авто-прогресс",
	["Auto Mother Bear"] = "Авто-мама-медведица",
	["Auto Black Bear"] = "Авто-чёрный медведь",
	["Auto Brown Bear"] = "Авто-бурый медведь",
	["Auto Panda Bear"] = "Авто-панда",
	["Auto Polar Bear"] = "Авто-белый медведь",
	["Auto Science Bear"] = "Авто-медведь-учёный",
	["Auto Dapper Bear"] = "Авто-Dapper Bear",
	["Auto Spirit Bear"] = "Авто-медведь-дух",
	["Auto Honey Bee"] = "Авто-медовая пчела",
	["Auto Bucko Bee"] = "Авто-Bucko Bee",
	["Auto Riley Bee"] = "Авто-Riley Bee",
	["Auto Bee Bear"] = "Авто-Bee Bear",
	["Auto Onett"] = "Авто-Onett",
	["Auto Stick Bug"] = "Авто-палочник",
	["Auto Gummy Bear"] = "Авто-мармеладный медведь",
	["Auto Ant Challenge"] = "Авто-муравьиное испытание",
	["Auto Ant Amulet"] = "Авто-муравьиный амулет",
	["Auto Cog Amulet"] = "Авто-амулет шестерёнок",
	["Auto Moon Amulet"] = "Авто-лунный амулет",
	["Auto Star Amulet"] = "Авто-звёздный амулет",
	["Auto Shell Amulet"] = "Авто-ракушечный амулет",
	["Auto King Beetle Amulet"] = "Авто-амулет жука-короля",
	["Auto Demon Mask"] = "Авто-маска демона",
	["Auto Equip Mask"] = "Авто-экипировка маски",
	["Auto Keep Old"] = "Оставлять старый",
	["Auto Claim Quests"] = "Авто-получение квестов",
	["Auto Complete Quests"] = "Авто-выполнение квестов",
	["Auto Claim Quests"] = "Авто-получение квестов",
	["Auto Buy Treats"] = "Авто-покупка угощений",
	["Auto Buy Beequips"] = "Авто-покупка пчелоснаряжения",
	["Auto Delete Beequips"] = "Авто-удаление пчелоснаряжения",
	["Beequips To Buy"] = "Покупаемое пчелоснаряжение",
	["Allowed Slots"] = "Разрешённые слоты",
	["Stop On Any Gifted"] = "Остановиться на любой одарённой",
	["Stop On Bee Rarity"] = "Остановиться на редкости пчёл",
	["Stop Farming Degraded Loot"] = "Прекратить фарм при ухудшенной добыче",
	["Ignore Field Degradation"] = "Игнорировать ухудшение поля",
	["Ignore Daily If Gifted"] = "Игнорировать ежедневное, если одарённая",
	["Only Use Stacker During RBC"] = "Использовать стекинг только в RBC",
	["Only Use Boosters During RBC"] = "Использовать бустеры только в RBC",
	["Reroll After Buying"] = "Перебросить после покупки",
	["Maximum Rerolls (Bees)"] = "Макс. перебросов (пчёлы)",
	["Maximum Rerolls (Upgrades)"] = "Макс. перебросов (улучшения)",
	["Min Time Left To Roll Dice"] = "Мин. время костей",
	["Maximum Round (Gold Cog)"] = "Макс. раунд (золотая шестерёнка)",
	["Maximum Round For Cog Quest"] = "Макс. раунд для квеста шестерёнок",
	["Maximum Round For Cog Quest"] = "Макс. раунд для квеста шестерёнок",
	["Minimum Round"] = "Мин. раунд",
	["Minimum Round (Boosters)"] = "Мин. раунд (бустеры)",
	["Minimum Round (Mask)"] = "Мин. раунд (маска)",
	["Minimum Round (Precision)"] = "Мин. раунд (точность)",
	["Minimum Round (Stacker)"] = "Мин. раунд (стекинг)",
	["Minimum Round (Tool)"] = "Мин. раунд (инструмент)",
	["Minimum Round For Reroll"] = "Мин. раунд для переброса",
	["Disable RBC When Reached Round"] = "Отключать RBC при достижении раунда",
	["Quit When Reached Round"] = "Выйти при достижении раунда",
	["This is useful for when you want to do the next round manually"] = "Полезно, если хотите пройти следующий раунд вручную",
	["This uses the settings in Combat > Ant Challenge"] = "Использует настройки из Бой > Муравьиное испытание",
	["Prepare To Kill Mondo Chick"] = "Подготовка к убийству цыплёнка Мондо",
	["Craft Ingredients"] = "Ингредиенты крафта",
	["Craft Items"] = "Предметы крафта",
Craft="Скрафтить",
	["Item Name"] = "Название предмета",
	["Select Position (Bee)"] = "Выбрать позицию (пчела)",
Level="Уровень",
	["Min Level"] = "Мин. уровень",
	["Max Level"] = "Макс. уровень",
	["Target Level"] = "Целевой уровень",
Amount="Количество",
Minimum="Минимум",
Maximum="Максимум",
Progress="Прогресс",
Description="Описание",
Title="Название",
Message="Сообщение",
Method="Метод",
Path="Путь",
Value="Значение",
Color="Цвет",
Hex="HEX",
RGB="RGB",
Preset="Пресет",
Profile="Профиль",
Configure="Настроить",
	["Requirements: ?"] = "Требования: ?",
	["Coconut Crab: 0?"] = "Кокосовый краб: 0?",
	["King Beetle: 0?"] = "Жук-король: 0?",
	["Stump Snail: 0?"] = "Улитка-пень: 0?",
	["Tunnel Bear: 0?"] = "Туннельный медведь: 0?",
	["Commando Chick: 0?"] = "Цыплёнок-коммандо: 0?",
	["Planter 1: 0?"] = "Плантер 1: 0?",
	["Planter 2: 0?"] = "Плантер 2: 0?",
	["Planter 3: 0?"] = "Плантер 3: 0?",
	["Planter In "] = "Плантер в ",
Farm="Фарм",
Auto="Авто",
	["Help Alt"] = "Помощь (Alt)",
Ignore="Игнорировать",
Custom="Кастомный",
Default="По умолчанию",
Back="Назад",
	["External Tools:"] = "Внешние инструменты:",
	["Open Roblox Console"] = "Открыть консоль Roblox",
	["Open Remote Spy"] = "Открыть Remote Spy",
	["Open Dex"] = "Открыть Dex",
	["Open Mesh Editor"] = "Открыть редактор мешей",
	["Draw Pathfinding Routes"] = "Рисовать маршруты",
	["Default route is blue."] = "Маршрут по умолчанию синий.",
	["Documentation and hive features are not done yet"] = "Документация и функции улья ещё не готовы",
	["This is not done yet"] = "Это ещё не готово",
	["Warning: Buying all at once using custom amounts that are not possible in the game (basic eggs >1) could be detected, use at your own risk"] = "Внимание: покупка всего сразу с недоступным в игре количеством (базовые яйца > 1) может быть обнаружена, используйте на свой риск",
	["Uses stingers when you have Star Saw and another SSA passive active."] = "Использует жала при активной Star Saw и другой пассивке SSA.",
	["Will always collect if smiley expires in less than 6 seconds"] = "Всегда собирать, если смайл истекает менее чем через 6 сек.",
	["This hides names at hives and alerts (client side)"] = "Скрывает имена у ульев и в оповещениях (на клиенте)",
	["This will disable graphs and live field updates when following other atlas players."] = "Отключит графики и живые обновления полей при следовании за другими игроками Atlas.",
	["This will replace your loaded config"] = "Это заменит ваш загруженный конфиг",
	["This will stop after finding an amulet to replace"] = "Остановится после нахождения амулета для замены",
	["This will not work if both are true:"] = "Не сработает, если включены оба пункта:",
	["If to stop farming when planters or other things are ready"] = "Прекращать фарм, когда плантеры или другое готово",
	["Requires a field booster before using any other boosters"] = "Требует бустер поля перед использованием других бустеров",
	["Webhook Interval (minutes)"] = "Интервал вебхука (мин)",
	["Disconnect Ping ID"] = "ID пинга при отключении",
	["Enable Dashboard"] = "Включить дашборд",
	["API Key"] = "API-ключ",
	["Enable Webhook"] = "Включить вебхук",
	["Webhook URL"] = "URL вебхука",
	["Script by chris12089"] = "Скрипт от chris12089",
	["Dashboard by rosegoldisntgay"] = "Дашборд от rosegoldisntgay",
	["Thanks to everyone who donated!"] = "Спасибо всем, кто донатил!",
	["Uptime: 00:00:00"] = "Аптайм: 00:00:00",
	["Server Uptime: 00:00:00"] = "Аптайм сервера: 00:00:00",
	["Session Honey: 0?"] = "Мёд за сессию: 0?",
	["Honey Per Hour: 0?"] = "Мёд в час: 0?",
	["Loaded config: ?"] = "Загружен конфиг: ?",
	["Autoload profile: ?"] = "Профиль автозагрузки: ?",
	["Not saved/imported:"] = "Не сохраняется/импортируется:",
	["- Webhook URL, Dashboard API key"] = "- URL вебхука, API-ключ дашборда",
	["- Sticker discard and bq discard"] = "- Выбрасывание стикеров и пчелоснаряжения",
	["- Hide other players is enabled"] = "- Включено скрытие других игроков",
	["- Websocket is disabled"] = "- Websocket отключён",
	["Atlas Console"] = "Консоль Atlas",
	["Color Picker"] = "Выбор цвета",
	["Smiley Conditions"] = "Условия смайлов",
Changelogs="Список изменений",
	["Atlas 1.3 RU — Ultimate Beesmas Edition"] = "Atlas 1.3 RU — Ultimate Beesmas Edition",
	["Доп. плюшки"] = "Доп. плюшки",

["Dandelion Field"] = "Поле одуванчиков",
	["Sunflower Field"] = "Поле подсолнухов",
	["Mushroom Field"] = "Грибное поле",
	["Clover Field"] = "Клеверное поле",
	["Blue Flower Field"] = "Поле синих цветов",
	["Bamboo Field"] = "Бамбуковое поле",
	["Spider Field"] = "Паучье поле",
	["Strawberry Field"] = "Клубничное поле",
	["Pineapple Patch"] = "Ананасовая грядка",
	["Stump Field"] = "Поле пней",
	["Cactus Field"] = "Кактусовое поле",
	["Pumpkin Patch"] = "Тыквенная грядка",
	["Pine Tree Forest"] = "Сосновый лес",
	["Rose Field"] = "Розовое поле",
	["Mountain Top Field"] = "Горное поле",
	["Coconut Field"] = "Кокосовое поле",
	["Pepper Patch"] = "Перечная грядка",
	["Ant Field"] = "Муравьиное поле",
None="Нет",

["Paper Planter"] = "Бумажный плантер",
	["Ticket Planter"] = "Билетный плантер",
	["Sticker Planter"] = "Плантер стикеров",
	["Festive Planter"] = "Праздничный плантер",
	["Plastic Planter"] = "Пластиковый плантер",
	["Candy Planter"] = "Конфетный плантер",
	["Red Clay Planter"] = "Красный глиняный плантер",
	["Blue Clay Planter"] = "Синий глиняный плантер",
	["Tacky Planter"] = "Липкий плантер",
	["Pesticide Planter"] = "Плантер с пестицидами",
	["Petal Planter"] = "Лепестковый плантер",
	["Heat-Treated Planter"] = "Термообработанный плантер",
	["Hydroponic Planter"] = "Гидропонный плантер",
	["The Planter Of Plenty"] = "Плантер изобилия",
Gumdrops="Мармеладки",
Stinger="Жало",
Stingers="Жала",
Enzymes="Ферменты",
Glue="Клей",
Oil="Масло",
Snowflake="Снежинка",
Snowflakes="Снежинки",
	["Blue Extract"] = "Синий экстракт",
	["Red Extract"] = "Красный экстракт",
	["Jelly Beans"] = "Желейные бобы",
	["Cloud Vial"] = "Облачный флакон",
	["Tropical Drink"] = "Тропический напиток",
	["Purple Potion"] = "Фиолетовое зелье",
	["Super Smoothie"] = "Супер-смузи",
Bitterberry="Горькая ягода",
Neonberry="Неоновая ягода",
Moon="Луна",
	["Field Booster"] = "Бустер поля",
	["Blue Field Booster"] = "Синий бустер поля",
	["Red Field Booster"] = "Красный бустер поля",
	["Loaded Dice"] = "Заряженные кости",
	["Smooth Dice"] = "Ровные кости",
	["Field Dice"] = "Кости поля",
Glitter="Блёстки",
Whirligig="Вертушка",
Coconut="Кокос",
Coconuts="Кокосы",
Strawberry="Клубника",
Blueberry="Черника",
	["Basic Egg"] = "Базовое яйцо",
	["Silver Egg"] = "Серебряное яйцо",
	["Gold Egg"] = "Золотое яйцо",
	["Diamond Egg"] = "Алмазное яйцо",
	["Mythic Egg"] = "Мифическое яйцо",
	["Star Egg"] = "Звёздное яйцо",
	["Gifted Silver Egg"] = "Одарённое серебряное яйцо",
	["Gifted Gold Egg"] = "Одарённое золотое яйцо",
	["Gifted Diamond Egg"] = "Одарённое алмазное яйцо",
	["Gifted Mythic Egg"] = "Одарённое мифическое яйцо",
	["Royal Jelly"] = "Королевское желе",
Tickets="Билеты",
Treats="Угощения",
	["Star Saw"] = "Звёздная пила",
	["Star Saw Whitelist"] = "Белый список Star Saw",
	["Stingers Whitelist"] = "Белый список жал",
	["Gummy Beacon"] = "Мармеладный маяк",
Dice="Кости",
Red="Красный",
Blue="Синий",
White="Белый",
Gold="Золотой",
Glitched="Глитчевый",
Common="Обычный",
Rare="Редкий",
Epic="Эпический",
	["Epic+"] = "Эпический+",
Legendary="Легендарный",
Mythic="Мифический",
	["Any Common"] = "Любой обычный",
	["Any Rare"] = "Любой редкий",
	["Any Epic"] = "Любой эпический",
	["Any Legendary"] = "Любой легендарный",
	["Any Mythic"] = "Любой мифический",
Beesmas="Бисмас",
Winter="Зима",
Xmas="Рождество",
Night="Ночь",
	["Day Only"] = "Только днём",
	["Night Only"] = "Только ночью",
	["Daily Reward Only"] = "Только ежедневная награда",
Gummy="Мармеладный",
	["Pop Star"] = "Поп-звезда",
	["Scorching Star"] = "Палящая звезда",
	["Gummy Star"] = "Мармеладная звезда",
	["Gummy Star Aura"] = "Аура мармеладной звезды",
	["Pop Star Aura"] = "Аура поп-звезды",
	["Scorching Star Aura"] = "Аура палящей звезды",
	["Cool Breeze"] = "Прохладный ветерок",
	["Cloud Boost"] = "Облачный буст",
	["Cloud Boost+"] = "Облачный буст+",
	["Festive Mark"] = "Праздничная метка",
	["Bear morph"] = "Превращение в медведя",
	["Baby love"] = "Детская любовь",
Inspire="Вдохновение",
Focus="Фокус",
	["Red boost"] = "Красный буст",
	["Blue boost"] = "Синий буст",
	["Duped tokens in field"] = "Дублированные токены на поле",
	["Marks in field"] = "Метки на поле",
	["Bear Morph"] = "Превращение в медведя",
	["Baby Love"] = "Детская любовь",
Inspire="Вдохновение",
Focus="Фокус",
	["Red Boost"] = "Красный буст",
	["Blue Boost"] = "Синий буст",
Haste="Ускорение",
Melody="Мелодия",
Scratch="Царапина",
	["Inflate Balloon"] = "Надуть шар",
	["Surprise Party"] = "Сюрприз-вечеринка",
	["Fuzz Bombs"] = "Пушистые бомбы",
	["Pollen Haze"] = "Пыльцевая дымка",
	["Target Practice"] = "Тренировка цели",
	["Flame Fuel"] = "Топливо для огня",
	["Summon Frog"] = "Призыв лягушки",
	["Pollen Mark"] = "Пыльцевая метка",
	["Honey Mark"] = "Медовая метка",
	["Mark Surge"] = "Всплеск меток",
	["Festive Gift"] = "Праздничный подарок",
Inferno="Инферно",
Triangulate="Триангуляция",
Tornado="Торнадо",
	["Mondo Chick"] = "Цыплёнок Мондо",
	["King Beetle"] = "Жук-король",
	["Coconut Crab"] = "Кокосовый краб",
	["Stump Snail"] = "Улитка-пень",
	["Tunnel Bear"] = "Туннельный медведь",
	["Commando Chick"] = "Цыплёнок-коммандо",
	["Vicious Bee"] = "Злобная пчела",
	["Windy Bee"] = "Ветреная пчела",
Snowbear="Снежный медведь",
	["Stick Bug"] = "Палочник",
	["Party Cogmower"] = "Вечериночный когомовер",
	["Party Cogturret"] = "Вечериночная коготурель",
	["Party Mechsquito"] = "Вечериночный мехскомар",
	["Party Mega Mechsquito"] = "Вечериночный мега-мехскомар",
Ant="Муравей",
Ladybug="Божья коровка",
	["Rhino Beetle"] = "Жук-носорог",
Spider="Паук",
Mantis="Богомол",
Scorpion="Скорпион",
Werewolf="Оборотень",
Aphid="Тля",
Ladybug="Божья коровка",
Puffshroom="Пуффшрум",
Puffshrooms="Пуффшрумы",
Sprout="Росток",
Sprouts="Ростки",
	["Blue Flower"] = "Синий цветок",
	["Red Flower"] = "Красный цветок",
	["White Flower"] = "Белый цветок",
Planter="Плантер",
	["Planter In "] = "Плантер в ",
Level="Уровень",
	["Min Level"] = "Мин. уровень",
	["Max Level"] = "Макс. уровень",
Hive="Улей",
Field="Поле",
Pollen="Пыльца",
Honey="Мёд",
Bag="Рюкзак",
Backpack="Рюкзак",
Status="Статус",
Task="Задача",
Anomaly="Аномалия",
Rune="Руна",
Shard="Осколок",
Snow="Снег",
Flake="Снежинка",
Gingerbread="Пряник",
Present="Подарок",
Stocking="Чулок",
Feast="Пир",
Samovar="Самовар",
Candles="Свечи",
Wreath="Венок",
Bramble="Ежевика",
Bamboo="Бамбук",
Beam="Луч",
	["Beesmas Feast"] = "Пир Бисмаса",
	["Honeyday Candles"] = "Свечи Honeyday",
	["Honey Wreath"] = "Медовый венок",
	["Onett's Lid Art"] = "Арт крышки Onett",
	["Snow Machine"] = "Снежная машина",
	["Gingerbread House"] = "Пряничный домик",
Stockings="Чулки",
	["Gummy Beacon"] = "Мармеладный маяк",

["Снежинки"] = "Снежинки",
	["Собирать снежинки автоматически"] = "Собирать снежинки автоматически",
	["Дистанция сбора снежинок"] = "Дистанция сбора снежинок",
	["Приоритет снежинок в снегопад"] = "Приоритет снежинок в снегопад",
	["Авто-прохождение аномалий"] = "Авто-прохождение аномалий",
	["Бамбук (мини-игра)"] = "Бамбук (мини-игра)",
	["Ежевика (Bramble)"] = "Ежевика (Bramble)",
	["Лучи подсолнуха (Beams)"] = "Лучи подсолнуха (Beams)",
	["Авто-использование осколков рун"] = "Авто-использование осколков рун",
	["Таймер рун (сек)"] = "Таймер рун (сек)",
	["Только без активной аномалии"] = "Только без активной аномалии",
	["Авто-сбор праздничных объектов"] = "Авто-сбор праздничных объектов",
	["Пир (Feast)"] = "Пир (Feast)",
	["Свечи (Candles)"] = "Свечи (Candles)",
	["Пряничный домик"] = "Пряничный домик",
	["Самовар"] = "Самовар",
	["Венок (Wreath)"] = "Венок (Wreath)",
	["Чулки (Stockings)"] = "Чулки (Stockings)",
	["Снежная машина"] = "Снежная машина",
	["Гирлянда (Lights)"] = "Гирлянда (Lights)",
	["Арт крышки (Lid Art)"] = "Арт крышки (Lid Art)",
	["Снежный медведь"] = "Снежный медведь",
	["Статус снежинок"] = "Статус снежинок",
	["Статус аномалий"] = "Статус аномалий",
	["Статус рун"] = "Статус рун",
	["Статус объектов"] = "Статус объектов",
	["Мёд за сессию"] = "Мёд за сессию",
	["Мёд в час"] = "Мёд в час",
	["Снежинок собрано"] = "Снежинок собрано",
	["Жал использовано"] = "Жал использовано",
	["Осколков рун использовано"] = "Осколков рун использовано",
	["Сбросить статистику"] = "Сбросить статистику",
	["Включить вебхук"] = "Включить вебхук",
	["URL вебхука"] = "URL вебхука",
	["Отправить тест"] = "Отправить тест",
	["Отчёт через 15 мин"] = "Отчёт через 15 мин",
	["Отчёт через 30 мин"] = "Отчёт через 30 мин",
	["Отчёт через 60 мин"] = "Отчёт через 60 мин",
	["Отправлять события"] = "Отправлять события",
	["Пресет: осторожный"] = "Пресет: осторожный",
	["Пресет: максимальный фарм"] = "Пресет: максимальный фарм",
	["Пресет: Бисмас 2026"] = "Пресет: Бисмас 2026",
	["Пресет: AFK"] = "Пресет: AFK",
	["Авто-расходники"] = "Авто-расходники",
	["Использовать снежинки"] = "Использовать снежинки",
	["Использовать жала"] = "Использовать жала",
	["Использовать мармеладки"] = "Использовать мармеладки",
	["Авто-бустеры"] = "Авто-бустеры",
	["Поле для бустеров"] = "Поле для бустеров",
	["Использовать кости поля"] = "Использовать кости поля",
	["Использовать блёстки"] = "Использовать блёстки",
	["Интервал бустеров (сек)"] = "Интервал бустеров (сек)",
	["Охотник на редких мобов"] = "Охотник на редких мобов",
	["Возвращаться на поле после охоты"] = "Возвращаться на поле после охоты",
	["Интервал охоты (сек)"] = "Интервал охоты (сек)",
	["Цели охоты"] = "Цели охоты",
	["Охотиться на ростки"] = "Охотиться на ростки",
	["Анти-застревание"] = "Анти-застревание",
	["Таймаут застревания (сек)"] = "Таймаут застревания (сек)",
	["Порог Y для телепорта"] = "Порог Y для телепорта",
	["Авто-реконнект"] = "Авто-реконнект",
	["Гуманизация (jitter/дуги)"] = "Гуманизация (jitter/дуги)",
	["Сила дрожания"] = "Сила дрожания",
	["Безопасный твин (лимит скорости)"] = "Безопасный твин (лимит скорости)",
	["Скорость твина"] = "Скорость твина",
	["Авто-перерыв"] = "Авто-перерыв",
	["Перерыв от (мин)"] = "Перерыв от (мин)",
	["Перерыв до (мин)"] = "Перерыв до (мин)",
	["Работать от (мин)"] = "Работать от (мин)",
	["Работать до (мин)"] = "Работать до (мин)",
	["Статус перерыва"] = "Статус перерыва",
	["Слежение за админами/модерами"] = "Слежение за админами/модерами",
	["Действие при админе"] = "Действие при админе",
	["ID группы BSS"] = "ID группы BSS",
	["Буст FPS (частицы/трейлы/...)"] = "Буст FPS (частицы/трейлы/...)",
	["Частицы"] = "Частицы",
	["Трейлы"] = "Трейлы",
	["Декали"] = "Декали",
	["Тени"] = "Тени",
	["Блики"] = "Блики",
	["Статус FPS"] = "Статус FPS",
	["Чёрный экран AFK (3D Render Off)"] = "Чёрный экран AFK (3D Render Off)",
	["Вернуть 3D"] = "Вернуть 3D",
	["Пауза"] = "Пауза",
	["Переход на сервер"] = "Переход на сервер",
	["Включить"] = "Включить",
	["Включено"] = "Включено",
	["Выключено"] = "Выключено",
	["Активно"] = "Активно",
	["Ожидание"] = "Ожидание",
	["Нет активной аномалии"] = "Нет активной аномалии",
	["Аномалия активна"] = "Аномалия активна",
	["Сбор снежинок"] = "Сбор снежинок",
	["Снегопад"] = "Снегопад",
	["Обычный режим"] = "Обычный режим",
	["Руны готовы"] = "Руны готовы",
	["Руны на кулдауне"] = "Руны на кулдауне",
	["Объекты собраны"] = "Объекты собраны",
	["Объектов рядом нет"] = "Объектов рядом нет",
	["AFK-перерыв"] = "AFK-перерыв",
	["Работает"] = "Работает",
	["Админ обнаружен — пауза"] = "Админ обнаружен — пауза",
	["Админ обнаружен — переход"] = "Админ обнаружен — переход",
	["Реконнект..."] = "Реконнект...",
	["Застревание устранено"] = "Застревание устранено",

["Action Failed"] = "Действие не выполнено",
	["Action Failed: {id}"] = "Ошибка действия: {id}",
	["Task Failed"] = "Задача не выполнена",
	["Task Error: {name}"] = "Ошибка задачи: {name}",
	["Failed to save config"] = "Не удалось сохранить конфиг",
	["Config action failed"] = "Ошибка действия с конфигом",
	["There is nothing to copy"] = "Нечего копировать",
	["Console output copied"] = "Вывод консоли скопирован",
	["Copy failed: {err}"] = "Ошибка копирования: {err}",
	["Notification action failed: {err}"] = "Ошибка действия уведомления: {err}",
	["Copied the invite! (discord.gg/KevBAZ3SE9)"] = "Приглашение скопировано! (discord.gg/KevBAZ3SE9)",
	["You must enable the red cannon"] = "Нужно включить красную пушку",
	["You must join the bss group"] = "Нужно вступить в группу BSS",
	["No path found"] = "Путь не найден",
	["No bee selected"] = "Пчела не выбрана",
	["No active memory match game found"] = "Активная игра «Поиск пар» не найдена",
	["Invalid slot button"] = "Некорректная кнопка слота",
	["Failed to equip"] = "Не удалось экипировать",
	["Failed to press convert button"] = "Не удалось нажать кнопку конвертации",
	["No path to precise found"] = "Путь к точной метке не найден",
Equiping="Экипировка",
	["Using material:"] = "Использование материала:",
	["Planting sprout in"] = "Посадка ростка в",
Farming="Фарм",
Converting="Конвертация",
	["honey for rbc"] = "мёд для RBC",
	["Following player in"] = "Следование за игроком в",
Town="Город",
	["Connected to websocket in"] = "Подключение к websocket за",
	["Failed to connect to websocket:"] = "Ошибка подключения к websocket:",
Received="Получено",
	["Connection to websocket closed"] = "Соединение websocket закрыто",
Sending="Отправка",
Warn="Предупреждение",
Error="Ошибка",
Info="Информация",
Console="Консоль",
Discord="Discord",
Waypoint="Точка маршрута",
	["Moving to"] = "Движение к",
	["Config Loaded"] = "Конфиг загружен",
	["Config Duplicated"] = "Конфиг дублирован",
	["Config Saved"] = "Конфиг сохранён",
	["Config Deleted"] = "Конфиг удалён",
	["Config Created"] = "Конфиг создан",
	["Config Renamed"] = "Конфиг переименован",
	["Config Exported"] = "Конфиг экспортирован",
	["Config Imported"] = "Конфиг импортирован",
	["Profile Selected"] = "Профиль выбран",
	["Profile Added"] = "Профиль добавлен",
	["Profile Set"] = "Профиль назначен",
	["Profile Deleted"] = "Профиль удалён",
	["Deleted config"] = "Конфиг удалён",
	["Copied config to clipboard"] = "Конфиг скопирован в буфер",
	["Imported config from JSON"] = "Конфиг импортирован из JSON",
	["Deleted autoload profile"] = "Профиль автозагрузки удалён",
	["Set config for profile"] = "Конфиг назначен профилю",
	["Config Created"] = "Конфиг создан",
	["Config action failed"] = "Ошибка действия с конфигом",
	["Initial release - basically all features are missing"] = "Первый релиз — большинство функций пока отсутствуют",
	["Atlas 1.3 RU — Ultimate Beesmas Edition: Beesmas 2026, QoL, защита и новый интерфейс"] = "Atlas 1.3 RU — Ultimate Beesmas Edition: Бисмас 2026, QoL, защита и новый интерфейс",
Controls="Управление",
Graph="График",
Unknown="Неизвестно",
Ready="Готово",
Stopped="Остановлено",
Paused="Пауза",
Pause="Пауза",
	["Server Hop"] = "Смена сервера",
	["Server hop"] = "Смена сервера",
Beesmas="Бисмас",
	["Beesmas 2026"] = "Бисмас 2026",
Manual="Вручную",
Cycles="Циклы",
Comforting="Успокаивающий",
Motivating="Мотивирующий",
Satisfying="Удовлетворяющий",
Refreshing="Освежающий",
Invigorating="Бодрящий",
BasicBee="Базовая пчела",
BomberBee="Пчела-бомбардир",
BraveBee="Храбрая пчела",
BumbleBee="Пчела-шмель",
CoolBee="Крутая пчела",
HastyBee="Торопливая пчела",
LookerBee="Пчела-наблюдатель",
RadBee="Клёвая пчела",
RascalBee="Пчела-озорник",
StubbornBee="Упрямая пчела",
	["Face Direction"] = "Смотреть в заданную сторону",
	["Direction To Face"] = "Направление взгляда",
North="Север",
West="Запад",
South="Юг",
East="Восток",
}

const d= {
auto="авто",
farm="фарм",
farming="фарм",
to="к",
	["for"] = "для",
field="поле",
fields="поля",
bear="медведь",
bears="медведи",
config="конфиг",
configs="конфиги",
planter="плантер",
planters="плантеры",
settings="настройки",
setting="настройка",
bee="пчела",
bees="пчёлы",
use="использовать",
using="использование",
star="звезда",
mask="маска",
masks="маски",
kill="убийство",
kills="убийства",
configure="настроить",
honey="мёд",
minimum="минимум",
maximum="максимум",
max="макс",
min="мин",
match="поиск пар",
level="уровень",
	["in"] = "в",
at="при",
convert="конвертация",
tokens="токены",
token="токен",
send="отправлять",
memory="память",
when="когда",
amulet="амулет",
round="раунд",
egg="яйцо",
eggs="яйца",
hide="скрыть",
profile="профиль",
buy="покупать",
only="только",
red="красный",
blue="синий",
white="белый",
gummy="мармеладный",
face="поворот",
gifted="одарённый",
coconut="кокос",
collect="собирать",
stickers="стикеры",
sticker="стикер",
amount="количество",
items="предметы",
item="предмет",
ant="муравей",
ants="муравьи",
balloon="шар",
balloons="шары",
any="любой",
jelly="желе",
time="время",
party="вечеринка",
priority="приоритет",
maximum="максимум",
allowed="разрешённые",
duped="дублированные",
quest="квест",
quests="квесты",
cog="шестерёнка",
hive="улей",
harvest="сбор",
boosters="бустеры",
booster="бустер",
robo="робо",
stop="остановить",
	["if"] = "если",
purchase="покупка",
	["not"] = "не",
coconuts="кокосы",
webhook="вебхук",
tool="инструмент",
discard="выбросить",
copy="копировать",
stand="стоять",
precise="точный",
up="вверх",
other="другие",
all="все",
basic="базовый",
will="будет",
beetle="жук",
search="поиск",
are="являются",
mondo="мондо",
chick="цыплёнок",
materials="материалы",
open="открыть",
enable="включить",
royal="королевский",
	["do"] = "делать",
gold="золото",
console="консоль",
boost="буст",
blooms="цветы",
nectar="нектар",
	["and"] = "и",
	["or"] = "или",
wind="ветер",
shrine="алтарь",
pollen="пыльца",
selected="выбранный",
dapper="даппер",
whitelist="белый список",
night="ночь",
badges="значки",
toys="игрушки",
loaded="загружено",
dice="кости",
reset="сброс",
converting="конвертация",
after="после",
seconds="секунд",
donate="пожертвовать",
reroll="переброс",
goo="слизь",
during="во время",
stacker="стекинг",
pass="пропуск",
challenge="испытание",
discord="дискорд",
deleted="удалён",
color="цвет",
beequips="пчелоснаряжение",
dashboard="дашборд",
by="от",
stump="пень",
saw="пила",
delete="удалить",
cloud="облако",
bubbles="пузыри",
equip="экипировать",
disable="отключить",
digital="цифровой",
upgrades="улучшения",
king="король",
plant="сажать",
route="маршрут",
refresh="обновить",
window="окно",
select="выбрать",
mythic="мифический",
shop="магазин",
moon="луна",
vicious="злобный",
tunnel="туннельный",
commando="коммандо",
demon="демон",
passive="пассивка",
crab="краб",
before="перед",
sprouts="ростки",
once="сразу",
xmas="рождество",
smiley="смайлы",
method="метод",
beesmas="бисмас",
autoload="автозагрузка",
types="типы",
petal="лепесток",
petals="лепестки",
rewards="награды",
combo="комбо",
puffshrooms="пуффшрумы",
puffshrooms="пуффшрумы",
mobs="мобы",
mob="моб",
button="кнопка",
on="вкл",
off="выкл",
rarity="редкость",
features="функции",
diamond="алмазный",
sprout="росток",
snail="улитка",
imported="импортировано",
patch="грядка",
enabled="включено",
craft="крафт",
tidal="прилив",
surge="волна",
copied="скопировано",
winter="зима",
failed="ошибка",
destroy="уничтожать",
import="импорт",
aura="аура",
snowflake="снежинка",
name="название",
mega="мега",
next="следующий",
mark="метка",
marks="метки",
maintain="поддерживать",
set="установить",
players="игроки",
pop="поп",
blessing="благословение",
minutes="минуты",
have="иметь",
daily="ежедневно",
export="экспорт",
default="по умолчанию",
epic="эпический",
timers="таймеры",
wait="ждать",
showers="ливни",
custom="кастомный",
stingers="жала",
done="готово",
festive="праздничный",
caustic="едкий",
polar="полярный",
rejoin="перезаход",
brown="бурый",
bucko="бако",
rename="переименовать",
rare="редкий",
panda="панда",
crosshair="прицел",
beans="бобы",
hours="часы",
onett="онетт",
require="требовать",
load="загрузить",
blacklist="чёрный список",
interval="интервал",
prioritise="приоритет",
always="всегда",
text="текст",
particles="частицы",
cool="прохладный",
breeze="ветерок",
must="нужно",
bss="BSS",
riley="райли",
enzymes="ферменты",
strawberry="клубника",
api="API",
key="ключ",
common="обычный",
line="линия",
spirit="дух",
nectars="нектары",
monthly="ежемесячные",
rerolls="перебросы",
left="осталось",
roll="бросок",
toggles="переключатели",
oil="масло",
alt="альт",
homepage="главная",
windy="ветреный",
cannon="пушка",
wreath="венок",
mutations="мутации",
active="активный",
slider="ползунок",
beacon="маяк",
clay="глина",
needed="нужно",
changelogs="список изменений",
check="проверить",
show="показать",
instant="мгновенный",
type="тип",
mechsquito="мехскомар",
claim="получить",
science="наука",
rage="ярость",
share="поделиться",
title="заголовок",
drives="диски",
golden="золотой",
toy="игрушка",
defeat="победить",
mother="мама",
baby="детский",
love="любовь",
available="доступно",
rolls="броски",
stick="палочник",
bug="жук",
monsters="монстры",
test="тест",
reached="достигнут",
allow="разрешить",
gather="сбор",
interrupt="прерывание",
section="раздел",
lowest="наименьший",
websocket="websocket",
disabled="отключено",
loot="добыча",
buying="покупка",
glue="клей",
replace="заменить",
precision="точность",
gumdrops="мармеладки",
graph="график",
silver="серебряный",
condenser="конденсатор",
ticket="билет",
slot="слот",
spider="паук",
url="URL",
gingerbread="пряничный",
house="домик",
shell="ракушка",
atlas="Atlas",
fires="огни",
highest="наибольший",
saved="сохранено",
clipboard="буфер",
bubble="пузырь",
under="под",
create="создать",
extreme="экстрим",
server="сервер",
snowbear="снежный медведь",
guiding="путеводный",
treats="угощения",
black="чёрный",
tools="инструменты",
combat="бой",
yet="ещё",
disconnect="отключение",
ignore="игнорировать",
progression="прогресс",
action="действие",
uptime="аптайм",
extract="экстракт",
swirled="витой",
fire="огонь",
miscellaneous="разное",
scale="масштаб",
winds="ветра",
anti="анти",
lag="лаг",
header="заголовок",
dispensers="раздатчики",
stinger="жало",
draw="рисовать",
pathfinding="поиск пути",
routes="маршруты",
hex="HEX",
mushroom="гриб",
meteor="метеор",
shower="ливень",
requires="требует",
value="значение",
spawn="вызвать",
stockings="чулки",
important="важно",
upgrade="улучшение",
pesticide="пестицид",
expires="истекает",
less="меньше",
than="чем",
rhino="носорог",
glitter="блёстки",
link="ссылка",
stats="статистика",
hidden="скрытые",
flowers="цветы",
dark="тёмный",
scythe="коса",
progress="прогресс",
join="вступить",
group="группа",
path="путь",
bamboo="бамбук",
duplicated="дублирован",
comforting="успокаивающий",
renamed="переименован",
work="работать",
both="оба",
	["true"] = "истина",
tide="прилив",
popper="поппер",
candy="конфетный",
prepare="подготовить",
repeatable="повторяемый",
activate="активировать",
preset="пресет",
session="сессия",
leaves="листья",
change="сменить",
mobile="мобильный",
toggle="переключатель",
micro="микро",
converter="конвертер",
picker="выбор",
puffs="пуффы",
dex="Dex",
paper="бумажный",
score="счёт",
found="найдено",
sunflower="подсолнух",
bosses="боссы",
cactus="кактус",
target="цель",
favour="польза",
predictor="прогноз",
boss="босс",
ants="муравьи",
permanently="навсегда",
unplaced="неразмещённые",
description="описание",
back="назад",
summoner="призыватель",
pumpkin="тыква",
accessory="аксессуар",
clear="очистить",
quit="выйти",
purple="фиолетовый",
potion="зелье",
invalid="некорректный",
motivating="мотивирующий",
cycle="цикл",
cycles="циклы",
satisfying="удовлетворяющий",
refreshing="освежающий",
invigorating="бодрящий",
another="другой",
results="результаты",
dandelion="одуванчик",
tickets="билеты",
jump="прыжок",
shortcuts="сокращения",
candles="свечи",
plenty="изобилие",
fuzz="пушистый",
bombs="бомбы",
warning="предупреждение",
	["warning:"] = "внимание:",
amounts="количества",
that="которые",
possible="возможно",
could="может",
detected="обнаружено",
own="свой",
risk="риск",
smooth="ровный",
info="инфо",
near="рядом",
place="место",
sprinkler="спринклер",
samovar="самовар",
rendering="рендеринг",
switch="переключатель",
documentation="документация",
controls="управление",
degradation="ухудшение",
external="внешние",
npcs="NPC",
textures="текстуры",
bar="панель",
countdown="отсчёт",
invite="приглашение",
double="двойной",
none="нет",
aphid="тля",
ingredients="ингредиенты",
whirligig="вертушка",
keep="оставлять",
old="старый",
day="день",
printer="принтер",
pine="сосновый",
tree="дерево",
forest="лес",
real="реальный",
potential="потенциал",
waypoints="точки маршрута",
snow="снег",
machine="машина",
gummyballer="мармеладный шар",
start="старт",
minimized="свёрнуто",
from="из",
json="JSON",
percentage="процент",
flower="цветок",
position="позиция",
useful="полезно",
want="хотеть",
manually="вручную",
add="добавить",
new="новый",
royaljelly="королевское желе",
ping="пинг",
id="ID",
ladybug="божья коровка",
collector="коллектор",
rascalbee="раскалби",
sign="знак",
placeholder="заполнитель",
mesh="меш",
editor="редактор",
thanks="спасибо",
everyone="всем",
who="кто",
donated="донатил",
platforms="платформы",
user="пользователь",
interface="интерфейс",
cogmower="когомовер",
icon="иконка",
limit="лимит",
waypoint="точка маршрута",
mountain="гора",
top="вершина",
rose="роза",
disabled="отключено",
found="найдено",
task="задача",
failed="ошибка",
error="ошибка",
paused="пауза",
active="активно",
ready="готово",
stopped="остановлено",
status="статус",
backpack="рюкзак",
anomaly="аномалия",
rune="руна",
shard="осколок",
snowflakes="снежинки",
gingerbreadhouse="пряничный домик",
pause="пауза",
hop="переход",
webhook="вебхук",
humanizer="гуманизация",
safetween="безопасный твин",
fps="FPS",
boost="буст",
	["break"] = "перерыв",
admin="админ",
mod="модератор",
watcher="наблюдатель",
black="чёрный",
screen="экран",
afk="AFK",
}

const function f(g)
for h = 1, #g do
		if string.byte(g, h) >= 128 then
			return true
		end
	end
	return false
end

const function g(h, i)
const j = string.sub(h, 1, 1)
	if j == string.upper(j) and j ~= string.lower(j) then
		return string.upper(string.sub(i, 1, 1)) .. string.sub(i, 2)
	end
	return i
end

const function h(i)
local j = false
	const k = string.gsub(i, "([%a][%a']*)", function(k)
		const l = string.lower(k)
		const m = d[l]
		if m then
			j = true
			return g(k, m)
		end
		return k
	end)
	if j then
		return k
	end
	return i
end

const function i(j)
const k = c[j]
	if k then
		return k
	end
	if f(j) then
		return j
	end
	return h(j)
end

const function j(k)
const l = c[k]
	if l then
		return l
	end

const m= {
		{ "^Uptime: (.*)$", "Аптайм: %1" },
		{ "^Server Uptime: (.*)$", "Аптайм сервера: %1" },
		{ "^Session Honey: (.*)$", "Мёд за сессию: %1" },
		{ "^Honey Per Hour: (.*)$", "Мёд в час: %1" },
		{ "^Amount Left: (.*)$", "Осталось: %1" },
		{ "^Honey Needed: (.*)$", "Нужно мёда: %1" },
		{ "^Next hive slot: (.*)$", "Следующий слот улья: %1" },
		{ "^Next item: (.*)$", "Следующий предмет: %1" },
		{ "^Requirements: (.*)$", "Требования: %1" },
		{ "^Available Rolls: (.*)$", "Доступно бросков: %1" },
		{ "^Planter (%d+): (.*)$", "Плантер %1: %2" },
		{ "^Planter In (.*)$", "Плантер в %1" },
		{ "^Coconut Crab: (.*)$", "Кокосовый краб: %1" },
		{ "^King Beetle: (.*)$", "Жук-король: %1" },
		{ "^Stump Snail: (.*)$", "Улитка-пень: %1" },
		{ "^Tunnel Bear: (.*)$", "Туннельный медведь: %1" },
		{ "^Commando Chick: (.*)$", "Цыплёнок-коммандо: %1" },
		{ "^Loaded config: (.*)$", "Загружен конфиг: %1" },
		{ "^Autoload profile: (.*)$", "Профиль автозагрузки: %1" },
		{ "^Press again to save to (.*)$", "Нажмите ещё раз для сохранения в %1" },
		{ "^Press again to delete (.*)$", "Нажмите ещё раз для удаления %1" },
		{ "^Loaded Dice (.*)$", "Заряженные кости %1" },
		{ "^Farming (.*)$", "Фарм: %1" },
		{ "^Converting (.*)$", "Конвертация: %1" },
		{ "^Using material: (.*)$", "Использование материала: %1" },
		{ "^Following player in (.*)$", "Следование за игроком в %1" },
		{ "^Doing (.*) %(.*%)$", "Выполнение: %1" },
		{ "^Moving to (.*)$", "Движение к %1" },
		{ "^Equiping (.*)$", "Экипировка: %1" },
		{ "^Planting sprout in (.*)$", "Посадка ростка в %1" },
	}
	for n, o in m do
		const p, q = string.match(k, o[1])
		if p then
			local r = o[2]
			r = string.gsub(r, "%%1", function()
				return i(p)
			end)
			if q then
				r = string.gsub(r, "%%2", function()
					return i(q)
				end)
			end
			return r
		end
	end

return nil
end

const function k(l)
local m = false
	const n = string.gsub(l, "([%a][%a']*)", function(n)
		const o = string.lower(n)
		const p = d[o]
		if p then
			m = true
			return g(n, p)
		end
		return n
	end)
	if m then
		return n
	end
	return l
end

const function l(m)
if type(m) ~= "string" then
		return tostring(m)
	end
	if m == "" then
		return m
	end
	if f(m) then
		return m
	end

const n = c[m]
	if n then
		return n
	end

const o = j(m)
	if o then
		return o
	end

return k(m)
end

const function m(n)
return l(n)
end

const function n(o)
return l(o)
end

const o= {
	Button = "Кнопка",
	Switch = "Переключатель",
	Dropdown = "Список",
	Slider = "Ползунок",
	TextBox = "Текст",
	ColorPicker = "Цвет",
}

const function p(q)
if type(q) == "string" and o[q] then
		return o[q]
	end
	return l(q)
end

const function q(r)
return l(r)
end

const function r(s)
return l(s)
end

return {
	t = l,
	option = m,
	field = n,
	kind = p,
	dynamic = q,
	status = r,
}
end a.E=function()local c=a.cache.E if not c then c={c=b()}a.cache.E=c end return c.c end end do local function b()
const c = a.h().OnChange
const d = a.f()
const e = a.E()

c("discord_copy", function()
	const f, g = pcall(setclipboard, "discord.gg/KevBAZ3SE9")
	const i = d.Notify
	if not i then
		return
	end

if f then
		i(e.t"Discord", e.t"Copied the invite! (discord.gg/KevBAZ3SE9)", { Type = "success" })
	else
		i(e.t"Discord", string.format("Не удалось скопировать: %s", tostring(g)), { Type = "error" })
	end
end)

return nil
end a.F=function()local c=a.cache.F if not c then c={c=b()}a.cache.F=c end return c.c end end do local function b()
return true
end a.G=function()local c=a.cache.G if not c then c={c=b()}a.cache.G=c end return c.c end end do local function b()
return true
end a.H=function()local c=a.cache.H if not c then c={c=b()}a.cache.H=c end return c.c end end do local function b()
const c = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const d = "rbxassetid://10734950309"
const e = "rbxassetid://10709812485"

local f = Color3.fromRGB(70, 185, 255)
const g = f

const i = Color3.fromRGB(16, 18, 25)
const j = Color3.fromRGB(20, 23, 32)
const k = Color3.fromRGB(20, 23, 32)
const l = Color3.fromRGB(24, 27, 37)
const m = Color3.fromRGB(24, 27, 37)
const n = Color3.fromRGB(32, 36, 48)
const o = Color3.fromRGB(45, 50, 66)
const p = Color3.fromRGB(42, 48, 64)

const function q(r, s)
	const t = Instance.new"UICorner"
t.CornerRadius = UDim.new(0, s)
	t.Parent = r
	return t
end

const function r(s, t, u)
const v = Instance.new"UIStroke"
v.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v.Color = t or p
	v.Thickness = u or 1
	v.Parent = s
	return v
end

const function s(t, u)
	const v = Instance.new"UIListLayout"
v.SortOrder = Enum.SortOrder.LayoutOrder
	v.Padding = UDim.new(0, u)
	v.Parent = t
	return v
end

const function t(u, v)
	const w = Instance.new"UIPadding"
if v.Top then    w.PaddingTop = UDim.new(0, v.Top) end
	if v.Bottom then w.PaddingBottom = UDim.new(0, v.Bottom) end
	if v.Left then   w.PaddingLeft = UDim.new(0, v.Left) end
	if v.Right then  w.PaddingRight = UDim.new(0, v.Right) end
	w.Parent = u
	return w
end

const function u(v, w)
return UDim2.fromOffset(
		math.max(8, (v.X - w.X) / 2),
		math.max(8, (v.Y - w.Y) / 2)
	)
end

const v

= setmetatable({}, { __mode = "k" })

const function w(x)
	x.BackgroundColor3 = f
	v[x] = true

x.Destroying:Once(function()
		v[x] = nil
	end)
end

const function x(y)
	if y ~= f then
		f = y

for z in v do
			z.BackgroundColor3 = y
		end
	end
end

return {
	Indicator = c,
	SettingsIcon = d,
	IndentIcon = e,

OriginalColor = g,
	BackgroundColor = i,
	ModalBackgroundColor = j,
	TabsBackColor = k,
	ModalTabsBackColor = l,
	FolderColor = m,
	ObjectColor = n,
	ObjectLightColor = o,
	StrokeColor = p,

MainColor = function()
		return f
	end,

SetMainColor = x,
	BindMainColor = w,

AddCorner = q,
	AddStroke = r,
	AddListLayout = s,
	AddPadding = t,
	CenteredPosition = u,

Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
end a.I=function()local c=a.cache.I if not c then c={c=b()}a.cache.I=c end return c.c end end do local function b()
const c = a.h()
const d = c.State
const e = a.a()
const f = a.I()
const g = f.AddCorner

const i = e.CoreGui
const j = e.StarterGui

local k
local l = false
local m = false
local n

const function o()
const p = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789"
	local q = "View_"
	for r = 1, 6 do
		const s = math.random(1, #p)
		q ..= string.sub(p, s, s)
	end
	return q
end

const function p()
if type(gethui) == "function" then
		const q, r = pcall(gethui)
		if q and r then
			return r
		end
	end
	return i
end

const function q(r)
	pcall(function()
		(j ):Set3dRenderingEnabled(r)
	end)
end

const function r()
const s = Instance.new"ScreenGui"
s.Name = o()
	s.ResetOnSpawn = false
	s.IgnoreGuiInset = true
	s.DisplayOrder = 1000000
	s.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	s.Parent = p()

const t = Instance.new"Frame"
t.Name = "Background"
	t.BackgroundColor3 = Color3.new(0, 0, 0)
	t.BorderSizePixel = 0
	t.Size = UDim2.fromScale(1, 1)
	t.Active = true
	t.Parent = s

const u = Instance.new"Frame"
u.Name = "Panel"
	u.Active = true
	u.BackgroundColor3 = f.FolderColor
	u.BorderSizePixel = 0
	u.Position = UDim2.new(0.5, -112, 0, 22)
	u.Size = UDim2.fromOffset(224, 58)
	g(u, 10)
	f.AddStroke(u, f.MainColor(), 1)
	u.Parent = s

const v = Instance.new"TextLabel"
v.BackgroundTransparency = 1
	v.Font = Enum.Font.GothamMedium
	v.TextColor3 = Color3.fromRGB(220, 230, 245)
	v.TextSize = 13
	v.TextXAlignment = Enum.TextXAlignment.Left
	v.Text = "3D-рендер отключён"
	v.Position = UDim2.fromOffset(14, 8)
	v.Size = UDim2.new(1, -28, 0, 18)
	v.Parent = u

const w = Instance.new"TextButton"
w.AutoButtonColor = false
	w.BackgroundColor3 = f.MainColor()
	w.BorderSizePixel = 0
	w.Font = Enum.Font.GothamBold
	w.TextColor3 = Color3.new(1, 1, 1)
	w.TextSize = 13
	w.Text = "Вернуть 3D"
	w.Position = UDim2.fromOffset(14, 28)
	w.Size = UDim2.new(1, -28, 0, 24)
	g(w, 6)
	f.AddStroke(w, Color3.fromRGB(110, 160, 210), 1)
	w.Parent = u

w.Activated:Connect(function()
		n(false)
	end)

do
		const x = Instance.new"UIDragDetector"
x.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		x.Parent = u

local y, z
		x.DragStart:Connect(function(A)
			y = A
			z = u.Position
		end)
		x.DragContinue:Connect(function(A)
			if y and z then
				const B = A - y
				u.Position = z + UDim2.fromOffset(B.X, B.Y)
			end
		end)
		x.DragEnd:Connect(function()
			y = nil
			z = nil
		end)
	end

return s
end

const function s()
	if k then
		const t = k
		k = nil
		pcall(function()
			t:Destroy()
		end)
	end
end

const function t(u)
	if u then
		q(false)
		if not k or not k.Parent then
			k = r()
		else
			k.Enabled = true
		end
		l = true
	else
		q(true)
		s()
		l = false
	end
end

const function u(v)
	if d.hide_3d_rendering == v or c.Defaults.hide_3d_rendering == nil then
		return
	end
	pcall(function()
		c.Set("hide_3d_rendering", v)
	end)
end

n = function(v)
	v = v == true
	if m then
		return
	end

m = true
	const w, x = pcall(function()
		t(v)
		u(v)
	end)
	m = false

if not w then
		warn(`[Atlas 1.3 RU] black_screen: {x}`)
	end
end

const function v()
	q(true)
	s()
	l = false
end

const function w()
	if d.hide_3d_rendering == true then
		n(true)
	end
end

return {
	Set = n,
	Start = w,
	Cleanup = v,
	IsEnabled = function()
return l
	end,
}
end a.J=function()local c=a.cache.J if not c then c={c=b()}a.cache.J=c end return c.c end end do local function b()
const c = a.h().OnChange
const d = a.J()

c("safety_black_screen", function()
	d.Set(true)
end)

c("safety_restore_3d", function()
	d.Set(false)
end)

return true
end a.K=function()local c=a.cache.K if not c then c={c=b()}a.cache.K=c end return c.c end end do local function b()
const c = a.f()
const d= {}

const function e(f)
	const g = d[f]
	if g then
		pcall(task.cancel, g)
		d[f] = nil
	end
end

const function f(g, i)
	e(g)

const j = coroutine.create(function()
		const j, k = pcall(function()
			i()
			return nil
		end)

if d[g] == coroutine.running() then
			d[g] = nil
		end

if not j then
			const l = c.Notify
l(`Task Failed`, `{g}: {k}`, { Type = "error" })
		end
	end)

d[g] = j
	task.spawn(j)
end

const function g(i)
return d[i]
end

const function i()
	for j in d do
		e(j)
	end
end

return {
	Add = f,
	Get = g,
	Cancel = e,
	CancelAll = i,
}
end a.L=function()local c=a.cache.L if not c then c={c=b()}a.cache.L=c end return c.c end end do local function b()

const c = a.h()
const d = c.State

local e = 0

const function f()
return d.safety_humanizer == true
end

const function g()
const i = tonumber(d.safety_humanizer_jitter)
	if not i then
		return 3
	end
	return math.clamp(i, 1, 10)
end

const function i()
if not f() then
		return 0
	end

const j = g()
	e += 0.06 + j * 0.012
	const k = math.sin(e) * math.rad(j * 1.8)
	const l = (math.random() * 2 - 1) * math.rad(j * 0.35)
	return k + l
end

const function j(k, l)
if l == 0 then
		return k
	end

const m, n = math.cos(l), math.sin(l)
	return Vector3.new(k.X * m - k.Z * n, k.Y, k.X * n + k.Z * m)
end

const function k(l, m)
	if f() and m.Magnitude > 0.01 then
		l:Move(j(m, i()), false)
	else
		l:Move(m, false)
	end
end

return {
	Enabled = f,
	Angle = i,
	Move = k,
}
end a.M=function()local c=a.cache.M if not c then c={c=b()}a.cache.M=c end return c.c end end do local function b()
const c = a.f()
const d = c.Context

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const i = e.RunService.PreRender
const j = a.M()

const function k(l, m)
if m.Jump then
		return true
	end

const n = m:GetState()
	return n == Enum.HumanoidStateType.Freefall
		or n == Enum.HumanoidStateType.Landed
		or l:FindFirstChild"Glider"~= nil
end

const function l(m, n)
const o, p = n.X - m.X, n.Z - m.Z
	return o * o + p * p
end

const function m(n)
return n.Health == 0 or d.Cancelled == true
end

const function n()
	const o= {}
	for p, q in getconnections(f.JumpRequest) do
		table.insert(o, q)
		q:Disable()
	end

c.Humanoid.Jump = true
	for p, q in o do q:Enable() end
end

const function o(p, q)
const r = os.clock() + 4

while not m(q) and os.clock() < r do
		if not k(p, q) then
			return true
		end

g:Wait()
	end

return false
end

const function p(q, r, s, t)
const u, v = s.X, s.Z

while not m(q) do
		const w = r.Position
		const x, y = u - w.X, v - w.Z

if x * x + y * y < 16 or t <= 0 then
			return true
		end

j.Move(q, Vector3.new(x, 0, y).Unit)
		t -= i:Wait()
	end

return false
end

const function q(
	r,
	s,
	t,
	u,
	v,
	w,
	x,
	y
)
const z = u * u
	const A = not x and not y
	const B, C, D = t.X, t.Y, t.Z
	local E, F = 0, 0
	local G = s.Position
	local H = G

while not m(r) and not (y and d.Cancelled2) do
		const I, J = B - H.X, D - H.Z
		const K = if v then C - H.Y else 0
		const L = I * I + J * J

if L + K * K < z then
			return true
		end

if w and x and x > H.Y + 2 then
			if L > l(H, w) then
				return true
			end
		end

if (A and E >= 6) or F > 0.1 or L == 0 then
			break
		end

j.Move(r, Vector3.new(I, 0, J).Unit)
		const M = i:Wait()
		E += M

H = s.Position
		if E > 0.2 and (H - G).Magnitude < 0.1 then
			F += M
			if not A and F > 0.1 then
				break
			end
		else
			G = H
			F = 0
		end
	end

return false
end

return {
	InAir = k,
	HorizontalDistanceSquared = l,
	Stopped = m,
	Jump = n,
	WaitUntilLanded = o,

MoveTowardFor = p,
	WalkTo = q,
}
end a.N=function()local c=a.cache.N if not c then c={c=b()}a.cache.N=c end return c.c end end do local function b()
const c = a.f()
const d = a.N().Stopped

const e = a.a()
const f = e.UserInputService
const g = e.RunService.Heartbeat
const i = e.LocalPlayer

const function j()
return f.MouseBehavior == Enum.MouseBehavior.LockCenter
end

const function k()
const l = i.PlayerGui

for m, n in { "ShiftLockButton", "BottomLeftControl" } do
		const o = l:FindFirstChild(n)

if o then

const p = o:FindFirstChild"ShiftLockButton"
if p and p:IsA"GuiButton"then return p end
		end
	end

return nil
end

const function l(m)
if m == j() then
		return true
	end

const n = c.Humanoid
	local o = k()

if not o then
		UserSettings().GameSettings.ControlMode = Enum.ControlMode.MouseLockSwitch
		const p = os.clock() + 1

while not o and os.clock() < p and g:Wait() do
			if d(n) then
				return false
			end

o = k()
		end
	end

if o then
		firesignal(o.MouseButton1Click)
	end

return false
end

return {
	ShiftLock = l,
}
end a.O=function()local c=a.cache.O if not c then c={c=b()}a.cache.O=c end return c.c end end do local function b()
const c = a.i().Find

return function(d, e, f, g)
if e.Field then
		return e.Field
	end

const i = c(d)

if not i then

f[g] = nil
	end

e.Field = i
	return i
end
end a.P=function()local c=a.cache.P if not c then c={c=b()}a.cache.P=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().State

const f = a.L()
const g = a.a()
.RunService

const i = a.O().ShiftLock
const j = a.d()
.GetBuffInfo
const k = a.P()

const l = a.y().Items
const m = l.Bubble
const n = l.Balloon
const o = l.Bloom
const p = l.Flame

const q= {
	North = Vector3.new(0, 0, -1),
	West = Vector3.new(-1, 0, 0),
	South = Vector3.new(0, 0, 1),
	East = Vector3.new(1, 0, 0),
}

const function r()
	while g.Heartbeat:Wait() do
		if d.Status == "farm" then
			const s = d.FieldName
			const t = d.FieldPosition

if not s or not t then
				continue
			end

const u = d.Root
			const v = u.Position
			local w, x

const y = e.face_bubbles
			const z = e.face_gbubbles

if y or z then
				for A, B in m do
					if not y and not B.Gold then
						continue
					end

const C = B.Position

if k(C, B, m, A) ~= s then
						continue
					end

const D = C.X - v.X
					const E = C.Z - v.Z
					const F = D * D + E * E

if F > 36 and not (x and F <= x) then
						w = C
						x = F
					end
				end
			end

const A = e.face_balloons
			const B = e.face_gballoons

if (A or B) and j"Tidal Surge"then
				for C, D in n do
					if not A and D.Body.BrickColor.Name ~= "Gold" then
						continue
					end

const E = D.Body.Position

if k(E, D, n, C) ~= s then
						continue
					end

const F = E.X - v.X
					const G = E.Z - v.Z
					const H = F * F + G * G

if H > 25 and not (x and H <= x) then
						w = E
						x = H
					end
				end
			end

if e.face_blooms then
				for C, D in o do
					const E = D.Position

if k(E, D, o, C) ~= s then
						continue
					end

const F = E.X - v.X
					const G = E.Z - v.Z
					const H = F * F + G * G

if H > 36 and not (x and H <= x) then
						w = E
						x = H
					end
				end
			end

if e.face_fires then
				if e.face_refresh then
					local C = false
					local D

for E, F in p do
						if not F.Active or F.Dark or k(E, F, p, E) ~= s then
							continue
						end

const G = F.End - os.clock()
						const H = E.X - v.X
						const I = E.Z - v.Z
						const J = H * H + I * I

if G > 3 and J < 900 then
							C = true
						end

if J > 25 then
							if
								G < 3
								and J < 900								and (not x or not D or J < x)
							then
								D = true
								w = E
								x = J
							elseif not x or not D and J < x then
								D = nil
								w = E
								x = J
							end
						end
					end

if w and D then
						d.StopDig = nil
					else
						d.StopDig = C
					end
				else
					for C, D in p do
						if not D.Active or D.Dark or k(C, D, p, C) ~= s then
							continue
						end

const E = C.X - v.X
						const F = C.Z - v.Z
						const G = E * E + F * F

if G > 25 and not (x and G <= x) then
							w = C
							x = G
						end
					end
				end
			end

if not w and e.face_center then
				const C = t.X - v.X
				const D = t.Z - v.Z
				const E = C * C + D * D

if E > 36 then
					w = t
				end
			end

if e.face_method == "BodyGyro" then
				local C = d.Gyro
				if not C or not C.Parent then
					C = Instance.new"BodyGyro"					d.Gyro = C

C.D = 0
					C.P = 5000
					C.Parent = u
				end

if w or e.face_direction then
					const D = if w
						then w
						else v + (q[e.face_direction_dir] or q.North)

d.Humanoid.AutoRotate = false
					C.MaxTorque = Vector3.new(0, math.huge, 0)
					C.CFrame = CFrame.new(v, D)
				else
					d.Humanoid.AutoRotate = true
					C.MaxTorque = Vector3.new(0, 0, 0)
				end
			elseif w or e.face_direction then
				const C = if w
					then Vector3.new(w.X - v.X, 0, w.Z - v.Z).Unit
					else q[e.face_direction_dir] or q.North

const D = u.Position
				const E = D - C * 12 + Vector3.new(0, 8, 0)

i(true)
				const F = workspace.CurrentCamera
				F.CFrame = CFrame.lookAt(E, D)
			end
		else
			const s = d.Gyro

if s then
				d.Humanoid.AutoRotate = true
				s:Destroy()
				d.Gyro = nil
			else
				d.StopDig = nil
				i(false)
			end
		end
	end
end

return function(s)
	if s and not f.Get"face"then
		f.Add("face", r)
	elseif
		not s
		and not e.face_balloons
		and not e.face_gballoons
		and not e.face_bubbles
		and not e.face_gbubbles
		and not e.face_blooms
		and not e.face_center
		and not e.face_direction
		and not e.face_fires
	then
		f.Cancel"face"
i(false)

d.StopDig = false
		const t = d.Gyro

if t then
			d.Humanoid.AutoRotate = true
			t:Destroy()
			d.Gyro = nil
		end
	end
end
end a.Q=function()local c=a.cache.Q if not c then c={c=b()}a.cache.Q=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().State

const f = a.e()
const g = a.a()
.LocalPlayer.Name

const i = a.y().Items
const j = i.Balloon

const function k(l)

const m = l:WaitForChild("PlayerName", 2)
	if not m or not m:IsA"StringValue"or m.Value ~= g or not d.Active then return end

const n = l:WaitForChild("BalloonBody", 2)
	if not n or not n:IsA"Part"or not d.Active then return end

j[l] = {
		Body = n,
	}
end

const function l(m)
	j[m] = nil
end

return function(m)
	if m and not f.Get"balloons1"then
		const n = workspace.Balloons:FindFirstChild"FieldBalloons"
		if n then
			f.Add("balloons1", n.ChildAdded:Connect(k))
			f.Add("balloons2", n.ChildRemoved:Connect(l))
		end
	elseif
		not m
		and not e.balloons
		and not e.face_balloons
		and not e.face_gballoons
		and not e.hide_balloons
	then
		f.Disconnect"balloons1"
f.Disconnect"balloons2"
end
end
end a.R=function()local c=a.cache.R if not c then c={c=b()}a.cache.R=c end return c.c end end do local function b()a.b()

const d = a.g()
const e = a.h().State

const f = a.y()
const g = f.List
const i = f.Items.Bloom

const j = a.d()
.Events
const k = getconnections(j.PoppablePlant_Spawn.OnClientEvent)[1].Function
const l = getconnections(j.PoppablePlant_Update.OnClientEvent)[1].Function
const m = getconnections(j.PoppablePlant_Remove.OnClientEvent)[1].Function

local n local o
local p

const function q(r, ...)
const s = e.blooms or e.quest_near_blooms

if s or e.face_blooms then
		i[r.ID] = {
			Position = r.Position,
		}

if s then
			d.EnabledTasks.blooms = true
			d.CancelTask2"blooms"
end
	end

if not e.hide_blooms then
		return n(r, ...)
	end
end

const function r(...)
if not e.hide_blooms then
		return o(...)
	end
end

const function s(t, ...)
i[t] = nil
	return p(t, ...)
end

return function(t)
	if k and l and m then
		const u = isfunctionhooked(k)

if not t and not e.face_blooms then
			if u then
				for v, w in { k, l, m } do
					restorefunction(w)
					g[w] = nil
				end
			end

table.clear(i)
		elseif not u then
			n = hookfunction(k, newcclosure(q))
			g[k] = true

o = hookfunction(l, newcclosure(r))
			g[l] = true

p = hookfunction(m, newcclosure(s))
			g[m] = true
		end
	end
end
end a.S=function()local c=a.cache.S if not c then c={c=b()}a.cache.S=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = d.OnChange
const f = d.State

const g = a.f()
const i = g.Context

const j = a.g()
const k = j.EnabledTasks

const l = a.Q()
const m = a.R()
const n = a.S()

do
	e("field", function(o)
		const p = g.Task1

if o and p and p.Name == "setfield" then
			i.Cancelled = true
		end
	end)

do
		const o = function(o)
			m(o)
			l(o)
		end

for p, q in { "face_balloons", "face_gballoons" } do
			e(q, o)
		end

for p, q in { "face_bubbles", "face_gbubbles", "face_center", "face_direction", "face_fires" } do
			e(q, l)
		end

e("face_blooms", function(p)
			n(p)
			l(p)
		end)
	end
end

do
	const o = {
		"fuzzbombs",
		"combo",
		"coconuts",
		"showers",
	}

for p, q in o do
		e(q, function(r)
			if not r then
				k[q] = nil
			end
		end)
	end

const p = function(p)
		if not f.bubbles and not f.pop_star then
			k.bubbles = nil
		end
	end

e("bubbles", p)
	e("pop_star", p)
end

return true
end a.T=function()local c=a.cache.T if not c then c={c=b()}a.cache.T=c end return c.c end end do local function b()
return true
end a.U=function()local c=a.cache.U if not c then c={c=b()}a.cache.U=c end return c.c end end do local function b()
return true
end a.V=function()local c=a.cache.V if not c then c={c=b()}a.cache.V=c end return c.c end end do local function b()
return true
end a.W=function()local c=a.cache.W if not c then c={c=b()}a.cache.W=c end return c.c end end do local function b()
return true
end a.X=function()local c=a.cache.X if not c then c={c=b()}a.cache.X=c end return c.c end end do local function b()
return true
end a.Y=function()local c=a.cache.Y if not c then c={c=b()}a.cache.Y=c end return c.c end end do local function b()
return true
end a.Z=function()local c=a.cache.Z if not c then c={c=b()}a.cache.Z=c end return c.c end end do local function b()
const c = a.f()
const d = a.g()
const e = a.h().State
const f = a.i()

const g

= {}

d.Add("follow", function(i)
	if not g.Field or not g.Following then
		const j = workspace:FindFirstChild(e.follow)
		const k = if j then j:FindFirstChild"HumanoidRootPart"else nil
		const l = if k and k:IsA"BasePart"then f.Find(k.Position) else nil

if l and l ~= g.Field and not e.follow_fields_bl[l] then
			g.Field = l
		end
	end

const j = g.Field
	if j then
		if not e.follow_sprinkler_only or c.SprinklersField ~= j then
			if j ~= c.FieldName then
				f.Set(j, true)
			end

const k = c.Console
k.Status(true, "Following player in", j)

return "farm"
		elseif e.follow_sprinkler_only then
			i.IgnoreSprinklers = true
		end
	end

return true
end)

return g
end a._=function()local c=a.cache._ if not c then c={c=b()}a.cache._=c end return c.c end end do local function b()
const function c(d, e)
if d == "rewrite.lua" or d == "hivehub.lua" then
		return `https://raw.githubusercontent.com/Chris12089/atlasbss/main/{d}`
	elseif e == "dashboard" then
		return `https://gumtune.net/{d}`
	elseif e == "dashboard_api" then
		return `https://api.gumtune.net/{d}`
	elseif e == "dashboard_websocket" then
		return `wss://api.gumtune.net/websocket/{d}`
	elseif e == "websocket" then
		return `ws://88.99.190.15:8080/{d}`
	else
		return `https://chris12089.github.io/atlas/{d}`
	end
end

const d = request or http_request
const e = a.f()

const function f(g, i)
if not e.Active then
		return nil, nil
	end

const j, k = pcall(d, g)
	if not j or not k then
		const l = e.Console
l.Error(i, k)
		return nil, nil
	end

if not k.Success or (k.StatusCode ~= 200 and k.StatusCode ~= 204) then
		const l = e.Console
l.Error(i, k.StatusCode)

const m= if k.Headers then k.Headers["Content-Type"] else nil

if not m or not m:find("text/html", 1, true) then
			warn(k.Body or k.StatusMessage)
		end

return nil, nil
	end

return k.Body, k.StatusCode
end

return {
	GetUrl = c,
	Req = f,
}
end a.aa=function()local c=a.cache.aa if not c then c={c=b()}a.cache.aa=c end return c.c end end do local function b()
const c = a.h().State
const d = a._()

const e = a.L()
const f = a.i().FieldNames

const g = a.aa()
const i = g.Req
const j = g.GetUrl

const k = a.f()
const l = k.Context

const m = a.a()
const n = m.Players
const o = m.LocalPlayer
const p = m.HttpService

local q
local r

const function s()
	const t = os.clock()
	const u, v = pcall(WebSocket.connect, j(tostring(o.UserId), "websocket"))

if not k.Active then
		return false
	end

const w = k.Console
if u then
		w.Log("Connected to websocket in", math.floor((os.clock() - t) * 100) / 100, "seconds")
		r = v
	else
		w.Error("Failed to connect to websocket:", v)
		task.wait(15)

s()
		return false
	end

r.OnMessage:Connect(function(x)

if not k.Active then return end
		const y = string.sub(x, 1, 1)

if y == "{" then

const z, A = pcall(p.JSONDecode, p, x)
			if not z or not A.type then
				return
			end

if A.type == "farm_field" then
				d.Following = true

const B = k.Task1
				if B and B.Name == "setfield" then
					l.Cancelled = true
				end

if f[A.field] and c.follow_fields_bl[A.field] then
					d.Field = A.field
				end
			elseif A.type == "follow_stop" then
				d.Following = nil
			elseif A.type == "followed" then
				d.Followed = A.value
			elseif A.type == "planter_times" then

end

if r then
				r:Send(p:JSONEncode{
					_id = A._id,
					type = "ack",
				})
			end
		elseif y == "g" then
			const z = p:JSONEncode{
				username = "Atlas BSS",
				avatar_url = j"icon.png",
				embeds = {
					{
						author = {
							name = `{if string.sub(x, 2, 2) == "t" then "Webhook Test" else "Atlas BSS"} - {identifyexecutor()}`,
							icon_url = j"icon.png",
						},
						image = {
							url = "attachment://image.png",
						},
					},
				},
			}

const A = '--boundary\nContent-Disposition: form-data; name="payload_json"\n\n'
				.. z
				.. "\n"
				.. '--boundary\nContent-Disposition: form-data; name="file[0]"; filename="image.png"\n'
				.. "Content-Type: image/png\n\n"
				.. string.sub(x, 3)
				.. "\n--boundary--"

i({
				Method = "POST",
				Url = c.webhook_graph_url,
				Headers = { ["Content-Type"] = "multipart/form-data; boundary=boundary" },
				Body = A,
			}, "Failed to send graph:")
		end
	end)

r.OnClose:Connect(function()

r = nil
		if not k.Active then return end
		w.Warn"Connection to websocket closed"

d.Field = nil
		d.Following = nil
		d.Followed = nil

const x = k.Task1
		if x and x.Name == "setfield" then
			l.Cancelled = true
		end

if q then
			q = nil
			return
		end

task.wait(15)
		s()
	end)

const x = c.follow
	const y = if x ~= "None" then n:FindFirstChild(x) else nil

const z = p:JSONEncode{
		type = "follow",
		data = if x ~= "None" and y and y:IsA"Player"then y.UserId else nil,
	}

r:Send(z)
	return true
end

const function t()
	if r then
		q = true
		r:Close()
		r = nil
	end
end

return function(u)
	if not u then
		e.Cancel"websocket"
t()
		return
	end

t()
	e.Cancel"websocket"
e.Add("websocket", s)
end
end a.ab=function()local c=a.cache.ab if not c then c={c=b()}a.cache.ab=c end return c.c end end do local function b()
const c = a.I()
const d = a.h().OnChange
const e = a.ab()
const f = a.J()

d("enable_websocket", function(g)
	if type(g) == "boolean" then
		e(g)
	end
end)

d("color", function(g)
	if type(g) == "string" then
		const i, j = pcall(Color3.fromHex, g)
		if i then
			c.SetMainColor(j)
		end
	end
end)

d("hide_3d_rendering", function(g)
	f.Set(g == true)
end)

return true
end a.ac=function()local c=a.cache.ac if not c then c={c=b()}a.cache.ac=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()

const e = a.a()
const f = e.LocalPlayer
const g = e.HttpService

const i = "default"
const j = "atlas/_autoload.json"
const k = tostring(f.UserId)

if not isfile(`atlas/{i}.json`) then
	const l, m = d.WriteConfig(i, "{}")
	if not l then warn(`Failed to create default config: {m}`) end
end

local l= {}

if isfile(j) then
	const m, n = pcall(readfile, j)

if m then
		const o, p = pcall(g.JSONDecode, g, n)
		if o and type(p) == "table" then
			for q, r in p do
				if type(q) == "string" and q ~= "" and type(r) == "table" then
					const s, t = r[1], r[2]
					if type(s) == "string" and s ~= "" and type(t) == "string" and t ~= "" then
						l[q] = { s, t }
					end
				end
			end
		end
	end
end

const m = l[k]
const n = l[f.Name]

const function o(p)
const q, r = pcall(function()
		writefile(j, g:JSONEncode(p))
	end)

return q, if q then nil else tostring(r)
end

if not m or m[2] ~= f.Name or n then
	const p = m or n

l[k] = {
		if p then p[1] else i,
		f.Name,
	}

if n then
		l[f.Name] = nil
	end

const q, r = o(l)
	if not q then warn(`Failed to save autoload map: {r}`) end
end

const function p()
const q = {}
	for r, s in l do
		table.insert(q, s[2])
	end
	return q
end

const function q(r)
const s, t = o(r)
	if s then
		l = r
	end
	return s, t
end

const function r(s, t)
const u = table.clone(l)
	u[s] = t
	return q(u)
end

const function s(t)
if t == "" then
		return false, "Username cannot be empty"
	elseif t == f.Name then
		return false, "Cannot add your own username"
	elseif l[t] then
		return false, "Username already added"
	else
		for u, v in l do
			if v[2] == t then
				return false, "Username already added"
			end
		end
	end

const u = c.SelectedConfig
	const v, w = r(t, { u, t })
	if not v then return false, w end

c.SelectedProfile = {
		UserId = nil,
		Username = t,
		Autoload = u,
	}

return true, nil
end

const function t()
const u = c.SelectedProfile
	const v = u.UserId or u.Username

if v == k then
		return false, "Cannot delete your own autoload profile"
	end

const w, x = r(v, nil)
	if not w then return false, x end

const y = l[k]
	c.SelectedProfile = {
		UserId = k,
		Username = f.Name,
		Autoload = if y then y[1] else c.ActiveConfig,
	}

return true, nil
end

const function u(v)
for w, x in l do
		if x[2] == v then
			c.SelectedProfile = {
				UserId = w,
				Username = v,
				Autoload = x[1],
			}
			return true, nil
		end
	end

return false, `Autoload not found for {v}`
end

const function v()
const w = c.SelectedConfig
	const x = c.SelectedProfile
	const y = x.UserId or x.Username

const z, A = r(y, { w, x.Username })
	if not z then return false, A end

x.Autoload = w
	return true, nil
end

const function w(x)

const y = l[k]
	if not y then return end

const z = y[1]
	const A, B = x(z)
	if A then
		c.SelectedProfile.Autoload = z
		c.SelectedConfig = z
		return
	else
		warn(`Failed to load autoload config: {B}`)
	end

const C, D = x(i)
	if not C then warn(`Failed to load default config: {D}`) end
end

const function x(y, z)
const A = l
	local B

for C, D in A do
		if D and D[1] == y then
			const E = B or table.clone(A)
			E[C] = { z, D[2] }
			B = E
		end
	end

if B then
		if not isfile(`atlas/{z}.json`) then
			return false, "Cannot redirect to a missing config"
		end

const C, D = q(B)
		if not C then return false, D end
	end

const C = c.SelectedProfile
	const D, E = pcall(delfile, `atlas/{y}.json`)

if not D and B then
		const F, G = q(A)
		if not F then
			if C.Autoload == y then
				C.Autoload = z
			end

return false, `{E}\n{G}`
		end
	elseif D and B and C.Autoload == y then
		C.Autoload = z
	end

return D, if D then nil else `Failed to delete config file: {E}`
end

return {
	GetMap = p,
	Add = s,
	Delete = t,

Select = u,
	Set = v,

LoadPlayerConfig = w,
	Redirect = x,
}
end a.ad=function()local c=a.cache.ad if not c then c={c=b()}a.cache.ad=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()

const e = a.ad()
const f = a.i().FieldNames
const g = a.a()
.HttpService

const i = d.Values
const j = d.Defaults
const k = d.Sliders

const l = d.WriteConfig
const m = "default"

const function n()	if not isfolder"atlas"then
		return { m }
	end

const o, p = pcall(listfiles, "atlas")
	if not o or type(p) ~= "table" then return { m } end

const q = {}
	for r, s in p do
		const t = s:match"([^/\\]+)%.json$"
if t and t:sub(1, 1) ~= "_" then
			table.insert(q, t)
		end
	end

if #q == 0 then
		table.insert(q, m)
	end

return q
end

const function o(p)
if p:sub(1, 1) == "_" then
		return false, "Config name cannot start with an underscore"
	elseif p:match"[/\\]"then
		return false, "Config name cannot contain slashes"
	elseif p:match"%.json$"then
		return false, "Config name cannot end with .json"
	elseif p == "" then
		return false, "Config name cannot be empty"
	end

return true, nil
end

const function p(q)
if isfile(`atlas/{q}.json`) then
		return false, "Config already exists"
	end

const r, s = o(q)
	if not r then return false, s end

const t, u = l(q, "{}")
	if not t then return false, u end

c.SelectedConfig = q
	return true, nil
end

const function q(r)
if r == c.ActiveConfig then
		return false, "Cannot delete the active config"
	end

const s = `atlas/{r}.json`
	if not isfile(s) then return false, "Config file not found" end

const t, u = e.Redirect(r, c.ActiveConfig)
	if not t then return false, u end

c.SelectedConfig = c.ActiveConfig
	return true, nil
end

const function r(s, t)

const u = `atlas/{s}.json`
	if not isfile(u) then return nil, "Config file not found" end

if t then

const v, w = d.SaveConfig(true)
		if not v then return nil, w end
	end

const v, w = pcall(readfile, u)
	if not v then return nil, `Failed to read config file: {w}` end

return w, nil
end

const function s(t, u)
const v, w = r(t, t == c.ActiveConfig)

if v == nil then
		return false, w
	end

return l(u, v)
end

const function t(u)
local v = `{u}_copy`
	while isfile(`atlas/{v}.json`) do
		v = `{v}_copy`
	end

const w, x = s(u, v)
	if not w then return false, x end

c.SelectedConfig = v
	return true, nil
end

const function u(v, w)
if isfile(`atlas/{w}.json`) then
		return false, "Config already exists"
	end

const x, y = o(w)
	if not x then return false, y end

const z, A = s(v, w)
	if not z then return false, A end

const B, C = e.Redirect(v, w)
	if not B then return false, C end

if c.ActiveConfig == v then
		c.ActiveConfig = w
	end

c.SelectedConfig = w
	return true, nil
end

const function v(w)
if not isfile(`atlas/{w}.json`) then
		return false, "Config file not found"
	end

return l(w)
end

const function w(x, y)

const z, A = pcall(g.JSONDecode, g, x)
	if not z or type(A) ~= "table" then return false, `Failed to decode JSON: {A}` end

if y then
		c.ActiveConfig = y
	end

const B

= {}

for C, D in j do
		const E = i[C]
		const F= A[C]
		local G = D

if type(F) == "table" and type(D) == "table" then
			const H= {}

for I, J in F do
				if type(I) == "string" and J == true then
					H[I] = true
				end
			end

G = H
		elseif type(F) == "number" and type(D) == "number" and F == F then
			const H = k[C]
			if H then
				const I = if H.Options then H.Options.Step else nil
				G = d.GetSliderValue(F, H.Min, H.Max, I)
			else
				G = F
			end
		elseif type(F) == "string" and type(D) == "string" then
			if C == "field1" or C == "field2" or C == "field3" then
				if f[F] then
					G = F
				end
			elseif C ~= "color" or pcall(Color3.fromHex, F) then
				G = F
			end
		elseif type(F) == "boolean" and type(D) == "boolean" then
			G = F
		end

if d.Set(C, G, true) then
			table.insert(B, {
				Id = C,
				Value = G,
				Old = E,
			})
		end
	end

for C, D in B do
		task.spawn(d.RunAction, D.Id, D.Value, D.Old)
	end

if not y then
		return d.SaveConfig(true, true)
	end

return true, nil
end

const function x(y)
const z, A = r(y, true)

if z == nil then
		return false, A
	end

return w(z, y)
end

return {
	ListConfigs = n,
	CreateConfig = p,
	DeleteConfig = q,

DuplicateConfig = t,
	RenameConfig = u,

SaveToConfig = v,
	ImportJSON = w,
	LoadConfig = x,
}
end a.ae=function()local c=a.cache.ae if not c then c={c=b()}a.cache.ae=c end return c.c end end do local function b()
const c = a.f()
const d = a.h()
const e = d.GetUpdateEvent
const f = d.OnChange

const g = a.ad()
const i = a.ae()

const function j()
	d.Set("config_select", c.SelectedConfig, true)
	d.Set("profile_select", c.SelectedProfile.Username, true)

const k = e"config_loaded"
const l = e"profile_current"

if k and l then
		k(`Loaded config: {c.ActiveConfig}`)
		l(`Autoload profile: {c.SelectedProfile.Autoload}`)
	end
end

const function k(l, m, n, o)
	const p = c.Notify
if not m then
		p("Error", n or "Config action failed", { Type = "error" })
		return
	end

if o then
		const q = o.CloseDropdown
		if q then
			const r = d.Events[q]
			const s = if r then r.DropdownClose else nil

if s then
				s()
			end
		end

const r = o.Message
		if r then
			p(l, if type(r) == "string" then r else r(), {
				Type = "success",
			})
		end
	end

if not (o and o.SkipRefresh) then
		j()
	end
end

const function l(m, n, o, p)
	f(m, function()
		const q, r = o()
		k(n, q, r, p)
	end)
end

const function m(
	n,
	o,
	p,
	q
)
	f(n, function(r)
		if type(r) == "string" then
			const s, t = p(r)
			k(o, s, t, q)
		end
	end)
end

f("config_select", function(n)
	if type(n) == "string" then
		c.SelectedConfig = n
		j()
	end
end)

l("config_load", "Config Loaded", function()
	return i.LoadConfig(c.SelectedConfig)
end, {
	Message = function()
		return `Loaded config: {c.ActiveConfig}`
	end,
})

l("config_duplicate", "Config Duplicated", function()
	return i.DuplicateConfig(c.SelectedConfig)
end, { CloseDropdown = "config_select" })

l("config_save", "Config Saved", function()
	return i.SaveToConfig(c.SelectedConfig)
end, {
	Message = function()
		return `Saved to config: {c.SelectedConfig}`
	end,
})

l("config_delete", "Config Deleted", function()
	return i.DeleteConfig(c.SelectedConfig)
end, { Message = "Deleted config", CloseDropdown = "config_select" })

m("config_create", "Config Created", i.CreateConfig, { CloseDropdown = "config_select" })

m("config_rename", "Config Renamed", function(n)
	return i.RenameConfig(c.SelectedConfig, n)
end, { CloseDropdown = "config_select" })

l("config_export", "Config Exported", function()
	setclipboard(d.Export())
	return true, nil
end, { Message = "Copied config to clipboard", SkipRefresh = true })

m("config_import", "Config Imported", function(n)
	return i.ImportJSON(n)
end, {
	Message = "Imported config from JSON",
	SkipRefresh = true,
})

m("profile_select", "Profile Selected", g.Select)
m("profile_add", "Profile Added", g.Add, { CloseDropdown = "profile_select" })
l("profile_set", "Profile Set", g.Set, { Message = "Set config for profile" })

l(
	"profile_delete",
	"Profile Deleted",
	g.Delete,
	{ Message = "Deleted autoload profile", CloseDropdown = "profile_select" }
)

return j
end a.af=function()local c=a.cache.af if not c then c={c=b()}a.cache.af=c end return c.c end end do local function b()
const c = a.I()
const d = a.E()
const e = c.AddCorner

const f = a.a()
.TweenService
local g

const function i()
	if g then
		return g:Clone()
	end

const j = (Instance.new"Frame")
j.Name = "Bar"
	j.Active = true
	j.BorderSizePixel = 0
	j.ClipsDescendants = true
	const k = e(j, 6)
	k.BottomLeftRadius = UDim.new(0, 0)
	k.BottomRightRadius = UDim.new(0, 0)
	j.Size = UDim2.new(1, 0, 0, 34)

const l = Instance.new"TextLabel"
l.BackgroundTransparency = 1
	l.Font = Enum.Font.GothamBold
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextSize = 14
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextTruncate = Enum.TextTruncate.AtEnd
	l.Position = UDim2.fromOffset(10, 0)
	l.Size = UDim2.new(1, -130, 1, 0)
	l.Parent = j

const m = Instance.new"ImageButton"
m.BackgroundTransparency = 1
	m.Image = c.Indicator
	m.Rotation = 90
	m.Position = UDim2.new(1, -25, 0, 7)
	m.Size = UDim2.fromOffset(20, 20)
	m.Parent = j

g = j
	return j:Clone()
end

return function(j, k, l, m)
	const n = i()
	c.BindMainColor(n)

const o = n.TextLabel
	o.Text = d.t(k)

do
		const p = Instance.new"UIDragDetector"
p.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		p.Parent = n

local q, r
		local s

const function t()
			q = nil
			r = nil

if s then
				s:Destroy()
				s = nil
			end
		end

if m then
			j:GetPropertyChangedSignal"Visible":Connect(function()
				if not j.Visible then
					t()
				end
			end)

m:GetPropertyChangedSignal"Enabled":Connect(function()
				if not m.Enabled then
					t()
				end
			end)

n.Destroying:Once(t)
		end

const function u(v)
if q and r then
				const w = v - q
				return r + UDim2.fromOffset(w.X, w.Y)
			end
			return nil
		end

p.DragStart:Connect(function(v)
			t()
			q = v
			r = j.Position

if m then
				const w = Instance.new"Frame"
w.BackgroundTransparency = 1
				w.AnchorPoint = j.AnchorPoint
				w.Position = j.Position
				w.Size = j.Size
				e(w, 6)

const x = Instance.new"UIStroke"
x.Color = c.MainColor()
				x.Thickness = 2
				x.Parent = w

w.Parent = m
				s = w
			end
		end)

p.DragContinue:Connect(function(v)
			const w = u(v)
			const x = s or j

if w and x.Position ~= w then
				x.Position = w
			end
		end)

p.DragEnd:Connect(function(v)
			const w = u(v)
			t()

if w then
				j.Position = w
			end
		end)
	end

local p = false
	const q = n.UICorner
	const r = n.ImageButton

const function s(t)

if p == t then return end
		p = t

f:Create(r, c.Tween12, {
			Rotation = if p then 180 else 90,
		}):Play()

q.BottomLeftRadius = UDim.new(0, if p then 6 else 0)
		q.BottomRightRadius = UDim.new(0, if p then 6 else 0)
		l(p)
	end

r.Activated:Connect(function()
		s(not p)
	end)

n.Parent = j
	return n, s
end
end a.ag=function()local c=a.cache.ag if not c then c={c=b()}a.cache.ag=c end return c.c end end do local function b()
const c = a.a()
.TweenService
const d = a.ag()
const e = a.I()

const function f(g, i, j)	const k = math.max(120, g.X - 16)
	const l = math.max(120, g.Y - 16)
	const m = math.min(i.X, k)
	const n = math.min(i.Y, l)

return Vector2.new(
		math.clamp(j.X, m, k),
		math.clamp(j.Y, n, l)
	)
end

return function(
	g,
	i,
	j,
	k,
	l,
	m
)
	local n = f(j.AbsoluteSize, l, k)
	local o = false

const function p()
return UDim2.fromOffset(n.X, if o then 34 else n.Y)
	end

const q = if m then m.OnSizeChanged else nil
	g.Size = p()

const r = Instance.new"Frame"
r.AnchorPoint = Vector2.new(1, 1)
	r.BackgroundTransparency = 1
	r.Position = UDim2.fromScale(1, 1)
	r.Size = UDim2.fromOffset(20, 20)
	r.Parent = g

const s, t = d(g, i, function(s)
		o = s
		r.Visible = not o

const t = c:Create(g, e.Tween10, {
			Size = p(),
		})

t:Play()
		return t
	end, if m and m.PreviewDrag then j else nil)

const function u(v, w)
n = f(j.AbsoluteSize, l, Vector2.new(v, w))
		g.Size = p()

if q then q(n) end
		return n
	end

const v = Instance.new"UIDragDetector"
v.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	v.Parent = r

local w
local x

v.DragStart:Connect(function(y)
		w = y
		x = g.AbsoluteSize
	end)

v.DragContinue:Connect(function(y)
		const z = x + (y - w)
		u(z.X, z.Y)
	end)

const function y()
return n
	end

return {
		Bar = s,
		SetCollapsed = t,

SetSize = u,
		GetExpandedSize = y,
	}
end
end a.ah=function()local c=a.cache.ah if not c then c={c=b()}a.cache.ah=c end return c.c end end do local function b()
const c = a.I()
const d = a.E()
local e

return function(f, g, i)
	if not e then
		const j = Instance.new"TextButton"
e = j

j.AutoButtonColor = true
		j.BackgroundColor3 = c.ObjectColor
		j.BackgroundTransparency = 0.35
		j.BorderSizePixel = 0
		j.Font = Enum.Font.GothamBold
		j.TextColor3 = Color3.new(1, 1, 1)
		j.TextSize = 12
		j.Size = UDim2.fromOffset(66, 24)
		c.AddCorner(j, 5)
	end

const j = e:Clone()
	j.Text = d.t(g)
	j.Position = i
	j.Parent = f
	return j
end
end a.ai=function()local c=a.cache.ai if not c then c={c=b()}a.cache.ai=c end return c.c end end do local function b()
const c = a.a()
const d = c.GuiService

const e = a.I()
const f = a.E()
const g = e.AddCorner
const i = e.AddPadding
const j = e.AddListLayout

const k = a.ah()
const l = a.ai()

const m = 8
local n

const function o()
	if not n then
		const p = Instance.new"Frame"
p.Name = "Modal"
		p.Active = true
		p.BackgroundColor3 = e.ModalBackgroundColor
		p.BorderSizePixel = 0
		p.ClipsDescendants = true
		g(p, 6)
		e.AddStroke(p, nil, 1)

const q = Instance.new"ScrollingFrame"
q.AutomaticCanvasSize = Enum.AutomaticSize.Y
		q.BackgroundTransparency = 1
		q.BorderSizePixel = 0
		q.CanvasSize = UDim2.new()
		q.ScrollBarThickness = 6
		q.ScrollingDirection = Enum.ScrollingDirection.Y
		q.Size = UDim2.fromScale(1, 1)

const r = j(q, 5)
		r.HorizontalAlignment = Enum.HorizontalAlignment.Center

i(q, { Left = 10, Right = 10, Top = 42, Bottom = 10 })
		q.Parent = p

const s = Instance.new"TextBox"
s.BackgroundColor3 = e.ObjectColor
		s.BorderSizePixel = 0
		s.ClearTextOnFocus = true
		s.Font = Enum.Font.GothamBold
		s.TextColor3 = Color3.new(1, 1, 1)
		s.TextSize = 13
		s.PlaceholderText = f.t"Search"
s.Text = ""
		s.Size = UDim2.fromOffset(170, 26)
		g(s, 5)
		i(s, { Bottom = 4 })
		s.Parent = q

n = p
	end

return (n

):Clone()
end

return function(p, q, r, s)
	const t = o()
	const u = t.ScrollingFrame

const v = Vector2.new(300, if q then q.AbsoluteSize.Y else 520)
	const w = k(t, r, p, v, s or Vector2.new(300, 200))
	const x = w.GetExpandedSize().X

const y = p.AbsoluteSize
	local z = if q then q.AbsolutePosition.X + q.AbsoluteSize.X + m else m

if z + x > y.X then
		z = math.max(8, y.X - x - m)
	end

const A = if q then q.AbsolutePosition.Y + d:GetGuiInset().Y else m
	t.Position = UDim2.fromOffset(z, A)
	t.Parent = p

const B = l(w.Bar, "Close", UDim2.new(1, -72, 0, 5))
	B.Activated:Once(function()
		t:Destroy()
	end)

return {
		Instance = t,
		Box = u,
		Bar = w.Bar,
	}
end
end a.aj=function()local c=a.cache.aj if not c then c={c=b()}a.cache.aj=c end return c.c end end do local function b()
return {
	{
		Version = "v1.3.0 — Atlas 1.3 RU (Ultimate Beesmas Edition)",
		Changes = {
			"Полная русская локализация интерфейса, уведомлений, поиска и консоли",
			"Новый дизайн: тёмная тема, карточки, скругления, обводки и плавные анимации",
			"Адаптивный масштаб интерфейса 70–130% и увеличенные зоны нажатия для телефона",
			"Плавающая мини-кнопка Atlas 1.3 со статусом и Dashboard в шапке окна",
			"Вкладка «Бисмас 2026»: снежинки, аномалии, руны и праздничные объекты",
			"Вкладка «Доп. плюшки»: Live Stats Tracker, Discord Webhook, пресеты, расходники, бустеры, охотник на редких, анти-залипание и авто-реконнект",
			"Вкладка «Безопасность и FPS»: Humanizer, Safe Tween, Auto-Break, наблюдатель за админами, FPS Boost и чёрный экран AFK",
			"Проверка версии сервера теперь информационная и не блокирует запуск",
		},
	},
}
end a.ak=function()local c=a.cache.ak if not c then c={c=b()}a.cache.ak=c end return c.c end end do local function b()a.b()

const d = a.aj()
const e = a.ak()
const f = a.E()

const function g(i, j, k)
	const l = Instance.new"TextLabel"
l.AutomaticSize = Enum.AutomaticSize.Y
	l.BackgroundTransparency = 1
	l.Font = if k then Enum.Font.GothamBold else Enum.Font.GothamMedium
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextSize = if k then 14 else 13
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextWrapped = true
	l.Text = j
	l.Size = UDim2.new(1, 0, 0, if k then 22 else 17)
	l.Parent = i
end

local i

return function(j)
	if i then
		i:Destroy()
		i = nil
		return
	end

const k = d(j.Screen, j.Main, f.t"Changelogs")
	i = k.Instance

const l = k.Box
	l.TextBox:Destroy()

for m, n in e do
		g(l, f.t(n.Version), true)

for o, p in n.Changes do
			g(l, `• {f.t(p)}`, false)
		end
	end
end
end a.al=function()local c=a.cache.al if not c then c={c=b()}a.cache.al=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.E()

return function(f, g, i)
local j = 0

return function(k)
if (i == "Enable" and k == false) or (i == "Disable" and k == true) then
			j = 0
			return true
		end

const l = if type(g) == "function" then g() else g
		const m = os.clock()

if m < j then
			j = 0
			return true
		end

j = m + 4
		const n = d.Notify
n(e.t(f), e.t(l), { Type = "warning" })
		return false
	end
end
end a.am=function()local c=a.cache.am if not c then c={c=b()}a.cache.am=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.a()
.TweenService
const f = a.I()

const g= setmetatable({}, { __mode = "k" })

const function i(j, k, l)
	const m = j.Parent
	const n = if m then g[m] else nil

if n then
		n(j, k, l)
	else
		j.Visible = k
	end
end

const function j(k, l, m)
	if not l then
		return
	end

const n = l.Id
	const o = if l.Value ~= nil then l.Value else true

const function p(q, r)
		if m then
			m(q)
		else
			i(k, q, r)
		end
	end

if type(n) == "boolean" then
		p(n == o, false)
	else
		p(d.Values[n] == o, false)
		k.Destroying:Once(d.Subscribe(n, function(q)
			p(q == o, true)
		end))
	end
end

const function k(l, m)
	const n= {}

const function o(p)
		const q = p.Animation
		p.Animation = nil

if q then
			q.Tween:Cancel()
			q.Tween:Destroy()
		end
	end

const function p(q)
		const r = n[q]
		if not r then
			return
		end

n[q] = nil
		o(r)

q.ClipsDescendants = r.Clipped
		q.Size = r.Size
		q.Visible = r.Visible
	end

g[l] = function(q, r, s)
		const t = n[q]

if not s then
			if t then
				t.Visible = r
				p(q)
			elseif q.Visible ~= r then
				q.Visible = r
			else
				return
			end
		elseif t then
			if t.Visible == r then
				return
			end

t.Visible = r
		elseif q.Visible ~= r then
			n[q] = {
				Visible = r,
				Size = q.Size,
				Clipped = q.ClipsDescendants,
			}
		else
			return
		end

m()
	end

const function q(r)
const s = n[r]

return if s
			then if s.Visible then s.Size.Y.Offset else nil
			else if r.Visible then r.Size.Y.Offset else nil
	end

const function r(s)
		for t, u in n do
			if not s or t.Parent ~= l then
				p(t)
				continue
			end

const v = u.Visible
			const w = u.Animation
			const x = if w then w.Visible else t.Visible

if x == v then
				if not w then
					p(t)
				end
				continue
			end

o(u)
			const y = UDim2.new(u.Size.X.Scale, u.Size.X.Offset, 0, 0)
			t.ClipsDescendants = true

if not t.Visible then
				t.Size = y
				t.Visible = true
			end

const z = e:Create(t, f.LayoutTween, {
				Size = if v then u.Size else y,
			})

z.Completed:Once(function()
				const A = u.Animation

if A and A.Tween == z and u.Visible == v then
					u.Animation = nil
					z:Destroy()
					p(t)
				end
			end)

u.Animation = { Tween = z, Visible = v }
			z:Play()
		end
	end

l.ChildAdded:Connect(m)
	l.ChildRemoved:Connect(function(s)
		if s:IsA"GuiObject"then
			p(s)
		end

m()
	end)

l.Destroying:Once(function()
		g[l] = nil
		r(false)
	end)

return {
		GetTargetHeight = q,
		ApplyPending = r,
		FinishTransition = p,
	}
end

return {
	Bind = j,
	Track = k,
	SetVisible = i,
}
end a.an=function()local c=a.cache.an if not c then c={c=b()}a.cache.an=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.d()
.Cache
const f = a.a()
.TweenService

const g = a.h()const i = g.State

const j = a.am()
const k = a.an()
const l = a.I()
const m = a.E()
const n = l.AddCorner

const o = 3982592
local p
const function q()
	if not p then
		const r = Instance.new"Frame"
p = r

r.BackgroundTransparency = 1
		r.Size = UDim2.new(1, -20, 0, 26)

const s = Instance.new"TextButton"
s.AutoButtonColor = false
		s.BackgroundTransparency = 0.4
		s.BorderSizePixel = 0
		s.Font = Enum.Font.SourceSans
		s.TextColor3 = Color3.new(1, 1, 1)
		s.TextSize = 18
		s.Size = UDim2.fromOffset(26, 26)
		n(s, 6)
		l.AddStroke(s, Color3.fromRGB(120, 140, 180), 1)
		s.Parent = r

const t = Instance.new"TextLabel"
t.BackgroundTransparency = 1
		t.Font = Enum.Font.GothamMedium
		t.TextColor3 = Color3.fromRGB(200, 200, 200)
		t.TextSize = 13
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.Position = UDim2.fromOffset(31, 0)
		t.Size = UDim2.fromOffset(0, 26)
		t.Parent = s
	end

return (p

):Clone()
end

return function(
	r,
	s,
	t,
	u,
	v,
	w
)
	const x = q()
	local y = u == true

const z = if w then w.Confirm else nil
	const A = if w then w.ConfirmOn else nil
	const B = if z then j(m.t(s), z, A) else nil

const C = x.TextButton
	l.BindMainColor(C)

const D = C.TextLabel
	D.Text = m.t(s)

const E = if w then w.Indent else nil
	const F = if w then w.Tooltip else nil
	const G = if w then w.Settings else nil

if E then
		const H = Instance.new"ImageLabel"
H.BackgroundTransparency = 1
		H.Image = l.IndentIcon
		H.Position = UDim2.fromOffset(5, 7)
		H.Size = UDim2.fromOffset(12, 12)
		H.Parent = x
		C.Position = UDim2.fromOffset(22, 0)
	end

if F then
		const H = Instance.new"ImageButton"
H.AutoButtonColor = false
		H.BackgroundTransparency = 1
		H.Image = "rbxassetid://10723415903"
		H.ImageTransparency = 0.5
		H.Position = UDim2.new(1, if G then -42 else -17, 0, 5.5)
		H.Size = UDim2.fromOffset(15, 15)
		H.Parent = x

H.Activated:Connect(function()
			const I = d.Notify
I(m.t(s), m.t(F))
		end)
	end

if G then
		const H = if E then 53 else 31
		const I = if F then 48 else 31
		D.Position = UDim2.fromOffset(H, 0)
		D.Size = UDim2.new(1, -H - I, 0, 26)
		D.Parent = x

const J = Instance.new"TextButton"
J.AutoButtonColor = false
		J.BackgroundColor3 = l.ObjectColor
		J.BackgroundTransparency = 0.35
		J.BorderSizePixel = 0
		J.Text = ""
		J.Position = UDim2.new(1, -26, 0, 0)
		J.Size = UDim2.fromOffset(26, 26)
		n(J, 6)
		J.Parent = x

const K = Instance.new"ImageLabel"
K.BackgroundTransparency = 1
		K.Image = l.SettingsIcon
		K.ImageColor3 = Color3.fromRGB(200, 200, 200)
		K.Position = UDim2.fromOffset(6, 6)
		K.Size = UDim2.fromOffset(14, 14)
		K.Parent = J

J.Activated:Connect(function()
			g.RunAction(G)
		end)

J.MouseEnter:Connect(function()
			f:Create(J, l.Tween16, {
				BackgroundColor3 = l.ObjectLightColor,
				BackgroundTransparency = 0,
			}):Play()
		end)

J.MouseLeave:Connect(function()
			f:Create(J, l.Tween16, {
				BackgroundColor3 = l.ObjectColor,
				BackgroundTransparency = 0.35,
			}):Play()
		end)
	end

const function H() C.Text = if y then utf8.char(10003) else "" end
	H()

const function I()
if not w then
			return true
		end

local J

if w.Cannon and not i.cannon then
			J = m.t"You must enable the red cannon"
elseif w.Bee then

elseif w.Group then
			local K

for L, M in e().Groups do
				if M == o then
					K = true
					break
				end
			end

if not K then
				J = m.t"You must join the bss group"
end
		end

if J then
			const K = d.Notify
K(m.t(s), m.t(J), { Type = "warning" })
			return false
		end

return true
	end

const function J(K, L)
		if y == K or K and L and not I() then
			return
		end

y = K
		H()

if L and v then
			v(t, y)
		end
	end

C.Activated:Connect(function()
		const K = not y
		if not B or B(K) then
			J(K, true)
		end
	end)

g.BindUpdate(x, t, function(K)
		if type(K) == "boolean" then
			J(K)
		end
	end)

k.Bind(x, w and w.ShowIf)
	x.Parent = r
	return x
end
end a.ao=function()local c=a.cache.ao if not c then c={c=b()}a.cache.ao=c end return c.c end end do local function b()
const c= {

{ Name = "Inspire", Icon = "2000457501" },
	{ Name = "Scratch", Icon = "1104415222" },
	{ Name = "Festive Mark", Icon = "6077288982" },

{ Name = "Blue Boost", Icon = "1442863423" },
	{ Name = "Red Boost", Icon = "1442859163" },
	{ Name = "Haste", Icon = "65867881" },
	{ Name = "Focus", Icon = "1629649299" },
	{ Name = "Melody", Icon = "253828517" },
	{ Name = "Baby Love", Icon = "1472256444" },
	{ Name = "Inflate Balloon", Icon = "8083436978" },
	{ Name = "Surprise Party", Icon = "8083943936" },
	{ Name = "Fuzz Bombs", Icon = "4889322534" },
	{ Name = "Pollen Haze", Icon = "4889470194" },
	{ Name = "Target Practice", Icon = "8173559749" },
	{ Name = "Flame Fuel", Icon = "4528208186" },
	{ Name = "Summon Frog", Icon = "4528414666" },
	{ Name = "Pollen Mark", Icon = "2499540966" },
	{ Name = "Honey Mark", Icon = "2499514197" },
	{ Name = "Mark Surge", Icon = "4528379338" },
	{ Name = "Festive Gift", Icon = "1874564120" },
	{ Name = "Inferno", Icon = "4519549299" },
	{ Name = "Triangulate", Icon = "4519523935" },
	{ Name = "Tornado", Icon = "3582519526" },
}

return c
end a.ap=function()local c=a.cache.ap if not c then c={c=b()}a.cache.ap=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.aj()
const f = a.ao()

const g = a.ap()
local i

return function(j)
	if i then
		i:Destroy()
		i = nil
		return
	end

const k = d.State.duped_tokens_wl
	const l = e(j.Screen, j.Main, "Allowed Duped Tokens")
	i = l.Instance

const m = l.Box
	const n = m.TextBox

const o= {}
	const p= {}

for q, r in g do
		const s = r.Name
		const t = `duped_tokens_wl_{s}`
		const u = type(k) == "table" and k[s] == true

const v = f(m, s, t, u, function(v, w)
			const x = table.clone(d.State.duped_tokens_wl)
			x[s] = if w then true else nil
			d.Set("duped_tokens_wl", x)
		end)

p[s] = d.GetUpdateEvent(t)
		o[v] = string.lower(s)
	end

n:GetPropertyChangedSignal"Text":Connect(function()
		const q = string.lower(n.Text)

for r, s in o do
			r.Visible = string.find(s, q, 1, true) ~= nil
		end
	end)

const q = d.Subscribe("duped_tokens_wl", function(q)
		if type(q) == "table" then
			for r, s in p do
				s(q[r] == true)
			end
		end
	end)

l.Instance.Destroying:Once(function()
		i = nil
		q()
	end)
end
end a.aq=function()local c=a.cache.aq if not c then c={c=b()}a.cache.aq=c end return c.c end end do local function b()a.b()

const d = a.f()

const e = a.a()
const f = e.TweenService

const g = a.an()
const i = a.I()
const j = a.E()
const k = i.AddCorner
const l = i.AddPadding
const m = i.AddListLayout

local n
const function o()
	if not n then
		const p = Instance.new"Frame"
n = p

p.BackgroundColor3 = i.TabsBackColor
		p.BackgroundTransparency = 1
		p.BorderSizePixel = 0
		p.ClipsDescendants = true
		p.Size = UDim2.new(1, 0, 0, 26)
		k(p, 5)

const q = Instance.new"TextButton"
q.AutoButtonColor = false
		q.BackgroundColor3 = i.FolderColor
		q.BorderSizePixel = 0
		q.ClipsDescendants = true
		q.Size = UDim2.new(1, 0, 0, 26)
		k(q, 5)
		i.AddStroke(q, Color3.fromRGB(38, 44, 60), 1)
		q.Parent = p

const r = Instance.new"TextLabel"
r.BackgroundTransparency = 1
		r.Font = Enum.Font.GothamBold
		r.TextColor3 = Color3.fromRGB(200, 200, 200)
		r.TextSize = 13
		r.TextXAlignment = Enum.TextXAlignment.Left
		r.TextTruncate = Enum.TextTruncate.AtEnd
		r.Position = UDim2.fromOffset(10, 0)
		r.Size = UDim2.new(1, -40, 1, 0)
		r.Parent = q

const s = Instance.new"ImageLabel"
s.BackgroundTransparency = 1
		s.Image = i.Indicator
		s.Rotation = 180
		s.Position = UDim2.new(1, -24, 0, 3)
		s.Size = UDim2.fromOffset(20, 20)
		s.Parent = q

const t = Instance.new"Frame"
t.Name = "Box"
		t.BackgroundTransparency = 1
		t.ClipsDescendants = true
		t.Position = UDim2.fromOffset(0, 26)
		t.Size = UDim2.new(1, 0, 1, -26)
		t.Visible = false
		k(t, 5)
		m(t, 5)
		l(t, { Top = 10, Left = 12, Right = 6 })
		t.Parent = p
	end

return (n

):Clone()
end

return function(
	p,
	q,
	r,
	s,
	t
)
	const u = o()
	const v = u.Box
	const w = v.UIPadding
	const x = v.UIListLayout

const y = u.TextButton
	const z = y.UICorner
	const A = y.ImageLabel

const B = if t then t.Right else nil
	const C = if t then t.Enabled else nil
	const D = if t then t.Enabled_D else nil

y.TextLabel.Text = j.t(q)
	u.Parent = if d.Desktop and B then s else r

local E = false
	const F= {}
	setmetatable(F, { __mode = "k" })

const function G(H, I)
		const J = f:Create(u, i.LayoutTween, {
			Size = UDim2.new(1, 0, 0, H),
			BackgroundTransparency = if I then 1 else 0,
		})

if I then
			J.Completed:Once(function(K)
				if K == Enum.PlaybackState.Completed and not E then
					v.Visible = false
					z.BottomLeftRadius = UDim.new(0, 5)
					z.BottomRightRadius = UDim.new(0, 5)
				end
			end)
		end

J:Play()
	end

local H

const I = g.Track(v, function()
		H()
	end)

const function J()
local K = 26 + w.PaddingTop.Offset + w.PaddingBottom.Offset
		local L = 0

for M, N in v:GetChildren() do
			if N:IsA"GuiObject"then
				const O = I.GetTargetHeight(N)
				if O ~= nil then
					K += F[N] or O
					L += 1
				end
			end
		end

if L > 1 then
			K += (L - 1) * x.Padding.Offset
		end

return K
	end

local K = false

H = function()

if K then return end
		K = true

task.defer(function()
			K = false

if E and u.Parent then
				const L = J()
				I.ApplyPending(true)
				G(L)
			else
				I.ApplyPending(false)
			end
		end)
	end

const function L(M, N)
		I.FinishTransition(M)
		F[M] = N
		H()
	end

const function M(N)
		u.Parent = if d.Desktop and B then s else r
	end

const function N(O)

if E == O then return end
		E = O

if O then
			v.Visible = true
			z.BottomLeftRadius = UDim.new(0, 0)
			z.BottomRightRadius = UDim.new(0, 0)
		end

G(if O then J() else 26, not O)

f:Create(A, i.Tween08, {
			Rotation = if O then 90 else 180,
		}):Play()
	end

y.Activated:Connect(function()
		N(not E)
	end)

if C or D and d.Desktop then
		N(true)
	end

local O = false
	local P = false
	local Q

const function R(S)
		Q = S
	end

const function S()
return O
	end

const function T(U)
		P = U
		u.Visible = not O and not P
	end

g.Bind(u, t and t.ShowIf, function(U)
		const V = O == U
		O = not U
		u.Visible = not O and not P

if V and Q then
			Q()
		end
	end)

const U= {
		Instance = u,
		Box = v,
		IsHidden = S,
		OnAvailabilityChanged = R,
		SetFiltered = T,
		SetLayout = M,
		SetOpen = N,
		SetChildHeight = L,
	}

if p then
		table.insert(p.Folders, U)
	end
	return U
end
end a.ar=function()local c=a.cache.ar if not c then c={c=b()}a.cache.ar=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.a()
.ReplicatedStorage.EggTypes

const f = a.d()
const g = f.MemoryMatchGameTypes
const i = f.StickerTypes

const j = a.an()
const k = a.I()
const l = a.aj()
const m = a.ar()
const n = a.ao()

const o = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const p = {
	"Basic",
	"BadgeGuild",
	"Night",
	"35Zone",
	"Winter",
}

local q
return function(r)
	if q then
		q:Destroy()
		q = nil
		return
	end

const s = l(r.Screen, r.Main, "Memory Match Items Blacklist")
	q = s.Instance

const t = s.Box
	const u = t.TextBox

const v= {}
	const w= {}
	const x= {}

for y, z in g do
		const A = o[y]
		if not A then
			continue
		end

const B = m(
			nil,
			A,
			t,
			nil,
			if y == "Basic"
				then {
					Enabled = true,
				}
				else nil
		)

const C = B.Box
		B.Instance.BackgroundColor3 = k.ModalTabsBackColor
		B.Instance.LayoutOrder = table.find(p, y) or 10

const D = `memorymatch_bl_{y}`
		const E = d.Values[D]

for F, G in z.Pool do
			const H = G.Name
			const I = `memorymatch_bl_{y}_{H}`
			const J = type(E) == "table" and E[H] == true

const K = n(C, H, I, J, function(K, L)
				const M = d.Values[D]
local _=type(M) == "table"

const N = table.clone(M)
				N[H] = if L then true else nil
				d.Set(D, N)
			end)

const L = G.Prize.Category
			const M = if L == "Sticker" then i[G.Prize.Type ] else nil
			const N = if L == "Eggs" then e:FindFirstChild(G.Prize.Type .. "Icon") else nil

const O = if M
				then M.Image
				elseif N and N:IsA"Decal"then N.Texture
				else nil

if O then
				const P = Instance.new"ImageLabel"
P.BackgroundTransparency = 1
				P.Image = O
				P.Position = UDim2.fromOffset(25, 0)
				P.Size = UDim2.fromOffset(20, 20)
				P.Parent = K

const Q = K.TextButton.TextLabel
				Q.Position = UDim2.fromOffset(50, 0)
			end

v[K] = string.lower(G.Prize.Type) .. string.lower(y)
			w[H] = d.GetUpdateEvent(I)
		end

const F = d.Subscribe(D, function(F)
			if type(F) == "table" then
				for G, H in w do
					H(F[G] == true)
				end
			end
		end)

table.insert(x, F)
	end

u:GetPropertyChangedSignal"Text":Connect(function()
		const y = string.lower(u.Text)

for z, A in v do
			j.SetVisible(z, string.find(A, y, 1, true) ~= nil, false)
		end
	end)

s.Instance.Destroying:Once(function()
		q = nil
		for y, z in x do
			z()
		end
	end)
end
end a.as=function()local c=a.cache.as if not c then c={c=b()}a.cache.as=c end return c.c end end do local function b()a.b()

const d = a.f()
const e = a.h().Values

const f = a.d()
const g = f.GetBuffInfo

const i= {
	{ Name = "Gumdrops", DefaultInterval = 2, Seconds = 2 },
	{ Name = "Stinger", DefaultInterval = 30, Seconds = 10 },
	{ Name = "Enzymes", DefaultInterval = 10 },
	{ Name = "Glue", DefaultInterval = 10 },
	{ Name = "Oil", DefaultInterval = 10 },
	{ Name = "Snowflake", DefaultInterval = 3, Seconds = 3 },
	{ Name = "Blue Extract", DefaultInterval = 10 },
	{ Name = "Red Extract", DefaultInterval = 10 },
	{ Name = "Jelly Beans", DefaultInterval = 1 },
	{ Name = "Cloud Vial", DefaultInterval = 3 },
	{ Name = "Tropical Drink", DefaultInterval = 10 },
	{ Name = "Purple Potion", DefaultInterval = 15 },
	{ Name = "Super Smoothie", DefaultInterval = 20 },
}

const function j(k)
return (string.gsub(k, " ", ""))
end

const function k(l)
return "materials_" .. string.lower(j(l))
end

const l = {}
for m, n in i do
	const o = k(n.Name)

l[m] = {
		Name = n.Name,
		EggType = j(n.Name),
		Seconds = if n.Seconds then 1 else 60,
		DefaultInterval = n.DefaultInterval,

Enabled = o,
		Interval = o .. "_interval",
		UseAfterInterval = o .. "_after_interval",

StarSaw = o .. "_star_saw",
		Pop = o .. "_pop",
		Scorch = o .. "_scorch",
		Gummy = o .. "_gummy",
	}
end

const function m(n)
if n == "Cloud Vial" then
		return g"Cloud Boost"~= nil or g"Cloud Boost+"~= nil
	elseif n == "Snowflake" then
		return g"Cool Breeze"~= nil
	end

return g(n) ~= nil
end

const function n(
	o,
	p,
	q,
	r
)
const s = q or f.Cache()
	const t = s.PlayerActiveTimes

const u = e.materials and not (p and p.Skip)
	const v = s.Abilities and s.Abilities["Star Saw"] ~= nil

const w = workspace:GetServerTimeNow()
	local x, y, z

for A, B in l do
		if (s.Eggs[B.EggType] or 0) <= 0 then
			continue
		end

const C = B.Name
		const D = t[C]

const E = if D then w - D else math.huge
		local F = false

if C == "Gumdrops" and E > 2.5 then
			F = (p and p.Gumdrops) or g"Unlimited Gumdrops"~= nil
		elseif C == "Stinger" and p then
			F = (p.Stingers and E > 29) or (p.StarSaw and v and E > 10)
		elseif C == "Enzymes" and p then
			F = p.Enzymes and E > 600
		elseif C == "Oil" and p then
			F = p.Oil and E > 600
		end

if not F and u and e[B.Enabled] then
			const G = e[B.Interval]
			const H = if type(G) == "number" then G else B.DefaultInterval

const I = H * B.Seconds
			F = if e[B.UseAfterInterval] then E >= I else nil

const J = C == "Stinger" and v
				and e[B.StarSaw] == true

const K = e[B.Pop] == true
			const L = e[B.Scorch] == true
			const M = e[B.Gummy] == true

if
				not F
				and E >= (if J then 10 else I)
				and (J or K or L or M)
			then
				if x == nil then
					x = g"Pop Star Aura"~= nil
					y = g"Scorching Star Aura"~= nil
					z = g"Gummy Star Aura"~= nil
				end

if J then
					F = x or y or z
				elseif (K and x) or (L and y) or (M and z) then
					F = not m(C)
				end
			end
		end

if F then
			const G = d.Console
G.Log("Using material:", C)

f.Event.PlayerActivesCommand{ Name = C }
t[C] = w
		end
	end

return true
end

return {
	List = i,
	EggType = j,
	ConfigPrefix = k,
	Run = n,
}
end a.at=function()local c=a.cache.at if not c then c={c=b()}a.cache.at=c end return c.c end end do local function b()a.b()

const d = a.E()

const function e(f, g)
if not f then
		return nil
	end
	const i = table.clone(f)
	if g then
		for j, k in g do
			i[j] = k
		end
	end
	return i
end

const function f(g)
if type(g) == "string" then
		return d.t(g)
	elseif type(g) == "function" then
		return function()
return d.t(g())
		end
	end
	return g
end

const function g(i)
if not i then
		return nil
	end
	return e(i, {
		Confirm = f(i.Confirm),
	})
end

const function i(j)
if not j then
		return nil
	end
	return e(j, {
		Confirm = f(j.Confirm),
		Tooltip = if j.Tooltip then d.t(j.Tooltip) else nil,
	})
end

const function j(
	k,
	l,
	m
)
return {
		Kind = "tab",
		Title = d.t(k),
		Icon = l,
		Children = m,
	}
end

const function k(l, m)
return {
		Kind = "navbar",
		Title = d.t(l),
		Children = m,
	}
end

const function l(
	m,
	n,
	o
)
return {
		Kind = "folder",
		Title = d.t(m),
		Children = n,
		Options = o,
	}
end

const function m(n)
return {
		Kind = "space",
		Height = n,
	}
end

const function n(o, p, q)
return {
		Kind = "label",
		Text = d.t(o),
		ID = p,
		Options = q,
	}
end

const function o(p, q, r)
return {
		Kind = "button",
		Title = d.t(p),
		ID = q,
		Options = g(r),
	}
end

const function p(q, r, s, t)
return {
		Kind = "switch",
		Title = d.t(q),
		ID = r,
		Default = s,
		Options = i(t),
	}
end

const function q(
	r,
	s,
	t,
	u,
	v
)
return {
		Kind = "dropdown",
		Title = d.t(r),
		ID = s,
		Values = t,
		Default = u,
		Options = v,
	}
end

const function r(
	s,
	t,
	u,
	v,
	w,
	x
)
return {
		Kind = "slider",
		Title = d.t(s),
		ID = t,
		Min = u,
		Max = v,
		Default = w,
		Options = x,
	}
end

const function s(
	t,
	u,
	v,
	w
)
return {
		Kind = "textbox",
		Title = d.t(t),
		ID = u,
		Default = v,
		Options = w,
	}
end

const function t(
	u,
	v,
	w,
	x
)
return {
		Kind = "colorpicker",
		Title = d.t(u),
		ID = v,
		Default = w,
		Options = x,
	}
end

return {
	Tab = j,
	NavBar = k,
	Folder = l,
	Space = m,
	Label = n,
	Button = o,
	Switch = p,
	Dropdown = q,
	Slider = r,
	TextBox = s,
	ColorPicker = t,
}
end a.au=function()local c=a.cache.au if not c then c={c=b()}a.cache.au=c end return c.c end end do local function b()a.b()

const d = a.au()
const e = a.at()

const f = {
	{ Suffix = "pop", Name = "Pop Star" },
	{ Suffix = "scorch", Name = "Scorching Star" },
	{ Suffix = "gummy", Name = "Gummy Star" },
}

const g= {}

for i, j in e.List do
	const k = j.Name
	const l = e.ConfigPrefix(k)
	const m = if j.Seconds then "secs" else "mins"

const n= {
		d.Switch(k, l, false),
		d.Slider(`Interval ({m})`, l .. "_interval", j.Seconds or 1, 60, j.DefaultInterval, {
			Scale = true,
		}),
		d.Switch("Use After Interval", l .. "_after_interval", false),
	}

if k == "Stinger" then

table.insert(n, d.Switch("Auto Star Saw", l .. "_star_saw", false, {
			Tooltip = "Uses stingers when you have Star Saw and another SSA passive active.",
		}))
	else
		for o, p in f do
			table.insert(n, d.Switch("Use When " .. p.Name, `{l}_{p.Suffix}`, false))
		end
	end

table.insert(g, d.Folder(k, n))
end

return d.Tab("Materials", "", g)
end a.av=function()local c=a.cache.av if not c then c={c=b()}a.cache.av=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = d.GetSliderValue

const f = a.an()
const g = a.I()
const i = a.E()
const j = g.AddCorner

const k = 56
local l

const function m()
	if not l then
		const n = Instance.new"Frame"
l = n

n.BackgroundColor3 = g.ObjectColor
		n.BorderSizePixel = 0
		n.Size = UDim2.new(1, -15, 0, 26)
		j(n, 5)
		g.AddStroke(n, Color3.fromRGB(52, 60, 80), 1)

const o = Instance.new"Frame"
o.BackgroundColor3 = g.ObjectLightColor
		o.BorderSizePixel = 0
		o.Size = UDim2.fromOffset(0, 26)
		j(o, 5)
		o.Parent = n

const p = Instance.new"TextLabel"
p.Name = "Title"
		p.BackgroundTransparency = 1
		p.Font = Enum.Font.GothamBold
		p.TextColor3 = Color3.fromRGB(200, 200, 200)
		p.TextSize = 13
		p.TextXAlignment = Enum.TextXAlignment.Left
		p.Position = UDim2.new(0, 0, 0.5, -13)
		p.Size = UDim2.fromOffset(0, 26)
		p.Parent = n

const q = p:Clone()
		q.Name = "Value"
		q.TextXAlignment = Enum.TextXAlignment.Right
		q.Text = "0"
		q.Position = UDim2.new(1, -50, 0.5, -13)
		q.Size = UDim2.fromOffset(45, 26)
		q.Parent = n

const r = Instance.new"Frame"
r.Name = "Drag"
		r.BackgroundTransparency = 1
		r.Size = UDim2.fromScale(1, 1)
		r.Parent = n

const s = Instance.new"UIDragDetector"
s.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		s.DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine
		s.Parent = r

const t = Instance.new"TextBox"
t.BackgroundColor3 = g.ObjectLightColor
		t.BorderSizePixel = 0
		t.ClearTextOnFocus = false
		t.Font = p.Font
		t.TextColor3 = p.TextColor3
		t.TextSize = p.TextSize
		t.Size = UDim2.fromOffset(k - 4, 20)
		t.Position = UDim2.new(1, -k + 2, 0, 3)
		j(t, 4)
		t.Parent = n
	end

return (l

):Clone()
end

return function(
	n,
	o,
	p,
	q,
	r,
	s,
	t,
	u
)
	const v = m()
	const w = v.Frame
	const x = v.Value

const y = v.Drag
	const z = v.TextBox

const A = v.Title
	A.Text = `   {i.t(o)}`

const B = if u then u.Indent else nil
	const C = if u then u.Scale else nil
	const D = if u then u.Step else nil

local E
local F = 0

const function G()
		if C then
			w.Size = UDim2.new(F, y.Size.X.Offset * F, 0, 26)
		else
			w.Size = UDim2.fromOffset(F * y.AbsoluteSize.X, 26)
		end
	end

const function H(I, J)

const K = e(I, q, r, D)
		if K == E then return end

E = K
		x.Text = tostring(K)
		z.Text = x.Text

const L = if K == r then 1 else math.clamp((K - q) / (r - q), 0, 1)
		F = L
		G()

if J and t then
			t(p, K)
		end
	end

const I = y.UIDragDetector
	local J, K

I.DragStart:Connect(function()
		J = y.AbsolutePosition.X
		K = y.AbsoluteSize.X
	end)

I.DragContinue:Connect(function(L)
		if J and K and K > 0 then
			const M = math.clamp((L.X - J) / K, 0, 1)
			H(q + M * (r - q), true)
		end
	end)

z.FocusLost:Connect(function()
		const L = tonumber(z.Text)
		if L and math.abs(L) < math.huge then
			H(L, true)
		end
		z.Text = x.Text
	end)

if not C then
		y:GetPropertyChangedSignal"AbsoluteSize":Connect(G)
	end
	H(s)

if not (u and u.NoTextBox) then
		const function L(M)
			const N = M == true
			y.Size = UDim2.new(1, if N then -k - 2 else 0, 1, 0)

x.Visible = not N
			z.Visible = N
			G()
		end

L(d.State.slider_text_boxes)
		v.Destroying:Once(d.Subscribe("slider_text_boxes", L))
	end

d.BindUpdate(v, p, function(L)
		if type(L) == "number" then
			H(L)
		end
	end)

local L= v
	if B then
		L = Instance.new"Frame"
L.BackgroundTransparency = 1
		L.Size = v.Size

const M = Instance.new"ImageLabel"
M.BackgroundTransparency = 1
		M.Image = g.IndentIcon
		M.Position = UDim2.fromOffset(5, 7)
		M.Size = UDim2.fromOffset(12, 12)
		M.Parent = L

v.Position = UDim2.fromOffset(22, 0)
		v.Size = UDim2.new(1, -22, 1, 0)
		v.Parent = L
	end

f.Bind(L, u and u.ShowIf)
	L.Parent = n
	return L
end
end a.aw=function()local c=a.cache.aw if not c then c={c=b()}a.cache.aw=c end return c.c end end do local function b()a.b()

const d = a.h()
const e = a.at()
const f = a.av().Children
const g = a.a()
.ReplicatedStorage.EggTypes

const i = a.aj()
const j = a.aw()
const k = a.ao()

const l = a.I()
const m = l.AddListLayout

const n = 4
local o
const function p(q, r, s)
	d.Set(q, r, s)
end

return function(q)
	if o then
		o:Destroy()
		o = nil
		return
	end

const r = i(q.Screen, q.Main, "Materials")
	o = r.Instance

const s = r.Box
	const t = s.TextBox

const u = {}

for v, w in f do
		const x = e.List[v]
		const y = w.Children

if not y or #y == 0 then
			continue
		end

const z = Instance.new"Frame"
z.BackgroundColor3 = l.ObjectColor
		z.BorderSizePixel = 0
		z.Size = UDim2.new(1, -20, 0, 2)
		z.Visible = v ~= 1
		z.Parent = s

const A = Instance.new"Frame"
A.BackgroundTransparency = 1
		A.Size = UDim2.new(1, -20, 0, #y * (20 + n) - n)
		m(A, n)
		A.Parent = s

table.insert(u, {
			Name = string.lower(w.Title),
			Divider = z,
			Frame = A,
		})

for B, C in y do
			const D = C.Kind

if D == "switch" or D == "slider" then
				const E = C.ID
				const F = d.Values[E]
				local G

if D == "switch" then
					const H = k(A, C.Title, E, F == true, p, C.Options)
					G = H

if B == 1 then
						const I = e.EggType(x.Name)
						const J = g:FindFirstChild(I .. "Icon")

if J and J:IsA"Decal"then
							const K = Instance.new"ImageLabel"
K.BackgroundTransparency = 1
							K.Image = J.Texture
							K.Position = UDim2.fromOffset(25, 0)
							K.Size = UDim2.fromOffset(20, 20)
							K.Parent = H

const L = H.TextButton.TextLabel
							L.Position = UDim2.fromOffset(50, 0)
						end
					end
				elseif D == "slider" then
					const H = if type(F) == "number" then F else C.Default or C.Min
					G = j(A, C.Title, E, C.Min, C.Max, H, p, C.Options)
				end

G.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end

t:GetPropertyChangedSignal"Text":Connect(function()
		const v = string.lower(t.Text)
		local w = true

for x, y in u do
			const z = string.find(y.Name, v, 1, true) ~= nil
			y.Frame.Visible = z
			y.Divider.Visible = z and not w

if z then
				w = false
			end
		end
	end)

r.Instance.Destroying:Once(function()
		o = nil
	end)
end
end a.ax=function()local c=a.cache.ax if not c then c={c=b()}a.cache.ax=c end return c.c end end do local function b()a.b()

const d = a.h()

const e = a.a()
const f = e.TweenService

const g = a.an()
const i = a.I()
const j = a.E()
const k = i.AddCorner
const l = i.AddPadding
const m = i.AddListLayout

local n
local o

const p = `  {utf8.char(10003)}  `

const q = {
	["Dandelion Field"] = "rbxassetid://2908769047",
	["Sunflower Field"] = "rbxassetid://2908769405",
	["Mushroom Field"] = "rbxassetid://2908769124",
	["Clover Field"] = "rbxassetid://2908768973",
	["Blue Flower Field"] = "rbxassetid://2908768899",
	["Bamboo Field"] = "rbxassetid://2908768829",
	["Spider Field"] = "rbxassetid://2908769301",
	["Strawberry Field"] = "rbxassetid://2908769330",
	["Pineapple Patch"] = "rbxassetid://2908769153",
	["Stump Field"] = "rbxassetid://2908769372",
	["Cactus Field"] = "rbxassetid://2908768937",
	["Pumpkin Patch"] = "rbxassetid://2908769220",
	["Pine Tree Forest"] = "rbxassetid://2908769190",
	["Rose Field"] = "rbxassetid://2908818982",
	["Mountain Top Field"] = "rbxassetid://2908769086",
	["Coconut Field"] = "rbxassetid://2908769010",
	["Pepper Patch"] = "http://www.roblox.com/asset/?id=3835712489",
	None = "rbxassetid://10747384394",
}

const r = {
	["Paper Planter"] = "rbxassetid://8310368347",
	["Ticket Planter"] = "rbxassetid://8346910600",
	["Sticker Planter"] = "rbxassetid://15742519363",
	["Festive Planter"] = "rbxassetid://8310370747",
	["Plastic Planter"] = "rbxassetid://8284642158",
	["Candy Planter"] = "rbxassetid://8284643507",
	["Red Clay Planter"] = "rbxassetid://8284644329",
	["Blue Clay Planter"] = "rbxassetid://8284645953",
	["Tacky Planter"] = "rbxassetid://8284648621",
	["Pesticide Planter"] = "rbxassetid://8284650236",
	["Petal Planter"] = "rbxassetid://8284657454",
	["Heat-Treated Planter"] = "rbxassetid://8284652694",
	["Hydroponic Planter"] = "rbxassetid://8284655951",
	["The Planter Of Plenty"] = "rbxassetid://8310373847",
	None = "rbxassetid://10747384394",
}

const s = {
	Blue = "rbxassetid://11782096305",
	Red = "rbxassetid://11782094454",
	White = "rbxassetid://11782092199",
	Glitched = "rbxassetid://11782097887",
}

const function t()
	if not n then
		const u = Instance.new"Frame"
n = u

u.BackgroundTransparency = 1
		u.ClipsDescendants = false
		u.Size = UDim2.fromOffset(200, 26)

const v = Instance.new"TextButton"
v.AutoButtonColor = false
		v.BackgroundColor3 = i.ObjectColor
		v.BorderSizePixel = 0
		v.Font = Enum.Font.GothamBold
		v.TextColor3 = Color3.fromRGB(200, 200, 200)
		v.TextSize = 13
		v.TextXAlignment = Enum.TextXAlignment.Left
		v.TextTruncate = Enum.TextTruncate.AtEnd
		v.Size = UDim2.new(1, 0, 0, 26)
		k(v, 5)
		i.AddStroke(v, Color3.fromRGB(52, 60, 80), 1)
		v.Parent = u

const w = Instance.new"ImageLabel"
w.BackgroundTransparency = 1
		w.Image = i.Indicator
		w.Rotation = 180
		w.Position = UDim2.new(1, -21, 0, 6)
		w.Size = UDim2.fromOffset(15, 15)
		w.Parent = v

const x = Instance.new"Frame"
x.AnchorPoint = Vector2.new(1, 0.5)
		x.AutomaticSize = Enum.AutomaticSize.X
		x.BackgroundColor3 = i.ObjectLightColor
		x.BorderSizePixel = 0
		x.Position = UDim2.new(1, -25, 0.5, 0)
		x.Size = UDim2.fromOffset(0, 14)
		x.Visible = false
		k(x, 4)
		l(x, { Left = 5, Right = 5 })
		x.Parent = v

const y = Instance.new"TextLabel"
y.AutomaticSize = Enum.AutomaticSize.X
		y.BackgroundTransparency = 1
		y.Font = Enum.Font.GothamBold
		y.TextColor3 = Color3.fromRGB(200, 200, 200)
		y.TextSize = 11
		y.Text = "0/0"
		y.Size = UDim2.new(1, 0, 1, 0)
		y.Parent = x

const z = Instance.new"Frame"
z.BackgroundColor3 = i.ObjectColor
		z.BorderSizePixel = 0
		z.Position = UDim2.fromOffset(0, 28)
		z.Size = UDim2.new(1, 0, 0, 0)
		k(z, 5)
		i.AddStroke(z, Color3.fromRGB(52, 60, 80), 1)
		z.ZIndex = 5
		z.ClipsDescendants = true
		z.Parent = u

const A = Instance.new"TextBox"
A.BackgroundColor3 = i.ObjectLightColor
		A.BorderSizePixel = 0
		A.Font = Enum.Font.GothamMedium
		A.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		A.PlaceholderText = j.t"Search..."
A.TextColor3 = Color3.fromRGB(200, 200, 200)
		A.TextSize = 13
		A.TextXAlignment = Enum.TextXAlignment.Left
		A.Text = ""
		A.Position = UDim2.fromOffset(4, 3)
		A.Size = UDim2.new(1, -8, 0, 22)
		A.ZIndex = 6
		A.Visible = false
		k(A, 5)
		l(A, { Left = 7 })
		A.Parent = z

const B = Instance.new"ScrollingFrame"
B.BackgroundTransparency = 1
		B.BorderSizePixel = 0
		B.CanvasSize = UDim2.new()
		B.ScrollBarThickness = 6
		B.ScrollingDirection = Enum.ScrollingDirection.Y
		B.ScrollingEnabled = false
		B.Size = UDim2.fromScale(1, 1)
		B.Visible = false
		B.ZIndex = 6
		k(B, 5)
		m(B, 0)
		B.Parent = z
	end

return (n

):Clone()
end

const function u()
	if o then
		return o:Clone()
	end

const v = Instance.new"TextButton"
v.AutoButtonColor = false
	v.BackgroundTransparency = 1
	v.BorderSizePixel = 0
	v.Font = Enum.Font.GothamBold
	v.TextColor3 = Color3.fromRGB(200, 200, 200)
	v.TextSize = 13
	v.TextXAlignment = Enum.TextXAlignment.Left
	v.TextTruncate = Enum.TextTruncate.AtEnd
	v.Size = UDim2.new(1, 0, 0, 24)
	k(v, 5)

o = v
	return v:Clone()
end

const function v(w, x)
const y= {}
	const z = {}

if type(w) == "table" then
		const A = #w > 0

for B, C in w do
			const D = if A then C else B
			if type(D) == "string" and not y[D] then
				y[D] = true
				table.insert(z, D)
			end
		end

if not A then
			table.sort(z)
		end
	end

if x and not y[x] then
		table.insert(z, 1, x)
	end

return z
end

return function(
	w,
	x,
	y,
	z,
	A,
	B,
	C,
	D
)
	const E= C or {}
	local F = v(z, E.Start)

if #F == (E.Start and 1 or 0) and E.Values then
		F = v(E.Values(), E.Start)
	end

const G = E.Indent == true
	const H = E.Multiple == true or E.Blacklist == true
	const I = E.Blacklist == true
	const J = E.Clear == true

const K = t()
	g.Bind(K, E.ShowIf)

const L = K.TextButton
	const M = L.ImageLabel
	const N = L.Frame
	const O = N.TextLabel

const P = K.Frame
	const Q = P.ScrollingFrame

const R = P.TextBox

if E.Full then
		K.Size = UDim2.new(1, -20, 0, 26)
	elseif E.Width then
		K.Size = UDim2.fromOffset(E.Width, 26)
	end

if G then
		const S = Instance.new"ImageLabel"
S.BackgroundTransparency = 1
		S.Image = i.IndentIcon
		S.Position = UDim2.fromOffset(5, 7)
		S.Size = UDim2.fromOffset(12, 12)
		S.Parent = K

P.Position = UDim2.fromOffset(22, 28)
		L.Position = UDim2.fromOffset(22, 0)
	end

local S = false
	local T = ""
	local U = if J then nil else A

const V= {}
	const W= {}

const function X(Y)
if H then
			const Z = type(U) == "table" and U[Y] == true
			return if I then not Z else Z
		end

return U == Y
	end

const function Y()
		if H then
			local Z = 0
			for _, aa in F do
				if X(aa) then
					Z += 1
				end
			end

N.Visible = true
			O.Text = `{Z}/{#F}`
			L.Text = `   {j.t(x)}`
		else
			const aa = if type(U) == "string" then U else nil
			L.Text = if aa then `   {j.t(x)}: {j.option(aa)}` else `   {j.t(x)}`
		end

for aa, Z in V do
			const _ = Z.Name
			const ab = X(_)
			const ac = Z:FindFirstChildOfClass"ImageLabel"

const ad = if ab then p else "      "
			const ae = if ac and ab then "     " else ""
			Z.Text = ad .. ae .. j.option(_)

if ac then
				ac.Position = UDim2.new(0, if ab then 20 else 5, 0.5, -7.5)
			end
		end
	end

local aa = 0
	const function ab()
		aa = 0

for ac, ad in V do
			const ae = T == "" or string.find(W[ac], T, 1, true) ~= nil
			ad.Visible = ae

if ae then
				aa += 1
			end
		end
	end

const function ac(ad, ae)
		const Z = math.max(0, ad - ae)
		Q.CanvasSize = UDim2.fromOffset(0, ad)
		Q.ScrollingEnabled = Z > 0
		Q.CanvasPosition = Vector2.new(0, math.clamp(Q.CanvasPosition.Y, 0, Z))
	end

const function ad(ae)

if S == ae then return end
		S = ae

if not ae then
			T = ""
			R.Text = ""

if R:IsFocused() then
				R:ReleaseFocus()
			end
		end

f:Create(M, i.Tween08, {
			Rotation = if ae then 90 else 180,
		}):Play()

const Z = #F > 8
		const _ = if ae then aa * 24 else 0
		const af = math.min(_, 180)
		Q.Size = UDim2.new(1, 0, 0, af)
		ac(_, af)

Q.Position = UDim2.fromOffset(0, if Z then 30 else 0)
		R.Visible = ae and Z
		Q.Visible = ae

const ag = (if Z then 30 else 0) + af
		P.Size = UDim2.new(1, 0, 0, if ae then ag else 0)

const ah = if ae then 28 + ag else 26
		if D then D(ah) end

const ai = f:Create(K, i.LayoutTween, {
			Size = UDim2.new(K.Size.X.Scale, K.Size.X.Offset, 0, ah),
		})
		ai:Play()
	end

const function ae(af, ag)
		if U ~= af then
			U = af
			Y()
		end

if ag and B then
			B(y, af)
		end
	end

const function af(ag)
		const ah = X(ag)

if H then
			const ai = if type(U) == "table" then table.clone(U) else {}
			ai[ag] = if I == ah then true else nil
			ae(ai, true)
		else
			ad(false)

if J then
				if B then
					B(y, ag)
				end
			elseif not ah then
				ae(ag, true)
			end
		end
	end

if E.Values or #F > 8 then
		R:GetPropertyChangedSignal"Text":Connect(function()
			if S then
				T = string.lower(R.Text)
				ab()
				ac(aa * 24, Q.Size.Y.Offset)
			end
		end)

R.FocusLost:Connect(function(ag)
			if ag and S and not H then
				for ah, ai in V do
					if ai.Visible then
						af(F[ah])
						break
					end
				end
			end
		end)
	end

Y()
	local ag = true

L.Activated:Connect(function()
		if S then
			ad(false)
			return
		end

if E.Values then
			const ah = E.Values()
			const ai = v(ah, E.Start)

local Z = #ai ~= #F
			if not Z then
				for _, aj in ai do
					if F[_] ~= aj then
						Z = true
						break
					end
				end
			end

if Z then
				F = ai
				ag = true
			end
		end

if ag then
			const ah = #F > 8
			const ai= {}

for aj, Z in V do
				ai[Z.Name] = Z
			end

table.clear(V)
			table.clear(W)

for aj, Z in F do
				if ah then
					W[aj] = string.lower(`{Z} {j.option(Z)}`)
				end

const _ = ai[Z]
				if _ then
					_.LayoutOrder = aj
					V[aj] = _
					ai[Z] = nil
				else
					const ak = u()
					V[aj] = ak

ak.Name = Z
					i.BindMainColor(ak)
					ak.LayoutOrder = aj
					ak.ZIndex = 7
					ak.Parent = Q

if E.Field or E.Planter or E.Drives then

const al = if E.Field then q[Z]
							elseif E.Planter then r[Z]
							else s[Z]

if al then
							const am = Instance.new"ImageLabel"
am.BackgroundTransparency = 1
							am.Image = al
							am.Position = UDim2.new(0, if X(Z) then 20 else 5, 0.5, -7.5)
							am.Size = UDim2.fromOffset(15, 15)
							am.ZIndex = 8
							am.Parent = ak
						end
					end

ak.MouseEnter:Connect(function() ak.BackgroundTransparency = 0.15 end)
					ak.MouseLeave:Connect(function() ak.BackgroundTransparency = 1 end)

ak.Activated:Connect(function()
						af(Z)
					end)
				end
			end

for aj, ak in ai do ak:Destroy() end
			ag = false
			Y()
		end

if #F > 0 then
			ab()
			ad(true)
		end
	end)

const ah = d.GetEvents(y)

ah.Update = function(ai)
		if not J then
			ae(ai)
		end
	end
	ah.DropdownClose = function()
		ad(false)
	end

K.Parent = w
	return K
end
end a.ay=function()local aa=a.cache.ay if not aa then aa={c=b()}a.cache.ay=aa end return aa.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.d()
.StickerTypes

const ae = a.I()
const af = a.aj()
const ag = a.ay()

const ah = a.a()
const ai = ah.TextService
const aj = ah.TweenService
const ak = ah.GuiService

const al = 4
const am = UDim2.fromScale(1, 1)
const b = UDim2.fromScale(1.3, 1.3)
local c = 0

return function(d, e)
const f = e == "stacker"
	const g = if f then "stacker_stickers" else "discard_stickers"

const i = d.Screen
	const j = af(i, d.Main, if f then "Stacker Stickers" else "Discard Stickers")

const k = j.Box
	const l = k.TextBox

const m= {}
	for n, o in ad do
		if
			o.CosmeticType == "Sticker"
			and not (o.Test or o.System or o.HiddenFromIndex)
			and not string.find(n, "Star Sign", 1, true)
			and (not f or o.StackBuffDesc)
		then
			table.insert(m, n)
		end
	end

table.sort(m, function(n, o)
		const p = ad[n].SortID or math.huge
		const q = ad[o].SortID or math.huge
		return if p == q then n < o else p < q
	end)

const n = Instance.new"Frame"
n.AutomaticSize = Enum.AutomaticSize.XY
	n.BackgroundTransparency = 1
	n.LayoutOrder = 2
	n.Parent = k

const o = Instance.new"UIGridLayout"
o.CellSize = UDim2.fromOffset(52, 52)
	o.CellPadding = UDim2.fromOffset(4, 4)
	o.FillDirectionMaxCells = 20
	o.HorizontalAlignment = Enum.HorizontalAlignment.Center
	o.SortOrder = Enum.SortOrder.LayoutOrder
	o.Parent = n

const p = Instance.new"TextLabel"
p.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
	p.BackgroundTransparency = 0.3
	p.BorderSizePixel = 0
	p.Font = Enum.Font.Highway
	p.TextColor3 = Color3.new(1, 1, 1)
	p.TextSize = 20
	p.TextWrapped = true
	p.Visible = false
	p.ZIndex = 10
	ae.AddCorner(p, 4)
	ae.AddPadding(p, { Left = 5, Right = 5, Top = 3, Bottom = 3 })
	p.Parent = i

const function q(r)
		aj:Create(r.Icon, ae.Tween10, { Size = am }):Play()
		p.Visible = false
	end

const function r(s)
		aj:Create(s.Icon, ae.Tween16, {
			Size = b,
		}):Play()

const t = if s.Buff then `{s.Name}\n{s.Buff}` else s.Name
		const u = ai:GetTextSize(t, p.TextSize, p.Font, Vector2.new(500, 200))
		p.Size = UDim2.fromOffset(u.X + 10, u.Y + 6)

const v = s.Button
		const w = ak:GetGuiInset()
		const x = v.AbsolutePosition + w

p.Position = UDim2.fromOffset(
			x.X + v.AbsoluteSize.X / 2 - p.Size.X.Offset / 2,
			x.Y - p.Size.Y.Offset - al
		)

p.Text = t
		p.Visible = true
	end

const s= {}
	local t = "All"

const function u()
		const v = ac.Values[g]
local _=type(v) == "table"

const w = string.lower(l.Text)

for x, y in s do
			const z = v[y.Name] == true
			const A = string.find(y.SearchName, w, 1, true) ~= nil

const B = A
				and (t == "All" or t == "Enabled" and z or t == "Disabled" and not z)

y.Check.Visible = z
			y.Button.Visible = B
		end
	end

c += 1
	const v = `sticker_modal_filter_{c}`

ag(k, "Filter", v, { "All", "Enabled", "Disabled" }, t, function(w, x)
		if type(x) == "string" then
			t = x
			k.CanvasPosition = Vector2.zero
			u()
		end
	end, { Width = 150 })

for w, x in ad do
		if
			x.CosmeticType ~= "Sticker"
			or x.Test
			or x.System
			or x.HiddenFromIndex
			or string.find(w, "Star Sign", 1, true)
		then
			continue
		end

const y = Instance.new"ImageButton"
y.BackgroundTransparency = 1
		y.LayoutOrder = x.SortID

const z = Instance.new"ImageLabel"
z.AnchorPoint = Vector2.new(0.5, 0.5)
		z.BackgroundTransparency = 1
		z.Image = x.Image
		z.Position = UDim2.fromScale(0.5, 0.5)
		z.Size = am
		z.Parent = y

const A = Instance.new"TextLabel"
A.AnchorPoint = Vector2.new(1, 1)
		A.BackgroundTransparency = 1
		A.TextScaled = true
		A.Text = "✅"
		A.Position = UDim2.fromScale(1, 1)
		A.Size = UDim2.fromScale(0.3, 0.3)
		A.Parent = y
		A.ZIndex = 2

const B= {
			Button = y,
			Icon = z,
			Check = A,

Name = w,
			SearchName = string.lower(w),
			Buff = x.StackBuffDesc,
		}

s[w] = B
		y.Parent = n

y.MouseEnter:Connect(function()
			r(B)
		end)

y.MouseLeave:Connect(function()
			q(B)
		end)

y.Activated:Connect(function()
			const C = ac.Values[g]
local _=type(C) == "table"

const D = table.clone(C)
			D[w] = not D[w] or nil
			ac.Set(g, D)
		end)
	end

l:GetPropertyChangedSignal"Text":Connect(function()
		k.CanvasPosition = Vector2.zero
		u()
	end)

const w = ac.Subscribe(g, u)
	u()

j.Instance.Destroying:Once(function()
		w()
		p:Destroy()
	end)

return j.Instance
end
end a.az=function()local ab=a.cache.az if not ab then ab={c=aa()}a.cache.az=ab end return ab.c end end do local function aa()

const ab= {
	{ title = "Bear morph", value = "morph" },
	{ title = "Baby love", value = "love" },
	{ title = "Scorching star aura", value = "scorching" },
	{ title = "Inspire", value = "inspire" },
	{ title = "Focus", value = "focus" },
	{ title = "Red boost", value = "red" },
	{ title = "Blue boost", value = "blue" },
	{ title = "Duped tokens in field", value = "duped" },
	{ title = "Marks in field", value = "marks" },
}

return ab
end a.aA=function()local ab=a.cache.aA if not ab then ab={c=aa()}a.cache.aA=ab end return ab.c end end do local function aa()a.b()

const ac = a.au()
const ad = a.aA()

const ae= {}
const af = "smiley_"

for ag, ah in ad do
	const ai = ah.title
	const aj = ah.value

const ak= {
		ac.Switch(ai, af .. aj, false),
	}

if aj ~= "love" and aj ~= "morph" then
		const al = if aj == "scorching" then 1 else 0
		const am = if aj == "scorching" then 250 else 10
		const b = if aj == "scorching" then 100 else 2

table.insert(ak, ac.Slider("Minimum", af .. aj .. "_min", al, am, b, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = af .. aj }
		}))
	end

table.insert(ae, ac.Folder(ai, ak))
end

return ac.Tab("Smiley Conditions", "", ae)
end a.aB=function()local ab=a.cache.aB if not ab then ab={c=aa()}a.cache.aB=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.an()
const ae = a.I()
const af = a.E()

local ag

return function(ah, ai, aj, ak)
	if not ag then
		const al = Instance.new"TextLabel"
ag = al

al.BackgroundTransparency = 1
		al.Font = Enum.Font.GothamMedium
		al.TextColor3 = Color3.new(1, 1, 1)
		al.TextSize = 13
		al.TextXAlignment = Enum.TextXAlignment.Left
		al.Size = UDim2.new(1, 0, 0, 17)
	end

const al = ag:Clone()
	al.Text = af.t(ai)

if aj then
		ac.GetEvents(aj).Update = function(am)
			if type(am) == "string" then
				al.Text = af.t(am)
			end
		end
	end

local am = al
	if ak and ak.Indent then
		am = Instance.new"Frame"
am.BackgroundTransparency = 1
		am.Size = al.Size

const b = Instance.new"ImageLabel"
b.BackgroundTransparency = 1
		b.Image = ae.IndentIcon
		b.Position = UDim2.fromOffset(5, 2.5)
		b.Size = UDim2.fromOffset(12, 12)
		b.Parent = am

al.Position = UDim2.fromOffset(22, 0)
		al.Size = UDim2.new(1, -22, 1, 0)
		al.Parent = am
	end

ad.Bind(am, ak and ak.ShowIf)
	am.Parent = ah
	return al
end
end a.aC=function()local ab=a.cache.aC if not ab then ab={c=aa()}a.cache.aC=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.aB().Children

const ae = a.aj()
const af = a.aw()
const ag = a.ao()
const ah = a.aC()

const ai = a.an()
const aj = a.I()
const ak = aj.AddListLayout

const al = 4
local am

const function b(c, d, e)
	ac.Set(c, d, e)
end

return function(c)
	if am then
		am:Destroy()
		am = nil
		return
	end

const d = ae(c.Screen, c.Main, "Smiley Conditions")
	am = d.Instance

const e = d.Box
	e.TextBox:Destroy()

for f, g in ad do
		const i = g.Children

if not i or #i == 0 then
			continue
		end

const j = Instance.new"Frame"
j.AutomaticSize = Enum.AutomaticSize.Y
		j.BackgroundTransparency = 1
		j.Size = UDim2.new(1, -20, 0, 0)
		ak(j, al)
		j.Parent = e

if f == 1 then
			const k = ah(j, "Will always collect if smiley expires in less than 6 seconds")
			k.AutomaticSize = Enum.AutomaticSize.Y
			k.TextWrapped = true
		end

for k, l in i do
			const m = l.Kind

if m == "switch" or m == "slider" then
				const n = l.ID
				const o = ac.Values[n]
				local p

if m == "switch" then
					p = ag(j, l.Title, n, o == true, b, l.Options)

elseif m == "slider" then

const q = if type(o) == "number" then o else l.Default or l.Min
					p = af(j, l.Title, n, l.Min, l.Max, q, b, l.Options)
				end

p.Size = UDim2.new(1, 0, 0, 20)
			end
		end

local k
local l = false

const function m()
			if l then
				return
			end

l = true
			task.defer(function()
				l = false

if j.Parent then
					k(true)
				end
			end)
		end

k = ai.Track(j, m).ApplyPending
	end

d.Instance.Destroying:Once(function()
		am = nil
	end)
end
end a.aD=function()local ab=a.cache.aD if not ab then ab={c=aa()}a.cache.aD=ab end return ab.c end end do local function aa()
const ab = a.au()
const ac = a.ap()

const ad= {}
for ae, af in ac do
	table.insert(ad, af.Name)
end

return ab.Tab("Duped Tokens", "", {
	ab.Folder("Duped Tokens", {
		ab.Dropdown("Allowed Duped Tokens", "duped_tokens_wl", ad, {
			Inspire = true,
			Scratch = true,
			["Festive Mark"] = true,
		}, {
			Multiple = true,
		}),
	}),
})
end a.aE=function()local ab=a.cache.aE if not ab then ab={c=aa()}a.cache.aE=ab end return ab.c end end do local function aa()a.b()

const ac = a.au()
const ad = a.d()
.MemoryMatchGameTypes

const ae= {}

for af, ag in ad do
	const ah = ac.Folder(af, {
		ac.Dropdown("Blacklisted Items", `memorymatch_bl_{af}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

table.insert(ae, ah)
end

return ac.Tab("Memory Match Items Blacklist", "", ae)
end a.aF=function()local ab=a.cache.aF if not ab then ab={c=aa()}a.cache.aF=ab end return ab.c end end do local function aa()const ab = a.au()

return ab.Tab("Stickers", "", {
	ab.Folder("Stickers", {
		ab.Dropdown("Stacker Stickers", "stacker_stickers", {}, nil, { Multiple = true }),
		ab.Dropdown("Discard Stickers", "discard_stickers", {}, nil, { Multiple = true }),
	}),
})end a.aG=function()local ab=a.cache.aG if not ab then ab={c=aa()}a.cache.aG=ab end return ab.c end end do local function aa()
return {

Changelogs = a.al(),

DupedTokens = a.aq(),
	MemoryMatch = a.as(),
	Materials = a.ax(),
	Stickers = a.az(),
	Smiley = a.aD(),

Schemas = {
a.aE(),
a.aF(),
a.av(),
a.aG(),
a.aB(),
	},
}
end a.aH=function()local ab=a.cache.aH if not ab then ab={c=aa()}a.cache.aH=ab end return ab.c end end do local function aa()a.b()

const ac = a.aH()

const ad = a.h()
const ae = ad.State
const af = ad.OnChange

return function(ag)
	const function ah(ai)
		ag.SetTitle(if type(ai) == "string" then ai else nil)
	end

af("window_title", ah)
	ah(ae.window_title)

af("duped_tokens_open", function()
		ac.DupedTokens(ag)
	end)

af("duped_tokens_open", function()
		ac.DupedTokens(ag)
	end)

af("smiley_open", function()
		ac.Smiley(ag)
	end)

af("memorymatch_bl_open", function()
		ac.MemoryMatch(ag)
	end)

af("materials_open", function()
		ac.Materials(ag)
	end)

af("sticker_stacker_open", function()
		ac.Stickers(ag, "stacker")
	end)

af("sticker_discard_open", function()
		ac.Stickers(ag, "discard")
	end)

af("changelogs_open", function()
		ac.Changelogs(ag)
	end)
end
end a.aI=function()local ab=a.cache.aI if not ab then ab={c=aa()}a.cache.aI=ab end return ab.c end end do local function aa()a.F()
a.G()
a.H()
a.K()
a.T()
a.U()
a.V()
a.W()
a.X()
a.Y()
a.Z()
a.ac()
a.af()

return a.aI()
end a.aJ=function()local ab=a.cache.aJ if not ab then ab={c=aa()}a.cache.aJ=ab end return ab.c end end do local function aa()const ab = a.au()

return ab.Tab("Home", "rbxassetid://10723415903", {
	ab.Folder("Credits", {
		ab.Label"Script by chris12089",
		ab.Label"Dashboard by rosegoldisntgay",
		ab.Label"Atlas 1.3 RU — русская сборка с Beesmas 2026",
		ab.Button("Copy Discord", "discord_copy"),
	}, { Enabled = true }),
})
end a.aK=function()local ab=a.cache.aK if not ab then ab={c=aa()}a.cache.aK=ab end return ab.c end end do local function aa()const ab = a.au()

return ab.Tab("Бисмас 2026", "rbxassetid://10709781824", {
	ab.Folder("Снежинки", {
		ab.Switch("Авто-сбор снежинок", "beesmas_snowflakes", false),
		ab.Slider("Дистанция сбора", "beesmas_snowflakes_distance", 20, 250, 120, { Step = 10 }),
		ab.Switch("Приоритет над автофармом", "beesmas_snowflakes_priority", false, {
			Tooltip = "Прерывает автофарм и собирает снежинки в первую очередь",
		}),
		ab.Label("Статус: выкл", "beesmas_snowflakes_status"),
	}, { Enabled = true }),

ab.Folder("Аномалии", {
		ab.Switch("Авто-аномалии", "beesmas_anomalies", false),
		ab.Switch("Ежевика (Rose Field)", "beesmas_anomaly_bramble", true),
		ab.Switch("Бамбук (Bamboo Field)", "beesmas_anomaly_bamboo", true),
		ab.Switch("Лучи (Sunflower Field)", "beesmas_anomaly_beams", true),
		ab.Label("Статус: выкл", "beesmas_anomaly_status"),
	}, { Right = true, Enabled = true }),

ab.Folder("Осколки рун", {
		ab.Switch("Авто-использование рун", "beesmas_runes", false),
		ab.Slider("Интервал (сек)", "beesmas_runes_timer", 1, 60, 10),
		ab.Switch("Только без активной аномалии", "beesmas_runes_idle_only", false),
		ab.Label("Статус: выкл", "beesmas_runes_status"),
	}, { Right = true, Enabled = true }),

ab.Folder("Праздничные объекты", {
		ab.Switch("Авто-сбор праздничных объектов", "beesmas_objects", false),
		ab.Switch("Пир", "beesmas_obj_feast", true),
		ab.Switch("Свечи", "beesmas_obj_candles", true),
		ab.Switch("Пряничный домик", "beesmas_obj_gingerbread", true),
		ab.Switch("Самовар", "beesmas_obj_samovar", true),
		ab.Switch("Венок", "beesmas_obj_wreath", true),
		ab.Switch("Чулки", "beesmas_obj_stockings", true),
		ab.Switch("Снежная машина", "beesmas_obj_snow_machine", true),
		ab.Switch("Гирлянда", "beesmas_obj_lights", true),
		ab.Switch("Рисунок на крышке", "beesmas_obj_lid_art", true),
		ab.Switch("Снежный медведь", "beesmas_obj_snowbear", true),
		ab.Label("Статус: выкл", "beesmas_objects_status"),
	}, { Enabled = true }),
})
end a.aL=function()local ab=a.cache.aL if not ab then ab={c=aa()}a.cache.aL=ab end return ab.c end end do local function aa()const ab = a.au()
const ac = a.i()
const ad = {
	"Mondo Chick",
	"Coconut Crab",
	"King Beetle",
	"Stump Snail",
	"Tunnel Bear",
	"Vicious Bee",
	"Commando Chick",
	"Stick Bug",
	"Snowbear",
	"Windy Bee",
}

return ab.Tab("Доп. плюшки", "rbxassetid://10747372167", {
	ab.Folder("Live Stats Tracker", {
		ab.Label("Аптайм: 00:00:00", "uptime"),
		ab.Label("Аптайм сервера: 00:00:00", "server_uptime"),
		ab.Label("Мёд за сессию: 0", "session_honey"),
		ab.Label("Мёд в час: 0", "honey_per_hour"),
		ab.Label("Снежинки: 0", "snowflakes_count"),
		ab.Label("Жала: 0", "stingers_count"),
		ab.Label("Осколки рун: 0", "rune_shards_count"),
		ab.Button("Сбросить статистику", "reset_stats", {
			Confirm = "Сбросить счётчики текущей сессии?",
		}),
	}, { Enabled = true }),

ab.Folder("Пресеты", {
		ab.Label"Быстрое применение готовых наборов настроек:",
		ab.Button("Безопасный", "extras_preset_safe"),
		ab.Button("Максимальный фарм", "extras_preset_max"),
		ab.Button("Beesmas 2026", "extras_preset_beesmas"),
		ab.Button("AFK", "extras_preset_afk"),
	}, { Enabled = true }),

ab.Folder("Discord Webhook", {
		ab.Switch("Включить вебхук", "extras_webhook_enabled", false),
		ab.TextBox("URL вебхука", "extras_webhook_url", ""),
		ab.Button("Отправить тест", "extras_webhook_test"),
		ab.Switch("Отчёт каждые 15 минут", "extras_webhook_15", false),
		ab.Switch("Отчёт каждые 30 минут", "extras_webhook_30", false),
		ab.Switch("Отчёт каждые 60 минут", "extras_webhook_60", false),
		ab.Switch("Отправлять события", "extras_webhook_events", true),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Авто-расходники", {
		ab.Switch("Авто-расходники", "extras_consumables_enabled", false),
		ab.Switch("Снежинка (Cool Breeze)", "extras_consumables_snowflake", false, { Indent = true }),
		ab.Switch("Жало (Stinger)", "extras_consumables_stinger", false, { Indent = true }),
		ab.Switch("Мармеладки (Gumdrops)", "extras_consumables_gumdrops", false, { Indent = true }),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Авто-бустеры", {
		ab.Switch("Авто-бустеры", "extras_boosters_enabled", false),
		ab.Dropdown("Поле для бустеров", "extras_boosters_field", nil, "Dandelion Field", {
			Field = true,
			Values = ac.List,
		}),
		ab.Switch("Field Dice", "extras_boosters_dice", true, { Indent = true }),
		ab.Switch("Glitter", "extras_boosters_glitter", true, { Indent = true }),
		ab.Slider("Интервал (сек)", "extras_boosters_interval", 5, 120, 30),
	}),

ab.Folder("Охотник на редких", {
		ab.Switch("Охотник на редких", "extras_rare_hunter", false),
		ab.Switch("Возвращаться на поле", "extras_rare_return", true, { Indent = true }),
		ab.Slider("Интервал проверки (сек)", "extras_rare_interval", 5, 120, 15),
		ab.Dropdown("Редкие мобы", "extras_rare_mobs", ad, nil, { Multiple = true, Width = 250 }),
		ab.Switch("Редкие ростки", "extras_rare_sprouts", false),
	}),

ab.Folder("Анти-залипание и реконнект", {
		ab.Switch("Анти-залипание", "extras_antistuck", false),
		ab.Slider("Таймаут без движения (сек)", "extras_antistuck_timeout", 15, 120, 45),
		ab.Slider("Порог падения по Y", "extras_antistuck_y", -120, 0, -50),
		ab.Switch("Авто-реконнект", "extras_autoreconnect", false),
	}),
})
end a.aM=function()local ab=a.cache.aM if not ab then ab={c=aa()}a.cache.aM=ab end return ab.c end end do local function aa()const ab = a.au()

return ab.Tab("Безопасность и FPS", "rbxassetid://10734975692", {
	ab.Folder("Humanizer", {
		ab.Switch("Humanizer (плавные дуги и jitter)", "safety_humanizer", false),
		ab.Slider("Сила jitter", "safety_humanizer_jitter", 1, 10, 3),
	}, { Enabled = true }),

ab.Folder("Безопасное движение", {
		ab.Switch("Safe Tween (лимит скорости)", "safety_safe_tween", false),
		ab.Slider("Максимальная скорость", "safety_safe_tween_speed", 30, 200, 80),
	}, { Enabled = true }),

ab.Folder("Auto-Break", {
		ab.Switch("Auto-Break (плановые перерывы)", "safety_autobreak", false),
		ab.Slider("Перерыв от (мин)", "safety_break_min", 5, 10, 5),
		ab.Slider("Перерыв до (мин)", "safety_break_max", 5, 10, 10),
		ab.Slider("Интервал от (мин)", "safety_break_every_min", 90, 120, 100),
		ab.Slider("Интервал до (мин)", "safety_break_every_max", 90, 120, 120),
		ab.Label("Статус: выкл", "safety_break_status"),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Наблюдатель за админами", {
		ab.Switch("Admin/Mod Watcher", "safety_admin_watch", false),
		ab.Dropdown("Действие при обнаружении", "safety_admin_action", { "Pause", "Server Hop" }, "Pause"),
		ab.TextBox("ID группы администрации", "safety_admin_group", "3982592", { Number = true, Width = 200 }),
	}, { Right = true, Enabled_D = true }),

ab.Folder("FPS Boost", {
		ab.Switch("FPS Boost", "safety_fps_boost", false),
		ab.Switch("Отключать частицы", "safety_fps_particles", true, { Indent = true }),
		ab.Switch("Отключать трейлы", "safety_fps_trails", true, { Indent = true }),
		ab.Switch("Отключать декали", "safety_fps_decals", true, { Indent = true }),
		ab.Switch("Отключать тени", "safety_fps_shadows", true, { Indent = true }),
		ab.Switch("Отключать блики и эффекты", "safety_fps_glints", true, { Indent = true }),
		ab.Label("Статус: выкл", "safety_fps_status"),
	}),

ab.Folder("AFK-режим", {
		ab.Label"Отключает 3D-рендер и показывает чёрный экран с плавающей панелью возврата.",
		ab.Button("Чёрный экран AFK (3D Render Off)", "safety_black_screen"),
		ab.Button("Вернуть 3D", "safety_restore_3d"),
	}),
})
end a.aN=function()local ab=a.cache.aN if not ab then ab={c=aa()}a.cache.aN=ab end return ab.c end end do local function aa()const ab = a.au()
const ac = a.i()const ad = a.d()
.IsBeesmas

return ab.Tab("Farming", "rbxassetid://10723407389", {
	ab.NavBar("Features", {
		ab.Folder("Farming", {
			ab.Dropdown("Field", "field", nil, "Dandelion Field", {
				Field = true,
				Values = ac.List,
			}),
			ab.Switch("Autofarm", "autofarm", false),
		}, { Enabled = true }),

ab.Folder("Face Settings", {
			ab.Switch("Face Balloons During Tidal Surge", "face_balloons", false),
			ab.Switch("Face Golden Balloons During Tidal Surge", "face_gballoons", false),

ab.Switch("Face Bubbles", "face_bubbles", false),
			ab.Switch("Face Golden Bubbles", "face_gbubbles", false),

ab.Switch("Face Blooms", "face_blooms", false),
			ab.Switch("Face Center", "face_center", false),

ab.Switch("Face Direction", "face_direction", false),
			ab.Dropdown("Direction To Face", "face_direction_dir", { "North", "West", "South", "East" }, "North", {
				ShowIf = { Id = "face_direction" },
			}),

ab.Switch("Face Fires", "face_fires", false),
			ab.Switch("Refresh Flames", "face_refresh", false, { Indent = true }),
			ab.Dropdown("Face Method", "face_method", { "Shift Lock", "BodyGyro" }, "Shift Lock"),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Guiding Star Settings", {
			ab.Switch("Farm Guiding Star", "guiding", false),
			ab.Dropdown(
				"Allowed Fields",
				"guidingfieldsbl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true, Width = 250 }
			),
		}, { Enabled_D = true }),

ab.Folder("Follow Player", {
			ab.Label"This will not work if both are true:",
			ab.Label"- Hide other players is enabled",
			ab.Label"- Websocket is disabled",

ab.Dropdown("Follow Player", "follow", nil, "None", { Start = "None" }),
			ab.Dropdown(
				"Allowed Fields",
				"follow_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Switch("Place Sprinkler Only", "follow_sprinkler_only", false),
		}),

ab.Folder("Badges", {
			ab.Switch("Farm Badges", "badges", false),
			ab.Dropdown(
				"Allowed Badges",
				"badges_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("Priority", "badges_prio", {
				"Highest Level",
				"Lowest Level",
				"Lowest Pollen Needed",
			}, "Lowest Pollen Needed"),
			ab.Switch("Auto Claim Badges", "badges_claim", false),
		}),
	}),
	ab.NavBar("Tokens", {
		ab.Folder("Tokens", {
			ab.Switch("Farm Digital Smiley", "smiley", true, { Settings = "smiley_open" }),
			ab.Switch("Farm Digital Duped Tokens", "duped_tokens", false, { Settings = "duped_tokens_open" }),

ab.Switch("Farm Honey Tokens", "honey_tokens", false),
			ab.Button("Configure Token Priority", "priority_tokens_open"),
		}, { Enabled = true }),

ab.Folder("Farm Settings", {
			ab.Switch("Auto Gummy Star", "gummy_star", true),

ab.Switch("Farm Blooms", "blooms", false),
			ab.Switch("Farm Petals", "petals", true),

ab.Switch("Farm Fuzz Bombs", "fuzzbombs", false),
			ab.Switch("Farm Leaves", "leaves", false),
			ab.Switch("Farm Marks", "marks", false),

ab.Switch("Farm Under Clouds", "clouds", true),
			ab.Switch("Farm Under Balloons", "balloons", false),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Red", {
			ab.Switch("Auto Scorching Star (0 = no limit)", "scorching", true),
			ab.Slider("Maximum Scorching Score", "scorching_score", 0, 250, 250, {
				Indent = true,
				ShowIf = { Id = "scorching" },
			}),

ab.Switch("Auto Line Up X-Flame (When >= 18)", "xflame", false),
			ab.Slider("Minimum Scorching Tokens To Line Up", "xflame_tokens", 0, 29, 25, {
				Indent = true,
				ShowIf = { Id = "xflame" },
			}),

ab.Switch("Farm Fires", "flames", false),
			ab.Switch("Farm Precise", "precise", true),

ab.Switch("Farm Precise Mark", "precise_mark", true, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
			ab.Switch("Stand In Mark To Build Scorching Boost Tokens", "precise_mark_stand", false, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
		}, { Enabled_D = true }),

ab.Folder("Blue", {
			ab.Switch("Auto Pop Star", "pop_star", true),
			ab.Switch("Farm Bubbles", "bubbles", false),
		}, { Enabled_D = true }),

ab.Folder("Coconuts & Showers", {
			ab.Switch("Farm Combo Coconuts", "combo", true),
			ab.Switch("Change Field (Alt)", "combo_field", false, { Indent = true }),
			ab.Slider("Maximum Combo Amount", "combo_amount", 1, 100, 100),
			ab.Label"Set this to 100 to always farm",

ab.Switch("Farm Coconuts", "coconuts", true),
			ab.Switch("Farm Showers", "showers", true),
		}, { Right = true, Enabled_D = true }),
	}),

ab.NavBar("Convert", {
		ab.Folder("Convert Settings", {
			ab.Switch("Convert Honey", "convert_honey", true),
			ab.Slider("Convert Honey At", "convert_honey_at", 1, 100, 100, {
				Indent = true,
				ShowIf = { Id = "convert_honey" },
			}),

ab.Switch("Wait Before Converting", "convert_wait", false),
			ab.Slider("Time To Wait (seconds)", "convert_wait_time", 1, 60, 15, {
				Indent = true,
				ShowIf = { Id = "convert_wait" },
			}),

ab.Switch("Stand In Precise Crosshair", "convert_precise_stand", true),
			ab.Slider("Stand In Precise Crosshair At", "convert_precise_stand_at", 1, 100, 75, {
				Indent = true,
				ShowIf = { Id = "convert_precise_stand" },
			}),

ab.Switch("Stand In Coconut To Convert", "convert_coconut_stand", false),
			ab.Slider("Stand In Coconut At", "convert_coconut_stand_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Switch("Use Coconuts", "convert_coconut_use", false, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			ab.Slider("Use Coconut At", "convert_coconut_use_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),

ab.Switch("Instant Convert", "convert_instant", false),
			ab.Dropdown("Instant Convert Type", "convert_allowed_instants", {
				"Honey Wreath",
				"Micro Converter",
				"Ticket Converters",
				"Whirligig",
			}, nil, { Multiple = true, Width = 250, ShowIf = { Id = "convert_instant" } }),

ab.Switch("Collect Festive Blessing", "convert_festive_gift", false),
			ab.Switch("Convert Only When In Field", "convert_field", false),
			ab.Switch("Reset When Converting", "convert_reset", false),
		}, { Enabled = true }),

ab.Folder("Balloon Settings", {
			ab.Switch("Convert Hive Balloon", "convert_balloon", false),
			ab.Slider("Convert Balloon At (blessing minutes)", "convert_balloon_at", 5, 55, 30),
			ab.Switch("Use Enzymes For Converting Balloon", "convert_enzymes", false),

ab.Switch("Convert Balloon When Bag Full", "convert_balloon_bag", false),
			ab.Switch("Require Max Bubble Bloat", "convert_balloon_bloat", false, {
				Indent = true,
				ShowIf = { Id = "convert_balloon_bag" },
			}),

ab.Switch("Auto Honey Mask For Balloon", "convert_honey_mask", false),
			ab.Switch("Auto Honey Mask For Honey Wreath", "convert_honey_mask_wreath", false, {
				ShowIf = { Id = ad },
			}),

ab.Dropdown("Default Mask", "convert_default_mask", {
				"Demon Mask",
				"Diamond Mask",
				"Gummy Mask",
				"Bubble Mask",
				"Fire Mask",
			}, "Diamond Mask", { Width = 250 }),
		}, { Right = true, Enabled_D = true }),

ab.Folder("Beesmas Settings", {
			ab.Switch("Maintain Cool Breeze When Converting", "convert_cool_breeze", false),
			ab.Switch("Use Snowflake To Convert", "convert_snowflake", false),
			ab.Slider("Use Snowflake At", "convert_snowflake_at", 1, 100, 95, {
				Indent = true,
				ShowIf = { Id = "convert_snowflake" },
			}),
		}, { Right = true, Enabled_D = true, ShowIf = { Id = ad } }),
	}),

ab.NavBar("Sprouts & Puffs", {
		ab.Folder("Sprout Settings", {
			ab.Switch("Farm Sprouts", "sprouts_enabled", false),
			ab.Dropdown(
				"Allowed Fields",
				"sprouts_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown("Sprout Rarity", "sprouts_rarity_bl", {
				"Basic",
				"Rare",
				"Moon",
				"Gummy",
				"Epic+",
			}, nil, { Multiple = true, Blacklist = true }),

ab.Switch("Auto Plant Sprouts", "sprouts_plant", false),
			ab.Switch("Day Only", "sprouts_plant_day", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("Night Only", "sprouts_plant_night", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.Switch("Collect Tokens", "sprouts_collect", true, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			ab.TextBox("Amount To Plant", "sprouts_amount", nil, {
				Number = true,
				Width = 178,
				Indent = true,
				ShowIf = { Id = "sprouts_plant" },
			}),
			ab.Label("Amount Left: 0?", "sprouts_left", { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
		}, { Enabled = true }),

ab.Folder("Puffshrooms", {
			ab.Switch("Farm Puffshrooms", "puffs_enabled", false),
			ab.Switch("High Level Priority", "puffs_high_lvl_priority", false),
			ab.Switch("Maintain 100x Blessing", "puffs_maintain", false),
			ab.Slider("Minimum Level", "puffs_min_lvl", 1, 30, 1),
			ab.Slider("Maximum Level", "puffs_max_lvl", 1, 30, 15),
			ab.Slider("Minimum Time (seconds)", "puffs_min_time", 1, 60, 30),

ab.Dropdown("Minimum Rarity", "puffs_min_rarity", {
				"Common",
				"Rare",
				"Epic",
			}, "Common"),

ab.Dropdown(
				"Allowed Fields",
				"puffs_fields_bl",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			ab.Dropdown(
				"Priority Fields",
				"puffs_priority_fields",
				ac.AllFields,
				nil,
				{ Field = true, Multiple = true }
			),
		}, { Right = true, Enabled_D = true }),
	}),
})
end a.aO=function()local ab=a.cache.aO if not ab then ab={c=aa()}a.cache.aO=ab end return ab.c end end do local function aa()const ab = a.au()
const ac = a.d()
.IsBeesmas

return ab.Tab("Combat", "rbxassetid://10734975692", {
	ab.Folder("Combat", {

ab.Switch("Auto Stingers", "stingers", false),
		ab.Dropdown("Stingers Whitelist", "stingers_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "stingers" } }),

ab.Switch("Auto Star Saw", "starsaw", false),
		ab.Dropdown("Star Saw Whitelist", "starsaw_wl", {
			"Ant Challenge",
			"Commando Chick",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "starsaw" } }),
	}, { Enabled = true }),

ab.Folder("Boss Timers", {
		ab.Label"Commando Chick: 0?",
		ab.Label"Coconut Crab: 0?",
		ab.Label"Tunnel Bear: 0?",
		ab.Label"King Beetle: 0?",
		ab.Label"Stump Snail: 0?",
	}, { Right = true, Enabled_D = true }),

ab.Folder("Bosses", {
		ab.Switch("Wait For Baby Love", "baby_love", false),
		ab.Switch("Farm Baby Love", "baby_love_farm", false, { Indent = true }),
		ab.Switch("Auto Kill Tunnel Bear", "tunnel_bear", false),
		ab.Switch("Auto Kill King Beetle", "king_beetle", false),
		ab.Switch("Auto King Beetle Amulet", "amulet_kb", false),
		ab.Switch("Auto Keep Old", "amulet_kb_old", false),
		ab.Button("Configure Amulet", "amulet_kb_open"),
	}),

ab.Folder("Monsters", {
		ab.Switch("Auto Avoid Mobs", "avoid_mobs", true),
		ab.Switch("Auto Kill Aphid", "aphid", true),
		ab.Switch("Auto Kill Ladybug", "ladybug", false),
		ab.Switch("Auto Kill Rhino Beetle", "beetle", false),
		ab.Switch("Auto Kill Spider", "spider", false),
		ab.Switch("Auto Kill Mantis", "mantis", false),
		ab.Switch("Auto Kill Scorpion", "scorpion", false),
		ab.Switch("Auto Kill Werewolf", "werewolf", false),
	}),

ab.Folder("Vicious Bee", {
		ab.Switch("Auto Kill Vicious Bee", "vicious", false),
		ab.Switch("Daily Reward Only", "vicious_daily", false, { Indent = true }),
		ab.Switch("Gifted Vicious Only", "vicious_gifted", false, { Indent = true }),
		ab.Switch("Ignore Daily If Gifted", "vicious_ignore", false, { Indent = true }),
		ab.Slider("Min Level", "vicious_min", 1, 12, 1),
		ab.Slider("Max Level", "vicious_max", 1, 12, 12),
	}),

ab.Folder("Windy Bee", {
		ab.Label"This is not done yet",
		ab.Switch("Auto Kill Windy Bee", "windy", false),
		ab.Slider("Min Level", "windy_min", 1, 25, 1),
		ab.Slider("Max Level", "windy_max", 1, 25, 25),
		ab.Switch("Stop Farming Degraded Loot", "windy_degrade", false),
		ab.Slider("Max Daily Kills", "windy_max_kills", 1, 20, 5),
		ab.Switch("Auto Donate Cloud Vials", "vials_donate", false, { Tooltip = "Auto toys also needs to be enabled" }),
		ab.Slider("Min Amount To Donate", "vials_min", 1, 10, 5),
	}, { Right = true }),

ab.Folder("Coconut Crab", {
		ab.Switch("Auto Kill Coconut Crab", "crab", false),
		ab.Switch("Auto Oil", "crab_oil", false),
	}),

ab.Folder("Mondo Chick", {
		ab.Switch("Auto Kill Mondo Chick", "mondo", false),
		ab.Switch("Collect Mondo Chick Loot", "mondo_loot", false),
		ab.Slider("Time To Kill Mondo Chick At (minutes)", "mondo_time", 1, 15, 15),
		ab.Switch("Prepare To Kill Mondo Chick", "mondo_prep", false),
		ab.Slider("Time Before Spawning (seconds)", "mondo_prep_time", 1, 60, 20),
	}),

ab.Folder("Stump Snail", {
		ab.Switch("Train Stump Snail", "snail", false),
		ab.Switch("Auto Shell Amulet", "amulet_snail", false),
		ab.Switch("Auto Keep Old", "amulet_snail_old", false),
		ab.Button("Configure Amulet", "amulet_snail_open"),
	}, { Right = true }),

ab.Folder("Ant Challenge", {
		ab.Switch("Auto Ant Challenge", "ant", false),
		ab.Switch("Auto Buy Ant Pass", "ant_buy_pass", false),
		ab.Switch("Auto Ant Amulet", "amulet_ant", false),
		ab.Switch("Auto Keep Old", "amulet_ant_old", false),
		ab.Button("Configure Amulet", "amulet_ant_open"),
	}, { Right = true }),

ab.Folder("Beesmas", {
		ab.Switch("Auto Snowbear", "snowbear", false),
		ab.Switch("Auto Robo Party", "roboparty", false),
		ab.Switch("Auto Spawn Robo Party", "roboparty_spawn", false),
		ab.Dropdown("Mobs To Kill", "roboparty_mobs_bl", {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true, ShowIf = { Id = ac } }),
})
end a.aP=function()local ab=a.cache.aP if not ab then ab={c=aa()}a.cache.aP=ab end return ab.c end end do local function aa()
const ab = a.au()
const ac = a.i()
const ad = a.d()
.IsBeesmas

return ab.Tab("Quests", "rbxassetid://10709781824", {
	ab.Folder("Quests", {
		ab.Switch("Auto Complete Quests", "quest_enabled", false),
		ab.Dropdown("Auto Claim Quests", "quest_claim", {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Honey Bee",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear",
		}, nil, { Multiple = true }),
	}, { Enabled = true }),

ab.Folder("Quest Settings", {
		ab.Dropdown(
			"Best Blue Field",
			"quest_best_blue_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = ac.ListBlue }
		),
		ab.Dropdown(
			"Best Red Field",
			"quest_best_red_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = ac.ListRed }
		),
		ab.Dropdown(
			"Best White Field",
			"quest_best_white_field",
			nil,
			"Auto",
			{ Field = true, Start = "Auto", Width = 250, Values = ac.ListWhite }
		),

ab.Dropdown("Goo Method", "quest_goo_method", {
			"Passive",
			"Gumdrops",
		}, "Gumdrops"),

ab.Switch("Do Xmas Quests", "quest_xmas", false, { ShowIf = { Id = ad } }),
		ab.Switch("Prioritise Xmas Quests", "quest_xmas_prio", false, { ShowIf = { Id = ad } }),
		ab.Switch("Farm Pollen", "quest_pollen", true),
		ab.Switch("Farm Goo", "quest_goo", true),
		ab.Switch("Farm Mobs", "quest_mobs", true),
		ab.Switch("Farm Ants", "quest_ants", false, { Tooltip = "This uses the settings in Combat > Ant Challenge" }),
		ab.Switch("Farm Rage Tokens", "quest_rage_tokens", true),
		ab.Switch("Farm Puffshrooms", "quest_puffs", true),
		ab.Switch("Farm Petals", "quest_petals", false),
		ab.Switch("Farm Near Blooms", "quest_near_blooms", false, { Indent = true }),
		ab.Switch("Do Duped Tokens", "quest_duped_tokens", false),
		ab.Switch("Do Wind Shrine", "quest_windshrine", false),
		ab.Switch("Do Memory Match", "quest_memory_match", true),
		ab.Switch("Share Jelly Beans", "quest_share_beans", false),
		ab.Switch("Craft Items", "quest_craft", false),
		ab.Switch("Use Items", "quest_items", false),
		ab.Switch("Use Toys", "quest_toys", false),
		ab.Switch("Use Tools", "quest_tools", false),

ab.Switch("Plant Planters", "quest_planters", false),
		ab.Dropdown("Allowed Planters", "quest_allowed_planters", {
			"Paper Planter",
			"Plastic Planter",
			"Candy Planter",
			"Red Clay Planter",
			"Blue Clay Planter",
			"Tacky Planter",
			"Pesticide Planter",
			"Petal Planter",
			"Heat-Treated Planter",
			"Hydroponic Planter",
			"The Planter Of Plenty",
		}, nil, { Planter = true, Multiple = true, Width = 250 }),

ab.Switch("Prioritise Bears", "quest_bear_priority", false),
		ab.Button("Configure Bear Priority", "quest_bear_priority_open"),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Main Quest Toggles", {
		ab.Switch("Auto Bee Bear", "quest_beebear", false, { ShowIf = { Id = ad } }),
		ab.Switch("Auto Gummy Bear", "quest_gummybear", false),

ab.Switch("Auto Black Bear", "quest_blackbear", false),
		ab.Switch("Auto Mother Bear", "quest_motherbear", false),
		ab.Switch("Auto Panda Bear", "quest_pandabear", false),
		ab.Switch("Auto Science Bear", "quest_sciencebear", false),
		ab.Switch("Auto Dapper Bear", "quest_dapperbear", false),
		ab.Switch("Auto Onett", "quest_onett", false),
		ab.Switch("Auto Spirit Bear", "quest_spiritbear", false),
	}),

ab.Folder("Repeatable Quest Toggles", {
		ab.Switch("Auto Black Bear", "quest_blackbear2", false),
		ab.Switch("Auto Brown Bear", "quest_brownbear", false),
		ab.Switch("Auto Bucko Bee", "quest_buckobee", false),
		ab.Switch("Auto Riley Bee", "quest_rileybee", false),
		ab.Switch("Auto Honey Bee", "quest_honeybee", false),
		ab.Switch("Auto Polar Bear", "quest_polarbear", false),
	}),

ab.Folder("Feed Settings", {
		ab.Switch("Feed Bees", "quest_feed_bees", false),
		ab.Switch("Level Up Bees", "quest_level_bees", false),
		ab.Switch("Purchase Treats To Level Up", "quest_treats", false),
		ab.Switch("Use Royal Jelly", "quest_rj", false),

ab.Dropdown("Allowed Bees To RJ", "quest_rj_bee_bl", {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true }),
})
end a.aQ=function()local ab=a.cache.aQ if not ab then ab={c=aa()}a.cache.aQ=ab end return ab.c end end do local function aa()a.b()
const ac = a.au()
const ad = a.i()

const ae = {
	"Paper Planter",
	"Ticket Planter",
	"Sticker Planter",
	"Festive Planter",
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Petal Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"The Planter Of Plenty",
}

const af = {
	"Plastic Planter",
	"Candy Planter",
	"Red Clay Planter",
	"Blue Clay Planter",
	"Tacky Planter",
	"Pesticide Planter",
	"Heat-Treated Planter",
	"Hydroponic Planter",
	"Petal Planter",
}

const ag = { "None" }
for ah, ai in ae do
	table.insert(ag, ai)
end

const function ah(ai, aj, ak)
	if ak then
		return ac.Dropdown(ai, aj, nil, "Dandelion Field", { Field = true, Width = 250, Values = ad.List })
	end

return ac.Dropdown(ai, aj, nil, "None", { Field = true, Start = "None", Width = 250, Values = ad.List })
end

const function ai(aj)
	local ak = `planters_manual_planter{aj}_`
	local al= {
		ac.Switch("Auto Harvest", ak .. "harvest", false),
		ac.Switch("Auto Plant", ak .. "plant", false),
	}

if aj == 1 then
		table.insert(al, ac.Switch("Farm In Field", "planters_manual_farm_field", false))
	end

table.insert(al, ac.Switch("Don't Harvest Smoking", ak .. "ignore_smoking", false))
	table.insert(
		al,
		ac.Dropdown("Planter", ak .. "planter", ae, "Plastic Planter", { Planter = true, Width = 250 })
	)

for am = 1, 4 do
		table.insert(
			al,
			ah(`Field {am}`, ak .. "field" .. am, am == 1)
		)
	end

table.insert(al, ac.Switch("Harvest At Percentage", ak .. "harvest_at_percentage", true))
	table.insert(al, ac.Slider("Harvest At", ak .. "harvest_at", 1, 100, 100))
	table.insert(al, ac.Switch("Harvest After Time", ak .. "harvest_after_time", false))
	table.insert(al, ac.Slider("Time To Harvest (hours)", ak .. "time_to_harvest", 1, 16, 4))

return ac.Folder(`Planter {aj}`, al, {
		ShowIf = { Id = "planters_method", Value = "Manual" },
	})
end

const function aj(ak)
	local al = `planters_cycles_cycle{ak}_`
	local am= {
		ac.Switch("Harvest At Percentage", al .. "harvest_at_percentage", true),
		ac.Slider("Harvest At", al .. "harvest_at", 1, 100, 100),
		ac.Switch("Harvest After Time", al .. "harvest_after_time", false),
		ac.Slider("Time To Harvest (hours)", al .. "time_to_harvest", 1, 6, 2),
		ac.Switch("Don't Harvest Smoking", al .. "ignore_smoking", false),
	}

for b = 1, 3 do
		table.insert(am, ac.Space(5))
		table.insert(am, ac.Label(`Planter {b}`))
		table.insert(
			am,
			ac.Dropdown("Planter", al .. "planter" .. b, ag, "None", {
				Planter = true,
				Width = 250,
			})
		)
		table.insert(am, ah("Field", al .. "field" .. b, true))
	end

return ac.Folder(`Cycle {ak}`, am, {
		ShowIf = { Id = "planters_method", Value = "Cycles" },
	})
end

const ak = {
	"Comforting",
	"Motivating",
	"Satisfying",
	"Refreshing",
	"Invigorating",
}

return ac.Tab("Planters", "rbxassetid://10747362748", {
	ac.Folder("Planters", {
		ac.Switch("Auto Planters", "planters_enabled", false),
		ac.Dropdown("Method", "planters_method", { "Manual", "Nectar", "Cycles" }, "Manual", { Width = 250 }),
	}, { Enabled = true }),

ac.Folder("Planter Timers", {
		ac.Label"Planter 1: 0?",
		ac.Label"Planter 2: 0?",
		ac.Label"Planter 3: 0?",
	}, { Right = true, Enabled_D = true }),

ac.Folder(
		"Nectar",
		(function()
			local al= {
				ac.Switch("Farm In Field", "planters_nectar_farm_field", false),
				ac.Switch("Don't Harvest Smoking", "planters_nectar_ignore_smoking", false),
				ac.Switch("Ignore Field Degradation", "planters_nectar_ignore_field_degradation", true),
				ac.Dropdown("Preset", "planters_nectar_preset", { "Blue", "Red", "White", "Custom" }, "Red", {
					Width = 250,
				}),
				ac.Dropdown("Allowed Planters", "planters_nectar_allowed_planters", ae, nil, {
					Multiple = true,
					Width = 250,
				}),
				ac.Dropdown("Allowed Fields", "planters_nectar_fields_bl", ad.AllFields, nil, {
					Field = true,
					Multiple = true,
					Blacklist = true,
					Width = 250,
				}),
				ac.Switch("Harvest At Percentage", "planters_nectar_harvest_atpercentage", false),
				ac.Slider("Harvest At", "planters_nectar_harvest_at", 1, 100, 100),
				ac.Switch("Harvest After Time", "planters_nectar_harvest_after_time", true),
				ac.Slider("Time To Harvest (hours)", "planters_nectar_time_to_harvest", 1, 6, 2),
			}

for am, b in ak do
				local c = string.lower(b)
				table.insert(al, ac.Switch(`Farm {b} Nectar`, `planters_nectar_{c}`, false))
				table.insert(al, ac.Slider("Priority", `planters_nectar_{c}_p`, 1, 5, am))
				table.insert(al, ac.Slider("Minimum (hours)", `planters_nectar_{c}_min`, 1, 24, 16))
			end

table.insert(al, ac.Label"Priority 1 is more important")
			return al
		end)(),
		{
			ShowIf = { Id = "planters_method", Value = "Nectar" },
			Enabled_D = true,
		}
	),

ac.Folder("Monthly Rewards", {
		ac.Label"This is not done yet",
		ac.Switch("Auto Monthly Rewards", "planters_rewards_enabled", false),
		ac.Switch("Farm Swirled Wax", "planters_rewards_swirled", false),
		ac.Dropdown("Swirled Wax Planters", "planters_rewards_swirled_p", af, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Switch("Farm Caustic Wax", "planters_rewards_caustic", false),
		ac.Dropdown("Caustic Wax Planters", "planters_rewards_caustic_p", af, nil, {
			Planter = true,
			Multiple = true,
		}),
		ac.Button("Configure Rewards", "planters_rewards_open"),
		ac.Button("Print Timers", "planters_rewards_print_timers"),
	}, { Right = true, Enabled_D = true }),

ai(1),
	ai(2),
	ai(3),
	aj(1),
	aj(2),
	aj(3),
	aj(4),
	aj(5),
})
end a.aR=function()local ab=a.cache.aR if not ab then ab={c=aa()}a.cache.aR=ab end return ab.c end end do local function aa()
const ab = a.au()
const ac = a.i()
const ad = a.d()
.IsBeesmas

return ab.Tab("Toys", "rbxassetid://10747361919", {
	ab.Folder("Toys", {
		ab.Switch("Auto Toys", "toys_enabled", false),
		ab.Switch(
			"Allow Gather Interrupt",
			"toys_interrupt",
			true,
			{ Tooltip = "If to stop farming when planters or other things are ready" }
		),
		ab.Dropdown("Gather Interrupt Whitelist", "toys_int_wl", {
			"Combat",
			"Planters",
			"Quests",
			"Toys",
		}, nil, { Multiple = true, Width = 250 }),
	}, { Enabled = true }),

ab.Folder("Miscellaneous", {
		ab.Switch("Auto Honeystorm", "honeystorm", false),
		ab.Switch("Auto Wealth Clock", "wealth_clock", false),
		ab.Switch("Auto Sprout Summoner", "sprout_summoner", false),
		ab.Switch("Auto Meteor Shower", "meteor", false, { Cannon = true }),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Boosters", {
		ab.Switch("Auto Boosters", "boosters_enabled", false),
		ab.Switch(
			"Require Field Booster",
			"boosters_required",
			false,
			{ Tooltip = "Requires a field booster before using any other boosters" }
		),
		ab.Dropdown(
			"Allowed Fields",
			"boosters_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
		),
		ab.Dropdown("Allowed Boosters", "boosters_allowed", {
			"Field Booster",
			"Blue Field Booster",
			"Red Field Booster",
			"Loaded Dice",
			"Smooth Dice",
			"Field Dice",
			"Glitter",
		}, nil, { Multiple = true }),

ab.Slider("Minimum Field Boost To Farm", "boosters_min", 1, 4, 1),
		ab.Slider("Wanted Field Boost", "boosters_wanted", 1, 4, 1),
		ab.Slider("Min Time Left To Roll Dice", "boosters_dice_time", 0, 120, 90),
	}),

ab.Folder("Beesmas", {
		ab.Switch("Auto Beesmas Feast", "beesmas_feast", false, { ShowIf = { Id = ad } }),
		ab.Switch("Auto Candles", "candles", false),
		ab.Switch("Auto Gingerbread House", "gingerbread_house", false),
		ab.Switch("Auto Onett's Lid Art", "onett_lid_art", false),
		ab.Switch("Auto Samovar", "samovar", false),
		ab.Switch("Auto Stockings", "stockings", false),
		ab.Switch("Auto Snow Machine", "snow_machine", false),
		ab.Button("Check Gingerbread House", "check_gingerbread_house"),
	}, { Right = true }),

ab.Folder("Gummy Beacon", {
		ab.Switch("Auto Gummy Beacon", "gummy_beacon", false),
		ab.Switch("Auto Activate", "gummy_beacon_activate", false),
		ab.Dropdown(
			"Allowed Fields",
			"gummy_beacon_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
		),
	}, { Right = true }),

ab.Folder("Dispensers", {
		ab.Switch("Auto Blueberry Dispenser", "dispenser_blueberry", false, { Group = true }),
		ab.Switch("Auto Honey Dispenser", "dispenser_honey", false, { Group = true }),
		ab.Switch("Auto Strawberry Dispenser", "dispenser_strawberry", false, { Group = true }),
		ab.Switch("Auto Treat Dispenser", "dispenser_treat", false, { Group = true }),
		ab.Switch("Auto Coconut Dispenser", "dispenser_coconut", false),
		ab.Switch("Auto Ant Pass Dispenser", "dispenser_antpass", false),
		ab.Switch("Auto Robo Pass Dispenser", "dispenser_robopass", false),
		ab.Switch("Auto Royal Jelly Dispenser", "dispenser_royaljelly", false, { Cannon = true }),
		ab.Switch("Auto Glue Dispenser", "dispenser_glue", false),
	}),

ab.Folder("Memory Match", {
		ab.Switch("Auto Memory Match", "memorymatch_basic", false),
		ab.Switch("Auto Mega Memory Match", "memorymatch_mega", false),
		ab.Switch("Auto Night Memory Match", "memorymatch_night", false),
		ab.Switch("Auto Extreme Memory Match", "memorymatch_extreme", false),
		ab.Switch("Auto Winter Memory Match", "memorymatch_winter", false, { ShowIf = { Id = ad } }),
		ab.Button("Configure Item Blacklist", "memorymatch_bl_open"),
	}),

ab.Folder("Wind Shrine", {
		ab.Switch("Auto Wind Shrine", "windshrine", false),
		ab.Switch("Farm Winds", "winds_farm", false),
		ab.Dropdown(
			"Allowed Fields",
			"winds_fields_bl",
			nil,
			{},
			{ Field = true, Multiple = true, Blacklist = true, Values = ac.List }
		),
		ab.TextBox("Item Name", "windshrine_item", "Gumdrops", { Width = 200 }),
		ab.TextBox("Amount", "windshrine_amount", 1, { Width = 200, Number = true }),
		ab.Button("Check Favour", "windshrine_check_favour"),
	}),

ab.Folder("Materials", {
		ab.Switch("Auto Materials", "materials", false),
		ab.Button("Configure Materials", "materials_open"),
	}),

ab.Folder("Stickers", {
		ab.Switch("Auto Sticker Stacker", "stacker", false),
		ab.Switch("Use Tickets If No Sticker", "stacker_tickets", true),
		ab.Button("Configure Stickers", "sticker_stacker_open"),

ab.Switch("Auto Discard Stickers", "stacker_discard", false, {
			Confirm = "Permanently discard unplaced stickers selected in Configure Stickers (Discard)?",
		}),
		ab.Button("Configure Stickers", "sticker_discard_open"),

ab.Switch("Auto Sticker Printer", "printer", false),
		ab.Dropdown("Egg Types", "printer_eggs", {
			"Basic Egg",
			"Silver Egg",
			"Gold Egg",
			"Diamond Egg",
			"Mythic Egg",
			"Star Egg",
			"Gifted Silver Egg",
			"Gifted Gold Egg",
			"Gifted Diamond Egg",
			"Gifted Mythic Egg",
		}, nil, { Multiple = true }),
	}),

ab.Folder("Progression", {
		ab.Label"Documentation and hive features are not done yet",
		ab.Label"Default route is blue.",

ab.Switch("Auto Progression", "prog", false),
		ab.TextBox("Import Route", "prog_import", nil, { Clear = true, Width = 200 }),
		ab.Button("Export Route", "prog_export"),
		ab.Button("Reset Route", "prog_reset"),
		ab.Space(10),

ab.Label("Next hive slot: 0?", "prog_next_slot"),
		ab.Label("Next item: ?", "prog_next_item"),
		ab.Label("Requirements: ?", "prog_reqs"),
	}),

ab.Folder("Dapper Bear Shop", {
		ab.Switch("Auto Buy Beequips", "dapper", false),
		ab.Slider("Allowed Slots", "dapper_slots", 1, 5, 5),
		ab.Button("Beequips To Buy", "bqs_buy_open"),

ab.Switch("Auto Delete Beequips", "bq_del", false),
		ab.Button("Configure Delete", "bqs_del_open"),

ab.Switch("Show Real Potential", "bq_real_pot", false),
		ab.Switch("Show Wax Predictor", "bq_wax_predictor", false),
	}, { Right = true }),

ab.Folder("Nectar Condenser", {
		ab.Switch("Auto Nectar Condenser", "condenser", false),
		ab.Dropdown("Nectars", "condenser_nectars", {
			"Comforting",
			"Motivating",
			"Satisfying",
			"Refreshing",
			"Invigorating",
		}, nil, { Multiple = true }),
	}, { Right = true }),

ab.Folder("Auto Star Amulet", {
		ab.Switch(
			"Auto Star Amulet",
			"star_amulet",
			false,
			{ Cannon = true, Tooltip = "This will stop after finding an amulet to replace" }
		),
		ab.Switch("Roll Double Passive", "star_amulet_double", false),
		ab.Button("Configure Amulet (Star)", "star_amulet_open"),
		ab.Space(5),

ab.Label("Available Rolls: 0?", "star_amulet_rolls"),
		ab.Button("Refresh Available Rolls", "star_amulet_refresh"),
	}, { Right = true }),

ab.Folder("Hive", {
		ab.Button("Select Position (Bee)", "hive_bee_open"),
		ab.Switch("Auto Gifted Basic Bee", "hive_gifted_basic", false, { Bee = true }),
		ab.Switch("Purchase Basic Eggs", "hive_buy_eggs", true),
		ab.Slider("Amount To Purchase (Eggs)", "hive_eggs_amount", 5, 100, 10, { Step = 5 }),
		ab.Switch("Purchase Royal Jelly", "hive_buy_rj", true),
		ab.Slider("Amount To Purchase (RJ)", "hive_rj_amount", 10, 100, 100, { Step = 10 }),
		ab.Switch("Buy All At Once", "hive_buy_all", false),

ab.Label"Warning: Buying all at once using custom amounts that are not possible in the game (basic eggs >1) could be detected, use at your own risk",
		ab.Space(10),

ab.Switch("Auto Royal Jelly", "hive_rj", false, { Bee = true }),
		ab.Switch("Stop On Any Gifted", "hive_rj_stop_gifted", false),
		ab.Dropdown("Bee Types (RJ)", "hive_rj_bee_types", nil, nil, { Multiple = true }),
		ab.Dropdown("Stop On Bee Rarity", "hive_rj_rarity", {
			"Any Common",
			"Any Rare",
			"Any Epic",
			"Any Legendary",
			"Any Mythic",
		}, nil, { Multiple = true }),
		ab.Space(10),

ab.Switch("Auto Mutations", "hive_mutations", false, { Bee = true }),
		ab.Switch("Use Neonberry", "hive_neonberry", true),
		ab.Dropdown("Feed Type", "hive_feed_type", { "Bitterberry", "Royal Jelly" }, "Bitterberry"),
		ab.Slider("Feed Amount", "hive_feed_amount", 1, 200, 50),
		ab.Dropdown("Bee Types", "hive_mutations_bee_types", nil, nil, { Multiple = true }),
		ab.Button("Configure Mutations", "hive_mutations_open"),
		ab.Space(10),

ab.Switch("Auto Level Up Hive", "hive_lvl_up", false),
		ab.Switch("Auto Buy Treats", "hive_buy_treats", false),
		ab.Switch("Buy All At Once (Level)", "hive_lvl_up_buy_all", false),
		ab.Slider("Target Level", "hive_target_lvl", 2, 25, 10),

ab.Label("Honey Needed: 0?", "hive_honey_needed"),
		ab.Button("Refresh Honey", "hive_refresh_honey"),
	}, { Right = true }),
})
end a.aS=function()local ab=a.cache.aS if not ab then ab={c=aa()}a.cache.aS=ab end return ab.c end end do local function aa()
const ab = a.au()
const ac = a.i()

return ab.Tab("RBC", "rbxassetid://113324128574355", {
	ab.Folder("Robo Bear Challenge", {
		ab.Switch("Auto RBC", "rbc_enabled", false),
		ab.Dropdown("Preset", "rbc_preset", {
			"Blue",
			"Red",
			"White",
		}, "Red"),
		ab.Dropdown("Drives To Buy", "rbc_buy_drives", {
			"Blue",
			"Red",
			"White",
			"Glitched",
		}, nil, { Drives = true, Multiple = true }),
		ab.Switch("Quit When Reached Round", "rbc_quit_at_round", false),
		ab.Switch(
			"Disable RBC When Reached Round",
			"rbc_disable_at_round",
			false,
			{ Tooltip = "This is useful for when you want to do the next round manually" }
		),
		ab.Slider("Minimum Round", "rbc_disable_at_round_min", 4, 25, 15),
		ab.Switch("Auto Buy Robo Pass", "rbc_buy_pass", false),
		ab.Slider("Purchase Cooldown (mins)", "rbc_pass_cooldown", 0, 120, 0),
		ab.Switch("Maintain 10x Precision", "rbc_precise", false, { Remote = true }),
		ab.Slider("Minimum Round (Precision)", "rbc_precise_min", 1, 15, 5),
		ab.Switch("Reroll Bees For Digital", "rbc_reroll_bees", false),
		ab.Slider("Maximum Rerolls (Bees)", "rbc_reroll_bees_max", 0, 5, 2),
		ab.Switch("Kill Gold Cogmowers", "rbc_gold_cog", true),
		ab.Slider("Maximum Round (Gold Cog)", "rbc_gold_cog_max", 1, 22, 6),
		ab.Switch("Auto Use Materials", "rbc_materials", false),
		ab.Button("Configure Materials (RBC)", "rbc_materials_open"),
		ab.Button("Configure Bee Priority", "rbc_beepriority_open"),
	}, { Enabled = true }),

ab.Folder("Toys", {
		ab.Switch("Auto Boosters", "rbc_boosters", false),
		ab.Switch("Only Use Boosters During RBC", "rbc_booster_srbc", false, { Indent = true }),
		ab.Slider("Minimum Round (Boosters)", "rbc_boosters_round", 1, 25, 20),
		ab.Switch("Auto Sticker Stacker", "rbc_stacker", false),
		ab.Switch("Only Use Stacker During RBC", "rbc_stacker_rbc", false, { Indent = true }),
		ab.Slider("Minimum Round (Stacker)", "rbc_stacker_round", 1, 25, 20),
	}, { Enabled_D = true }),

ab.Folder("Quest Settings", {
		ab.Dropdown(
			"Best Blue Field",
			"rbc_best_blue_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListBlue }
		),
		ab.Dropdown(
			"Best Red Field",
			"rbc_best_red_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListRed }
		),
		ab.Dropdown(
			"Best White Field",
			"rbc_best_white_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = ac.ListWhite }
		),
		ab.Dropdown("Goo Method", "rbc_goo_method", { "Passive", "Gumdrops" }, "Gumdrops"),
		ab.Switch("Auto Homepage", "rbc_homepage", false),
		ab.Slider("Minimum Level (Homepage)", "rbc_homepage_min", 1, 10, 1),
		ab.Switch("Choose Highest Cog Quest", "rbc_highest_cog", false),
		ab.Switch("Allow Convert Quests", "rbc_cog_convert", false, { Indent = true }),
		ab.Slider("Maximum Round For Cog Quest", "rbc_cog_max_round", 1, 15, 9),

ab.Switch("Reroll If Hive Color Not Met", "rbc_reroll_quests", false),
		ab.Slider("Minimum Round For Reroll", "rbc_reroll_quests_min", 4, 25, 10),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Upgrade Settings", {
		ab.Switch("Buy Cog Upgrades", "rbc_cog_upgrades", true),
		ab.Switch("Reroll After Buying", "rbc_reroll_upgrades", false),
		ab.Slider("Maximum Rerolls (Upgrades)", "rbc_reroll_upgrades_max", 0, 5, 2),
		ab.Switch("Buy Custom Upgrades", "rbc_upgrades", false),
		ab.Button("Configure Upgrades", "rbc_upgrades_open"),
	}, { Right = true }),

ab.Folder("Equipment Settings", {
		ab.Switch("Auto Equip Mask", "rbc_mask", false),
		ab.Slider("Minimum Round (Mask)", "rbc_mask_min_round", 4, 25, 5),
		ab.Dropdown(
			"Best Blue Mask",
			"rbc_blue_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Diamond Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best Red Mask",
			"rbc_red_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Demon Mask",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best White Mask",
			"rbc_white_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Gummy Mask",
			{ Width = 250 }
		),
		ab.Switch("Auto Equip Tool", "rbc_tool", false),
		ab.Slider("Minimum Round (Tool)", "rbc_tool_min_round", 4, 25, 4),
		ab.Dropdown(
			"Best Blue Tool",
			"rbc_blue_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Tide Popper",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best Red Tool",
			"rbc_red_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Dark Scythe",
			{ Width = 250 }
		),
		ab.Dropdown(
			"Best White Tool",
			"rbc_white_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Gummyballer",
			{ Width = 250 }
		),
	}, { Right = true }),

ab.Folder("Amulet Settings", {
		ab.Switch("Auto Cog Amulet", "amulet_cog", false),
		ab.Switch("Auto Keep Old", "amulet_cog_old", false),
		ab.Button("Configure Amulet (Cog)", "amulet_cog_open"),
	}, { Right = true }),
})
end a.aT=function()local ab=a.cache.aT if not ab then ab={c=aa()}a.cache.aT=ab end return ab.c end end do local function aa()
const ab = a.au()

return ab.Tab("Webhook", "rbxassetid://10723426722", {
	ab.Folder("Webhook", {
		ab.Switch("Enable Webhook", "webhook", false),
		ab.TextBox("Webhook URL", "webhook_url", ""),
		ab.Slider("Webhook Interval (minutes)", "webhook_interval", 1, 60, 5),
		ab.Button("Send Test", "webhook_test"),
	}, { Enabled = true }),

ab.Folder("Webhook Settings", {
		ab.Switch("Send Balloon Pollen", "webhook_balloon", true),
		ab.Switch("Send Nectars", "webhook_nectars", true),
		ab.Switch("Send Planters", "webhook_planters", true),
		ab.Switch("Send Items", "webhook_items", true),
		ab.Switch("Send Console", "webhook_console", false),
		ab.Switch("Send Quest Done", "webhook_quest_done", false),
		ab.Switch("Send Stickers", "webhook_stickers", false),
		ab.Switch("Send Beequips", "webhook_beequips", false),
		ab.Switch("Send Digital Bee Drives", "webhook_drives", true),
		ab.Switch("Send Dapper Bear Shop", "webhook_dappershop", true),
		ab.Switch("Send Disconnect", "webhook_disconnect", false),
		ab.TextBox("Disconnect Ping ID", "webhook_disconnect_id", ""),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Graph Settings", {
		ab.Switch("Enabled", "webhook_graph", false),
		ab.TextBox("Webhook URL", "webhook_graph_url", ""),
		ab.Button("Send Test (Graph)", "webhook_graph_test"),
	}),

ab.Folder("Dashboard", {
		ab.Switch("Enable Dashboard", "dashboard", false),
		ab.TextBox("API Key", "dashboard_key", ""),
		ab.Button("Copy Link", "dashboard_copy"),
	}),
})
end a.aU=function()local ab=a.cache.aU if not ab then ab={c=aa()}a.cache.aU=ab end return ab.c end end do local function aa()
const ab = a.au()
const ac = a.I()

return ab.Tab("Settings", ac.SettingsIcon, {
	ab.Folder("Movement", {
		ab.Switch("Use Red Cannon", "cannon", false),
		ab.Switch("Use Jump Shortcuts", "jump_shortcuts", false),
	}, { Enabled = true }),

ab.Folder("Settings", {
		ab.Switch("Anonymous Mode", "anonymous", false, {
			Tooltip = "This hides names at hives and alerts (client side)",
		}),
		ab.Switch("Auto Rejoin", "auto_rejoin", false),
		ab.Switch("Enable Websocket", "enable_websocket", true, {
			Confirm = "This will disable graphs and live field updates when following other atlas players.",
			ConfirmOn = "Disable",
		}),
		ab.Button("Open Changelogs", "changelogs_open"),
	}, { Enabled_D = true }),

ab.Folder("User Interface", {
		ab.Switch("Slider Text Boxes", "slider_text_boxes", false),
		ab.Switch("Mobile Toggle Button", "mobile_toggle", false),
		ab.Switch("Start Minimized", "start_minimized", false, { Indent = true, ShowIf = { Id = "mobile_toggle" } }),

ab.TextBox("Window Title", "window_title", ""),
		ab.TextBox("Window Background", "window_background", ""),
		ab.Slider("UI Scale (%)", "ui_scale", 70, 130, 100, { Step = 5 }),
		ab.ColorPicker("Configure Color", "color", `#{ac.OriginalColor:ToHex()}`),
	}, { Enabled_D = true }),

ab.Folder("Anti Lag", {
		ab.Switch("Hide Tokens", "hide_tokens", false),
		ab.Switch("Only Hide Honey Tokens", "hide_honey_tokens", false, { Indent = true }),

ab.Switch("Hide Particles", "hide_particles", false),
		ab.Dropdown("Hidden Particles", "hide_particles_bl", {
			"Precise Targets",
			"Combo Coconuts",
			"Coconuts",
			"Bubbles",
			"Showers",
			"Star Saw",
		}, nil, { Multiple = true, Blacklist = true, Width = 250 }),

ab.Switch("Hide Duped Tokens", "hide_duped_tokens", false),
		ab.Switch("Hide Blooms", "hide_blooms", false),
		ab.Switch("Hide Marks", "hide_marks", false),
		ab.Switch("Hide Bees", "hide_bees", false),
		ab.Switch("Hide Flowers", "hide_flowers", false),
		ab.Switch("Destroy Balloons", "hide_balloons", false),
		ab.Switch("Destroy Textures", "hide_textures", false),
		ab.Switch("Destroy Decorations", "hide_decorations", false),
		ab.Switch("Disable 3D Rendering", "hide_3d_rendering", false),
		ab.Switch("Hide Other Players", "hide_other_players", false),
		ab.Switch("Hide BSS UI", "hide_bssui", false),
		ab.Switch("Anti Lag", "hide_main", false),
	}, { Right = true, Enabled_D = true }),
})
end a.aV=function()local ab=a.cache.aV if not ab then ab={c=aa()}a.cache.aV=ab end return ab.c end end do local function aa()
const ab = a.au()
const ac = a.f()

const ad = a.ad()
const ae = a.ae()

return ab.Tab("Config", "rbxassetid://10747372167", {
	ab.Folder("Config", {
		ab.Label("Loaded config: ?", "config_loaded"),
		ab.Dropdown("Select config", "config_select", nil, nil, { Values = ae.ListConfigs }),
		ab.Button("Load config", "config_load"),
		ab.Button("Duplicate config", "config_duplicate"),
		ab.Button("Save to config", "config_save", {
			Confirm = function()
				return `Press again to save to {ac.SelectedConfig}`
			end,
		}),
		ab.Button("Delete config", "config_delete", {
			Confirm = function()
				return `Press again to delete {ac.SelectedConfig}`
			end,
		}),
	}, { Enabled = true }),

ab.Folder("Create & Rename", {
		ab.TextBox("Create new config", "config_create", nil, { Clear = true }),
		ab.TextBox("Rename selected config", "config_rename", nil, { Clear = true }),
	}, { Enabled = true }),

ab.Folder("Autoload", {
		ab.Label("Autoload profile: ?", "profile_current"),
		ab.Dropdown("Select profile", "profile_select", nil, nil, { Values = ad.GetMap }),
		ab.TextBox("Add profile", "profile_add", nil, { Clear = true }),
		ab.Button("Set config for profile", "profile_set"),
		ab.Button("Delete profile", "profile_delete", {
			Confirm = function()
				return `Press again to delete {ac.SelectedProfile.Username}`
			end,
		}),
	}, { Right = true, Enabled_D = true }),

ab.Folder("Import & Export", {
		ab.Label"Not saved/imported:",
		ab.Label"- Webhook URL, Dashboard API key",
		ab.Label"- Sticker discard and bq discard",
		ab.Button("Export config to clipboard", "config_export"),
		ab.Label"This will replace your loaded config",
		ab.TextBox("Import config", "config_import", nil, { Clear = true }),
	}, { Right = true, Enabled_D = true }),
})
end a.aW=function()local ab=a.cache.aW if not ab then ab={c=aa()}a.cache.aW=ab end return ab.c end end do local function aa()
return {
a.aK(),
a.aL(),
a.aM(),
a.aN(),
a.aO(),
a.aP(),
a.aQ(),
a.aR(),
a.aS(),
a.aT(),
a.aU(),
a.aV(),
a.aW(),
nil,
}
end a.aX=function()local ab=a.cache.aX if not ab then ab={c=aa()}a.cache.aX=ab end return ab.c end end do local function aa()
return "Atlas 1.3 RU"
end a.aY=function()local ab=a.cache.aY if not ab then ab={c=aa()}a.cache.aY=ab end return ab.c end end do local function aa()
const ab = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function ac(ad)
ad = math.round(ad)

if ad == 0 then
		return "0"
	end

local ae = math.abs(ad)
	if ae < 1000 then
		return tostring(ad)
	end

local af = 0
	while ae >= 1000 do
		af += 1
		ae /= 1000
	end

const ag = if ad < 0 then "-" else ""
	const ah = math.floor(ae * 100) / 100
	return `{ag}{ah}{ab[af] or "?"}`
end

const function ad(ae)
return string.format(
		"%02i:%02i:%02i",
		math.floor(ae / 3600),
		math.floor(ae / 60) % 60,
		math.floor(ae) % 60
	)
end

return {
	FormatNum = ac,
	FormatTime = ad,
}
end a.aZ=function()local ab=a.cache.aZ if not ab then ab={c=aa()}a.cache.aZ=ab end return ab.c end end do local function aa()
const ab = a.I()

const ac = Color3.fromRGB(44, 47, 61)
const ad = 8

const function ae(af, ag, ah, ai)
const aj = Instance.new"TextLabel"
aj.Name = ag
	aj.BackgroundTransparency = 1
	aj.Font = ah
	aj.TextColor3 = Color3.new(1, 1, 1)
	aj.TextSize = ai
	aj.TextXAlignment = Enum.TextXAlignment.Left
	aj.TextYAlignment = Enum.TextYAlignment.Top
	aj.Text = ""
	aj.Parent = af
	return aj
end

const function af(ag, ah, ai)
const aj = Instance.new"Frame"
aj.Name = ah
	aj.BackgroundTransparency = 1
	aj.BorderSizePixel = 0
	aj.Size = UDim2.new(1, 0, 0, ai)
	aj.Parent = ag
	return aj
end

local ag
const function ah()
	if not ag then
		const ai = Instance.new"Frame"
ag = ai

ai.Active = true
		ai.AutomaticSize = Enum.AutomaticSize.Y
		ai.BackgroundColor3 = ab.BackgroundColor
		ai.BackgroundTransparency = 0.05
		ai.BorderSizePixel = 0
		ai.Size = UDim2.fromScale(1, 0)
		ab.AddCorner(ai, 12)
		ab.AddStroke(ai, Color3.fromRGB(48, 56, 76), 1)
		ab.AddPadding(ai, { Top = 14, Bottom = 14, Left = 14, Right = 14 })
		ab.AddListLayout(ai, 8)

const aj = af(ai, "Message", 0)
		aj.AutomaticSize = Enum.AutomaticSize.Y
		ab.AddListLayout(aj, 3)

const ak = af(aj, "Header", 18)
		ak.AutomaticSize = Enum.AutomaticSize.Y

const al = ae(ak, "Title", Enum.Font.GothamBold, 14)
		al.AutomaticSize = Enum.AutomaticSize.Y
		al.Size = UDim2.fromScale(1, 0)
		al.TextWrapped = true

const am = ae(ak, "Countdown", Enum.Font.GothamMedium, 11)
		am.AnchorPoint = Vector2.new(1, 0)
		am.TextXAlignment = Enum.TextXAlignment.Right
		am.TextYAlignment = Enum.TextYAlignment.Center
		am.Position = UDim2.new(1, -20, 0, -3)
		am.Size = UDim2.fromOffset(56, 18)

const b = Instance.new"ImageButton"
b.AnchorPoint = Vector2.new(1, 0)
		b.BackgroundTransparency = 1
		b.Image = ab.Indicator
		b.Rotation = 90
		b.Position = UDim2.fromScale(1, 0)
		b.Size = UDim2.fromOffset(16, 16)
		b.Parent = ak

const c = ae(aj, "Description", Enum.Font.Gotham, 12)
		c.AutomaticSize = Enum.AutomaticSize.Y
		c.Size = UDim2.fromScale(1, 0)
		c.TextWrapped = true

const d = af(ai, "Actions", 30)
		ab.AddListLayout(d, ad).FillDirection = Enum.FillDirection.Horizontal

const e = af(ai, "Progress", 3)
		e.BackgroundColor3 = ac
		e.BackgroundTransparency = 0
		ab.AddCorner(e, 2)

const f = af(e, "Fill", 3)
		f.BackgroundTransparency = 0
		ab.AddCorner(f, 2)
	end

return (ag

):Clone()
end

const function ai(aj, ak, al)
const am = Instance.new"TextButton"
am.AutoButtonColor = true
	am.BackgroundColor3 = if ak == 1 then ab.OriginalColor else ac
	am.BorderSizePixel = 0
	am.Font = Enum.Font.GothamMedium
	am.TextColor3 = Color3.new(1, 1, 1)
	am.TextSize = 12
	am.Text = aj
	am.TextTruncate = Enum.TextTruncate.AtEnd

const b = ad * (al - 1)
	am.Size = UDim2.new(1 / al, -b / al, 1, 0)
	ab.AddCorner(am, 6)
	return am
end

return {
	CloneNotification = ah,
	CreateAction = ai,
}
end a.a_=function()local ab=a.cache.a_ if not ab then ab={c=aa()}a.cache.a_=ab end return ab.c end end do local function aa()
const ab = a.a_()
const ac = a.a()
.RunService
const ad = a.I()
const ae = a.E()

const af = {
	info = ad.OriginalColor,
	success = Color3.fromRGB(94, 196, 139),
	warning = Color3.fromRGB(240, 177, 79),
	error = Color3.fromRGB(234, 107, 112),
}

return function(ag)
const ah = Instance.new"Frame"
ah.AnchorPoint = Vector2.new(0, 1)
	ah.BackgroundTransparency = 1
	ah.Position = UDim2.new(0, 12, 1, -12)
	ah.Size = UDim2.new(1, -24, 1, -24)
	ah.Parent = ag

const ai = Instance.new"UISizeConstraint"
ai.MaxSize = Vector2.new(390, math.huge)
	ai.Parent = ah

const aj = Instance.new"UIListLayout"
aj.VerticalAlignment = Enum.VerticalAlignment.Bottom
	aj.HorizontalAlignment = Enum.HorizontalAlignment.Left
	aj.SortOrder = Enum.SortOrder.LayoutOrder
	aj.Padding = UDim.new(0, 8)
	aj.Parent = ah

const function ak(al, am, b)
const c = ab.CloneNotification()
		const d = c.Progress
		const e = d.Fill

const f = (b and b.Type) or "info"
		e.BackgroundColor3 = af[f] or af.info

const g = if b then b.Actions else nil
		const i = if g then #g else 0
		c.Actions.Visible = i > 0

const j = (b and b.Duration) or 4
		const k = not (b and b.Persistent) and j > 0 and j < math.huge
		d.Visible = k

const l = c.Message
		const m = ae.t(am)
		l.Description.Text = m
		l.Description.Visible = m ~= ""

const n = l.Header
		n.Title.Text = ae.t(al)
		n.Title.Size = UDim2.new(1, if k then -84 else -23, 0, 18)
		n.Countdown.Visible = k

const function o()
			if c.Parent then
				c:Destroy()
			end
		end

if g then
			for p, q in g do
				const r = ab.CreateAction(ae.t(q.Text), p, i)
				r.Parent = c.Actions

r.Activated:Once(function()
					o()
					const s, t = pcall(q.Callback)

if not s then
						ak("Action Failed", string.format("Ошибка действия уведомления: %s", tostring(t)), { Type = "error" })
					end
				end)
			end
		end

if k then
			const p = os.clock() + j
			local q = math.ceil(j)
			n.Countdown.Text = `{q}с`

const r = ac.Heartbeat:Connect(function()
				const r = p - os.clock()
				if r <= 0 then
					o()
					return
				end

e.Size = UDim2.fromScale(r / j, 1)
				const s = math.ceil(r)

if s ~= q then
					q = s
					n.Countdown.Text = `{q}с`
				end
			end)

c.Destroying:Once(function()
				r:Disconnect()
			end)
		end

n.ImageButton.Activated:Once(o)
		c.Parent = ah
		return o
	end

return ak
end
end a.a0=function()local ab=a.cache.a0 if not ab then ab={c=aa()}a.cache.a0=ab end return ab.c end end do local function aa()
const ab = a.I()
const ac = a.ai()

local ad

const function ae(af, ag, ah)
const ai = ac(af, ag, UDim2.fromOffset(ah, 2))
	ai.Name = ag .. "Button"
	ai.BackgroundTransparency = 0
	ai.Size = UDim2.fromOffset(66, 24)
	return ai
end

const function af()
	const ag = Instance.new"Frame"
ag.Active = true
	ag.BackgroundColor3 = ab.BackgroundColor
	ag.BackgroundTransparency = 0.05
	ag.BorderSizePixel = 0
	ag.ClipsDescendants = true
	ag.Visible = false
	ab.AddCorner(ag, 6)
	ab.AddStroke(ag, nil, 1)

const ah = Instance.new"Frame"
ah.Name = "Controls"
	ah.BackgroundTransparency = 1
	ah.Position = UDim2.fromOffset(5, 39)
	ah.Size = UDim2.new(1, -10, 0, 24)
	ah.Parent = ag

const ai = Instance.new"ScrollingFrame"
ai.AutomaticCanvasSize = Enum.AutomaticSize.XY
	ai.BackgroundTransparency = 1
	ai.BorderSizePixel = 0
	ai.CanvasSize = UDim2.new()
	ai.ElasticBehavior = Enum.ElasticBehavior.Never
	ai.ScrollBarThickness = 6
	ai.ScrollingDirection = Enum.ScrollingDirection.XY
	ai.Position = UDim2.fromOffset(5, 68)
	ai.Size = UDim2.new(1, -10, 1, -73)
	const aj = ab.AddListLayout(ai, 4)
	ai.Parent = ag

return {
		Main = ag,
		Box = ai,
		Layout = aj,
		CopyButton = ae(ah, "Copy", 0),
		ClearButton = ae(ah, "Clear", 70),
	}
end

const function ag()

const ah = ad
	if ah then return ah:Clone() end

const ai = Instance.new"TextLabel"
ai.AutomaticSize = Enum.AutomaticSize.X
	ai.BackgroundTransparency = 1
	ai.Font = Enum.Font.Ubuntu
	ai.RichText = true
	ai.TextSize = 14
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Size = UDim2.fromOffset(0, 15)

ad = ai
	return ai:Clone()
end

return {
	CreateConsole = af,
	CloneLogLabel = ag,
}
end a.a1=function()local ab=a.cache.a1 if not ab then ab={c=aa()}a.cache.a1=ab end return ab.c end end do local function aa()

local ab = { spaces = 4, highlighting = true }
local ac = clonefunction
local ad = string
local ae = game
local af = ac(ad.sub)
local ag = ac(ad.format)
local ah = ac(ad.rep)
local ai = ac(ad.byte)
local aj = ac(ad.match)
local ak = ac(ae.GetFullName)
local al = ac(debug.getinfo)
local am = math.huge
local b = ac(typeof)
local c = ac(pairs)
local d = ac(assert)
local e = ac(tostring)
local f = ac(table.concat)
local g = ac(getmetatable)
local i = ac(rawget)
local j = ac(rawset)
local k = ah(" ", ab.spaces or 4)
local l

local m = {
	Axes = true,
	BrickColor = true,
	CatalogSearchParams = true,
	CFrame = true,
	Color3 = true,
	ColorSequence = true,
	ColorSequenceKeypoint = true,
	DateTime = true,
	DockWidgetPluginGuiInfo = true,
	Enum = true,
	Faces = true,
	Instance = true,
	NumberRange = true,
	NumberSequence = true,
	NumberSequenceKeypoint = true,
	OverlapParams = true,
	PathWaypoint = true,
	PhysicalProperties = true,
	Random = true,
	Ray = true,
	RaycastParams = true,
	RaycastResult = true,
	Rect = true,
	Region3 = true,
	Region3int16 = true,
	TweenInfo = true,
	UDim = true,
	UDim2 = true,
	Vector2 = true,
	Vector2int16 = true,
	Vector3 = true,
	Vector3int16 = true,
}

local function n(o)
	local p, q, r = g(o)
	if not p or b(p) ~= "table" then
		return e(o)
	end

r = i(p, "__tostring")
	j(p, "__tostring", nil)
	q = e(o)
	j(p, "__tostring", r)
	return q
end

local function o(...)
	local p = {}

for q, r in c{ ... }do
		local s = b(r)
		local t = #p + 1
		if s == "string" then
			p[t] = ag('<font color="#00ff00">"%s"</font>', r)
		elseif s == "table" then
			p[t] = l(r, 0)
		else
			p[t] = n(r)
		end
	end

return f(p, ", ")
end

local function p(q)
	if al then
		local r = al(q)
		local s = {}

if r.nparams then
			for t = 1, r.nparams do
				s[t] = ag("p%d", t)
			end
			if r.isvararg then
				s[#s + 1] = "..."
			end
		end

return ag(
			'function (%s) --[[ Function Name: "%s" ]] end',
			f(s, ", "),
			r.namewhat or r.name or ""
		)
	end
	return "function () end"
end

local function q(r)
	local s = 1
	local t = {}
	while s <= #r do
		local u = af(r, s, s)
		if u == "\n" then
			t[s] = "\\n"
		elseif u == "\t" then
			t[s] = "\\t"
		elseif u == '"' then
			t[s] = '\\"'
		else
			local v = ai(u)
			if v < 32 or v > 126 then
				t[s] = ag("\\%d", v)
			else
				t[s] = u
			end
		end
		s = s + 1
	end
	return f(t)
end

local function r(s)
	if s == am then
		return "math.huge"
	elseif s == -am then
		return "-math.huge"
	end
	return n(s)
end

local function s(t, u)
	local v = b(t)
	local w = t

if v == "string" then
		if aj(t, "[^_%a%d]+") then
			w =
				ag(ab.highlighting and '<font color="#00ff00">"%s"</font>' or '"%s"', q(t))
		else
			return t
		end
	elseif v == "table" then
		u = u + 1
		w = l(t, u)
	elseif v == "number" or v == "boolean" then
		if ab.highlighting then
			w = ag('<font color="#ffff00">%s</font>', r(t))
		else
			w = r(t)
		end
	elseif v == "function" then
		w = p(t)
	elseif v == "Instance" then
		w = ak(t)
	else
		w = n(t)
	end

return ag("[%s]", w)
end

l = function(t, u, v)
	v = v or {}

if v[t] then
		return ag('"%s -- recursive table"', n(t))
	end

v[t] = true
	u = u or 0

local w = {}
	local x = ah(k, u)
	local y = ah(k, u + 1)

local z = 0
	for A, B in c(t) do
		local C = z + 1 ~= A
		local D = ag(C and "%s = " or "", s(A, u))
		local E = b(B)
		local F = #w + 1

if E == "string" then
			w[F] = ag(
				ab.highlighting and '%s%s<font color="#00ff00">"%s"</font>,\n' or '%s%s"%s",\n',
				y,
				D,
				q(B)
			)
		elseif E == "number" or E == "boolean" then
			w[F] = ag(
				ab.highlighting and '%s%s<font color="#ffff00">%s</font>,\n' or "%s%s%s,\n",
				y,
				D,
				r(B)
			)
		elseif E == "table" then
			w[F] =
				ag("%s%s%s,\n", y, D, l(B, u + 1, v))
		elseif E == "userdata" then
			w[F] = ag("%s%s newproxy(),\n", y, D)
		elseif E == "function" then
			w[F] = ag("%s%s%s,\n", y, D, p(B))
		elseif E == "Instance" then
			w[F] = ag("%s%s%s,\n", y, D, ak(B))
		elseif m[E] then
			w[F] = ag("%s%s%s.new(%s),\n", y, D, E, n(B))
		else
			w[F] = ag('%s%s"%s",\n', y, D, n(B))
		end

z = z + 1
	end

local A = w[#w]
	if A then
		w[#w] = `{af(A, 0, -3)}\n`
	end

if z > 0 then
		if u < 1 then
			return ag("{\n%s}", f(w))
		else
			return ag("{\n%s%s}", f(w), x)
		end
	else
		return "{}"
	end
end

local t = {}

t.Serialize=function(u)
if b(u) ~= "table" then
		error"invalid argument #1 to 'Serialize' (table expected)"
end
	d(b(u) == "table", "")
	return l(u)
end

t.FormatArguments=function(...)
return o(...)
end

t.FormatString=function(u)
if b(u) ~= "string" then
		error"invalid argument #1 to 'FormatString' (string expected)"
end
	return q(u)
end

t.UpdateConfig=function(u)
d(b(u) == "table", "invalid argument #1 to 'UpdateConfig' (table expected)")
	ab.spaces = u.spaces or 4
	ab.highlighting = u.highlighting
	k = ah(" ", ab.spaces or 4)
end

return t
end a.a2=function()local ab=a.cache.a2 if not ab then ab={c=aa()}a.cache.a2=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.RunService

const ad = a.a2()
const ae = a.a1()
const af = a.E()

const ag = 30
const ah = Color3.new(1, 1, 1)
const ai = Color3.fromRGB(255, 230, 30)
const aj = Color3.fromRGB(255, 0, 0)
const ak = Color3.fromRGB(200, 200, 255)

const function al(...)
	const am = select("#", ...)
	if am == 1 then return af.dynamic(tostring((...))) end

const b = table.create(am)

for c = 1, am do
		b[c] = af.dynamic(tostring(select(c, ...)))
	end

return table.concat(b, " ")
end

return function(am, b)
	const c= {}
	const d= {}

local e
local f
local g = false

const function i()
return table.remove(c) or ae.CloneLogLabel()
	end

local j = true
	local k = false

const function l()
return am.CanvasPosition.Y >= am.AbsoluteCanvasSize.Y - am.AbsoluteWindowSize.Y - 1
	end

am:GetPropertyChangedSignal"CanvasPosition":Connect(function()
		j = l()
	end)

const function m()
		if k then
			return
		end

k = true
		ac.Heartbeat:Once(function()
			k = false
			const n = math.max(0, b.AbsoluteContentSize.Y - am.AbsoluteWindowSize.Y)
			am.CanvasPosition = Vector2.new(am.CanvasPosition.X, n)
			j = true
		end)
	end

const function n()
return j or l()
	end

const function o()
		for p, q in d do
			q.Parent = nil
			table.insert(c, q)
		end
		table.clear(d)

if e then
			e.Parent = nil
			table.insert(c, e)
			e = nil

f = nil
			g = false
		end
	end

const function p()
		const q = ab.Notify
const r = table.create(#d)

for s, t in d do
			local u = string.gsub(t.Text, '<font color="#00ff00">', "")
			u = string.gsub(u, '<font color="#ffff00">', "")
			u = string.gsub(u, "</font>", "")
			r[s] = u
		end

if #r == 0 then
			q(af.t"Console", af.t"There is nothing to copy", { Type = "warning" })
			return
		end

const s, t = pcall(setclipboard, table.concat(r, "\n"))
		if s then
			q(af.t"Console", af.t"Console output copied", { Type = "success" })
		else
			q(af.t"Console", string.format("Ошибка копирования: %s", tostring(t)), { Type = "error" })
		end
	end

const function q(r, s)
		const t = n()
		local u = if #d == 0 then 1 else d[#d].LayoutOrder + 1

for v, w in r do
			const x = if #d == ag then table.remove(d, 1) else nil
			const y = x or i()

y.LayoutOrder = u
			u += 1

y.TextColor3 = s
			y.Text = w

if not x then y.Parent = am end
			table.insert(d, y)
		end

if e then
			e.LayoutOrder = u
		end

if t then
			m()
		end
	end

const function r(s, t, ...)
		const u = `[{os.date"%X"}] [{s}] `
		const v = al(...):split"\n"
v[1] = u .. v[1]
		q(v, t)
	end

const function s(...)

const t = select("#", ...)
		if t == 0 then return end

const u = `[{os.date"%X"}] [Таблица] `
		const v= {}

for w = 1, t do
			const x = select(w, ...)
			const y = tostring(if type(x) == "table" then ad.Serialize(x) else x)
			const z = y:split"\n"
z[1] = u .. z[1]

if #z >= ag then

table.move(z, #z - ag + 1, #z, 1, v)
			else
				const A = math.max(0, #v + #z - ag)
				const B = #v - A

if A > 0 then

table.move(v, A + 1, #v, 1)
				end

table.move(z, 1, #z, B + 1, v)
			end
		end

q(v, ak)
	end

const function t(u, ...)
		const v = al(...)
		if e and f == v then
			g = not u
			return
		end

if g and f then
			r("Инфо", ah, f)
		end

const w = e or i()
		if not e then
			w.LayoutOrder = if #d == 0 then 1 else d[#d].LayoutOrder + 1
			w.TextColor3 = ah
			e = w
		end

w.Text = v
		g = not u
		f = v

if not w.Parent then
			const x = n()
			w.Parent = am

if x then
				m()
			end
		end
	end

return {
		Clear = o,
		Copy = p,
		Log = function(...) r("Инфо", ah, ...) end,
		Warn = function(...) r("Предупр", ai, ...) end,
		Error = function(...) r("Ошибка", aj, ...) end,
		Table = s,
		Status = t,
	}
end
end a.a3=function()local ab=a.cache.a3 if not ab then ab={c=aa()}a.cache.a3=ab end return ab.c end end do local function aa()
const ab = a.ah()
const ac = a.a1()
const ad = a.a3()
const ae = a.E()

const af = a.a()
const ag = af.GuiService
const ah = 8

return function(ai, aj)
const ak = ac.CreateConsole()
	const al = ak.Main

const am = Vector2.new(450, aj.AbsoluteSize.Y)
	const b = ab(al, ae.t"Atlas Console", ai, am, Vector2.new(300, 200))

const c = ad(ak.Box, ak.Layout)
	ak.CopyButton.Activated:Connect(c.Copy)
	ak.ClearButton.Activated:Connect(c.Clear)

const function d()
		if al.Visible then
			al.Visible = false
		else
			const e = b.SetSize(b.GetExpandedSize().X, aj.AbsoluteSize.Y)
			const f = e.X

const g = ai.AbsoluteSize
			const i = aj.AbsolutePosition.X + aj.AbsoluteSize.X + ah
			const j = math.clamp(i, ah, math.max(ah, g.X - f - ah))

al.Position = UDim2.fromOffset(j, aj.AbsolutePosition.Y + ag:GetGuiInset().Y)
			al.Visible = true
		end
	end

const e= {
		Toggle = d,

Log = c.Log,
		Warn = c.Warn,
		Error = c.Error,
		Table = c.Table,
		Status = c.Status,
	}

al.Parent = ai
	return e
end
end a.a4=function()local ab=a.cache.a4 if not ab then ab={c=aa()}a.cache.a4=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.TweenService

const ae = a.I()
const af = ae.AddCorner
const ag = ae.AddPadding
const ah = ae.AddListLayout

const ai = 110
const aj = 68
const ak = 26

local al
local am

local b
local c

const function d()
	if al then
		return al:Clone()
	end

const e = (Instance.new"TextButton")
e.AutoButtonColor = false
	e.BackgroundColor3 = Color3.new(1, 1, 1)
	e.BackgroundTransparency = 0.96
	e.BorderSizePixel = 0
	e.Text = ""
	e.Size = UDim2.new(1, 0, 0, 26)
	af(e, 5)

const f = Instance.new"ImageLabel"
f.BackgroundTransparency = 1
	f.Position = UDim2.fromOffset(8, 7)
	f.Size = UDim2.fromOffset(12, 12)
	f.Parent = e

const g = Instance.new"TextLabel"
g.BackgroundTransparency = 1
	g.Font = Enum.Font.GothamBold
	g.TextColor3 = Color3.fromRGB(237, 237, 237)
	g.TextSize = 12
	g.TextScaled = true
	g.TextXAlignment = Enum.TextXAlignment.Left
	g.Position = UDim2.fromOffset(25, 0)
	g.Size = UDim2.new(1, -29, 1, 0)
	const i = Instance.new"UITextSizeConstraint"
i.MaxTextSize = 12
	i.MinTextSize = 7
	i.Parent = g
	g.Parent = e

al = e
	return e:Clone()
end

const function e()
	if am then
		return am:Clone()
	end

const f = (Instance.new"ScrollingFrame")
f.AutomaticCanvasSize = Enum.AutomaticSize.Y
	f.BackgroundTransparency = 1
	f.BorderSizePixel = 0
	f.CanvasSize = UDim2.new()
	f.ScrollBarThickness = 5
	f.ScrollBarImageTransparency = 1
	f.ScrollingDirection = Enum.ScrollingDirection.Y
	f.VerticalScrollBarInset = Enum.ScrollBarInset.None
	f.Position = UDim2.fromOffset(ai, aj)
	f.Size = UDim2.new(1, -ai, 1, -aj)
	ag(f, { Bottom = 8, Right = 6 })

const g = Instance.new"Frame"
g.BackgroundTransparency = 1
	g.BorderSizePixel = 0
	g.Size = UDim2.new(1, -4, 1, 0)
	ah(g, 6)
	g.Parent = f

am = f
	return f:Clone()
end

const function f()
if b then
		return b:Clone()
	end

const g = Instance.new"Frame"
g.BackgroundTransparency = 1
	g.BorderSizePixel = 0
	g.ClipsDescendants = true
	g.Position = UDim2.fromOffset(ai, aj)
	g.Size = UDim2.new(1, -ai - 6, 0, ak)
	g.Visible = false
	ah(g, 6).FillDirection = Enum.FillDirection.Horizontal

b = g
	return g:Clone()
end

const function g()
if c then
		return c:Clone()
	end

const i = Instance.new"TextButton"
i.AutoButtonColor = false
	i.AutomaticSize = Enum.AutomaticSize.X
	i.BackgroundColor3 = ae.FolderColor
	i.BorderSizePixel = 0
	i.Font = Enum.Font.GothamBold
	i.TextColor3 = Color3.fromRGB(237, 237, 237)
	i.TextSize = 12
	i.Size = UDim2.fromOffset(0, ak)
	af(i, 5)
	ae.AddStroke(i, Color3.fromRGB(45, 52, 70), 1)
	ag(i, { Left = 9, Right = 9 })

c = i
	return i:Clone()
end

const function i(j, k)

if not j.Parent then
		return
	end

ad:Create(j, ae.Tween16, {
		BackgroundTransparency = k,
	}):Play()
end

return function(j, k, l, m, n)
	const o = d()
	o.TextLabel.Text = k
	o.ImageLabel.Image = l or ""
	o.Parent = j.TabButtons

const p = j.Tabs
	const q = #p + 1

const r = if n then f() else nil
	const s = if r then aj + ak + 4 else aj

if r then
		r.Parent = j.Main
	end

const t= {}
	const u= {}
	const v= {}
	local w

const x = e()
	x.Position = UDim2.fromOffset(ai, s)
	x.Size = UDim2.new(1, -ai, 1, -s)
	x.Visible = false
	x.Parent = j.Main
	local y

if m then
		y = e()
		y.Visible = false
		y.Parent = j.Main
	end

o.MouseEnter:Connect(function()
		const z = ac.SelectedTab
		if not z or z.Index ~= q then
			i(o, 0.88)
		end
	end)

o.MouseLeave:Connect(function()
		const z = ac.SelectedTab
		if not z or z.Index ~= q then
			i(o, 0.96)
		end
	end)

const function z(A)
		if not y then
			return
		end

const B = A == true
		const C = ai / 2
		x.Size = if B
			then UDim2.new(0.5, -C, 1, -s)
			else UDim2.new(1, -ai, 1, -s)

y.Position = UDim2.new(0.5, C, 0, s)
		y.Size = UDim2.new(0.5, -C, 1, -s)
		y.Visible = x.Visible and B

for D, E in t do
			E.SetLayout(B)
		end
	end

const function A(B)

if w == B then return end
		w = B

for C, D in v do
			const E = B == D
			D.Button.BackgroundColor3 = if E then ae.ObjectLightColor else ae.FolderColor
			D.Button.BackgroundTransparency = 0

for F, G in D.Folders do
				G.SetFiltered(not E)
			end
		end

x.CanvasPosition = Vector2.new()
		if y then
			y.CanvasPosition = Vector2.new()
		end
	end

const function B()
		for C, D in v do
			if D.Button.Visible then
				A(D)
				return
			end
		end

A(nil)
	end

const function C(D, E)
		const F = g()
		F.Text = D
		F.Parent = r

const G= { Button = F, Folders = E }
		table.insert(v, G)

F.MouseEnter:Connect(function()
			if w ~= G then
				ad:Create(F, ae.Tween16, {
					BackgroundColor3 = ae.ObjectLightColor,
					BackgroundTransparency = 0.3,
				}):Play()
			end
		end)

F.MouseLeave:Connect(function()
			if w ~= G then
				ad:Create(F, ae.Tween16, {
					BackgroundColor3 = ae.FolderColor,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)

const function H()
			local I = false
			for J, K in E do
				if not K.IsHidden() then
					I = true
					break
				end
			end

F.Visible = I
			if (not I and w == G) or (I and not w) then
				B()
			end
		end

for I, J in E do
			u[J] = G
			J.SetFiltered(true)
			J.OnAvailabilityChanged(H)
		end
		H()

F.Activated:Connect(function()
			A(G)
		end)
	end

const function D(E)
		const F = u[E]

if F and not E.IsHidden() then
			A(F)
		end
	end

const function E(F)
		if r then
			r.Visible = F
		end

if y then
			y.Visible = F and ac.Desktop == true
		end

x.Visible = F
		i(o, if F then 0.82 else 0.96)
	end

const function F()
		const G = ac.SelectedTab
		z(ac.Desktop)

if G then
			if G.Index ~= q then
				const H = p[G.Index]

if H then
					H.SetVisible(false)
				end
			end

G.Name = k
			G.Index = q
		else
			ac.SelectedTab = {
				Name = k,
				Index = q,
			}
		end

E(true)
	end

if #p == 1 then F() end
	o.Activated:Connect(F)

const G= {
		Folders = t,
		Button = o,
		Left = x,
		Right = y,

AddNavGroup = C,
		SelectGroup = D,

SetVisible = E,
		SetLayout = z,
		Select = F,
	}

z(ac.Desktop)
	table.insert(p, G)
	return G
end
end a.a5=function()local ab=a.cache.a5 if not ab then ab={c=aa()}a.cache.a5=ab end return ab.c end end do local function aa()
const ab = a.I()
const ac = ab.AddCorner
const ad = ab.AddPadding
const ae = a.E()
local af

const function ag(ah)
	const ai = Instance.new"TextBox"
ai.BackgroundColor3 = ab.ObjectColor
	ai.BorderSizePixel = 0
	ai.ClearTextOnFocus = false
	ai.Font = Enum.Font.GothamMedium
	ai.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
	ai.PlaceholderText = ae.t"Search..."
ai.TextColor3 = Color3.fromRGB(200, 200, 200)
	ai.TextSize = 13
	ai.TextXAlignment = Enum.TextXAlignment.Left
	ai.Size = UDim2.new(1, -15, 0, 34)
	ac(ai, 4)
	ad(ai, { Left = 7 })
	ai.Parent = ah

const aj = Instance.new"TextLabel"
aj.BackgroundTransparency = 1
	aj.Font = Enum.Font.GothamMedium
	aj.TextColor3 = Color3.fromRGB(200, 200, 200)
	aj.TextSize = 13
	aj.TextXAlignment = Enum.TextXAlignment.Left
	aj.Text = ae.t"Search settings by name or section."
aj.Size = UDim2.new(1, -15, 0, 18)
	aj.Parent = ah

return {
		TextBox = ai,
		TextLabel = aj,
	}
end

const function ah()
	if not af then
		const ai = Instance.new"TextButton"
ai.AutoButtonColor = false
		ai.BackgroundColor3 = ab.FolderColor
		ai.BackgroundTransparency = 0
		ai.BorderSizePixel = 0
		ai.Text = ""
		ai.Size = UDim2.new(1, -15, 0, 48)
		ac(ai, 4)

const aj = Instance.new"UIStroke"
aj.Name = "SelectionOutline"
		aj.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		aj.Thickness = 2
		aj.Enabled = false
		aj.Parent = ai

const ak = Instance.new"TextLabel"
ak.Name = "Title"
		ak.BackgroundTransparency = 1
		ak.Font = Enum.Font.GothamMedium
		ak.TextColor3 = Color3.fromRGB(200, 200, 200)
		ak.TextSize = 15
		ak.TextTruncate = Enum.TextTruncate.AtEnd
		ak.TextXAlignment = Enum.TextXAlignment.Left
		ak.Position = UDim2.fromOffset(10, 5)
		ak.Size = UDim2.new(1, -190, 0, 18)
		ak.Parent = ai

const al = Instance.new"TextLabel"
al.Name = "Path"
		al.BackgroundTransparency = 1
		al.Font = Enum.Font.Gotham
		al.TextColor3 = Color3.fromRGB(165, 165, 165)
		al.TextTransparency = 0.1
		al.TextSize = 13
		al.TextTruncate = Enum.TextTruncate.AtEnd
		al.TextXAlignment = Enum.TextXAlignment.Left
		al.Position = UDim2.fromOffset(10, 25)
		al.Size = UDim2.new(1, -190, 0, 16)
		al.Parent = ai

const am = Instance.new"TextLabel"
am.Name = "Value"
		am.BackgroundColor3 = ab.ObjectLightColor
		am.BorderSizePixel = 0
		am.Font = Enum.Font.GothamMedium
		am.TextColor3 = Color3.fromRGB(200, 200, 200)
		am.TextSize = 14
		am.TextTruncate = Enum.TextTruncate.AtEnd
		am.Position = UDim2.new(1, -182, 0.25, 0)
		am.Size = UDim2.new(0, 146, 0.5, 0)
		ac(am, 4)
		am.Parent = ai

const b = Instance.new"TextButton"
b.Name = "Back"
		b.AutoButtonColor = false
		b.BackgroundTransparency = 1
		b.Text = ""
		b.Position = UDim2.new(1, -26, 0.5, -8)
		b.Size = UDim2.fromOffset(16, 16)
		b.Parent = ai

for c = 1, 2 do
			const d = Instance.new"Frame"
d.Name = "Stroke"
			d.AnchorPoint = Vector2.new(0.5, 0.5)
			d.BackgroundColor3 = Color3.fromRGB(165, 170, 178)
			d.BorderSizePixel = 0
			d.Rotation = if c == 1 then 231 else 129
			d.Position = UDim2.fromOffset(8, if c == 1 then 6 else 10)
			d.Size = UDim2.fromOffset(6, 1)
			d.Parent = b
		end

af = ai
	end

return (af

):Clone()
end

return {
	CreateContents = ag,
	CloneResult = ah,
}
end a.a6=function()local ab=a.cache.a6 if not ab then ab={c=aa()}a.cache.a6=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.h().Values

const ae = a.a()
.UserInputService
const af = a.e()

const ag = a.a5()
const ah = a.ar()

const ai = a.I()
const aj = a.a6()
const ak = a.E()

const al = 50

const function am()
const b = ac.SelectedTab
	return b ~= nil and b.Name == "Search"
end

return function(b)
const c = ag(b, "Search")
	c.Button:Destroy()

const d = c.Left
	const e = ah(c, ak.t"Search Results", d.Frame, nil, { Enabled = true })

const f = e.Box
	const g = aj.CreateContents(f)
	const i = g.TextLabel
	const j = g.TextBox

const k= {}
	const l= {}
	local m= {}

local n
local o, p = "", 0
	local q = 0

const function r(s)
		const t = p
		p = s

if t ~= 0 then
			k[t].SelectionOutline.Enabled = false
		end

if s ~= 0 then
			const u = k[s]
			u.SelectionOutline.Color = ai.MainColor()
			u.SelectionOutline.Enabled = true

const v = d.AbsoluteWindowSize.Y
			const w = u.AbsolutePosition.Y - d.AbsolutePosition.Y
			const x = w + u.AbsoluteSize.Y

if w < 0 or x > v then
				const y = if w < 0 or u.AbsoluteSize.Y >= v then w else x - v
				const z = math.max(0, d.AbsoluteCanvasSize.Y - v)

const A = d.CanvasPosition
				d.CanvasPosition = Vector2.new(A.X, math.clamp(A.Y + y, 0, z))
			end
		end
	end

const function s(t)
		const u = l[t]
		if u and u.IsAvailable() then
			j:ReleaseFocus()
			u.NavigateTo()
		end
	end

const function t()
		r(0)
		d.CanvasPosition = Vector2.new()

const u = q
		q = 0

if o == "" then
			i.Text = ak.t"Search settings by name or section"
else
			local v = 0
			for w, x in m do
				if not x.IsAvailable() or not x.SearchText:find(o, 1, true) then
					continue
				end

v += 1
				if v > al then
					continue
				end

q = v
				const y = q
				local z = k[y]

if not z then
					const A = aj.CloneResult()
					z = A

A.LayoutOrder = y + 2
					A.Parent = f
					k[y] = A

const function B()
						s(y)
					end

A.Activated:Connect(B)
					A.Back.Activated:Connect(B)

A.MouseEnter:Connect(function()
						A.BackgroundTransparency = 0.4
					end)
					A.MouseLeave:Connect(function()
						A.BackgroundTransparency = 0
					end)
				end

if l[y] ~= x then
					l[y] = x
					z.Visible = true
					z.Path.Text = x.Path
					z.Title.Text = x.Title
				end

const A = x.ID
				const B = if A then ad[A] else nil

if B == nil then
					z.Value.Text = ak.kind(x.Kind)
				elseif type(B) == "boolean" then
					z.Value.Text = if B then ak.t"On"else ak.t"Off"
elseif type(B) == "table" then
					const C = {}
					for D, E in B do
						if E then
							table.insert(C, ak.option(D))
						end
					end

table.sort(C)
					z.Value.Text = if #C > 0 then table.concat(C, ", ") else ak.t"None"
elseif type(B) == "string" then
					z.Value.Text = ak.option(B)
				else
					z.Value.Text = tostring(B)
				end
			end

i.Text = if q == 0
				then ak.t"No matching pages or settings"
elseif v > q then string.format("Показано %d из %d результатов", q, v)
				else string.format("Найдено результатов: %d", v)
		end

for v = q + 1, u do
			k[v].Visible = false
			l[v] = nil
		end
	end

const function u()
		j:ReleaseFocus()
		if am() and n then
			const v = n
			n = nil
			v.Select()
		end
	end

j.FocusLost:Connect(function(v)
		const w = if p == 0 then 1 else p
		r(0)

if v and am() then
			s(w)
		end
	end)

af.Add("search_navigation", ae.InputBegan:Connect(function(v)
		if v.KeyCode == Enum.KeyCode.Tab and am() and j:IsFocused() then
			const w = q

if w > 0 then
				const x = ae:IsKeyDown(Enum.KeyCode.LeftShift)
					or ae:IsKeyDown(Enum.KeyCode.RightShift)

if x then
					r(if p <= 1 then w else p - 1)
				else
					r(p % w + 1)
				end
			end
		end
	end))

j:GetPropertyChangedSignal"Text":Connect(function()
		const v = j.Text
		const w, x = v:gsub("\t", "")

if x > 0 then
			const y = j.CursorPosition
			j.Text = w

if y > 0 then
local z, A =v:sub(1, y - 1):gsub("\t", "")
				j.CursorPosition = y - A
			end
		end

const y = string.lower(w:match"^%s*(.-)%s*$"or "")
		if y ~= o then
			o = y
			t()
		end
	end)

const function v()
		if am() then
			u()
		else
			const w = ac.SelectedTab
			n = if w then b.Tabs[w.Index] else nil
			c.Select()

j.Text = ""
			j:CaptureFocus()
		end
	end

const function w(x)
		m = x
		t()
	end

return {
		TextBox = j,
		IsOpen = am,
		Close = u,

Toggle = v,
		SetItems = w,
	}
end
end a.a7=function()local ab=a.cache.a7 if not ab then ab={c=aa()}a.cache.a7=ab end return ab.c end end do local function aa()
const ab = a.a()
.TweenService
const ac = a.I()

return function(ad)
	const ae = Instance.new"UIStroke"	ae.Name = "SearchHighlight"
	ae.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ae.Color = ac.MainColor()
	ae.Thickness = 3
	ae.Parent = ad

task.delay(0.9, function()
		if not ae.Parent then
			return
		end

const af = ab:Create(ae, ac.Tween16, {
			Transparency = 1,
		})

af.Completed:Once(function() ae:Destroy() end)
		af:Play()
	end)
end
end a.a8=function()local ab=a.cache.a8 if not ab then ab={c=aa()}a.cache.a8=ab end return ab.c end end do local function aa()
local ab

return function(ac, ad)
	if not ab then
		const ae = Instance.new"Frame"
ab = ae

ae.BackgroundTransparency = 1
		ae.Size = UDim2.new(1, 0, 0, 20)
	end

const ae = ab:Clone()
	if ad then
		ae.Size = UDim2.new(1, 0, 0, ad)
	end

ae.Parent = ac
	return ae
end
end a.a9=function()local ab=a.cache.a9 if not ab then ab={c=aa()}a.cache.a9=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.an()
const ae = a.I()
const af = a.E()
const ag = ae.AddCorner
local ah

const function ai()
	if not ah then
		const aj = Instance.new"Frame"
ah = aj

aj.BackgroundColor3 = ae.ObjectColor
		aj.BorderSizePixel = 0
		aj.Size = UDim2.new(1, -15, 0, 26)
		ag(aj, 5)
		ae.AddStroke(aj, Color3.fromRGB(52, 60, 80), 1)

const ak = Instance.new"TextBox"
ak.BackgroundTransparency = 1
		ak.ClearTextOnFocus = false
		ak.Font = Enum.Font.GothamBold
		ak.MultiLine = false
		ak.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
		ak.TextColor3 = Color3.fromRGB(200, 200, 200)
		ak.TextSize = 13
		ak.TextXAlignment = Enum.TextXAlignment.Left
		ak.Text = ""
		ak.Position = UDim2.fromOffset(10, 0)
		ak.Size = UDim2.new(1, -10, 1, 0)
		ak.Parent = aj
	end

return (ah

):Clone()
end

return function(
	aj,
	ak,
	al,
	am,
	b,
	c
)
	const d = ai()
	const e = d.TextBox

const f = if c then c.Width else nil
	const g = if c then c.Number else nil
	const i = if c then c.Clear else nil

if f then
		d.Size = UDim2.fromOffset(f, 26)
	end

local j = if am == nil then "" else tostring(am)
	const k = af.t(ak)

const function l(m)
		e.Text = if m then j elseif j == "" then k else `{k}: {j}`
	end

l(false)
	e.Focused:Connect(function() l(true) end)

e.FocusLost:Connect(function()
		const m = if g then tonumber(e.Text) else e.Text
		if m then
			j = tostring(m)
			if b then
				b(al, m)
			end
		end

if i then j = "" end
		l(false)
	end)

ac.BindUpdate(d, al, function(m)
		if i then
			return
		end

if m == nil then
			j = ""
		elseif g then
			const n = tonumber(m)
			j = if n then tostring(n) else ""
		else
			j = tostring(m)
		end

l(e:IsFocused())
	end)

local m = d
	if c and c.Indent then
		m = Instance.new"Frame"
m.BackgroundTransparency = 1
		m.Size = if f then UDim2.fromOffset(f + 22, 26) else d.Size

const n = Instance.new"ImageLabel"
n.BackgroundTransparency = 1
		n.Image = ae.IndentIcon
		n.Position = UDim2.fromOffset(5, 7)
		n.Size = UDim2.fromOffset(12, 12)
		n.Parent = m

d.Position = UDim2.fromOffset(22, 0)
		d.Size = UDim2.new(1, -22, 1, 0)
		d.Parent = m
	end

ad.Bind(m, c and c.ShowIf)
	m.Parent = aj
	return m
end
end a.ba=function()local ab=a.cache.ba if not ab then ab={c=aa()}a.cache.ba=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.a()
const ae = ad.TextService
const af = ad.TweenService

const ag = a.am()
const ah = a.an()
const ai = a.I()
const aj = a.E()
const ak = ai.AddCorner

const al = "rbxassetid://266543268"
local am

return function(b, c, d, e)
	if not am then
		const f = Instance.new"TextButton"
am = f

f.AutoButtonColor = false
		f.BorderSizePixel = 0
		f.ClipsDescendants = true
		f.Font = Enum.Font.GothamBold
		f.TextColor3 = Color3.new(1, 1, 1)
		f.TextSize = 13
		f.Size = UDim2.fromOffset(91, 26)
		ak(f, 5)
		ai.AddStroke(f, Color3.fromRGB(90, 105, 135), 1)
	end

const f = am:Clone()
	ai.BindMainColor(f)
	f.Text = aj.t(c)

const g = if e then e.Confirm else nil
	const i = if g then ag(c, g) else nil

const j = ae:GetTextSize(f.Text, 13, Enum.Font.GothamBold, Vector2.new(300, 0)).X + 22
	f.Size = UDim2.fromOffset(j, 26)

f.Activated:Connect(function()
		const k = Instance.new"ImageLabel"
k.BackgroundTransparency = 1
		k.ImageTransparency = 0.5
		k.Image = al
		k.Parent = f

const l = ad.UserInputService:GetMouseLocation()
		k.Position = UDim2.fromOffset(l.X - k.AbsolutePosition.X, l.Y - k.AbsolutePosition.Y)

const m = f.AbsoluteSize.X * 1.5
		const n = af:Create(k, ai.Tween16, {
			Size = UDim2.fromOffset(m, m),
			Position = UDim2.new(0.5, -m / 2, 0.5, -m / 2),
			ImageTransparency = 1,
		})

n.Completed:Once(function() k:Destroy() end)
		n:Play()

if d and (not i or i()) then
			ac.RunAction(d)
		end
	end)

ah.Bind(f, e and e.ShowIf)
	f.Parent = b
	return f
end
end a.bb=function()local ab=a.cache.bb if not ab then ab={c=aa()}a.cache.bb=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()

const ad = a.a()
const ae = ad.GuiService

const af = a.ai()
const ag = a.bb()
const ah = a.aj()
const ai = a.aw()
const aj = a.a9()
const ak = a.ba()

const al = a.an()
const am = a.I()
const b = a.E()
const c = am.OriginalColor
local d

const function e(f)
return string.format("%d, %d, %d", math.round(f.R * 255), math.round(f.G * 255), math.round(f.B * 255))
end

const function f()
	if not d then
		const g = Instance.new"Frame"
d = g

g.BackgroundTransparency = 1
		g.BorderSizePixel = 0
		g.Size = UDim2.fromOffset(180, 180)

const i = Instance.new"UIDragDetector"
i.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		i.Parent = g

const j = Instance.new"ImageLabel"
j.BackgroundTransparency = 1
		j.Image = "rbxassetid://102199950536953"
		j.Size = UDim2.fromScale(1, 1)
		j.Parent = g

const k = Instance.new"ImageLabel"
k.AnchorPoint = Vector2.new(0.5, 0.5)
		k.BackgroundTransparency = 1
		k.Image = "rbxassetid://93079291196574"
		k.Size = UDim2.fromOffset(20, 20)
		k.Parent = j
	end

return (d

):Clone()
end

return function(
	g,
	i,
	j,
	k,
	l,
	m,
	n
)
	const o, p = pcall(Color3.fromHex, l)
	const q = if o then p else am.MainColor()

const r = ag(i, j)
	al.Bind(r, n and n.ShowIf)

local s
local t

local u = q
	local v, w, x = q:ToHSV()

const y = `colorpicker:{k}:brightness`
	const z = `colorpicker:{k}:hex`
	const A = `colorpicker:{k}:rgb`

r.Activated:Connect(function()
		if t then
			t:Destroy()
			t = nil

s = nil
			return
		end

const B = ah(g.Screen, g.Main, b.t"Color Picker")
		t = B.Instance

B.Box.TextBox:Destroy()
		aj(B.Box, 10)

B.Instance.Destroying:Once(function()
			t = nil
			s = nil
		end)

const C = ae:GetGuiInset()
		local D
local E

const F = f()
		const G = F.ImageLabel.ImageLabel
		F.Parent = B.Box

const H = ai(B.Box, "", y, 0, 1, x, function(H, I)
			if s then
				s(v, w, I, true)
			end
		end, { Step = 0.01, NoTextBox = true })

const I = ac.GetUpdateEvent(y)
		H.BackgroundColor3 = Color3.new(1, 1, 1)

for J, K in H:GetChildren() do
			if K:IsA"GuiObject"and K.Name ~= "Drag" then
				K.Visible = false
			end
		end

ak(B.Box, "Hex", z, "", function(J, K)
			if s and type(K) == "string" then
				const L, M = pcall(Color3.fromHex, K)

if L then
					const N, O, P = M:ToHSV()
					s(N, O, P, true)
				else
					D(`#{u:ToHex()}`)
				end
			end
		end)

ak(B.Box, "RGB", A, "", function(J, K)
			if s and type(K) == "string" then
				local L, M, N = K:match"^(%d+),%s*(%d+),%s*(%d+)$"
L, M, N = tonumber(L), tonumber(M), tonumber(N)

if L and M and N and L <= 255 and M <= 255 and N <= 255 then
					const O = Color3.fromRGB(L, M, N)
					const P, Q, R = O:ToHSV()
					s(P, Q, R, true)
				else
					E(e(u))
				end
			end
		end)

D = ac.GetUpdateEvent(z)
E = ac.GetUpdateEvent(A)

ac.Events[y] = nil
		ac.Events[z] = nil
		ac.Events[A] = nil

const J = Instance.new"ImageLabel"
J.AnchorPoint = Vector2.new(0.5, 0.5)
		J.BackgroundTransparency = 1
		J.Image = "rbxassetid://15702060640"
		J.Size = UDim2.fromOffset(20, 20)
		J.Parent = H

const K = Instance.new"UIGradient"
K.Parent = H

s = function(L, M, N, O)
			v, w, x = L, M, N
			const P = Color3.fromHSV(L, M, N)
			u = P

K.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(L, M, 1))
			J.Position = UDim2.fromScale(N, 0.5)

const Q = M / 2
			const R = L * 2 * math.pi - math.pi
			G.Position = UDim2.fromScale(0.5 + math.cos(R) * Q, 0.5 - math.sin(R) * Q)

if I then
				I(N)
			end

const S = `#{P:ToHex()}`
			D(S)
			E(e(P))

if O and m then
				m(k, S)
			end
		end

F.UIDragDetector.DragContinue:Connect(function(L)
			if s then
				const M = (L - C - F.AbsolutePosition) / F.AbsoluteSize - Vector2.new(0.5, 0.5)
				const N = M * Vector2.new(1, -1)

const O = (math.atan2(N.Y, N.X) + math.pi) / (2 * math.pi)
				const P = math.min(N.Magnitude * 2, 1)
				s(O, P, x, true)
			end
		end)

s(v, w, x)
		const L = af(B.Bar, "Reset", UDim2.new(1, -74, 0, 5))

L.Activated:Connect(function()
			if s then
				const M, N, O = c:ToHSV()
				s(M, N, O, true)
			end
		end)
	end)

ac.GetEvents(k).Update = function(B)
		if type(B) == "string" then
			const C, D = pcall(Color3.fromHex, B)

if C and D:ToHex() ~= u:ToHex() then
				u = D
				v, w, x = D:ToHSV()

if s then
					s(v, w, x)
				end
			end
		end
	end

return r
end
end a.bc=function()local ab=a.cache.bc if not ab then ab={c=aa()}a.cache.bc=ab end return ab.c end end do local function aa()a.b()

const ac = a.h()
const ad = a.I()
const ae = a.E()

const af = a.a8()
const ag = a.a5()
const ah = a.ar()
const ai = a.a9()
const aj = a.aC()
const ak = a.ao()
const al = a.ay()
const am = a.aw()
const b = a.ba()
const c = a.bb()
const d = a.bc()

const function e(f, g, i)
	ac.Set(f, g, i)
end

const function f(
	g,
	i,
	j,
	k,
	l,
	m,
	n,
	o
)
const function p()
return m.Visible and not o.IsHidden()
	end

const function q()
		n.Select()
		n.SelectGroup(o)
		o.SetOpen(true)

task.delay(0.12, function()
			local r = m.Parent
			while r and not r:IsA"ScrollingFrame"do
				r = r.Parent
			end

if not r or not r:IsA"ScrollingFrame"then
				return
			end

const s = m.AbsolutePosition.Y - r.AbsolutePosition.Y + r.CanvasPosition.Y - 12
			const t = math.max(0, r.AbsoluteCanvasSize.Y - r.AbsoluteWindowSize.Y)
			r.CanvasPosition = Vector2.new(0, math.clamp(s, 0, t))
			af(m)
		end)
	end

return {
		Title = g,
		Path = j,
		Kind = k,
		ID = l,
		SearchText = string.lower(`{g} {i} {l or ""}`),
		IsAvailable = p,
		NavigateTo = q,
	}
end

return function(g, i)
const j = {}

for k, l in i do
		local m = false
		local n = false
		const o = ae.t(l.Title)

const p= {}
		const q= {}

for r, s in l.Children do
			if s.Kind == "navbar" then
				m = true
				q[s] = {}

for t, u in s.Children do
					table.insert(p, {
						Data = u,
						Group = s,
					})
				end
			else
				table.insert(p, {
					Data = s,
				})
			end
		end

for r, s in p do
			const t = s.Data.Options
			if t and t.Right then
				n = true
				break
			end
		end

const r = ag(g, o, l.Icon, n, m)

for s, t in p do
			const u = t.Data
			const v = t.Group
			const w = ae.t(u.Title)
			const x = if v then ae.t(v.Title) else nil

const y = ah(
				r,
				w,
				r.Left.Frame,
				if r.Right then r.Right.Frame else nil,
				u.Options
			)

if v then
				table.insert(q[v], y)
			end

if not u.Children then
				continue
			end

const z = if v and x ~= w
				then `{o} / {x} / {w}`
				else `{o} / {w}`

for A, B in u.Children do
				local C
local D
const E = ae.t(B.Title)

if B.Kind == "label" then
					aj(y.Box, B.Text, B.ID, B.Options)
					continue
				elseif B.Kind == "space" then
					ai(y.Box, B.Height)
					continue
				elseif B.Kind == "button" then
					C = c(y.Box, E, B.ID, B.Options)
					D = "Button"
				elseif B.Kind == "switch" then
					const F = ac.Values[B.ID]
					const G = if type(F) == "boolean" then F else B.Default

C = ak(y.Box, E, B.ID, G, e, B.Options)
					D = "Switch"
				elseif B.Kind == "dropdown" then
					const F = ac.Values[B.ID]
					const G = if F ~= nil then F else B.Default

const H = B.Options
					const I = if H and H.Clear then ac.RunAction else e

local J
J = al(
						y.Box,
						E,
						B.ID,
						B.Values,
						G,
						I,
						H,
						function(K)
							y.SetChildHeight(J, K)
						end
					)

C = J
					D = "Dropdown"
				elseif B.Kind == "slider" then
					D = "Slider"
					const F = ac.Values[B.ID]

const G = if type(F) == "number"
							and F <= B.Max
							and F >= B.Min
						then F
						else (B.Default or B.Min)

C = am(
						y.Box,
						E,
						B.ID,
						B.Min,
						B.Max,
						G,
						e,
						B.Options
					)
				elseif B.Kind == "textbox" then
					const F = ac.Values[B.ID]
					const G = if F ~= nil then F else B.Default
					const H = B.Options

const I= if H and H.Clear
						then ac.RunAction
						else e

C = b(y.Box, E, B.ID, G, I, H)
					D = "TextBox"
				elseif B.Kind == "colorpicker" then
					const F = ac.Values[B.ID]

const G = if type(F) ~= "string"
						then (B.Default or `#{ad.OriginalColor:ToHex()}`)
						else F

C = d(g, y.Box, E, B.ID, G, e, B.Options)
					D = "ColorPicker"
				else
					warn(`Unknown item kind: {B.Kind}`)
					continue
				end

table.insert(
					j,
					f(E, B.Title, z, D, B.ID, C, r, y)
				)
			end
		end

for s, t in l.Children do
			if t.Kind == "navbar" then
				r.AddNavGroup(ae.t(t.Title), q[t])
			end
		end
	end

return j
end
end a.bd=function()local ab=a.cache.bd if not ab then ab={c=aa()}a.cache.bd=ab end return ab.c end end do local function aa()
const ab = a.h()local _=
ab.State
const ad = a.f()
const ae = a.a()
const af = a.L()
const ag = a.d()
const ah = a.y().Items
const ai = a.aZ()
a.E()

const ak = ae.LocalPlayer
local _=ae.RunService

local am = os.clock()
local b = workspace:GetServerTimeNow()
local c = 0
local d = 0
local e = 0
local f = 0
local g
local i
local j
local k

const function l()
const m, n = pcall(function()
		return ak.CoreStats.Honey.Value
	end)
	return if m and type(n) == "number" then n else 0
end

const function m()
	const n, o = pcall(function()
		const n = ag.Cache()
		return n and n.PlayerActiveTimes
	end)
	return if n and type(o) == "table" then o else nil
end

const function n()
const o, p = pcall(function()
		const o = workspace:FindFirstChild"ServerTime"
if o and o:IsA"ValueBase"then
			const p = tonumber(o.Value)
			if p then
				const q = workspace:GetServerTimeNow()
				const r = q - p
				if r >= 0 and r < 6048E2 then
					return r
				end
			end
		end
		return nil
	end)
	if o and type(p) == "number" then
		return p
	end
	return math.max(0, workspace:GetServerTimeNow() - b)
end

const function o()
	const p = m()
	if p then
		const q = p.Snowflake
		if type(q) == "number" then
			if g and q ~= g then
				d += 1
			end
			g = q
		end

const r = p.Stinger
		if type(r) == "number" then
			if i and r ~= i then
				e += 1
			end
			i = r
		end
	end

const q = ah.RuneEvent
	if q and type(q) == "table" then
		const r = q.StartedAt
		if q ~= j or r ~= k then
			j = q
			k = r
			const s = type(q.Action) == "string" and q.Action or ""
			const t = type(q.Name) == "string" and q.Name or ""
			if
				s == "Activated"
				or string.find(string.lower(t), "activated", 1, true)
				or s == "Press"
			then
				f += 1
			end
		end
	end
end

const function p()
const q = os.clock()
	const r = math.max(0, q - am)
	const s = math.max(0, l() - c)
	const t = if r > 1 then s / (r / 3600) else 0

return {
		Uptime = r,
		ServerUptime = n(),
		SessionHoney = s,
		HoneyPerHour = t,
		Snowflakes = d,
		Stingers = e,
		RuneShards = f,
	}
end

const function q(r, s)
	const t = ab.GetUpdateEvent(r)
	if t then
		pcall(t, s)
	end
end

const function r(s)
	q("uptime", `Аптайм: {ai.FormatTime(s.Uptime)}`)
	q("server_uptime", `Аптайм сервера: {ai.FormatTime(s.ServerUptime)}`)
	q("session_honey", `Мёд за сессию: {ai.FormatNum(s.SessionHoney)}`)
	q("honey_per_hour", `Мёд в час: {ai.FormatNum(s.HoneyPerHour)}`)
	q("snowflakes_count", `Снежинки: {s.Snowflakes}`)
	q("stingers_count", `Жала: {s.Stingers}`)
	q("rune_shards_count", `Осколки рун: {s.RuneShards}`)
end

const function s()
	am = os.clock()
	b = workspace:GetServerTimeNow()
	c = l()
	d = 0
	e = 0
	f = 0

const t = m()
	if t then
		if type(t.Snowflake) == "number" then
			g = t.Snowflake
		end
		if type(t.Stinger) == "number" then
			i = t.Stinger
		end
	end
	j = nil
	k = nil

const u = p()
	;(ad ).Stats = u
	r(u)

const v = ad.Notify
	if v then
		pcall(v, "Статистика", "Счётчики сессии сброшены", { Type = "success" })
	end
end

const function t()
	c = l()
	const u = m()
	if u then
		if type(u.Snowflake) == "number" then
			g = u.Snowflake
		end
		if type(u.Stinger) == "number" then
			i = u.Stinger
		end
	end

ab.OnChange("reset_stats", function()
		s()
	end)

const v = p()
	;(ad ).Stats = v
	r(v)

af.Add("stats", function()
		while ad.Active do
			const w, x = pcall(function()
				o()
				const w = p()
				;(ad ).Stats = w
				r(w)
			end)
			if not w then
				warn(`[Atlas 1.3 RU] stats: {x}`)
			end
			task.wait(0.25)
		end
	end)
end

return {
	Start = t,
	Reset = s,
	Snapshot = p,
}
end a.be=function()local ab=a.cache.be if not ab then ab={c=aa()}a.cache.be=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.a()
const af = a.L()
const ag = a.aa()
const ah = a.E()
const ai = a.aZ()

const aj = ae.HttpService
const ak = ae.LocalPlayer

const al= {}

const function am()
return ac.extras_webhook_enabled == true
end

const function b()
const c = ac.extras_webhook_url
	if type(c) == "string" then
		const d = string.match(c, "^%s*(.-)%s*$")
		if d and d ~= "" and (string.find(d, "discord.com/api/webhooks", 1, true) or string.find(d, "discordapp.com/api/webhooks", 1, true)) then
			return d
		end
	end
	return nil
end

const function c()
const d = (ad ).Stats
	const e = {}

if type(d) == "table" then
		table.insert(e, `Аптайм: {ai.FormatTime(d.Uptime or 0)}`)
		table.insert(e, `Мёд за сессию: {ai.FormatNum(d.SessionHoney or 0)}`)
		table.insert(e, `Мёд в час: {ai.FormatNum(d.HoneyPerHour or 0)}`)
		table.insert(e, `Снежинки: {d.Snowflakes or 0}`)
		table.insert(e, `Жала: {d.Stingers or 0}`)
		table.insert(e, `Осколки рун: {d.RuneShards or 0}`)
	end

table.insert(e, `Поле: {ad.FarmingFieldName or ad.FieldName or "—"}`)

const f, g = pcall(function()
		const f = ak.CoreStats
		const g = f.Capacity.Value
		if g > 0 then
			return `{math.floor(f.Pollen.Value / g * 100)}%`
		end
		return "—"
	end)
	table.insert(e, `Рюкзак: {if f then g else "—"}`)

return table.concat(e, "\n")
end

const function d(e, f, g)
const i = b()
	if not i then
		return false, "URL вебхука не указан или неверный"
	end

const j = {
		username = "Atlas 1.3 RU",
		embeds = {
			{
				title = ah.t(e),
				description = f,
				color = g or 0x46B9FF,
				timestamp = os.date"!%Y-%m-%dT%H:%M:%SZ",
			},
		},
	}

const k, l = pcall(function()
		return aj:JSONEncode(j)
	end)
	if not k then
		return false, "Не удалось собрать JSON"
	end

const m = ag.Req({
		Url = i,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = l,
	}, "Webhook")

if m ~= nil then
		return true, nil
	end

const n, o = pcall(function()
		const n = request or http_request
		return n{
			Url = i,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = l,
		}
end)

if n and o and o.Success and (o.StatusCode == 200 or o.StatusCode == 204) then
		return true, nil
	end

return false, "Discord не принял сообщение"
end

const function e(f, g)
	const i = ad.Notify
	if not i then
		return
	end
	pcall(i, "Discord Webhook", g or (if f then "Отправлено" else "Ошибка отправки"), {
		Type = if f then "success" else "error",
	})
end

const function f(g, i, j)
	if not am() or ac.extras_webhook_events ~= true then
		return
	end
	if not b() then
		return
	end
	task.spawn(function()
		pcall(d, g, i, j)
	end)
end

const function g(i, j)
	if j then
		al[i] = os.clock() + i * 60
	else
		al[i] = nil
	end
end

const function i()
	const j = {
		{ id = "extras_webhook_15", interval = 15 },
		{ id = "extras_webhook_30", interval = 30 },
		{ id = "extras_webhook_60", interval = 60 },
	}

for k, l in j do
		const m = ac[l.id] == true
		g(l.interval, m)

ab.Subscribe(l.id, function(n)
			g(l.interval, n == true)
		end)
	end

ab.OnChange("extras_webhook_test", function()
		task.spawn(function()
			const k, l = d("Atlas 1.3 RU — тест", c())
			e(k, if k then "Тестовое сообщение отправлено" else l)
		end)
	end)

ab.Subscribe("extras_webhook_enabled", function(k)
		if k ~= true then
			for l in al do
				al[l] = nil
			end
		end
	end)

af.Add("extras_webhook", function()
		while ad.Active do
			const k, l = pcall(function()
				if not am() or not b() then
					return
				end

const k = os.clock()
				for l, m in al do
					if m and k >= m then
						al[l] = k + l * 60
						task.spawn(function()
							const n, o = d(`Отчёт за {l} мин`, c())
							if not n and o then
								warn(`[Atlas 1.3 RU] webhook: {o}`)
							end
						end)
					end
				end
			end)
			if not k then
				warn(`[Atlas 1.3 RU] webhook loop: {l}`)
			end
			task.wait(1)
		end
	end)
end

return {
	Start = i,
	Send = d,
	Event = f,
}
end a.bf=function()local ab=a.cache.bf if not ab then ab={c=aa()}a.cache.bf=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = a.f()

const function ad(ae, af)
	if ab.Defaults[ae] == nil then
		return
	end
	pcall(function()
		ab.Set(ae, af)
	end)
end

const function ae(af)
	for ag, ah in af do
		ad(ag, ah)
	end
end

const af= {
	safe = {
		autofarm = true,
		safety_humanizer = true,
		safety_safe_tween = true,
		safety_autobreak = true,
		safety_admin_watch = true,
		extras_antistuck = true,
		extras_autoreconnect = true,
		hide_3d_rendering = false,
	},
	max = {
		autofarm = true,
		safety_humanizer = true,
		safety_safe_tween = true,
		safety_fps_boost = true,
		safety_fps_particles = true,
		safety_fps_trails = true,
		safety_fps_decals = true,
		safety_fps_shadows = true,
		safety_fps_glints = true,
		extras_consumables_enabled = true,
		extras_consumables_snowflake = true,
		extras_consumables_stinger = true,
		extras_consumables_gumdrops = true,
		extras_boosters_enabled = true,
		extras_rare_hunter = true,
		extras_antistuck = true,
		hide_tokens = true,
		hide_duped_tokens = true,
	},
	beesmas = {
		autofarm = true,
		safety_humanizer = true,
		safety_safe_tween = true,
		beesmas_snowflakes = true,
		beesmas_snowflakes_priority = true,
		beesmas_anomalies = true,
		beesmas_anomaly_bamboo = true,
		beesmas_anomaly_bramble = true,
		beesmas_anomaly_beams = true,
		beesmas_runes = true,
		beesmas_objects = true,
		beesmas_obj_feast = true,
		beesmas_obj_candles = true,
		beesmas_obj_gingerbread = true,
		beesmas_obj_samovar = true,
		beesmas_obj_wreath = true,
		beesmas_obj_stockings = true,
		beesmas_obj_snow_machine = true,
		beesmas_obj_lights = true,
		beesmas_obj_lid_art = true,
		beesmas_obj_snowbear = true,
		extras_consumables_enabled = true,
		extras_consumables_snowflake = true,
	},
	afk = {
		autofarm = true,
		safety_autobreak = true,
		safety_admin_watch = true,
		safety_admin_action = "Pause",
		safety_fps_boost = true,
		hide_3d_rendering = true,
		extras_antistuck = true,
		extras_autoreconnect = true,
	},
}

const ag= {
	safe = "Безопасный",
	max = "Максимальный фарм",
	beesmas = "Beesmas 2026",
	afk = "AFK",
}

const function ah(ai)
	const aj = af[ai]
	if not aj then
		return
	end

ae(aj)

const ak = ac.Notify
	if ak then
		pcall(ak, "Пресет", `Применён пресет: {ag[ai] or ai}`, { Type = "success" })
	end
end

ab.OnChange("extras_preset_safe", function()
	ah"safe"
end)
ab.OnChange("extras_preset_max", function()
	ah"max"
end)
ab.OnChange("extras_preset_beesmas", function()
	ah"beesmas"
end)
ab.OnChange("extras_preset_afk", function()
	ah"afk"
end)

return {
	Apply = ah,
	Presets = af,
}
end a.bg=function()local ab=a.cache.bg if not ab then ab={c=aa()}a.cache.bg=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.L()

const af = a.d()
const ag = af.Cache
const ah = af.GetBuffInfo

const ai= {}

const function aj(ak, al, am)
const b = ag().PlayerActiveTimes
	const c = b[ak]
	const d = if type(c) == "number" then al - c else math.huge
	const e = ai[ak]
	const f = if e then os.clock() - e else math.huge
	return d >= am and f >= am
end

const function ak(al)
	pcall(function()
		af.Event.PlayerActivesCommand{ Name = al }
end)
	ai[al] = os.clock()
	const am = ad.Console
	if am then
		pcall(am.Log, "Использовано:", al)
	end
end

const function al(am)
	if ac.extras_consumables_enabled ~= true then
		return
	end

if ac.extras_consumables_snowflake == true then
		if ah"Cool Breeze"== nil and aj("Snowflake", am, 170) then
			ak"Snowflake"
end
	end

if ac.extras_consumables_stinger == true then
		if aj("Stinger", am, 29) then
			ak"Stinger"
end
	end

if ac.extras_consumables_gumdrops == true then
		if ah"Unlimited Gumdrops"== nil and aj("Gumdrops", am, 2.5) then
			ak"Gumdrops"
end
	end
end

const function am()
	if ac.extras_boosters_enabled ~= true then
		return
	end

const b = tonumber(ac.extras_boosters_interval) or 30
	const c = math.clamp(b, 5, 120)
	const d = os.clock()

const function e(f)
const g = ai[f]
		return not g or d - g >= c
	end

const f = ac.extras_boosters_field
	const g = if type(f) == "string" and f ~= "" and f ~= "None" then f else nil

if ac.extras_boosters_dice == true and e"__dice"then
		ai.__dice= d
		pcall(function()
			if g then
				af.Event.PlayerActivesCommand{ Name = "Field Dice", Field = g }
else
				af.Event.PlayerActivesCommand{ Name = "Field Dice" }
end
		end)
	end

if ac.extras_boosters_glitter == true and e"__glitter"then
		ai.__glitter= d
		pcall(function()
			if g then
				af.Event.PlayerActivesCommand{ Name = "Glitter", Field = g }
else
				af.Event.PlayerActivesCommand{ Name = "Glitter" }
end
		end)
	end
end

const function b()
	ae.Add("extras_consumables", function()
		while ad.Active do
			const c, d = pcall(function()
				const c = workspace:GetServerTimeNow()
				al(c)
				am()
			end)
			if not c then
				warn(`[Atlas 1.3 RU] consumables: {d}`)
			end
			task.wait(0.5)
		end
	end)
end

return {
	Start = b,
}
end a.bh=function()local ab=a.cache.bh if not ab then ab={c=aa()}a.cache.bh=ab end return ab.c end end do local function aa()
return {
	BlueHQ = Vector3.new(282, 5, 83),
	RedHQ = Vector3.new(-325, 21, 197),
	GummyBearShop = Vector3.new(273, 25270, -785),
	DiamondMaskShop = Vector3.new(-337, 132, -390),
	LavaShop = Vector3.new(298, 26, 272),

["Petal Shop"] = Vector3.new(-500, 50, 450),
	EventShop = Vector3.new(-230, 16, 400),
	BasicShop = Vector3.new(77, 5, 293),
	ProShop = Vector3.new(165, 69, -155),
	Mountaintop = Vector3.new(-19, 177, -160),
	CoconutShop = Vector3.new(-140, 72, 500),
	DapperBeequipShop = Vector3.new(504, 139, -366),
	DapperPlanterShop = Vector3.new(540, 139, -325),
	BadgeBearersGuild = Vector3.new(-390, 69, -25),
	MasterRoomShop = Vector3.new(-487, 70, 1),

DigitalBeeShop = Vector3.new(-473, 61, 111),
	RoyalJellyShop = Vector3.new(-298, 52, 68),
	BasicEggShop = Vector3.new(-140, 2, 240),
	TreatShop = Vector3.new(-230, 5, 89),
}
end a.bi=function()local ab=a.cache.bi if not ab then ab={c=aa()}a.cache.bi=ab end return ab.c end end do local function aa()a.b()

const function ac(ad, ae)
return ad.Priority < ae.Priority or (ad.Priority == ae.Priority and ad.Serial < ae.Serial)
end

const function ad(ae, af)
	local ag = af.Index

while ag > 1 do
		const ah = math.floor(ag / 2)
		const ai = ae[ah]

if not ac(af, ai) then
			break
		end

ae[ag] = ai
		ai.Index = ag
		ag = ah
	end

ae[ag] = af
	af.Index = ag
end

const function ae(af)
const ag = af[1]
	const ah = table.remove(af)
	const ai = #af

if ai > 0 and ah then
		local aj = 1

while aj * 2 <= ai do
			local ak = aj * 2
			if ak < ai and ac(af[ak + 1], af[ak]) then
				ak += 1
			end

const al = af[ak]
			if not ac(al, ah) then break end

af[aj] = al
			al.Index = aj
			aj = ak
		end

af[aj] = ah
		ah.Index = aj
	end

return ag
end

const function af(
	ag,
	ah,
	ai,
	aj
)
const ak= {}
	local al = ai
	local am = ag[al]

while am do

const b = am.Parent
		if not b then break end

const c = {
			Position = ah[al],
			Label = am.Label,
		}

al = b
		am = ag[al]
		ak[#ak + 1] = c
	end

const b = #ak
	for c = 1, math.floor(b / 2) do
		const d = b - c + 1
		ak[c], ak[d] = ak[d], ak[c]
	end

const c = {
		Position = aj,
		Label = "",
	}

ak[b + 1] = c
	return ak
end

return function(
	ag,
	ah,
	ai,
	aj,
	ak,
	al,
	am,
	b
)
const c = if b then b.Edges else nil
	const d = if b then b.Nodes else nil

if d and (d[ai] or d[aj]) then
		return nil
	end

const e = ag[aj]
	const f = if am
			and next(am)
			and (al - ak).Magnitude >= 300
		then am
		else nil

const g= {
		Serial = ai,
		Cost = 0,
		Heuristic = 0,
		Priority = 0,
		Index = 1,
		Label = "",
	}

const i = { g }
	const j= { [ai] = g }

while #i > 0 do
		const k = ae(i)
		const l = k.Serial

if l == aj then
			return af(j, ag, l, al)
		end

k.Index = 0
		const m = ah[l]
		const n = if c then c[l] else nil

if not m then
			continue
		end

const o = ag[l]
		const p = if f then f[l] else nil
		local q

for r, s in m do
			if (n and n[r]) or (d and d[r]) then
				continue
			end

const t = j[r]
			const u = ag[r]

if (t and t.Index == 0) or not u then
				continue
			end

local v
if p and p[r] == s then
				v = q or (ak - o).Magnitude * 0.7
				q = v
			else
				v = (u - o).Magnitude
			end

const w = k.Cost + v

if t then
				if w >= t.Cost then
					continue
				end

t.Cost = w
				t.Priority = w + t.Heuristic
				t.Parent = l
				t.Label = s
				ad(i, t)
			else
				const x = if f then 0 else (u - e).Magnitude

const y= {
					Serial = r,
					Cost = w,
					Heuristic = x,
					Priority = w + x,
					Index = #i + 1,
					Parent = l,
					Label = s,
				}

j[r] = y
				ad(i, y)
			end
		end
	end

return nil
end
end a.bj=function()local ab=a.cache.bj if not ab then ab={c=aa()}a.cache.bj=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.h()

local ad = ac.State.hide_decorations == true
ac.Subscribe("hide_decorations", function(ae)
	if ae == true then
		ad = true
	end
end)

const ae= {
	Requires35Bees = function()
		return ab.Bees < 35
	end,
	DecorationsDestroyed = function()
		return ad or ac.State.hide_decorations == true
	end,
}

const function af(ag, ah, ai)
	local aj = ag[ah]

if not aj then
		aj = {}
		ag[ah] = aj
	end

aj[ai] = true
end

return function(ag, ah)
const ai= {}
	const aj= {}
	const ak= {}

const function al(am)
const b = ak[am]
		if b ~= nil then
			return b
		end

const c = ae[am]
		local d = true

if c then
			d = c()
		end

ak[am] = d
		return d
	end

for am, b in ag do
		if #b == 0 or not al(am) then
			continue
		end

for c, d in b do
			af(ai, d.From, d.To)

if d.BothWays then
				af(ai, d.To, d.From)
			end
		end
	end

for am, b in ah do
		if #b > 0 and al(am) then
			for c, d in b do
				aj[d] = true
			end
		end
	end

const am = if next(ai) then ai else nil
	const b = if next(aj) then aj else nil
	return if am or b then { Edges = am, Nodes = b } else nil
end
end a.bk=function()local ab=a.cache.bk if not ab then ab={c=aa()}a.cache.bk=ab end return ab.c end end do local function aa()a.b()

const function ac(ad)

const ae = #ad
	if ae == 0 then return nil end

if ae == 1 then
		return { Entry = ad[1], Axis = "X" }
	end

const af = ad[1].Position
	local ag, ah, ai = af.X, af.Y, af.Z
	local aj, ak, al = ag, ah, ai

for am = 2, ae do
		const b = ad[am].Position
		ag = math.min(ag, b.X)
		ah = math.min(ah, b.Y)
		ai = math.min(ai, b.Z)

aj = math.max(aj, b.X)
		ak = math.max(ak, b.Y)
		al = math.max(al, b.Z)
	end

const am, b, c = aj - ag, ak - ah, al - ai
	const d= if am >= b and am >= c then "X" elseif b >= c then "Y" else "Z"

table.sort(ad, function(e, f)
		return e.Position[d] < f.Position[d]
	end)

const e = (ae + 1) // 2
	const f= {}
	const g= {}

table.move(ad, 1, e - 1, 1, f)
	table.move(ad, e + 1, ae, 1, g)

return {
		Entry = ad[e],
		Axis = d,
		Left = ac(f),
		Right = ac(g),
	}
end

const function ad(
	ae,
	af,
	ag,
	ah,
	ai,
	aj
)
const ak, al = ae.Entry, ae.Axis
	local am, b = ae.Left, ae.Right

const c= (af )[al] - (ak ).Position[al]
	const d = c * c

if c > 0 then
		am, b = b, am
	end

if am then
		ag, ah = ad(am, af, ag, ah, ai, aj)
	end

if not (d <= ah) then
		return ag, ah
	end

const e = ak.Position - af
	const f = e:Dot(e)
	if
		f < ah
		and not (aj and aj[ak.Id])
		and not (ai and workspace:Raycast(af, e, ai))
	then
		ag, ah = ak.Id, f
	end

if b and d <= ah then
		return ad(b, af, ag, ah, ai, aj)
	end

return ag, ah
end

return function(ae)
	const af= {}
	for ag, ah in ae do
		af[#af + 1] = { Id = ag, Position = ah }
	end

const ag = ac(af)
	return function(ah, ai, aj, ak)
if not ag then
			return nil
		end

const al = ai or math.huge
		return (ad(ag, ah, nil, al * al, aj, ak))
	end
end
end a.bl=function()local ab=a.cache.bl if not ab then ab={c=aa()}a.cache.bl=ab end return ab.c end end do local function aa()
return {
	[1] = Vector3.new(47, 30, 479),
	[2] = Vector3.new(47, 30, 492),
	[3] = Vector3.new(47, 30, 505),
	[4] = Vector3.new(47, 30, 518),
	[5] = Vector3.new(47, 30, 531),
	[6] = Vector3.new(47, 30, 544),
	[7] = Vector3.new(47, 30, 557),
	[8] = Vector3.new(60, 30, 479),
	[9] = Vector3.new(60, 30, 492),
	[10] = Vector3.new(60, 30, 505),
	[11] = Vector3.new(60, 30, 518),
	[12] = Vector3.new(60, 30, 531),
	[13] = Vector3.new(60, 30, 544),
	[14] = Vector3.new(60, 30, 557),
	[15] = Vector3.new(73, 30, 479),
	[16] = Vector3.new(73, 30, 492),
	[17] = Vector3.new(73, 30, 505),
	[18] = Vector3.new(73, 30, 518),
	[19] = Vector3.new(73, 30, 531),
	[20] = Vector3.new(73, 30, 544),
	[21] = Vector3.new(73, 30, 557),
	[22] = Vector3.new(86, 30, 479),
	[23] = Vector3.new(86, 30, 492),
	[24] = Vector3.new(86, 30, 505),
	[25] = Vector3.new(86, 30, 518),
	[26] = Vector3.new(86, 30, 531),
	[27] = Vector3.new(86, 30, 544),
	[28] = Vector3.new(86, 30, 557),
	[31] = Vector3.new(99, 30, 505),
	[32] = Vector3.new(99, 30, 518),
	[33] = Vector3.new(99, 30, 531),
	[34] = Vector3.new(99, 30, 544),
	[35] = Vector3.new(99, 30, 557),
	[38] = Vector3.new(112, 30, 505),
	[39] = Vector3.new(112, 30, 518),
	[40] = Vector3.new(112, 30, 531),
	[41] = Vector3.new(112, 30, 544),
	[42] = Vector3.new(112, 30, 557),
	[43] = Vector3.new(89, 18, -61),
	[44] = Vector3.new(89, 18, -48),
	[45] = Vector3.new(89, 18, -35),
	[46] = Vector3.new(89, 18, -22),
	[47] = Vector3.new(89, 18, -9),
	[48] = Vector3.new(89, 18, 4),
	[49] = Vector3.new(102, 18, -61),
	[50] = Vector3.new(102, 18, -48),
	[51] = Vector3.new(102, 18, -35),
	[52] = Vector3.new(102, 18, -22),
	[53] = Vector3.new(102, 18, -9),
	[54] = Vector3.new(102, 18, 4),
	[55] = Vector3.new(115, 18, -61),
	[56] = Vector3.new(115, 18, -48),
	[57] = Vector3.new(115, 18, -35),
	[58] = Vector3.new(115, 18, -22),
	[59] = Vector3.new(115, 18, -9),
	[60] = Vector3.new(115, 18, 4),
	[61] = Vector3.new(128, 18, -61),
	[62] = Vector3.new(128, 18, -48),
	[63] = Vector3.new(128, 18, -35),
	[64] = Vector3.new(128, 18, -22),
	[65] = Vector3.new(128, 18, -9),
	[66] = Vector3.new(128, 18, 4),
	[67] = Vector3.new(141, 18, -61),
	[68] = Vector3.new(141, 18, -48),
	[69] = Vector3.new(141, 18, -35),
	[70] = Vector3.new(141, 18, -22),
	[71] = Vector3.new(141, 18, -9),
	[72] = Vector3.new(141, 18, 4),
	[73] = Vector3.new(154, 18, -61),
	[74] = Vector3.new(154, 18, -48),
	[75] = Vector3.new(154, 18, -35),
	[76] = Vector3.new(154, 18, -22),
	[77] = Vector3.new(154, 18, -9),
	[78] = Vector3.new(154, 18, 4),
	[79] = Vector3.new(167, 18, -61),
	[80] = Vector3.new(167, 18, -48),
	[81] = Vector3.new(167, 18, -35),
	[82] = Vector3.new(167, 18, -22),
	[83] = Vector3.new(167, 18, -9),
	[84] = Vector3.new(167, 18, 4),
	[85] = Vector3.new(180, 18, -61),
	[86] = Vector3.new(180, 18, -48),
	[87] = Vector3.new(180, 18, -35),
	[88] = Vector3.new(180, 18, -22),
	[89] = Vector3.new(180, 18, -9),
	[90] = Vector3.new(180, 18, 4),
	[91] = Vector3.new(193, 18, -61),
	[92] = Vector3.new(193, 18, -48),
	[93] = Vector3.new(193, 18, -35),
	[94] = Vector3.new(193, 18, -22),
	[95] = Vector3.new(193, 18, -9),
	[96] = Vector3.new(193, 18, 4),
	[97] = Vector3.new(206, 18, -61),
	[98] = Vector3.new(206, 18, -48),
	[99] = Vector3.new(206, 18, -35),
	[100] = Vector3.new(206, 18, -22),
	[101] = Vector3.new(206, 18, -9),
	[102] = Vector3.new(206, 18, 4),
	[103] = Vector3.new(29, 18, -48),
	[104] = Vector3.new(29, 18, -35),
	[105] = Vector3.new(29, 18, -22),
	[106] = Vector3.new(29, 18, -9),
	[107] = Vector3.new(29, 18, 4),
	[108] = Vector3.new(29, 18, 17),
	[109] = Vector3.new(29, 18, 30),
	[110] = Vector3.new(29, 18, 43),
	[112] = Vector3.new(42, 18, -48),
	[113] = Vector3.new(42, 18, -35),
	[114] = Vector3.new(42, 18, -22),
	[115] = Vector3.new(42, 18, -9),
	[116] = Vector3.new(42, 18, 4),
	[117] = Vector3.new(42, 18, 17),
	[118] = Vector3.new(42, 18, 30),
	[119] = Vector3.new(42, 18, 43),
	[121] = Vector3.new(55, 18, -48),
	[122] = Vector3.new(55, 18, -35),
	[123] = Vector3.new(55, 18, -22),
	[124] = Vector3.new(55, 18, -9),
	[125] = Vector3.new(55, 18, 4),
	[126] = Vector3.new(55, 18, 17),
	[127] = Vector3.new(55, 18, 30),
	[128] = Vector3.new(55, 18, 43),
	[130] = Vector3.new(68, 18, -48),
	[131] = Vector3.new(68, 18, -35),
	[132] = Vector3.new(68, 18, -22),
	[133] = Vector3.new(68, 18, -9),
	[134] = Vector3.new(68, 18, 4),
	[135] = Vector3.new(68, 18, 17),
	[136] = Vector3.new(68, 18, 30),
	[137] = Vector3.new(68, 18, 43),
	[139] = Vector3.new(81, 18, -48),
	[140] = Vector3.new(81, 18, -35),
	[141] = Vector3.new(81, 18, -22),
	[142] = Vector3.new(81, 18, -9),
	[143] = Vector3.new(81, 18, 4),
	[144] = Vector3.new(81, 18, 17),
	[146] = Vector3.new(81, 18, 43),
	[147] = Vector3.new(81, 18, 56),
	[148] = Vector3.new(-132, 18, 4),
	[149] = Vector3.new(-132, 18, 17),
	[151] = Vector3.new(-132, 18, 43),
	[152] = Vector3.new(-132, 18, 56),
	[153] = Vector3.new(-119, 18, 4),
	[154] = Vector3.new(-119, 18, 17),
	[155] = Vector3.new(-119, 18, 30),
	[156] = Vector3.new(-119, 18, 43),
	[157] = Vector3.new(-119, 18, 56),
	[158] = Vector3.new(-106, 18, 4),
	[159] = Vector3.new(-106, 18, 17),
	[160] = Vector3.new(-106, 18, 30),
	[161] = Vector3.new(-106, 18, 43),
	[162] = Vector3.new(-106, 18, 56),
	[163] = Vector3.new(169, 18, 20),
	[164] = Vector3.new(169, 18, 33),
	[165] = Vector3.new(169, 18, 46),
	[166] = Vector3.new(169, 18, 59),
	[167] = Vector3.new(182, 18, 20),
	[168] = Vector3.new(182, 18, 33),
	[169] = Vector3.new(182, 18, 46),
	[171] = Vector3.new(195, 18, 20),
	[172] = Vector3.new(195, 18, 33),
	[173] = Vector3.new(195, 18, 46),
	[174] = Vector3.new(195, 18, 59),
	[176] = Vector3.new(92, 34, 36),
	[177] = Vector3.new(92, 34, 49),
	[178] = Vector3.new(92, 34, 62),
	[179] = Vector3.new(105, 34, 23),
	[180] = Vector3.new(105, 34, 36),
	[181] = Vector3.new(105, 34, 49),
	[182] = Vector3.new(105, 34, 62),
	[183] = Vector3.new(118, 34, 23),
	[184] = Vector3.new(118, 34, 36),
	[185] = Vector3.new(118, 34, 49),
	[186] = Vector3.new(118, 34, 62),
	[188] = Vector3.new(131, 34, 36),
	[189] = Vector3.new(131, 34, 49),
	[190] = Vector3.new(131, 34, 62),
	[192] = Vector3.new(144, 34, 36),
	[193] = Vector3.new(144, 34, 49),
	[194] = Vector3.new(144, 34, 62),
	[195] = Vector3.new(157, 34, 23),
	[196] = Vector3.new(157, 34, 36),
	[197] = Vector3.new(157, 34, 49),
	[198] = Vector3.new(157, 34, 62),
	[199] = Vector3.new(121, 2, 149),
	[200] = Vector3.new(121, 2, 162),
	[201] = Vector3.new(121, 2, 175),
	[202] = Vector3.new(121, 2, 188),
	[203] = Vector3.new(121, 2, 201),
	[204] = Vector3.new(121, 2, 214),
	[205] = Vector3.new(121, 2, 227),
	[206] = Vector3.new(121, 2, 240),
	[207] = Vector3.new(134, 2, 149),
	[208] = Vector3.new(134, 2, 162),
	[209] = Vector3.new(134, 2, 175),
	[210] = Vector3.new(134, 2, 188),
	[211] = Vector3.new(134, 2, 201),
	[212] = Vector3.new(134, 2, 214),
	[213] = Vector3.new(134, 2, 227),
	[214] = Vector3.new(134, 2, 240),
	[215] = Vector3.new(147, 2, 149),
	[216] = Vector3.new(147, 2, 162),
	[217] = Vector3.new(147, 2, 175),
	[218] = Vector3.new(147, 2, 188),
	[219] = Vector3.new(147, 2, 201),
	[220] = Vector3.new(147, 2, 214),
	[221] = Vector3.new(147, 2, 227),
	[222] = Vector3.new(147, 2, 240),
	[223] = Vector3.new(160, 2, 149),
	[224] = Vector3.new(160, 2, 162),
	[225] = Vector3.new(160, 2, 175),
	[226] = Vector3.new(160, 2, 188),
	[227] = Vector3.new(160, 2, 201),
	[228] = Vector3.new(160, 2, 214),
	[229] = Vector3.new(160, 2, 227),
	[230] = Vector3.new(160, 2, 240),
	[231] = Vector3.new(173, 2, 149),
	[232] = Vector3.new(173, 2, 162),
	[233] = Vector3.new(173, 2, 175),
	[234] = Vector3.new(173, 2, 188),
	[235] = Vector3.new(173, 2, 201),
	[236] = Vector3.new(173, 2, 214),
	[237] = Vector3.new(173, 2, 227),
	[238] = Vector3.new(173, 2, 240),
	[239] = Vector3.new(186, 2, 149),
	[240] = Vector3.new(186, 2, 162),
	[241] = Vector3.new(186, 2, 175),
	[242] = Vector3.new(186, 2, 188),
	[243] = Vector3.new(186, 2, 201),
	[244] = Vector3.new(186, 2, 214),
	[245] = Vector3.new(186, 2, 227),
	[246] = Vector3.new(186, 2, 240),
	[247] = Vector3.new(199, 2, 149),
	[248] = Vector3.new(199, 2, 162),
	[249] = Vector3.new(199, 2, 175),
	[250] = Vector3.new(199, 2, 188),
	[251] = Vector3.new(199, 2, 201),
	[252] = Vector3.new(199, 2, 214),
	[253] = Vector3.new(199, 2, 227),
	[254] = Vector3.new(199, 2, 240),
	[255] = Vector3.new(212, 2, 149),
	[256] = Vector3.new(212, 2, 162),
	[257] = Vector3.new(212, 2, 175),
	[258] = Vector3.new(212, 2, 188),
	[259] = Vector3.new(212, 2, 201),
	[260] = Vector3.new(212, 2, 214),
	[261] = Vector3.new(212, 2, 227),
	[262] = Vector3.new(212, 2, 240),
	[263] = Vector3.new(225, 2, 149),
	[264] = Vector3.new(225, 2, 162),
	[265] = Vector3.new(225, 2, 175),
	[266] = Vector3.new(225, 2, 188),
	[267] = Vector3.new(225, 2, 201),
	[268] = Vector3.new(225, 2, 214),
	[269] = Vector3.new(225, 2, 227),
	[270] = Vector3.new(225, 2, 240),
	[271] = Vector3.new(238, 2, 149),
	[272] = Vector3.new(238, 2, 162),
	[273] = Vector3.new(238, 2, 175),
	[274] = Vector3.new(238, 2, 188),
	[275] = Vector3.new(238, 2, 201),
	[276] = Vector3.new(238, 2, 214),
	[277] = Vector3.new(238, 2, 227),
	[278] = Vector3.new(238, 2, 240),
	[279] = Vector3.new(29, 2, 68),
	[280] = Vector3.new(29, 2, 81),
	[281] = Vector3.new(29, 2, 94),
	[282] = Vector3.new(29, 2, 107),
	[283] = Vector3.new(29, 2, 120),
	[284] = Vector3.new(42, 2, 68),
	[285] = Vector3.new(42, 2, 81),
	[286] = Vector3.new(42, 2, 94),
	[287] = Vector3.new(42, 2, 107),
	[288] = Vector3.new(42, 2, 120),
	[289] = Vector3.new(55, 2, 68),
	[290] = Vector3.new(55, 2, 81),
	[291] = Vector3.new(55, 2, 94),
	[292] = Vector3.new(55, 2, 107),
	[293] = Vector3.new(55, 2, 120),
	[294] = Vector3.new(68, 2, 68),
	[295] = Vector3.new(68, 2, 81),
	[296] = Vector3.new(68, 2, 94),
	[297] = Vector3.new(68, 2, 107),
	[298] = Vector3.new(68, 2, 120),
	[299] = Vector3.new(81, 2, 68),
	[300] = Vector3.new(81, 2, 81),
	[301] = Vector3.new(81, 2, 94),
	[302] = Vector3.new(81, 2, 107),
	[303] = Vector3.new(81, 2, 120),
	[304] = Vector3.new(94, 2, 68),
	[305] = Vector3.new(94, 2, 81),
	[306] = Vector3.new(94, 2, 94),
	[307] = Vector3.new(94, 2, 107),
	[308] = Vector3.new(94, 2, 120),
	[309] = Vector3.new(107, 2, 68),
	[310] = Vector3.new(107, 2, 81),
	[311] = Vector3.new(107, 2, 94),
	[312] = Vector3.new(107, 2, 107),
	[313] = Vector3.new(107, 2, 120),
	[314] = Vector3.new(120, 2, 68),
	[315] = Vector3.new(120, 2, 81),
	[316] = Vector3.new(120, 2, 94),
	[317] = Vector3.new(120, 2, 107),
	[318] = Vector3.new(120, 2, 120),
	[319] = Vector3.new(133, 2, 68),
	[320] = Vector3.new(133, 2, 81),
	[321] = Vector3.new(133, 2, 94),
	[322] = Vector3.new(133, 2, 107),
	[323] = Vector3.new(133, 2, 120),
	[324] = Vector3.new(146, 2, 68),
	[325] = Vector3.new(146, 2, 81),
	[326] = Vector3.new(146, 2, 94),
	[327] = Vector3.new(146, 2, 107),
	[328] = Vector3.new(146, 2, 120),
	[329] = Vector3.new(159, 2, 68),
	[330] = Vector3.new(159, 2, 81),
	[331] = Vector3.new(159, 2, 94),
	[332] = Vector3.new(159, 2, 107),
	[333] = Vector3.new(159, 2, 120),
	[334] = Vector3.new(172, 2, 68),
	[335] = Vector3.new(172, 2, 81),
	[336] = Vector3.new(172, 2, 94),
	[337] = Vector3.new(172, 2, 107),
	[338] = Vector3.new(172, 2, 120),
	[339] = Vector3.new(185, 2, 68),
	[340] = Vector3.new(185, 2, 81),
	[341] = Vector3.new(185, 2, 94),
	[342] = Vector3.new(185, 2, 107),
	[343] = Vector3.new(185, 2, 120),
	[344] = Vector3.new(198, 2, 68),
	[345] = Vector3.new(198, 2, 81),
	[346] = Vector3.new(198, 2, 94),
	[347] = Vector3.new(198, 2, 107),
	[348] = Vector3.new(198, 2, 120),
	[349] = Vector3.new(211, 2, 68),
	[350] = Vector3.new(211, 2, 81),
	[351] = Vector3.new(211, 2, 94),
	[352] = Vector3.new(211, 2, 107),
	[353] = Vector3.new(211, 2, 120),
	[354] = Vector3.new(224, 2, 68),
	[355] = Vector3.new(224, 2, 81),
	[356] = Vector3.new(224, 2, 94),
	[357] = Vector3.new(224, 2, 107),
	[358] = Vector3.new(224, 2, 120),
	[359] = Vector3.new(237, 2, 68),
	[360] = Vector3.new(237, 2, 81),
	[361] = Vector3.new(237, 2, 94),
	[362] = Vector3.new(237, 2, 107),
	[363] = Vector3.new(237, 2, 120),
	[364] = Vector3.new(272, 2, 82),
	[365] = Vector3.new(272, 2, 95),
	[366] = Vector3.new(272, 2, 108),
	[367] = Vector3.new(272, 2, 121),
	[368] = Vector3.new(285, 2, 82),
	[369] = Vector3.new(285, 2, 95),
	[370] = Vector3.new(285, 2, 108),
	[371] = Vector3.new(285, 2, 121),
	[372] = Vector3.new(298, 2, 82),
	[373] = Vector3.new(298, 2, 95),
	[374] = Vector3.new(298, 2, 108),
	[375] = Vector3.new(298, 2, 121),
	[376] = Vector3.new(311, 2, 82),
	[377] = Vector3.new(311, 2, 95),
	[378] = Vector3.new(311, 2, 108),
	[379] = Vector3.new(311, 2, 121),
	[380] = Vector3.new(324, 2, 82),
	[381] = Vector3.new(324, 2, 95),
	[382] = Vector3.new(324, 2, 108),
	[383] = Vector3.new(324, 2, 121),
	[384] = Vector3.new(337, 2, 82),
	[385] = Vector3.new(337, 2, 95),
	[386] = Vector3.new(337, 2, 108),
	[387] = Vector3.new(337, 2, 121),
	[388] = Vector3.new(287, 56, 63),
	[389] = Vector3.new(287, 56, 76),
	[390] = Vector3.new(287, 56, 89),
	[391] = Vector3.new(300, 56, 63),
	[392] = Vector3.new(300, 56, 76),
	[393] = Vector3.new(300, 56, 89),
	[394] = Vector3.new(313, 56, 63),
	[395] = Vector3.new(313, 56, 76),
	[396] = Vector3.new(313, 56, 89),
	[397] = Vector3.new(326, 56, 63),
	[398] = Vector3.new(326, 56, 76),
	[399] = Vector3.new(326, 56, 89),
	[400] = Vector3.new(-372, 66, -214),
	[401] = Vector3.new(-372, 66, -201),
	[402] = Vector3.new(-372, 66, -188),
	[403] = Vector3.new(-372, 66, -175),
	[404] = Vector3.new(-372, 66, -162),
	[405] = Vector3.new(-372, 66, -149),
	[406] = Vector3.new(-372, 66, -136),
	[407] = Vector3.new(-372, 66, -123),
	[408] = Vector3.new(-372, 66, -110),
	[409] = Vector3.new(-372, 66, -97),
	[410] = Vector3.new(-372, 66, -84),
	[411] = Vector3.new(-372, 66, -71),
	[412] = Vector3.new(-359, 66, -214),
	[413] = Vector3.new(-359, 66, -201),
	[414] = Vector3.new(-359, 66, -188),
	[415] = Vector3.new(-359, 66, -175),
	[416] = Vector3.new(-359, 66, -162),
	[417] = Vector3.new(-359, 66, -149),
	[418] = Vector3.new(-359, 66, -136),
	[419] = Vector3.new(-359, 66, -123),
	[420] = Vector3.new(-359, 66, -110),
	[421] = Vector3.new(-359, 66, -97),
	[422] = Vector3.new(-359, 66, -84),
	[423] = Vector3.new(-359, 66, -71),
	[424] = Vector3.new(-346, 66, -214),
	[425] = Vector3.new(-346, 66, -201),
	[426] = Vector3.new(-346, 66, -188),
	[427] = Vector3.new(-346, 66, -175),
	[428] = Vector3.new(-346, 66, -162),
	[429] = Vector3.new(-346, 66, -149),
	[430] = Vector3.new(-346, 66, -136),
	[431] = Vector3.new(-346, 66, -123),
	[432] = Vector3.new(-346, 66, -110),
	[433] = Vector3.new(-346, 66, -97),
	[434] = Vector3.new(-346, 66, -84),
	[435] = Vector3.new(-346, 66, -71),
	[436] = Vector3.new(-333, 66, -214),
	[437] = Vector3.new(-333, 66, -201),
	[438] = Vector3.new(-333, 66, -188),
	[439] = Vector3.new(-333, 66, -175),
	[440] = Vector3.new(-333, 66, -162),
	[441] = Vector3.new(-333, 66, -149),
	[442] = Vector3.new(-333, 66, -136),
	[443] = Vector3.new(-333, 66, -123),
	[444] = Vector3.new(-333, 66, -110),
	[445] = Vector3.new(-333, 66, -97),
	[446] = Vector3.new(-333, 66, -84),
	[447] = Vector3.new(-333, 66, -71),
	[448] = Vector3.new(-320, 66, -214),
	[449] = Vector3.new(-320, 66, -201),
	[450] = Vector3.new(-320, 66, -188),
	[451] = Vector3.new(-320, 66, -175),
	[452] = Vector3.new(-320, 66, -162),
	[453] = Vector3.new(-320, 66, -149),
	[454] = Vector3.new(-320, 66, -136),
	[455] = Vector3.new(-320, 66, -123),
	[456] = Vector3.new(-320, 66, -110),
	[457] = Vector3.new(-320, 66, -97),
	[458] = Vector3.new(-320, 66, -84),
	[459] = Vector3.new(-320, 66, -71),
	[460] = Vector3.new(-307, 66, -214),
	[461] = Vector3.new(-307, 66, -201),
	[462] = Vector3.new(-307, 66, -188),
	[463] = Vector3.new(-307, 66, -175),
	[464] = Vector3.new(-307, 66, -162),
	[465] = Vector3.new(-307, 66, -149),
	[466] = Vector3.new(-307, 66, -136),
	[467] = Vector3.new(-307, 66, -123),
	[468] = Vector3.new(-307, 66, -110),
	[469] = Vector3.new(-307, 66, -97),
	[470] = Vector3.new(-307, 66, -84),
	[471] = Vector3.new(-307, 66, -71),
	[472] = Vector3.new(-294, 66, -214),
	[473] = Vector3.new(-294, 66, -201),
	[474] = Vector3.new(-294, 66, -188),
	[475] = Vector3.new(-294, 66, -175),
	[476] = Vector3.new(-294, 66, -162),
	[477] = Vector3.new(-294, 66, -149),
	[478] = Vector3.new(-294, 66, -136),
	[479] = Vector3.new(-294, 66, -123),
	[480] = Vector3.new(-294, 66, -110),
	[481] = Vector3.new(-294, 66, -97),
	[482] = Vector3.new(-294, 66, -84),
	[483] = Vector3.new(-294, 66, -71),
	[484] = Vector3.new(-281, 66, -214),
	[485] = Vector3.new(-281, 66, -201),
	[486] = Vector3.new(-281, 66, -188),
	[487] = Vector3.new(-281, 66, -175),
	[488] = Vector3.new(-281, 66, -162),
	[489] = Vector3.new(-281, 66, -149),
	[490] = Vector3.new(-281, 66, -136),
	[491] = Vector3.new(-281, 66, -123),
	[492] = Vector3.new(-281, 66, -110),
	[493] = Vector3.new(-281, 66, -97),
	[494] = Vector3.new(-281, 66, -84),
	[495] = Vector3.new(-281, 66, -71),
	[496] = Vector3.new(-268, 66, -214),
	[497] = Vector3.new(-268, 66, -201),
	[498] = Vector3.new(-268, 66, -188),
	[499] = Vector3.new(-268, 66, -175),
	[500] = Vector3.new(-268, 66, -162),
	[501] = Vector3.new(-268, 66, -149),
	[502] = Vector3.new(-268, 66, -136),
	[503] = Vector3.new(-268, 66, -123),
	[504] = Vector3.new(-268, 66, -110),
	[505] = Vector3.new(-268, 66, -97),
	[506] = Vector3.new(-268, 66, -84),
	[507] = Vector3.new(-268, 66, -71),
	[509] = Vector3.new(-255, 66, -201),
	[510] = Vector3.new(-255, 66, -188),
	[511] = Vector3.new(-255, 66, -175),
	[512] = Vector3.new(-255, 66, -162),
	[514] = Vector3.new(-255, 66, -136),
	[515] = Vector3.new(-255, 66, -123),
	[516] = Vector3.new(-255, 66, -110),
	[517] = Vector3.new(-255, 66, -97),
	[518] = Vector3.new(-255, 66, -84),
	[519] = Vector3.new(-255, 66, -71),
	[520] = Vector3.new(-242, 66, -214),
	[521] = Vector3.new(-242, 66, -201),
	[522] = Vector3.new(-242, 66, -188),
	[523] = Vector3.new(-242, 66, -175),
	[524] = Vector3.new(-242, 66, -162),
	[525] = Vector3.new(-242, 66, -149),
	[526] = Vector3.new(-242, 66, -136),
	[527] = Vector3.new(-242, 66, -123),
	[528] = Vector3.new(-242, 66, -110),
	[529] = Vector3.new(-242, 66, -97),
	[530] = Vector3.new(-242, 66, -84),
	[531] = Vector3.new(-242, 66, -71),
	[532] = Vector3.new(-229, 66, -214),
	[533] = Vector3.new(-229, 66, -201),
	[534] = Vector3.new(-229, 66, -188),
	[535] = Vector3.new(-229, 66, -175),
	[536] = Vector3.new(-229, 66, -162),
	[537] = Vector3.new(-229, 66, -149),
	[538] = Vector3.new(-229, 66, -136),
	[539] = Vector3.new(-229, 66, -123),
	[540] = Vector3.new(-229, 66, -110),
	[541] = Vector3.new(-229, 66, -97),
	[542] = Vector3.new(-229, 66, -84),
	[543] = Vector3.new(-229, 66, -71),
	[544] = Vector3.new(-216, 66, -214),
	[545] = Vector3.new(-216, 66, -201),
	[546] = Vector3.new(-216, 66, -188),
	[547] = Vector3.new(-216, 66, -175),
	[548] = Vector3.new(-216, 66, -162),
	[549] = Vector3.new(-216, 66, -149),
	[550] = Vector3.new(-216, 66, -136),
	[551] = Vector3.new(-216, 66, -123),
	[552] = Vector3.new(-216, 66, -110),
	[553] = Vector3.new(-216, 66, -97),
	[554] = Vector3.new(-216, 66, -84),
	[555] = Vector3.new(-216, 66, -71),
	[556] = Vector3.new(-203, 66, -214),
	[557] = Vector3.new(-203, 66, -201),
	[558] = Vector3.new(-203, 66, -188),
	[559] = Vector3.new(-203, 66, -175),
	[560] = Vector3.new(-203, 66, -162),
	[561] = Vector3.new(-203, 66, -149),
	[562] = Vector3.new(-203, 66, -136),
	[563] = Vector3.new(-203, 66, -123),
	[564] = Vector3.new(-203, 66, -110),
	[565] = Vector3.new(-203, 66, -97),
	[566] = Vector3.new(-203, 66, -84),
	[568] = Vector3.new(-190, 66, -214),
	[569] = Vector3.new(-190, 66, -201),
	[570] = Vector3.new(-190, 66, -188),
	[571] = Vector3.new(-190, 66, -175),
	[572] = Vector3.new(-190, 66, -162),
	[573] = Vector3.new(-190, 66, -149),
	[574] = Vector3.new(-190, 66, -136),
	[575] = Vector3.new(-190, 66, -123),
	[576] = Vector3.new(-190, 66, -110),
	[577] = Vector3.new(-190, 66, -97),
	[578] = Vector3.new(-190, 66, -84),
	[579] = Vector3.new(-190, 66, -71),
	[580] = Vector3.new(-177, 66, -214),
	[581] = Vector3.new(-177, 66, -201),
	[582] = Vector3.new(-177, 66, -188),
	[583] = Vector3.new(-177, 66, -175),
	[584] = Vector3.new(-177, 66, -162),
	[585] = Vector3.new(-177, 66, -149),
	[586] = Vector3.new(-177, 66, -136),
	[587] = Vector3.new(-177, 66, -123),
	[588] = Vector3.new(-177, 66, -110),
	[589] = Vector3.new(-177, 66, -97),
	[590] = Vector3.new(-177, 66, -84),
	[591] = Vector3.new(-177, 66, -71),
	[592] = Vector3.new(-164, 66, -214),
	[593] = Vector3.new(-164, 66, -201),
	[594] = Vector3.new(-164, 66, -188),
	[595] = Vector3.new(-164, 66, -175),
	[596] = Vector3.new(-164, 66, -162),
	[597] = Vector3.new(-164, 66, -149),
	[598] = Vector3.new(-164, 66, -136),
	[599] = Vector3.new(-164, 66, -123),
	[600] = Vector3.new(-164, 66, -110),
	[601] = Vector3.new(-164, 66, -97),
	[602] = Vector3.new(-164, 66, -84),
	[603] = Vector3.new(-164, 66, -71),
	[604] = Vector3.new(-151, 66, -214),
	[605] = Vector3.new(-151, 66, -201),
	[606] = Vector3.new(-151, 66, -188),
	[607] = Vector3.new(-151, 66, -175),
	[608] = Vector3.new(-151, 66, -162),
	[609] = Vector3.new(-151, 66, -149),
	[610] = Vector3.new(-151, 66, -136),
	[611] = Vector3.new(-151, 66, -123),
	[612] = Vector3.new(-151, 66, -110),
	[613] = Vector3.new(-151, 66, -97),
	[614] = Vector3.new(-151, 66, -84),
	[615] = Vector3.new(-151, 66, -71),
	[616] = Vector3.new(-138, 66, -214),
	[617] = Vector3.new(-138, 66, -201),
	[618] = Vector3.new(-138, 66, -188),
	[619] = Vector3.new(-138, 66, -175),
	[620] = Vector3.new(-138, 66, -162),
	[621] = Vector3.new(-138, 66, -149),
	[622] = Vector3.new(-138, 66, -136),
	[623] = Vector3.new(-138, 66, -123),
	[624] = Vector3.new(-138, 66, -110),
	[625] = Vector3.new(-138, 66, -97),
	[626] = Vector3.new(-138, 66, -84),
	[627] = Vector3.new(-138, 66, -71),
	[628] = Vector3.new(-125, 66, -214),
	[629] = Vector3.new(-125, 66, -201),
	[630] = Vector3.new(-125, 66, -188),
	[631] = Vector3.new(-125, 66, -175),
	[632] = Vector3.new(-125, 66, -162),
	[633] = Vector3.new(-125, 66, -149),
	[634] = Vector3.new(-125, 66, -136),
	[635] = Vector3.new(-125, 66, -123),
	[637] = Vector3.new(-125, 66, -97),
	[638] = Vector3.new(-125, 66, -84),
	[640] = Vector3.new(108, 31, 137),
	[641] = Vector3.new(108, 31, 150),
	[642] = Vector3.new(108, 31, 163),
	[643] = Vector3.new(108, 31, 176),
	[644] = Vector3.new(108, 31, 189),
	[645] = Vector3.new(108, 31, 202),
	[646] = Vector3.new(108, 31, 215),
	[647] = Vector3.new(108, 31, 228),
	[648] = Vector3.new(108, 31, 241),
	[649] = Vector3.new(108, 31, 254),
	[650] = Vector3.new(121, 31, 137),
	[651] = Vector3.new(121, 31, 150),
	[652] = Vector3.new(121, 31, 163),
	[653] = Vector3.new(121, 31, 176),
	[654] = Vector3.new(121, 31, 189),
	[655] = Vector3.new(121, 31, 202),
	[656] = Vector3.new(121, 31, 215),
	[657] = Vector3.new(121, 31, 228),
	[658] = Vector3.new(121, 31, 241),
	[659] = Vector3.new(121, 31, 254),
	[660] = Vector3.new(134, 31, 137),
	[661] = Vector3.new(134, 31, 150),
	[662] = Vector3.new(134, 31, 163),
	[663] = Vector3.new(134, 31, 176),
	[664] = Vector3.new(134, 31, 189),
	[665] = Vector3.new(134, 31, 202),
	[666] = Vector3.new(134, 31, 215),
	[667] = Vector3.new(134, 31, 228),
	[668] = Vector3.new(134, 31, 241),
	[669] = Vector3.new(134, 31, 254),
	[670] = Vector3.new(147, 31, 137),
	[671] = Vector3.new(147, 31, 150),
	[672] = Vector3.new(147, 31, 163),
	[673] = Vector3.new(147, 31, 176),
	[674] = Vector3.new(147, 31, 189),
	[675] = Vector3.new(147, 31, 202),
	[676] = Vector3.new(147, 31, 215),
	[677] = Vector3.new(147, 31, 228),
	[678] = Vector3.new(147, 31, 241),
	[679] = Vector3.new(147, 31, 254),
	[680] = Vector3.new(160, 31, 137),
	[681] = Vector3.new(160, 31, 150),
	[682] = Vector3.new(160, 31, 163),
	[683] = Vector3.new(160, 31, 176),
	[684] = Vector3.new(160, 31, 189),
	[685] = Vector3.new(160, 31, 202),
	[686] = Vector3.new(160, 31, 215),
	[687] = Vector3.new(160, 31, 228),
	[688] = Vector3.new(160, 31, 241),
	[689] = Vector3.new(160, 31, 254),
	[690] = Vector3.new(173, 31, 137),
	[691] = Vector3.new(173, 31, 150),
	[692] = Vector3.new(173, 31, 163),
	[693] = Vector3.new(173, 31, 176),
	[694] = Vector3.new(173, 31, 189),
	[695] = Vector3.new(173, 31, 202),
	[696] = Vector3.new(173, 31, 215),
	[697] = Vector3.new(173, 31, 228),
	[698] = Vector3.new(173, 31, 241),
	[699] = Vector3.new(173, 31, 254),
	[700] = Vector3.new(186, 31, 137),
	[701] = Vector3.new(186, 31, 150),
	[702] = Vector3.new(186, 31, 163),
	[703] = Vector3.new(186, 31, 176),
	[704] = Vector3.new(186, 31, 189),
	[705] = Vector3.new(186, 31, 202),
	[706] = Vector3.new(186, 31, 215),
	[707] = Vector3.new(186, 31, 228),
	[708] = Vector3.new(186, 31, 241),
	[709] = Vector3.new(186, 31, 254),
	[710] = Vector3.new(199, 31, 137),
	[711] = Vector3.new(199, 31, 150),
	[712] = Vector3.new(199, 31, 163),
	[713] = Vector3.new(199, 31, 176),
	[714] = Vector3.new(199, 31, 189),
	[715] = Vector3.new(199, 31, 202),
	[716] = Vector3.new(199, 31, 215),
	[717] = Vector3.new(199, 31, 228),
	[718] = Vector3.new(199, 31, 241),
	[719] = Vector3.new(199, 31, 254),
	[720] = Vector3.new(212, 31, 137),
	[721] = Vector3.new(212, 31, 150),
	[722] = Vector3.new(212, 31, 163),
	[723] = Vector3.new(212, 31, 176),
	[724] = Vector3.new(212, 31, 189),
	[725] = Vector3.new(212, 31, 202),
	[726] = Vector3.new(212, 31, 215),
	[727] = Vector3.new(212, 31, 228),
	[728] = Vector3.new(212, 31, 241),
	[729] = Vector3.new(212, 31, 254),
	[730] = Vector3.new(225, 31, 137),
	[731] = Vector3.new(225, 31, 150),
	[732] = Vector3.new(225, 31, 163),
	[733] = Vector3.new(225, 31, 176),
	[734] = Vector3.new(225, 31, 189),
	[735] = Vector3.new(225, 31, 202),
	[736] = Vector3.new(225, 31, 215),
	[737] = Vector3.new(225, 31, 228),
	[738] = Vector3.new(225, 31, 241),
	[740] = Vector3.new(238, 31, 137),
	[741] = Vector3.new(238, 31, 150),
	[742] = Vector3.new(238, 31, 163),
	[743] = Vector3.new(238, 31, 176),
	[744] = Vector3.new(238, 31, 189),
	[745] = Vector3.new(238, 31, 202),
	[746] = Vector3.new(238, 31, 215),
	[747] = Vector3.new(238, 31, 228),
	[748] = Vector3.new(238, 31, 241),
	[750] = Vector3.new(251, 31, 137),
	[751] = Vector3.new(251, 31, 150),
	[752] = Vector3.new(251, 31, 163),
	[753] = Vector3.new(251, 31, 176),
	[754] = Vector3.new(251, 31, 189),
	[755] = Vector3.new(251, 31, 202),
	[756] = Vector3.new(251, 31, 215),
	[757] = Vector3.new(251, 31, 228),
	[758] = Vector3.new(251, 31, 241),
	[760] = Vector3.new(272, 31, 159),
	[761] = Vector3.new(272, 31, 172),
	[762] = Vector3.new(285, 31, 159),
	[763] = Vector3.new(285, 31, 172),
	[764] = Vector3.new(298, 31, 159),
	[765] = Vector3.new(298, 31, 172),
	[766] = Vector3.new(311, 31, 159),
	[767] = Vector3.new(311, 31, 172),
	[768] = Vector3.new(324, 31, 159),
	[769] = Vector3.new(324, 31, 172),
	[770] = Vector3.new(337, 31, 159),
	[771] = Vector3.new(337, 31, 172),
	[772] = Vector3.new(350, 31, 159),
	[773] = Vector3.new(350, 31, 172),
	[774] = Vector3.new(363, 31, 159),
	[775] = Vector3.new(363, 31, 172),
	[776] = Vector3.new(291, 49, 185),
	[777] = Vector3.new(291, 49, 198),
	[778] = Vector3.new(304, 49, 185),
	[779] = Vector3.new(304, 49, 198),
	[780] = Vector3.new(317, 49, 185),
	[781] = Vector3.new(317, 49, 198),
	[782] = Vector3.new(330, 49, 185),
	[783] = Vector3.new(330, 49, 198),
	[786] = Vector3.new(300, 59, 209),
	[787] = Vector3.new(300, 59, 222),
	[788] = Vector3.new(313, 59, 209),
	[789] = Vector3.new(313, 59, 222),
	[790] = Vector3.new(326, 59, 209),
	[791] = Vector3.new(326, 59, 222),
	[792] = Vector3.new(339, 59, 209),
	[793] = Vector3.new(339, 59, 222),
	[794] = Vector3.new(308, 71, 228),
	[795] = Vector3.new(308, 71, 241),
	[796] = Vector3.new(308, 71, 254),
	[797] = Vector3.new(321, 71, 228),
	[798] = Vector3.new(321, 71, 241),
	[799] = Vector3.new(321, 71, 254),
	[800] = Vector3.new(334, 71, 228),
	[802] = Vector3.new(334, 71, 254),
	[803] = Vector3.new(347, 71, 228),
	[804] = Vector3.new(347, 71, 241),
	[805] = Vector3.new(347, 71, 254),
	[806] = Vector3.new(-310, 69, 430),
	[807] = Vector3.new(-310, 69, 443),
	[808] = Vector3.new(-310, 69, 456),
	[809] = Vector3.new(-310, 69, 469),
	[810] = Vector3.new(-310, 69, 482),
	[811] = Vector3.new(-310, 69, 495),
	[812] = Vector3.new(-310, 69, 508),
	[813] = Vector3.new(-297, 69, 430),
	[814] = Vector3.new(-297, 69, 443),
	[815] = Vector3.new(-297, 69, 456),
	[816] = Vector3.new(-297, 69, 469),
	[817] = Vector3.new(-297, 69, 482),
	[818] = Vector3.new(-297, 69, 495),
	[819] = Vector3.new(-297, 69, 508),
	[820] = Vector3.new(-284, 69, 430),
	[821] = Vector3.new(-284, 69, 443),
	[822] = Vector3.new(-284, 69, 456),
	[823] = Vector3.new(-284, 69, 469),
	[824] = Vector3.new(-284, 69, 482),
	[825] = Vector3.new(-284, 69, 495),
	[826] = Vector3.new(-284, 69, 508),
	[827] = Vector3.new(-271, 69, 430),
	[828] = Vector3.new(-271, 69, 443),
	[829] = Vector3.new(-271, 69, 456),
	[830] = Vector3.new(-271, 69, 469),
	[831] = Vector3.new(-271, 69, 482),
	[832] = Vector3.new(-271, 69, 495),
	[833] = Vector3.new(-271, 69, 508),
	[834] = Vector3.new(-258, 69, 430),
	[835] = Vector3.new(-258, 69, 443),
	[836] = Vector3.new(-258, 69, 456),
	[837] = Vector3.new(-258, 69, 469),
	[838] = Vector3.new(-258, 69, 482),
	[839] = Vector3.new(-258, 69, 495),
	[840] = Vector3.new(-258, 69, 508),
	[841] = Vector3.new(-245, 69, 430),
	[842] = Vector3.new(-245, 69, 443),
	[843] = Vector3.new(-245, 69, 456),
	[844] = Vector3.new(-245, 69, 469),
	[845] = Vector3.new(-245, 69, 482),
	[846] = Vector3.new(-245, 69, 495),
	[847] = Vector3.new(-245, 69, 508),
	[848] = Vector3.new(-232, 69, 430),
	[849] = Vector3.new(-232, 69, 443),
	[850] = Vector3.new(-232, 69, 456),
	[851] = Vector3.new(-232, 69, 469),
	[852] = Vector3.new(-232, 69, 482),
	[853] = Vector3.new(-232, 69, 495),
	[854] = Vector3.new(-232, 69, 508),
	[855] = Vector3.new(-219, 69, 430),
	[856] = Vector3.new(-219, 69, 443),
	[857] = Vector3.new(-219, 69, 456),
	[858] = Vector3.new(-219, 69, 469),
	[859] = Vector3.new(-219, 69, 482),
	[860] = Vector3.new(-219, 69, 495),
	[861] = Vector3.new(-219, 69, 508),
	[862] = Vector3.new(-206, 69, 430),
	[863] = Vector3.new(-206, 69, 443),
	[864] = Vector3.new(-206, 69, 456),
	[865] = Vector3.new(-206, 69, 469),
	[866] = Vector3.new(-206, 69, 482),
	[867] = Vector3.new(-206, 69, 495),
	[868] = Vector3.new(-206, 69, 508),
	[869] = Vector3.new(-118, 2, 214),
	[870] = Vector3.new(-118, 2, 227),
	[871] = Vector3.new(-118, 2, 240),
	[872] = Vector3.new(-118, 2, 253),
	[873] = Vector3.new(-105, 2, 214),
	[874] = Vector3.new(-105, 2, 227),
	[875] = Vector3.new(-105, 2, 240),
	[876] = Vector3.new(-105, 2, 253),
	[877] = Vector3.new(-92, 2, 214),
	[878] = Vector3.new(-92, 2, 227),
	[879] = Vector3.new(-92, 2, 240),
	[880] = Vector3.new(-92, 2, 253),
	[881] = Vector3.new(-79, 2, 214),
	[882] = Vector3.new(-79, 2, 227),
	[883] = Vector3.new(-79, 2, 240),
	[884] = Vector3.new(-79, 2, 253),
	[885] = Vector3.new(-66, 2, 214),
	[886] = Vector3.new(-66, 2, 227),
	[887] = Vector3.new(-66, 2, 240),
	[888] = Vector3.new(-66, 2, 253),
	[889] = Vector3.new(-53, 2, 214),
	[890] = Vector3.new(-53, 2, 227),
	[891] = Vector3.new(-53, 2, 240),
	[892] = Vector3.new(-53, 2, 253),
	[893] = Vector3.new(-40, 2, 214),
	[894] = Vector3.new(-40, 2, 227),
	[895] = Vector3.new(-40, 2, 240),
	[896] = Vector3.new(-40, 2, 253),
	[897] = Vector3.new(-27, 2, 214),
	[898] = Vector3.new(-27, 2, 227),
	[899] = Vector3.new(-27, 2, 240),
	[900] = Vector3.new(-27, 2, 253),
	[901] = Vector3.new(-14, 2, 214),
	[902] = Vector3.new(-14, 2, 227),
	[903] = Vector3.new(-14, 2, 240),
	[904] = Vector3.new(-14, 2, 253),
	[905] = Vector3.new(-1, 2, 214),
	[906] = Vector3.new(-1, 2, 227),
	[907] = Vector3.new(-1, 2, 240),
	[908] = Vector3.new(-1, 2, 253),
	[909] = Vector3.new(12, 2, 214),
	[910] = Vector3.new(12, 2, 227),
	[911] = Vector3.new(12, 2, 240),
	[912] = Vector3.new(12, 2, 253),
	[913] = Vector3.new(25, 2, 214),
	[914] = Vector3.new(25, 2, 227),
	[915] = Vector3.new(25, 2, 240),
	[916] = Vector3.new(25, 2, 253),
	[917] = Vector3.new(38, 2, 214),
	[918] = Vector3.new(38, 2, 227),
	[919] = Vector3.new(38, 2, 240),
	[920] = Vector3.new(38, 2, 253),
	[921] = Vector3.new(51, 2, 214),
	[922] = Vector3.new(51, 2, 227),
	[923] = Vector3.new(51, 2, 240),
	[924] = Vector3.new(51, 2, 253),
	[925] = Vector3.new(20, 174, -241),
	[929] = Vector3.new(20, 174, -189),
	[930] = Vector3.new(20, 174, -176),
	[931] = Vector3.new(20, 174, -163),
	[932] = Vector3.new(20, 174, -150),
	[933] = Vector3.new(20, 174, -137),
	[934] = Vector3.new(20, 174, -124),
	[935] = Vector3.new(20, 174, -111),
	[936] = Vector3.new(33, 174, -241),
	[937] = Vector3.new(33, 174, -228),
	[938] = Vector3.new(33, 174, -215),
	[939] = Vector3.new(33, 174, -202),
	[940] = Vector3.new(33, 174, -189),
	[941] = Vector3.new(33, 174, -176),
	[942] = Vector3.new(33, 174, -163),
	[943] = Vector3.new(33, 174, -150),
	[944] = Vector3.new(33, 174, -137),
	[945] = Vector3.new(33, 174, -124),
	[946] = Vector3.new(33, 174, -111),
	[947] = Vector3.new(46, 174, -241),
	[948] = Vector3.new(46, 174, -228),
	[949] = Vector3.new(46, 174, -215),
	[950] = Vector3.new(46, 174, -202),
	[951] = Vector3.new(46, 174, -189),
	[952] = Vector3.new(46, 174, -176),
	[953] = Vector3.new(46, 174, -163),
	[954] = Vector3.new(46, 174, -150),
	[955] = Vector3.new(46, 174, -137),
	[956] = Vector3.new(46, 174, -124),
	[957] = Vector3.new(46, 174, -111),
	[958] = Vector3.new(59, 174, -241),
	[959] = Vector3.new(59, 174, -228),
	[960] = Vector3.new(59, 174, -215),
	[961] = Vector3.new(59, 174, -202),
	[962] = Vector3.new(59, 174, -189),
	[963] = Vector3.new(59, 174, -176),
	[964] = Vector3.new(59, 174, -163),
	[965] = Vector3.new(59, 174, -150),
	[966] = Vector3.new(59, 174, -137),
	[967] = Vector3.new(59, 174, -124),
	[968] = Vector3.new(59, 174, -111),
	[969] = Vector3.new(72, 174, -241),
	[970] = Vector3.new(72, 174, -228),
	[971] = Vector3.new(72, 174, -215),
	[972] = Vector3.new(72, 174, -202),
	[973] = Vector3.new(72, 174, -189),
	[974] = Vector3.new(72, 174, -176),
	[975] = Vector3.new(72, 174, -163),
	[976] = Vector3.new(72, 174, -150),
	[977] = Vector3.new(72, 174, -137),
	[978] = Vector3.new(72, 174, -124),
	[979] = Vector3.new(72, 174, -111),
	[980] = Vector3.new(85, 174, -241),
	[981] = Vector3.new(85, 174, -228),
	[982] = Vector3.new(85, 174, -215),
	[983] = Vector3.new(85, 174, -202),
	[984] = Vector3.new(85, 174, -189),
	[985] = Vector3.new(85, 174, -176),
	[986] = Vector3.new(85, 174, -163),
	[987] = Vector3.new(85, 174, -150),
	[988] = Vector3.new(85, 174, -137),
	[989] = Vector3.new(85, 174, -124),
	[990] = Vector3.new(85, 174, -111),
	[991] = Vector3.new(98, 174, -241),
	[992] = Vector3.new(98, 174, -228),
	[993] = Vector3.new(98, 174, -215),
	[994] = Vector3.new(98, 174, -202),
	[995] = Vector3.new(98, 174, -189),
	[996] = Vector3.new(98, 174, -176),
	[997] = Vector3.new(98, 174, -163),
	[998] = Vector3.new(98, 174, -150),
	[999] = Vector3.new(98, 174, -137),
	[1000] = Vector3.new(98, 174, -124),
	[1001] = Vector3.new(98, 174, -111),
	[1003] = Vector3.new(111, 174, -228),
	[1004] = Vector3.new(111, 174, -215),
	[1005] = Vector3.new(111, 174, -202),
	[1006] = Vector3.new(111, 174, -189),
	[1007] = Vector3.new(111, 174, -176),
	[1008] = Vector3.new(111, 174, -163),
	[1009] = Vector3.new(111, 174, -150),
	[1010] = Vector3.new(111, 174, -137),
	[1011] = Vector3.new(111, 174, -124),
	[1012] = Vector3.new(111, 174, -111),
	[1015] = Vector3.new(124, 174, -215),
	[1016] = Vector3.new(124, 174, -202),
	[1017] = Vector3.new(124, 174, -189),
	[1018] = Vector3.new(124, 174, -176),
	[1019] = Vector3.new(124, 174, -163),
	[1020] = Vector3.new(124, 174, -150),
	[1021] = Vector3.new(124, 174, -137),
	[1022] = Vector3.new(124, 174, -124),
	[1023] = Vector3.new(124, 174, -111),
	[1027] = Vector3.new(-44, 174, -129),
	[1028] = Vector3.new(-44, 174, -116),
	[1029] = Vector3.new(-44, 174, -103),
	[1030] = Vector3.new(-31, 174, -168),
	[1031] = Vector3.new(-31, 174, -155),
	[1032] = Vector3.new(-31, 174, -142),
	[1033] = Vector3.new(-31, 174, -129),
	[1034] = Vector3.new(-31, 174, -116),
	[1035] = Vector3.new(-31, 174, -103),
	[1036] = Vector3.new(-18, 174, -168),
	[1037] = Vector3.new(-18, 174, -155),
	[1038] = Vector3.new(-18, 174, -142),
	[1039] = Vector3.new(-18, 174, -129),
	[1040] = Vector3.new(-18, 174, -116),
	[1041] = Vector3.new(-18, 174, -103),
	[1048] = Vector3.new(-50, 230, -591),
	[1049] = Vector3.new(-50, 230, -578),
	[1050] = Vector3.new(-50, 230, -565),
	[1051] = Vector3.new(-50, 230, -552),
	[1052] = Vector3.new(-50, 230, -539),
	[1053] = Vector3.new(-50, 230, -526),
	[1054] = Vector3.new(-50, 230, -513),
	[1055] = Vector3.new(-50, 230, -500),
	[1056] = Vector3.new(-50, 230, -487),
	[1057] = Vector3.new(-50, 230, -474),
	[1058] = Vector3.new(-50, 230, -461),
	[1059] = Vector3.new(-37, 230, -591),
	[1060] = Vector3.new(-37, 230, -578),
	[1061] = Vector3.new(-37, 230, -565),
	[1062] = Vector3.new(-37, 230, -552),
	[1063] = Vector3.new(-37, 230, -539),
	[1064] = Vector3.new(-37, 230, -526),
	[1065] = Vector3.new(-37, 230, -513),
	[1066] = Vector3.new(-37, 230, -500),
	[1067] = Vector3.new(-37, 230, -487),
	[1068] = Vector3.new(-37, 230, -474),
	[1069] = Vector3.new(-37, 230, -461),
	[1070] = Vector3.new(-24, 230, -591),
	[1071] = Vector3.new(-24, 230, -578),
	[1072] = Vector3.new(-24, 230, -565),
	[1073] = Vector3.new(-24, 230, -552),
	[1074] = Vector3.new(-24, 230, -539),
	[1075] = Vector3.new(-24, 230, -526),
	[1076] = Vector3.new(-24, 230, -513),
	[1077] = Vector3.new(-24, 230, -500),
	[1078] = Vector3.new(-24, 230, -487),
	[1079] = Vector3.new(-24, 230, -474),
	[1080] = Vector3.new(-24, 230, -461),
	[1081] = Vector3.new(-11, 230, -591),
	[1082] = Vector3.new(-11, 230, -578),
	[1083] = Vector3.new(-11, 230, -565),
	[1084] = Vector3.new(-11, 230, -552),
	[1085] = Vector3.new(-11, 230, -539),
	[1086] = Vector3.new(-11, 230, -526),
	[1087] = Vector3.new(-11, 230, -513),
	[1088] = Vector3.new(-11, 230, -500),
	[1089] = Vector3.new(-11, 230, -487),
	[1090] = Vector3.new(-11, 230, -474),
	[1091] = Vector3.new(-11, 230, -461),
	[1092] = Vector3.new(2, 230, -591),
	[1093] = Vector3.new(2, 230, -578),
	[1094] = Vector3.new(2, 230, -565),
	[1095] = Vector3.new(2, 230, -552),
	[1096] = Vector3.new(2, 230, -539),
	[1097] = Vector3.new(2, 230, -526),
	[1098] = Vector3.new(2, 230, -513),
	[1099] = Vector3.new(2, 230, -500),
	[1100] = Vector3.new(2, 230, -487),
	[1101] = Vector3.new(2, 230, -474),
	[1102] = Vector3.new(2, 230, -461),
	[1110] = Vector3.new(15, 230, -500),
	[1111] = Vector3.new(15, 230, -487),
	[1112] = Vector3.new(15, 230, -474),
	[1113] = Vector3.new(15, 230, -461),
	[1121] = Vector3.new(28, 230, -500),
	[1122] = Vector3.new(28, 230, -487),
	[1123] = Vector3.new(28, 230, -474),
	[1124] = Vector3.new(28, 230, -461),
	[1132] = Vector3.new(41, 230, -500),
	[1133] = Vector3.new(41, 230, -487),
	[1134] = Vector3.new(41, 230, -474),
	[1135] = Vector3.new(41, 230, -461),
	[1143] = Vector3.new(54, 230, -500),
	[1144] = Vector3.new(54, 230, -487),
	[1145] = Vector3.new(54, 230, -474),
	[1146] = Vector3.new(54, 230, -461),
	[1147] = Vector3.new(67, 230, -591),
	[1148] = Vector3.new(67, 230, -578),
	[1149] = Vector3.new(67, 230, -565),
	[1150] = Vector3.new(67, 230, -552),
	[1151] = Vector3.new(67, 230, -539),
	[1152] = Vector3.new(67, 230, -526),
	[1153] = Vector3.new(67, 230, -513),
	[1154] = Vector3.new(67, 230, -500),
	[1155] = Vector3.new(67, 230, -487),
	[1156] = Vector3.new(67, 230, -474),
	[1157] = Vector3.new(67, 230, -461),
	[1158] = Vector3.new(80, 230, -591),
	[1159] = Vector3.new(80, 230, -578),
	[1160] = Vector3.new(80, 230, -565),
	[1161] = Vector3.new(80, 230, -552),
	[1162] = Vector3.new(80, 230, -539),
	[1163] = Vector3.new(80, 230, -526),
	[1164] = Vector3.new(80, 230, -513),
	[1165] = Vector3.new(80, 230, -500),
	[1166] = Vector3.new(80, 230, -487),
	[1167] = Vector3.new(80, 230, -474),
	[1168] = Vector3.new(80, 230, -461),
	[1169] = Vector3.new(93, 230, -591),
	[1170] = Vector3.new(93, 230, -578),
	[1171] = Vector3.new(93, 230, -565),
	[1172] = Vector3.new(93, 230, -552),
	[1173] = Vector3.new(93, 230, -539),
	[1174] = Vector3.new(93, 230, -526),
	[1175] = Vector3.new(93, 230, -513),
	[1176] = Vector3.new(93, 230, -500),
	[1177] = Vector3.new(93, 230, -487),
	[1178] = Vector3.new(93, 230, -474),
	[1179] = Vector3.new(93, 230, -461),
	[1180] = Vector3.new(106, 230, -591),
	[1181] = Vector3.new(106, 230, -578),
	[1182] = Vector3.new(106, 230, -565),
	[1183] = Vector3.new(106, 230, -552),
	[1184] = Vector3.new(106, 230, -539),
	[1185] = Vector3.new(106, 230, -526),
	[1186] = Vector3.new(106, 230, -513),
	[1187] = Vector3.new(106, 230, -500),
	[1188] = Vector3.new(106, 230, -487),
	[1189] = Vector3.new(106, 230, -474),
	[1190] = Vector3.new(106, 230, -461),
	[1191] = Vector3.new(119, 230, -591),
	[1192] = Vector3.new(119, 230, -578),
	[1193] = Vector3.new(119, 230, -565),
	[1194] = Vector3.new(119, 230, -552),
	[1195] = Vector3.new(119, 230, -539),
	[1196] = Vector3.new(119, 230, -526),
	[1197] = Vector3.new(119, 230, -513),
	[1198] = Vector3.new(119, 230, -500),
	[1199] = Vector3.new(119, 230, -487),
	[1200] = Vector3.new(119, 230, -474),
	[1201] = Vector3.new(119, 230, -461),
	[1202] = Vector3.new(-157, 1, 71),
	[1203] = Vector3.new(-157, 1, 84),
	[1204] = Vector3.new(-157, 1, 97),
	[1205] = Vector3.new(-157, 1, 110),
	[1206] = Vector3.new(-157, 1, 123),
	[1207] = Vector3.new(-157, 1, 136),
	[1208] = Vector3.new(-157, 1, 149),
	[1209] = Vector3.new(-157, 1, 162),
	[1210] = Vector3.new(-157, 1, 175),
	[1211] = Vector3.new(-157, 1, 188),
	[1213] = Vector3.new(-144, 1, 71),
	[1214] = Vector3.new(-144, 1, 84),
	[1215] = Vector3.new(-144, 1, 97),
	[1216] = Vector3.new(-144, 1, 110),
	[1217] = Vector3.new(-144, 1, 123),
	[1218] = Vector3.new(-144, 1, 136),
	[1219] = Vector3.new(-144, 1, 149),
	[1220] = Vector3.new(-144, 1, 162),
	[1221] = Vector3.new(-144, 1, 175),
	[1222] = Vector3.new(-144, 1, 188),
	[1223] = Vector3.new(-144, 1, 201),
	[1224] = Vector3.new(-131, 1, 71),
	[1225] = Vector3.new(-131, 1, 84),
	[1226] = Vector3.new(-131, 1, 97),
	[1227] = Vector3.new(-131, 1, 110),
	[1228] = Vector3.new(-131, 1, 123),
	[1231] = Vector3.new(-131, 1, 162),
	[1232] = Vector3.new(-131, 1, 175),
	[1233] = Vector3.new(-131, 1, 188),
	[1234] = Vector3.new(-131, 1, 201),
	[1235] = Vector3.new(-118, 1, 71),
	[1236] = Vector3.new(-118, 1, 84),
	[1237] = Vector3.new(-118, 1, 97),
	[1238] = Vector3.new(-118, 1, 110),
	[1239] = Vector3.new(-118, 1, 123),
	[1240] = Vector3.new(-118, 1, 136),
	[1241] = Vector3.new(-118, 1, 149),
	[1242] = Vector3.new(-118, 1, 162),
	[1243] = Vector3.new(-118, 1, 175),
	[1244] = Vector3.new(-118, 1, 188),
	[1245] = Vector3.new(-118, 1, 201),
	[1246] = Vector3.new(-105, 1, 71),
	[1247] = Vector3.new(-105, 1, 84),
	[1248] = Vector3.new(-105, 1, 97),
	[1249] = Vector3.new(-105, 1, 110),
	[1250] = Vector3.new(-105, 1, 123),
	[1251] = Vector3.new(-105, 1, 136),
	[1252] = Vector3.new(-105, 1, 149),
	[1253] = Vector3.new(-105, 1, 162),
	[1254] = Vector3.new(-105, 1, 175),
	[1255] = Vector3.new(-105, 1, 188),
	[1256] = Vector3.new(-105, 1, 201),
	[1257] = Vector3.new(-92, 1, 71),
	[1258] = Vector3.new(-92, 1, 84),
	[1259] = Vector3.new(-92, 1, 97),
	[1260] = Vector3.new(-92, 1, 110),
	[1261] = Vector3.new(-92, 1, 123),
	[1262] = Vector3.new(-92, 1, 136),
	[1263] = Vector3.new(-92, 1, 149),
	[1264] = Vector3.new(-92, 1, 162),
	[1265] = Vector3.new(-92, 1, 175),
	[1266] = Vector3.new(-92, 1, 188),
	[1267] = Vector3.new(-92, 1, 201),
	[1268] = Vector3.new(-79, 1, 71),
	[1269] = Vector3.new(-79, 1, 84),
	[1270] = Vector3.new(-79, 1, 97),
	[1271] = Vector3.new(-79, 1, 110),
	[1272] = Vector3.new(-79, 1, 123),
	[1273] = Vector3.new(-79, 1, 136),
	[1274] = Vector3.new(-79, 1, 149),
	[1275] = Vector3.new(-79, 1, 162),
	[1276] = Vector3.new(-79, 1, 175),
	[1277] = Vector3.new(-79, 1, 188),
	[1278] = Vector3.new(-79, 1, 201),
	[1279] = Vector3.new(-66, 1, 71),
	[1280] = Vector3.new(-66, 1, 84),
	[1281] = Vector3.new(-66, 1, 97),
	[1282] = Vector3.new(-66, 1, 110),
	[1283] = Vector3.new(-66, 1, 123),
	[1284] = Vector3.new(-66, 1, 136),
	[1285] = Vector3.new(-66, 1, 149),
	[1286] = Vector3.new(-66, 1, 162),
	[1287] = Vector3.new(-66, 1, 175),
	[1288] = Vector3.new(-66, 1, 188),
	[1289] = Vector3.new(-66, 1, 201),
	[1290] = Vector3.new(-53, 1, 71),
	[1291] = Vector3.new(-53, 1, 84),
	[1292] = Vector3.new(-53, 1, 97),
	[1294] = Vector3.new(-53, 1, 123),
	[1295] = Vector3.new(-53, 1, 136),
	[1296] = Vector3.new(-53, 1, 149),
	[1297] = Vector3.new(-53, 1, 162),
	[1298] = Vector3.new(-53, 1, 175),
	[1299] = Vector3.new(-53, 1, 188),
	[1300] = Vector3.new(-53, 1, 201),
	[1301] = Vector3.new(-40, 1, 71),
	[1302] = Vector3.new(-40, 1, 84),
	[1303] = Vector3.new(-40, 1, 97),
	[1304] = Vector3.new(-40, 1, 110),
	[1305] = Vector3.new(-40, 1, 123),
	[1306] = Vector3.new(-40, 1, 136),
	[1307] = Vector3.new(-40, 1, 149),
	[1308] = Vector3.new(-40, 1, 162),
	[1309] = Vector3.new(-40, 1, 175),
	[1310] = Vector3.new(-40, 1, 188),
	[1311] = Vector3.new(-40, 1, 201),
	[1312] = Vector3.new(-27, 1, 71),
	[1313] = Vector3.new(-27, 1, 84),
	[1314] = Vector3.new(-27, 1, 97),
	[1315] = Vector3.new(-27, 1, 110),
	[1316] = Vector3.new(-27, 1, 123),
	[1317] = Vector3.new(-27, 1, 136),
	[1318] = Vector3.new(-27, 1, 149),
	[1319] = Vector3.new(-27, 1, 162),
	[1320] = Vector3.new(-27, 1, 175),
	[1321] = Vector3.new(-27, 1, 188),
	[1322] = Vector3.new(-27, 1, 201),
	[1323] = Vector3.new(-535, 121, 470),
	[1324] = Vector3.new(-535, 121, 483),
	[1325] = Vector3.new(-535, 121, 496),
	[1326] = Vector3.new(-535, 121, 509),
	[1327] = Vector3.new(-535, 121, 522),
	[1328] = Vector3.new(-535, 121, 535),
	[1329] = Vector3.new(-535, 121, 548),
	[1330] = Vector3.new(-535, 121, 561),
	[1331] = Vector3.new(-535, 121, 574),
	[1332] = Vector3.new(-535, 121, 587),
	[1333] = Vector3.new(-535, 121, 600),
	[1334] = Vector3.new(-522, 121, 470),
	[1335] = Vector3.new(-522, 121, 483),
	[1336] = Vector3.new(-522, 121, 496),
	[1337] = Vector3.new(-522, 121, 509),
	[1338] = Vector3.new(-522, 121, 522),
	[1339] = Vector3.new(-522, 121, 535),
	[1340] = Vector3.new(-522, 121, 548),
	[1341] = Vector3.new(-522, 121, 561),
	[1342] = Vector3.new(-522, 121, 574),
	[1343] = Vector3.new(-522, 121, 587),
	[1344] = Vector3.new(-522, 121, 600),
	[1345] = Vector3.new(-509, 121, 470),
	[1346] = Vector3.new(-509, 121, 483),
	[1347] = Vector3.new(-509, 121, 496),
	[1348] = Vector3.new(-509, 121, 509),
	[1349] = Vector3.new(-509, 121, 522),
	[1350] = Vector3.new(-509, 121, 535),
	[1351] = Vector3.new(-509, 121, 548),
	[1352] = Vector3.new(-509, 121, 561),
	[1353] = Vector3.new(-509, 121, 574),
	[1354] = Vector3.new(-509, 121, 587),
	[1355] = Vector3.new(-509, 121, 600),
	[1356] = Vector3.new(-496, 121, 470),
	[1357] = Vector3.new(-496, 121, 483),
	[1358] = Vector3.new(-496, 121, 496),
	[1359] = Vector3.new(-496, 121, 509),
	[1360] = Vector3.new(-496, 121, 522),
	[1361] = Vector3.new(-496, 121, 535),
	[1362] = Vector3.new(-496, 121, 548),
	[1363] = Vector3.new(-496, 121, 561),
	[1364] = Vector3.new(-496, 121, 574),
	[1365] = Vector3.new(-496, 121, 587),
	[1366] = Vector3.new(-496, 121, 600),
	[1367] = Vector3.new(-483, 121, 470),
	[1368] = Vector3.new(-483, 121, 483),
	[1369] = Vector3.new(-483, 121, 496),
	[1370] = Vector3.new(-483, 121, 509),
	[1371] = Vector3.new(-483, 121, 522),
	[1372] = Vector3.new(-483, 121, 535),
	[1373] = Vector3.new(-483, 121, 548),
	[1374] = Vector3.new(-483, 121, 561),
	[1375] = Vector3.new(-483, 121, 574),
	[1376] = Vector3.new(-483, 121, 587),
	[1377] = Vector3.new(-483, 121, 600),
	[1378] = Vector3.new(-470, 121, 470),
	[1379] = Vector3.new(-470, 121, 483),
	[1380] = Vector3.new(-470, 121, 496),
	[1381] = Vector3.new(-470, 121, 509),
	[1382] = Vector3.new(-470, 121, 522),
	[1383] = Vector3.new(-470, 121, 535),
	[1384] = Vector3.new(-470, 121, 548),
	[1385] = Vector3.new(-470, 121, 561),
	[1386] = Vector3.new(-470, 121, 574),
	[1387] = Vector3.new(-470, 121, 587),
	[1388] = Vector3.new(-470, 121, 600),
	[1389] = Vector3.new(-457, 121, 470),
	[1390] = Vector3.new(-457, 121, 483),
	[1391] = Vector3.new(-457, 121, 496),
	[1392] = Vector3.new(-457, 121, 509),
	[1393] = Vector3.new(-457, 121, 522),
	[1394] = Vector3.new(-457, 121, 535),
	[1395] = Vector3.new(-457, 121, 548),
	[1396] = Vector3.new(-457, 121, 561),
	[1397] = Vector3.new(-457, 121, 574),
	[1398] = Vector3.new(-457, 121, 587),
	[1399] = Vector3.new(-457, 121, 600),
	[1400] = Vector3.new(-444, 121, 470),
	[1401] = Vector3.new(-444, 121, 483),
	[1402] = Vector3.new(-444, 121, 496),
	[1403] = Vector3.new(-444, 121, 509),
	[1404] = Vector3.new(-444, 121, 522),
	[1405] = Vector3.new(-444, 121, 535),
	[1406] = Vector3.new(-444, 121, 548),
	[1407] = Vector3.new(-444, 121, 561),
	[1408] = Vector3.new(-444, 121, 574),
	[1409] = Vector3.new(-444, 121, 587),
	[1410] = Vector3.new(-444, 121, 600),
	[1411] = Vector3.new(-544, 136, 369),
	[1412] = Vector3.new(-544, 136, 382),
	[1413] = Vector3.new(-544, 136, 395),
	[1414] = Vector3.new(-544, 136, 408),
	[1415] = Vector3.new(-544, 136, 421),
	[1416] = Vector3.new(-544, 136, 434),
	[1417] = Vector3.new(-544, 136, 447),
	[1418] = Vector3.new(-544, 136, 460),
	[1419] = Vector3.new(-531, 136, 369),
	[1420] = Vector3.new(-531, 136, 382),
	[1421] = Vector3.new(-531, 136, 395),
	[1422] = Vector3.new(-531, 136, 408),
	[1423] = Vector3.new(-531, 136, 421),
	[1424] = Vector3.new(-531, 136, 434),
	[1425] = Vector3.new(-531, 136, 447),
	[1426] = Vector3.new(-531, 136, 460),
	[1427] = Vector3.new(-518, 136, 369),
	[1428] = Vector3.new(-518, 136, 382),
	[1429] = Vector3.new(-518, 136, 395),
	[1430] = Vector3.new(-518, 136, 408),
	[1431] = Vector3.new(-518, 136, 421),
	[1432] = Vector3.new(-518, 136, 434),
	[1433] = Vector3.new(-518, 136, 447),
	[1434] = Vector3.new(-518, 136, 460),
	[1435] = Vector3.new(-505, 136, 369),
	[1437] = Vector3.new(-505, 136, 395),
	[1438] = Vector3.new(-505, 136, 408),
	[1439] = Vector3.new(-505, 136, 421),
	[1442] = Vector3.new(-505, 136, 460),
	[1443] = Vector3.new(-492, 136, 369),
	[1444] = Vector3.new(-492, 136, 382),
	[1445] = Vector3.new(-492, 136, 395),
	[1448] = Vector3.new(-492, 136, 434),
	[1449] = Vector3.new(-492, 136, 447),
	[1450] = Vector3.new(-492, 136, 460),
	[1451] = Vector3.new(-479, 136, 369),
	[1452] = Vector3.new(-479, 136, 382),
	[1453] = Vector3.new(-479, 136, 395),
	[1456] = Vector3.new(-479, 136, 434),
	[1457] = Vector3.new(-479, 136, 447),
	[1458] = Vector3.new(-479, 136, 460),
	[1459] = Vector3.new(-466, 136, 369),
	[1460] = Vector3.new(-466, 136, 382),
	[1461] = Vector3.new(-466, 136, 395),
	[1462] = Vector3.new(-466, 136, 408),
	[1463] = Vector3.new(-466, 136, 421),
	[1464] = Vector3.new(-466, 136, 434),
	[1465] = Vector3.new(-466, 136, 447),
	[1466] = Vector3.new(-466, 136, 460),
	[1467] = Vector3.new(-453, 136, 369),
	[1468] = Vector3.new(-453, 136, 382),
	[1469] = Vector3.new(-453, 136, 395),
	[1470] = Vector3.new(-453, 136, 408),
	[1471] = Vector3.new(-453, 136, 421),
	[1472] = Vector3.new(-453, 136, 434),
	[1473] = Vector3.new(-453, 136, 447),
	[1474] = Vector3.new(-453, 136, 460),
	[1475] = Vector3.new(-440, 136, 369),
	[1476] = Vector3.new(-440, 136, 382),
	[1477] = Vector3.new(-440, 136, 395),
	[1478] = Vector3.new(-440, 136, 408),
	[1479] = Vector3.new(-440, 136, 421),
	[1480] = Vector3.new(-440, 136, 434),
	[1481] = Vector3.new(-440, 136, 447),
	[1482] = Vector3.new(-440, 136, 460),
	[1483] = Vector3.new(-372, 66, -252),
	[1484] = Vector3.new(-372, 66, -239),
	[1485] = Vector3.new(-372, 66, -226),
	[1486] = Vector3.new(-359, 66, -252),
	[1487] = Vector3.new(-359, 66, -239),
	[1488] = Vector3.new(-359, 66, -226),
	[1489] = Vector3.new(-346, 66, -252),
	[1490] = Vector3.new(-346, 66, -239),
	[1491] = Vector3.new(-346, 66, -226),
	[1492] = Vector3.new(-333, 66, -252),
	[1493] = Vector3.new(-333, 66, -239),
	[1494] = Vector3.new(-333, 66, -226),
	[1495] = Vector3.new(-320, 66, -252),
	[1496] = Vector3.new(-320, 66, -239),
	[1497] = Vector3.new(-320, 66, -226),
	[1498] = Vector3.new(-307, 66, -252),
	[1499] = Vector3.new(-307, 66, -239),
	[1500] = Vector3.new(-307, 66, -226),
	[1501] = Vector3.new(-294, 66, -252),
	[1502] = Vector3.new(-294, 66, -239),
	[1503] = Vector3.new(-294, 66, -226),
	[1504] = Vector3.new(-281, 66, -252),
	[1505] = Vector3.new(-281, 66, -239),
	[1506] = Vector3.new(-281, 66, -226),
	[1507] = Vector3.new(-268, 66, -252),
	[1508] = Vector3.new(-268, 66, -239),
	[1509] = Vector3.new(-268, 66, -226),
	[1510] = Vector3.new(-255, 66, -252),
	[1511] = Vector3.new(-255, 66, -239),
	[1512] = Vector3.new(-255, 66, -226),
	[1513] = Vector3.new(-242, 66, -252),
	[1514] = Vector3.new(-242, 66, -239),
	[1515] = Vector3.new(-242, 66, -226),
	[1517] = Vector3.new(-435, 66, -48),
	[1518] = Vector3.new(-435, 66, -35),
	[1519] = Vector3.new(-435, 66, -22),
	[1520] = Vector3.new(-435, 66, -9),
	[1521] = Vector3.new(-435, 66, 4),
	[1522] = Vector3.new(-435, 66, 17),
	[1523] = Vector3.new(-435, 66, 30),
	[1526] = Vector3.new(-422, 66, -61),
	[1527] = Vector3.new(-422, 66, -48),
	[1528] = Vector3.new(-422, 66, -35),
	[1529] = Vector3.new(-422, 66, -22),
	[1530] = Vector3.new(-422, 66, -9),
	[1531] = Vector3.new(-422, 66, 4),
	[1532] = Vector3.new(-422, 66, 17),
	[1533] = Vector3.new(-422, 66, 30),
	[1534] = Vector3.new(-422, 66, 43),
	[1536] = Vector3.new(-409, 66, -61),
	[1537] = Vector3.new(-409, 66, -48),
	[1538] = Vector3.new(-409, 66, -35),
	[1539] = Vector3.new(-409, 66, -22),
	[1540] = Vector3.new(-409, 66, -9),
	[1541] = Vector3.new(-409, 66, 4),
	[1542] = Vector3.new(-409, 66, 17),
	[1543] = Vector3.new(-409, 66, 30),
	[1544] = Vector3.new(-409, 66, 43),
	[1545] = Vector3.new(-409, 66, 56),
	[1546] = Vector3.new(-396, 66, -61),
	[1547] = Vector3.new(-396, 66, -48),
	[1548] = Vector3.new(-396, 66, -35),
	[1549] = Vector3.new(-396, 66, -22),
	[1550] = Vector3.new(-396, 66, -9),
	[1551] = Vector3.new(-396, 66, 4),
	[1552] = Vector3.new(-396, 66, 17),
	[1553] = Vector3.new(-396, 66, 30),
	[1554] = Vector3.new(-396, 66, 43),
	[1555] = Vector3.new(-396, 66, 56),
	[1556] = Vector3.new(-383, 66, -61),
	[1557] = Vector3.new(-383, 66, -48),
	[1558] = Vector3.new(-383, 66, -35),
	[1559] = Vector3.new(-383, 66, -22),
	[1560] = Vector3.new(-383, 66, -9),
	[1561] = Vector3.new(-383, 66, 4),
	[1562] = Vector3.new(-383, 66, 17),
	[1563] = Vector3.new(-383, 66, 30),
	[1564] = Vector3.new(-383, 66, 43),
	[1565] = Vector3.new(-383, 66, 56),
	[1566] = Vector3.new(-474, 66, -110),
	[1567] = Vector3.new(-474, 66, -97),
	[1568] = Vector3.new(-474, 66, -84),
	[1569] = Vector3.new(-461, 66, -110),
	[1570] = Vector3.new(-461, 66, -97),
	[1571] = Vector3.new(-461, 66, -84),
	[1573] = Vector3.new(-448, 66, -97),
	[1574] = Vector3.new(-448, 66, -84),
	[1576] = Vector3.new(-435, 66, -97),
	[1577] = Vector3.new(-435, 66, -84),
	[1580] = Vector3.new(-422, 66, -84),
	[1583] = Vector3.new(-409, 66, -84),
	[1585] = Vector3.new(-396, 66, -97),
	[1586] = Vector3.new(-396, 66, -84),
	[1587] = Vector3.new(-383, 66, -110),
	[1588] = Vector3.new(-383, 66, -97),
	[1589] = Vector3.new(-383, 66, -84),
	[1590] = Vector3.new(-474, 88, -129),
	[1591] = Vector3.new(-474, 88, -116),
	[1592] = Vector3.new(-461, 88, -129),
	[1593] = Vector3.new(-461, 88, -116),
	[1594] = Vector3.new(-448, 88, -129),
	[1595] = Vector3.new(-448, 88, -116),
	[1596] = Vector3.new(-435, 88, -129),
	[1597] = Vector3.new(-435, 88, -116),
	[1598] = Vector3.new(-422, 88, -129),
	[1599] = Vector3.new(-422, 88, -116),
	[1600] = Vector3.new(-409, 88, -129),
	[1601] = Vector3.new(-409, 88, -116),
	[1602] = Vector3.new(-396, 88, -129),
	[1603] = Vector3.new(-396, 88, -116),
	[1604] = Vector3.new(-383, 88, -129),
	[1605] = Vector3.new(-383, 88, -116),
	[1606] = Vector3.new(-396, 88, -245),
	[1607] = Vector3.new(-396, 88, -232),
	[1608] = Vector3.new(-396, 88, -219),
	[1609] = Vector3.new(-396, 88, -206),
	[1610] = Vector3.new(-396, 88, -193),
	[1611] = Vector3.new(-396, 88, -180),
	[1612] = Vector3.new(-396, 88, -167),
	[1613] = Vector3.new(-396, 88, -154),
	[1614] = Vector3.new(-396, 88, -141),
	[1615] = Vector3.new(-383, 88, -245),
	[1616] = Vector3.new(-383, 88, -232),
	[1617] = Vector3.new(-383, 88, -219),
	[1618] = Vector3.new(-383, 88, -206),
	[1619] = Vector3.new(-383, 88, -193),
	[1620] = Vector3.new(-383, 88, -180),
	[1621] = Vector3.new(-383, 88, -167),
	[1622] = Vector3.new(-383, 88, -154),
	[1623] = Vector3.new(-383, 88, -141),
	[1624] = Vector3.new(-472, 102, -247),
	[1625] = Vector3.new(-472, 102, -234),
	[1626] = Vector3.new(-472, 102, -221),
	[1627] = Vector3.new(-472, 102, -208),
	[1628] = Vector3.new(-459, 102, -247),
	[1629] = Vector3.new(-459, 102, -234),
	[1630] = Vector3.new(-459, 102, -221),
	[1631] = Vector3.new(-459, 102, -208),
	[1632] = Vector3.new(-446, 102, -247),
	[1633] = Vector3.new(-446, 102, -234),
	[1634] = Vector3.new(-446, 102, -221),
	[1635] = Vector3.new(-446, 102, -208),
	[1636] = Vector3.new(-470, 109, -188),
	[1637] = Vector3.new(-470, 109, -175),
	[1638] = Vector3.new(-470, 109, -162),
	[1639] = Vector3.new(-470, 109, -149),
	[1640] = Vector3.new(-470, 109, -136),
	[1641] = Vector3.new(-457, 109, -188),
	[1644] = Vector3.new(-457, 109, -149),
	[1645] = Vector3.new(-457, 109, -136),
	[1646] = Vector3.new(-444, 109, -188),
	[1649] = Vector3.new(-444, 109, -149),
	[1650] = Vector3.new(-444, 109, -136),
	[1651] = Vector3.new(-431, 109, -188),
	[1652] = Vector3.new(-431, 109, -175),
	[1655] = Vector3.new(-431, 109, -136),
	[1656] = Vector3.new(-418, 109, -188),
	[1657] = Vector3.new(-418, 109, -175),
	[1658] = Vector3.new(-418, 109, -162),
	[1659] = Vector3.new(-418, 109, -149),
	[1660] = Vector3.new(-418, 109, -136),
	[1661] = Vector3.new(-405, 109, -188),
	[1662] = Vector3.new(-405, 109, -175),
	[1663] = Vector3.new(-405, 109, -162),
	[1664] = Vector3.new(-405, 109, -149),
	[1665] = Vector3.new(-405, 109, -136),
	[1667] = Vector3.new(-531, 66, -10),
	[1668] = Vector3.new(-531, 66, 3),
	[1669] = Vector3.new(-531, 66, 16),
	[1671] = Vector3.new(-518, 66, -23),
	[1675] = Vector3.new(-518, 66, 29),
	[1676] = Vector3.new(-505, 66, -23),
	[1680] = Vector3.new(-505, 66, 29),
	[1681] = Vector3.new(-492, 66, -23),
	[1682] = Vector3.new(-492, 66, -10),
	[1683] = Vector3.new(-492, 66, 3),
	[1684] = Vector3.new(-492, 66, 16),
	[1685] = Vector3.new(-492, 66, 29),
	[1686] = Vector3.new(-479, 66, -23),
	[1687] = Vector3.new(-479, 66, -10),
	[1688] = Vector3.new(-479, 66, 3),
	[1689] = Vector3.new(-479, 66, 16),
	[1690] = Vector3.new(-479, 66, 29),
	[1691] = Vector3.new(-466, 66, -23),
	[1692] = Vector3.new(-466, 66, -10),
	[1693] = Vector3.new(-466, 66, 3),
	[1694] = Vector3.new(-466, 66, 16),
	[1695] = Vector3.new(-466, 66, 29),
	[1696] = Vector3.new(197, 66, -247),
	[1697] = Vector3.new(197, 66, -234),
	[1698] = Vector3.new(197, 66, -221),
	[1699] = Vector3.new(197, 66, -208),
	[1700] = Vector3.new(197, 66, -195),
	[1701] = Vector3.new(197, 66, -182),
	[1702] = Vector3.new(197, 66, -169),
	[1703] = Vector3.new(210, 66, -247),
	[1704] = Vector3.new(210, 66, -234),
	[1705] = Vector3.new(210, 66, -221),
	[1706] = Vector3.new(210, 66, -208),
	[1707] = Vector3.new(210, 66, -195),
	[1708] = Vector3.new(210, 66, -182),
	[1709] = Vector3.new(210, 66, -169),
	[1710] = Vector3.new(223, 66, -247),
	[1711] = Vector3.new(223, 66, -234),
	[1712] = Vector3.new(223, 66, -221),
	[1713] = Vector3.new(223, 66, -208),
	[1714] = Vector3.new(223, 66, -195),
	[1715] = Vector3.new(223, 66, -182),
	[1716] = Vector3.new(223, 66, -169),
	[1717] = Vector3.new(236, 66, -247),
	[1718] = Vector3.new(236, 66, -234),
	[1719] = Vector3.new(236, 66, -221),
	[1720] = Vector3.new(236, 66, -208),
	[1721] = Vector3.new(236, 66, -195),
	[1722] = Vector3.new(236, 66, -182),
	[1723] = Vector3.new(236, 66, -169),
	[1724] = Vector3.new(249, 66, -247),
	[1725] = Vector3.new(249, 66, -234),
	[1726] = Vector3.new(249, 66, -221),
	[1727] = Vector3.new(249, 66, -208),
	[1728] = Vector3.new(249, 66, -195),
	[1729] = Vector3.new(249, 66, -182),
	[1730] = Vector3.new(249, 66, -169),
	[1731] = Vector3.new(262, 66, -247),
	[1732] = Vector3.new(262, 66, -234),
	[1733] = Vector3.new(262, 66, -221),
	[1734] = Vector3.new(262, 66, -208),
	[1735] = Vector3.new(262, 66, -195),
	[1736] = Vector3.new(262, 66, -182),
	[1737] = Vector3.new(262, 66, -169),
	[1738] = Vector3.new(275, 66, -247),
	[1739] = Vector3.new(275, 66, -234),
	[1740] = Vector3.new(275, 66, -221),
	[1741] = Vector3.new(275, 66, -208),
	[1742] = Vector3.new(275, 66, -195),
	[1743] = Vector3.new(275, 66, -182),
	[1744] = Vector3.new(275, 66, -169),
	[1745] = Vector3.new(288, 66, -247),
	[1746] = Vector3.new(288, 66, -234),
	[1747] = Vector3.new(288, 66, -221),
	[1748] = Vector3.new(288, 66, -208),
	[1749] = Vector3.new(288, 66, -195),
	[1750] = Vector3.new(288, 66, -182),
	[1751] = Vector3.new(288, 66, -169),
	[1752] = Vector3.new(301, 66, -247),
	[1753] = Vector3.new(301, 66, -234),
	[1754] = Vector3.new(301, 66, -221),
	[1755] = Vector3.new(301, 66, -208),
	[1756] = Vector3.new(301, 66, -195),
	[1757] = Vector3.new(301, 66, -182),
	[1758] = Vector3.new(301, 66, -169),
	[1759] = Vector3.new(314, 66, -247),
	[1760] = Vector3.new(314, 66, -234),
	[1761] = Vector3.new(314, 66, -221),
	[1762] = Vector3.new(314, 66, -208),
	[1763] = Vector3.new(314, 66, -195),
	[1764] = Vector3.new(314, 66, -182),
	[1765] = Vector3.new(314, 66, -169),
	[1766] = Vector3.new(130, 66, -139),
	[1767] = Vector3.new(130, 66, -126),
	[1768] = Vector3.new(130, 66, -113),
	[1769] = Vector3.new(130, 66, -100),
	[1770] = Vector3.new(130, 66, -87),
	[1771] = Vector3.new(143, 66, -139),
	[1772] = Vector3.new(143, 66, -126),
	[1773] = Vector3.new(143, 66, -113),
	[1774] = Vector3.new(143, 66, -100),
	[1775] = Vector3.new(143, 66, -87),
	[1776] = Vector3.new(156, 66, -139),
	[1777] = Vector3.new(156, 66, -126),
	[1778] = Vector3.new(156, 66, -113),
	[1779] = Vector3.new(156, 66, -100),
	[1780] = Vector3.new(156, 66, -87),
	[1781] = Vector3.new(169, 66, -139),
	[1782] = Vector3.new(169, 66, -126),
	[1783] = Vector3.new(169, 66, -113),
	[1784] = Vector3.new(169, 66, -100),
	[1785] = Vector3.new(169, 66, -87),
	[1786] = Vector3.new(182, 66, -139),
	[1787] = Vector3.new(182, 66, -126),
	[1788] = Vector3.new(182, 66, -113),
	[1789] = Vector3.new(182, 66, -100),
	[1790] = Vector3.new(182, 66, -87),
	[1792] = Vector3.new(195, 66, -126),
	[1793] = Vector3.new(195, 66, -113),
	[1794] = Vector3.new(195, 66, -100),
	[1795] = Vector3.new(195, 66, -87),
	[1797] = Vector3.new(208, 66, -126),
	[1798] = Vector3.new(208, 66, -113),
	[1799] = Vector3.new(208, 66, -100),
	[1800] = Vector3.new(208, 66, -87),
	[1801] = Vector3.new(221, 66, -139),
	[1802] = Vector3.new(221, 66, -126),
	[1803] = Vector3.new(221, 66, -113),
	[1804] = Vector3.new(221, 66, -100),
	[1805] = Vector3.new(221, 66, -87),
	[1806] = Vector3.new(234, 66, -139),
	[1807] = Vector3.new(234, 66, -126),
	[1808] = Vector3.new(234, 66, -113),
	[1809] = Vector3.new(234, 66, -100),
	[1810] = Vector3.new(234, 66, -87),
	[1811] = Vector3.new(247, 66, -139),
	[1812] = Vector3.new(247, 66, -126),
	[1813] = Vector3.new(247, 66, -113),
	[1814] = Vector3.new(247, 66, -100),
	[1815] = Vector3.new(247, 66, -87),
	[1816] = Vector3.new(260, 66, -139),
	[1817] = Vector3.new(260, 66, -126),
	[1818] = Vector3.new(260, 66, -113),
	[1819] = Vector3.new(260, 66, -100),
	[1820] = Vector3.new(260, 66, -87),
	[1821] = Vector3.new(273, 66, -139),
	[1822] = Vector3.new(273, 66, -126),
	[1823] = Vector3.new(273, 66, -113),
	[1824] = Vector3.new(273, 66, -100),
	[1825] = Vector3.new(273, 66, -87),
	[1826] = Vector3.new(286, 66, -139),
	[1827] = Vector3.new(286, 66, -126),
	[1828] = Vector3.new(286, 66, -113),
	[1829] = Vector3.new(286, 66, -100),
	[1830] = Vector3.new(286, 66, -87),
	[1831] = Vector3.new(-389, 18, 90),
	[1832] = Vector3.new(-389, 18, 103),
	[1833] = Vector3.new(-389, 18, 116),
	[1838] = Vector3.new(-376, 18, 90),
	[1839] = Vector3.new(-376, 18, 103),
	[1840] = Vector3.new(-376, 18, 116),
	[1841] = Vector3.new(-376, 18, 129),
	[1842] = Vector3.new(-376, 18, 142),
	[1843] = Vector3.new(-376, 18, 155),
	[1844] = Vector3.new(-376, 18, 168),
	[1845] = Vector3.new(-363, 18, 90),
	[1846] = Vector3.new(-363, 18, 103),
	[1847] = Vector3.new(-363, 18, 116),
	[1848] = Vector3.new(-363, 18, 129),
	[1849] = Vector3.new(-363, 18, 142),
	[1850] = Vector3.new(-363, 18, 155),
	[1851] = Vector3.new(-363, 18, 168),
	[1852] = Vector3.new(-350, 18, 90),
	[1853] = Vector3.new(-350, 18, 103),
	[1854] = Vector3.new(-350, 18, 116),
	[1855] = Vector3.new(-350, 18, 129),
	[1856] = Vector3.new(-350, 18, 142),
	[1857] = Vector3.new(-350, 18, 155),
	[1858] = Vector3.new(-350, 18, 168),
	[1859] = Vector3.new(-337, 18, 90),
	[1860] = Vector3.new(-337, 18, 103),
	[1861] = Vector3.new(-337, 18, 116),
	[1862] = Vector3.new(-337, 18, 129),
	[1863] = Vector3.new(-337, 18, 142),
	[1864] = Vector3.new(-337, 18, 155),
	[1865] = Vector3.new(-337, 18, 168),
	[1866] = Vector3.new(-324, 18, 90),
	[1867] = Vector3.new(-324, 18, 103),
	[1868] = Vector3.new(-324, 18, 116),
	[1869] = Vector3.new(-324, 18, 129),
	[1870] = Vector3.new(-324, 18, 142),
	[1871] = Vector3.new(-324, 18, 155),
	[1872] = Vector3.new(-324, 18, 168),
	[1873] = Vector3.new(-311, 18, 90),
	[1874] = Vector3.new(-311, 18, 103),
	[1875] = Vector3.new(-311, 18, 116),
	[1876] = Vector3.new(-311, 18, 129),
	[1877] = Vector3.new(-311, 18, 142),
	[1878] = Vector3.new(-311, 18, 155),
	[1879] = Vector3.new(-311, 18, 168),
	[1880] = Vector3.new(-298, 18, 90),
	[1881] = Vector3.new(-298, 18, 103),
	[1882] = Vector3.new(-298, 18, 116),
	[1883] = Vector3.new(-298, 18, 129),
	[1884] = Vector3.new(-298, 18, 142),
	[1885] = Vector3.new(-298, 18, 155),
	[1886] = Vector3.new(-298, 18, 168),
	[1887] = Vector3.new(-285, 18, 90),
	[1888] = Vector3.new(-285, 18, 103),
	[1889] = Vector3.new(-285, 18, 116),
	[1890] = Vector3.new(-285, 18, 129),
	[1891] = Vector3.new(-285, 18, 142),
	[1892] = Vector3.new(-285, 18, 155),
	[1893] = Vector3.new(-285, 18, 168),
	[1894] = Vector3.new(-272, 18, 90),
	[1895] = Vector3.new(-272, 18, 103),
	[1896] = Vector3.new(-272, 18, 116),
	[1897] = Vector3.new(-272, 18, 129),
	[1898] = Vector3.new(-272, 18, 142),
	[1899] = Vector3.new(-272, 18, 155),
	[1900] = Vector3.new(-272, 18, 168),
	[1906] = Vector3.new(-379, 18, 188),
	[1907] = Vector3.new(-379, 18, 201),
	[1908] = Vector3.new(-379, 18, 214),
	[1909] = Vector3.new(-379, 18, 227),
	[1910] = Vector3.new(-379, 18, 240),
	[1911] = Vector3.new(-366, 18, 188),
	[1912] = Vector3.new(-366, 18, 201),
	[1913] = Vector3.new(-366, 18, 214),
	[1914] = Vector3.new(-366, 18, 227),
	[1915] = Vector3.new(-366, 18, 240),
	[1916] = Vector3.new(-353, 18, 188),
	[1917] = Vector3.new(-353, 18, 201),
	[1918] = Vector3.new(-353, 18, 214),
	[1919] = Vector3.new(-353, 18, 227),
	[1920] = Vector3.new(-353, 18, 240),
	[1921] = Vector3.new(-340, 18, 188),
	[1922] = Vector3.new(-340, 18, 201),
	[1923] = Vector3.new(-340, 18, 214),
	[1924] = Vector3.new(-340, 18, 227),
	[1925] = Vector3.new(-340, 18, 240),
	[1926] = Vector3.new(-327, 18, 188),
	[1927] = Vector3.new(-327, 18, 201),
	[1928] = Vector3.new(-327, 18, 214),
	[1929] = Vector3.new(-327, 18, 227),
	[1930] = Vector3.new(-327, 18, 240),
	[1931] = Vector3.new(-314, 18, 188),
	[1932] = Vector3.new(-314, 18, 201),
	[1933] = Vector3.new(-314, 18, 214),
	[1934] = Vector3.new(-314, 18, 227),
	[1935] = Vector3.new(-314, 18, 240),
	[1936] = Vector3.new(-423, 44, 264),
	[1937] = Vector3.new(-423, 44, 277),
	[1938] = Vector3.new(-423, 44, 290),
	[1939] = Vector3.new(-423, 44, 303),
	[1940] = Vector3.new(-410, 44, 264),
	[1943] = Vector3.new(-410, 44, 303),
	[1944] = Vector3.new(-397, 44, 264),
	[1945] = Vector3.new(-397, 44, 277),
	[1946] = Vector3.new(-397, 44, 290),
	[1947] = Vector3.new(-397, 44, 303),
	[1948] = Vector3.new(-384, 44, 264),
	[1949] = Vector3.new(-384, 44, 277),
	[1950] = Vector3.new(-384, 44, 290),
	[1951] = Vector3.new(-384, 44, 303),
	[1952] = Vector3.new(-371, 44, 264),
	[1953] = Vector3.new(-371, 44, 277),
	[1954] = Vector3.new(-371, 44, 290),
	[1955] = Vector3.new(-371, 44, 303),
	[1956] = Vector3.new(-358, 44, 264),
	[1957] = Vector3.new(-358, 44, 277),
	[1958] = Vector3.new(-358, 44, 290),
	[1959] = Vector3.new(-358, 44, 303),
	[1961] = Vector3.new(-345, 44, 277),
	[1962] = Vector3.new(-345, 44, 290),
	[1963] = Vector3.new(-345, 44, 303),
	[1965] = Vector3.new(-332, 44, 277),
	[1966] = Vector3.new(-332, 44, 290),
	[1967] = Vector3.new(-332, 44, 303),
	[1969] = Vector3.new(-319, 44, 277),
	[1970] = Vector3.new(-319, 44, 290),
	[1971] = Vector3.new(-319, 44, 303),
	[1973] = Vector3.new(-306, 44, 277),
	[1974] = Vector3.new(-306, 44, 290),
	[1975] = Vector3.new(-306, 44, 303),
	[1977] = Vector3.new(-293, 44, 277),
	[1978] = Vector3.new(-293, 44, 290),
	[1979] = Vector3.new(-293, 44, 303),
	[1980] = Vector3.new(-385, 18, 317),
	[1981] = Vector3.new(-385, 18, 330),
	[1982] = Vector3.new(-372, 18, 317),
	[1984] = Vector3.new(-359, 18, 317),
	[1985] = Vector3.new(-359, 18, 330),
	[1986] = Vector3.new(-346, 18, 317),
	[1987] = Vector3.new(-346, 18, 330),
	[1988] = Vector3.new(-333, 18, 317),
	[1989] = Vector3.new(-333, 18, 330),
	[1990] = Vector3.new(-320, 18, 317),
	[1991] = Vector3.new(-320, 18, 330),
	[1992] = Vector3.new(-307, 18, 317),
	[1993] = Vector3.new(-307, 18, 330),
	[1994] = Vector3.new(-294, 18, 317),
	[1995] = Vector3.new(-294, 18, 330),
	[1996] = Vector3.new(-281, 18, 317),
	[1997] = Vector3.new(-281, 18, 330),
	[1998] = Vector3.new(-382, 66, 175),
	[1999] = Vector3.new(-382, 66, 188),
	[2005] = Vector3.new(-369, 66, 175),
	[2006] = Vector3.new(-369, 66, 188),
	[2010] = Vector3.new(-369, 66, 240),
	[2011] = Vector3.new(-369, 66, 253),
	[2012] = Vector3.new(-356, 66, 175),
	[2013] = Vector3.new(-356, 66, 188),
	[2017] = Vector3.new(-356, 66, 240),
	[2018] = Vector3.new(-356, 66, 253),
	[2019] = Vector3.new(-343, 66, 175),
	[2020] = Vector3.new(-343, 66, 188),
	[2021] = Vector3.new(-343, 66, 201),
	[2022] = Vector3.new(-343, 66, 214),
	[2023] = Vector3.new(-343, 66, 227),
	[2024] = Vector3.new(-343, 66, 240),
	[2026] = Vector3.new(-330, 66, 175),
	[2027] = Vector3.new(-330, 66, 188),
	[2028] = Vector3.new(-330, 66, 201),
	[2029] = Vector3.new(-330, 66, 214),
	[2030] = Vector3.new(-330, 66, 227),
	[2031] = Vector3.new(-330, 66, 240),
	[2033] = Vector3.new(-317, 66, 175),
	[2034] = Vector3.new(-317, 66, 188),
	[2035] = Vector3.new(-317, 66, 201),
	[2036] = Vector3.new(-317, 66, 214),
	[2037] = Vector3.new(-317, 66, 227),
	[2038] = Vector3.new(-317, 66, 240),
	[2039] = Vector3.new(-317, 66, 253),
	[2040] = Vector3.new(-304, 66, 175),
	[2041] = Vector3.new(-304, 66, 188),
	[2042] = Vector3.new(-304, 66, 201),
	[2043] = Vector3.new(-304, 66, 214),
	[2044] = Vector3.new(-304, 66, 227),
	[2045] = Vector3.new(-304, 66, 240),
	[2046] = Vector3.new(-304, 66, 253),
	[2047] = Vector3.new(-379, 48, 359),
	[2048] = Vector3.new(-379, 48, 372),
	[2049] = Vector3.new(-379, 48, 385),
	[2050] = Vector3.new(-379, 48, 398),
	[2051] = Vector3.new(-366, 48, 359),
	[2052] = Vector3.new(-366, 48, 372),
	[2053] = Vector3.new(-366, 48, 385),
	[2054] = Vector3.new(-366, 48, 398),
	[2055] = Vector3.new(-353, 48, 359),
	[2056] = Vector3.new(-353, 48, 372),
	[2057] = Vector3.new(-353, 48, 385),
	[2059] = Vector3.new(-340, 48, 359),
	[2060] = Vector3.new(-340, 48, 372),
	[2061] = Vector3.new(-340, 48, 385),
	[2062] = Vector3.new(-340, 48, 398),
	[2063] = Vector3.new(-327, 48, 359),
	[2064] = Vector3.new(-327, 48, 372),
	[2065] = Vector3.new(-327, 48, 385),
	[2066] = Vector3.new(-327, 48, 398),
	[2067] = Vector3.new(-314, 48, 359),
	[2068] = Vector3.new(-314, 48, 372),
	[2069] = Vector3.new(-314, 48, 385),
	[2070] = Vector3.new(-314, 48, 398),
	[2071] = Vector3.new(-301, 48, 359),
	[2072] = Vector3.new(-301, 48, 372),
	[2073] = Vector3.new(-301, 48, 385),
	[2074] = Vector3.new(-301, 48, 398),
	[2075] = Vector3.new(-523, 48, 384),
	[2076] = Vector3.new(-523, 48, 397),
	[2077] = Vector3.new(-523, 48, 410),
	[2078] = Vector3.new(-510, 48, 384),
	[2079] = Vector3.new(-510, 48, 397),
	[2080] = Vector3.new(-510, 48, 410),
	[2081] = Vector3.new(-497, 48, 384),
	[2082] = Vector3.new(-497, 48, 397),
	[2084] = Vector3.new(-484, 48, 384),
	[2085] = Vector3.new(-484, 48, 397),
	[2087] = Vector3.new(-471, 48, 384),
	[2088] = Vector3.new(-471, 48, 397),
	[2090] = Vector3.new(-458, 48, 384),
	[2091] = Vector3.new(-458, 48, 397),
	[2093] = Vector3.new(-445, 48, 384),
	[2094] = Vector3.new(-445, 48, 397),
	[2096] = Vector3.new(-432, 48, 384),
	[2097] = Vector3.new(-432, 48, 397),
	[2099] = Vector3.new(-419, 48, 384),
	[2100] = Vector3.new(-419, 48, 397),
	[2103] = Vector3.new(-406, 48, 397),
	[2105] = Vector3.new(-393, 48, 384),
	[2106] = Vector3.new(-393, 48, 397),
	[2107] = Vector3.new(-393, 48, 410),
	[2120] = Vector3.new(-496, 48, 427),
	[2121] = Vector3.new(-496, 48, 440),
	[2122] = Vector3.new(-496, 48, 453),
	[2123] = Vector3.new(-496, 48, 466),
	[2124] = Vector3.new(-496, 48, 479),
	[2125] = Vector3.new(-496, 48, 492),
	[2126] = Vector3.new(-496, 48, 505),
	[2127] = Vector3.new(-496, 48, 518),
	[2128] = Vector3.new(-496, 48, 531),
	[2129] = Vector3.new(-496, 48, 544),
	[2130] = Vector3.new(-496, 48, 557),
	[2131] = Vector3.new(-496, 48, 570),
	[2144] = Vector3.new(-432, 70, 426),
	[2145] = Vector3.new(-432, 70, 439),
	[2146] = Vector3.new(-432, 70, 452),
	[2147] = Vector3.new(-432, 70, 465),
	[2148] = Vector3.new(-419, 70, 426),
	[2149] = Vector3.new(-419, 70, 439),
	[2150] = Vector3.new(-419, 70, 452),
	[2151] = Vector3.new(-419, 70, 465),
	[2152] = Vector3.new(-406, 70, 426),
	[2153] = Vector3.new(-406, 70, 439),
	[2154] = Vector3.new(-406, 70, 452),
	[2155] = Vector3.new(-406, 70, 465),
	[2156] = Vector3.new(-393, 70, 426),
	[2157] = Vector3.new(-393, 70, 439),
	[2158] = Vector3.new(-393, 70, 452),
	[2159] = Vector3.new(-393, 70, 465),
	[2168] = Vector3.new(-358, 80, 449),
	[2169] = Vector3.new(-358, 80, 462),
	[2170] = Vector3.new(-345, 80, 436),
	[2171] = Vector3.new(-345, 80, 449),
	[2172] = Vector3.new(-345, 80, 462),
	[2173] = Vector3.new(-332, 80, 436),
	[2174] = Vector3.new(-332, 80, 449),
	[2175] = Vector3.new(-332, 80, 462),
	[2176] = Vector3.new(-319, 80, 436),
	[2177] = Vector3.new(-319, 80, 449),
	[2178] = Vector3.new(-319, 80, 462),
	[2179] = Vector3.new(-14, 2, 162),
	[2180] = Vector3.new(-14, 2, 175),
	[2181] = Vector3.new(-14, 2, 188),
	[2182] = Vector3.new(-14, 2, 201),
	[2183] = Vector3.new(-1, 2, 162),
	[2184] = Vector3.new(-1, 2, 175),
	[2185] = Vector3.new(-1, 2, 188),
	[2186] = Vector3.new(-1, 2, 201),
	[2187] = Vector3.new(12, 2, 162),
	[2188] = Vector3.new(12, 2, 175),
	[2189] = Vector3.new(12, 2, 188),
	[2190] = Vector3.new(12, 2, 201),
	[2191] = Vector3.new(25, 2, 162),
	[2192] = Vector3.new(25, 2, 175),
	[2193] = Vector3.new(25, 2, 188),
	[2194] = Vector3.new(25, 2, 201),
	[2195] = Vector3.new(38, 2, 162),
	[2196] = Vector3.new(38, 2, 175),
	[2197] = Vector3.new(38, 2, 188),
	[2198] = Vector3.new(38, 2, 201),
	[2199] = Vector3.new(51, 2, 162),
	[2200] = Vector3.new(51, 2, 175),
	[2201] = Vector3.new(51, 2, 188),
	[2202] = Vector3.new(51, 2, 201),
	[2203] = Vector3.new(-196, 2, 267),
	[2204] = Vector3.new(-196, 2, 280),
	[2205] = Vector3.new(-196, 2, 293),
	[2206] = Vector3.new(-196, 2, 306),
	[2207] = Vector3.new(-196, 2, 319),
	[2208] = Vector3.new(-196, 2, 332),
	[2210] = Vector3.new(-183, 2, 267),
	[2211] = Vector3.new(-183, 2, 280),
	[2212] = Vector3.new(-183, 2, 293),
	[2213] = Vector3.new(-183, 2, 306),
	[2214] = Vector3.new(-183, 2, 319),
	[2215] = Vector3.new(-183, 2, 332),
	[2217] = Vector3.new(-170, 2, 267),
	[2218] = Vector3.new(-170, 2, 280),
	[2219] = Vector3.new(-170, 2, 293),
	[2220] = Vector3.new(-170, 2, 306),
	[2221] = Vector3.new(-170, 2, 319),
	[2222] = Vector3.new(-170, 2, 332),
	[2224] = Vector3.new(-157, 2, 267),
	[2225] = Vector3.new(-157, 2, 280),
	[2226] = Vector3.new(-157, 2, 293),
	[2227] = Vector3.new(-157, 2, 306),
	[2228] = Vector3.new(-157, 2, 319),
	[2229] = Vector3.new(-157, 2, 332),
	[2231] = Vector3.new(-144, 2, 267),
	[2232] = Vector3.new(-144, 2, 280),
	[2233] = Vector3.new(-144, 2, 293),
	[2234] = Vector3.new(-144, 2, 306),
	[2235] = Vector3.new(-144, 2, 319),
	[2236] = Vector3.new(-144, 2, 332),
	[2238] = Vector3.new(-131, 2, 267),
	[2239] = Vector3.new(-131, 2, 280),
	[2240] = Vector3.new(-131, 2, 293),
	[2241] = Vector3.new(-131, 2, 306),
	[2242] = Vector3.new(-131, 2, 319),
	[2243] = Vector3.new(-131, 2, 332),
	[2245] = Vector3.new(-118, 2, 267),
	[2246] = Vector3.new(-118, 2, 280),
	[2247] = Vector3.new(-118, 2, 293),
	[2248] = Vector3.new(-118, 2, 306),
	[2249] = Vector3.new(-118, 2, 319),
	[2250] = Vector3.new(-118, 2, 332),
	[2252] = Vector3.new(-105, 2, 267),
	[2253] = Vector3.new(-105, 2, 280),
	[2254] = Vector3.new(-105, 2, 293),
	[2255] = Vector3.new(-105, 2, 306),
	[2256] = Vector3.new(-105, 2, 319),
	[2257] = Vector3.new(-105, 2, 332),
	[2259] = Vector3.new(-92, 2, 267),
	[2260] = Vector3.new(-92, 2, 280),
	[2261] = Vector3.new(-92, 2, 293),
	[2262] = Vector3.new(-92, 2, 306),
	[2263] = Vector3.new(-92, 2, 319),
	[2264] = Vector3.new(-92, 2, 332),
	[2267] = Vector3.new(-79, 2, 280),
	[2268] = Vector3.new(-79, 2, 293),
	[2269] = Vector3.new(-79, 2, 306),
	[2270] = Vector3.new(-79, 2, 319),
	[2271] = Vector3.new(-79, 2, 332),
	[2273] = Vector3.new(-66, 2, 267),
	[2274] = Vector3.new(-66, 2, 280),
	[2275] = Vector3.new(-66, 2, 293),
	[2276] = Vector3.new(-66, 2, 306),
	[2277] = Vector3.new(-66, 2, 319),
	[2278] = Vector3.new(-66, 2, 332),
	[2280] = Vector3.new(-53, 2, 267),
	[2282] = Vector3.new(-53, 2, 293),
	[2283] = Vector3.new(-53, 2, 306),
	[2284] = Vector3.new(-53, 2, 319),
	[2285] = Vector3.new(-53, 2, 332),
	[2287] = Vector3.new(-40, 2, 267),
	[2289] = Vector3.new(-40, 2, 293),
	[2290] = Vector3.new(-40, 2, 306),
	[2291] = Vector3.new(-40, 2, 319),
	[2292] = Vector3.new(-40, 2, 332),
	[2294] = Vector3.new(-27, 2, 267),
	[2295] = Vector3.new(-27, 2, 280),
	[2296] = Vector3.new(-27, 2, 293),
	[2297] = Vector3.new(-27, 2, 306),
	[2298] = Vector3.new(-27, 2, 319),
	[2299] = Vector3.new(-27, 2, 332),
	[2302] = Vector3.new(-14, 2, 280),
	[2303] = Vector3.new(-14, 2, 293),
	[2304] = Vector3.new(-14, 2, 306),
	[2305] = Vector3.new(-14, 2, 319),
	[2306] = Vector3.new(-14, 2, 332),
	[2309] = Vector3.new(-1, 2, 280),
	[2310] = Vector3.new(-1, 2, 293),
	[2311] = Vector3.new(-1, 2, 306),
	[2312] = Vector3.new(-1, 2, 319),
	[2313] = Vector3.new(-1, 2, 332),
	[2315] = Vector3.new(12, 2, 267),
	[2316] = Vector3.new(12, 2, 280),
	[2317] = Vector3.new(12, 2, 293),
	[2318] = Vector3.new(12, 2, 306),
	[2319] = Vector3.new(12, 2, 319),
	[2320] = Vector3.new(12, 2, 332),
	[2321] = Vector3.new(12, 2, 345),
	[2322] = Vector3.new(25, 2, 267),
	[2323] = Vector3.new(25, 2, 280),
	[2324] = Vector3.new(25, 2, 293),
	[2325] = Vector3.new(25, 2, 306),
	[2326] = Vector3.new(25, 2, 319),
	[2329] = Vector3.new(38, 2, 267),
	[2330] = Vector3.new(38, 2, 280),
	[2331] = Vector3.new(38, 2, 293),
	[2332] = Vector3.new(38, 2, 306),
	[2333] = Vector3.new(38, 2, 319),
	[2336] = Vector3.new(51, 2, 267),
	[2337] = Vector3.new(51, 2, 280),
	[2338] = Vector3.new(51, 2, 293),
	[2339] = Vector3.new(51, 2, 306),
	[2340] = Vector3.new(51, 2, 319),
	[2343] = Vector3.new(-273, 2, 288),
	[2344] = Vector3.new(-273, 2, 301),
	[2346] = Vector3.new(-260, 2, 288),
	[2347] = Vector3.new(-260, 2, 301),
	[2348] = Vector3.new(-260, 2, 314),
	[2349] = Vector3.new(-247, 2, 288),
	[2350] = Vector3.new(-247, 2, 301),
	[2351] = Vector3.new(-247, 2, 314),
	[2352] = Vector3.new(-234, 2, 288),
	[2353] = Vector3.new(-234, 2, 301),
	[2354] = Vector3.new(-234, 2, 314),
	[2355] = Vector3.new(-221, 2, 288),
	[2356] = Vector3.new(-221, 2, 301),
	[2357] = Vector3.new(-221, 2, 314),
	[2358] = Vector3.new(-208, 2, 288),
	[2359] = Vector3.new(-208, 2, 301),
	[2360] = Vector3.new(-208, 2, 314),
	[2361] = Vector3.new(25, 2, 133),
	[2362] = Vector3.new(25, 2, 146),
	[2363] = Vector3.new(38, 2, 133),
	[2364] = Vector3.new(38, 2, 146),
	[2366] = Vector3.new(51, 2, 146),
	[2367] = Vector3.new(67, 17, 167),
	[2368] = Vector3.new(67, 17, 180),
	[2369] = Vector3.new(67, 17, 193),
	[2370] = Vector3.new(67, 17, 206),
	[2371] = Vector3.new(67, 17, 219),
	[2372] = Vector3.new(67, 17, 232),
	[2373] = Vector3.new(67, 17, 245),
	[2374] = Vector3.new(80, 17, 167),
	[2375] = Vector3.new(80, 17, 180),
	[2376] = Vector3.new(80, 17, 193),
	[2377] = Vector3.new(80, 17, 206),
	[2378] = Vector3.new(80, 17, 219),
	[2379] = Vector3.new(80, 17, 232),
	[2380] = Vector3.new(80, 17, 245),
	[2381] = Vector3.new(93, 17, 167),
	[2382] = Vector3.new(93, 17, 180),
	[2383] = Vector3.new(93, 17, 193),
	[2384] = Vector3.new(93, 17, 206),
	[2385] = Vector3.new(93, 17, 219),
	[2386] = Vector3.new(93, 17, 232),
	[2388] = Vector3.new(-94, 18, -61),
	[2389] = Vector3.new(-94, 18, -48),
	[2390] = Vector3.new(-94, 18, -35),
	[2391] = Vector3.new(-94, 18, -22),
	[2392] = Vector3.new(-94, 18, -9),
	[2393] = Vector3.new(-94, 18, 4),
	[2394] = Vector3.new(-94, 18, 17),
	[2395] = Vector3.new(-94, 18, 30),
	[2396] = Vector3.new(-94, 18, 43),
	[2397] = Vector3.new(-81, 18, -61),
	[2398] = Vector3.new(-81, 18, -48),
	[2399] = Vector3.new(-81, 18, -35),
	[2400] = Vector3.new(-81, 18, -22),
	[2401] = Vector3.new(-81, 18, -9),
	[2402] = Vector3.new(-81, 18, 4),
	[2403] = Vector3.new(-81, 18, 17),
	[2404] = Vector3.new(-81, 18, 30),
	[2405] = Vector3.new(-81, 18, 43),
	[2406] = Vector3.new(-68, 18, -61),
	[2407] = Vector3.new(-68, 18, -48),
	[2408] = Vector3.new(-68, 18, -35),
	[2409] = Vector3.new(-68, 18, -22),
	[2410] = Vector3.new(-68, 18, -9),
	[2411] = Vector3.new(-68, 18, 4),
	[2412] = Vector3.new(-68, 18, 17),
	[2413] = Vector3.new(-68, 18, 30),
	[2414] = Vector3.new(-68, 18, 43),
	[2415] = Vector3.new(-55, 18, -61),
	[2416] = Vector3.new(-55, 18, -48),
	[2417] = Vector3.new(-55, 18, -35),
	[2418] = Vector3.new(-55, 18, -22),
	[2419] = Vector3.new(-55, 18, -9),
	[2420] = Vector3.new(-55, 18, 4),
	[2421] = Vector3.new(-55, 18, 17),
	[2422] = Vector3.new(-55, 18, 30),
	[2423] = Vector3.new(-55, 18, 43),
	[2424] = Vector3.new(-42, 18, -61),
	[2425] = Vector3.new(-42, 18, -48),
	[2426] = Vector3.new(-42, 18, -35),
	[2427] = Vector3.new(-42, 18, -22),
	[2428] = Vector3.new(-42, 18, -9),
	[2429] = Vector3.new(-42, 18, 4),
	[2430] = Vector3.new(-42, 18, 17),
	[2431] = Vector3.new(-42, 18, 30),
	[2432] = Vector3.new(-42, 18, 43),
	[2433] = Vector3.new(-29, 18, -61),
	[2434] = Vector3.new(-29, 18, -48),
	[2435] = Vector3.new(-29, 18, -35),
	[2436] = Vector3.new(-29, 18, -22),
	[2437] = Vector3.new(-29, 18, -9),
	[2438] = Vector3.new(-29, 18, 4),
	[2439] = Vector3.new(-29, 18, 17),
	[2440] = Vector3.new(-29, 18, 30),
	[2441] = Vector3.new(-29, 18, 43),
	[2442] = Vector3.new(-16, 18, -61),
	[2443] = Vector3.new(-16, 18, -48),
	[2444] = Vector3.new(-16, 18, -35),
	[2445] = Vector3.new(-16, 18, -22),
	[2446] = Vector3.new(-16, 18, -9),
	[2447] = Vector3.new(-16, 18, 4),
	[2448] = Vector3.new(-16, 18, 17),
	[2449] = Vector3.new(-16, 18, 30),
	[2450] = Vector3.new(-16, 18, 43),
	[2451] = Vector3.new(-3, 18, -61),
	[2452] = Vector3.new(-3, 18, -48),
	[2453] = Vector3.new(-3, 18, -35),
	[2454] = Vector3.new(-3, 18, -22),
	[2455] = Vector3.new(-3, 18, -9),
	[2456] = Vector3.new(-3, 18, 4),
	[2457] = Vector3.new(-3, 18, 17),
	[2458] = Vector3.new(-3, 18, 30),
	[2459] = Vector3.new(-3, 18, 43),
	[2460] = Vector3.new(10, 18, -61),
	[2461] = Vector3.new(10, 18, -48),
	[2462] = Vector3.new(10, 18, -35),
	[2463] = Vector3.new(10, 18, -22),
	[2464] = Vector3.new(10, 18, -9),
	[2465] = Vector3.new(10, 18, 4),
	[2466] = Vector3.new(10, 18, 17),
	[2467] = Vector3.new(10, 18, 30),
	[2468] = Vector3.new(10, 18, 43),
	[2470] = Vector3.new(64, 63, 272),
	[2471] = Vector3.new(64, 63, 285),
	[2473] = Vector3.new(64, 63, 311),
	[2474] = Vector3.new(64, 63, 324),
	[2475] = Vector3.new(77, 63, 259),
	[2476] = Vector3.new(77, 63, 272),
	[2477] = Vector3.new(77, 63, 285),
	[2478] = Vector3.new(77, 63, 298),
	[2479] = Vector3.new(77, 63, 311),
	[2480] = Vector3.new(77, 63, 324),
	[2481] = Vector3.new(90, 63, 259),
	[2482] = Vector3.new(90, 63, 272),
	[2483] = Vector3.new(90, 63, 285),
	[2484] = Vector3.new(90, 63, 298),
	[2485] = Vector3.new(90, 63, 311),
	[2486] = Vector3.new(90, 63, 324),
	[2487] = Vector3.new(103, 63, 259),
	[2488] = Vector3.new(103, 63, 272),
	[2489] = Vector3.new(103, 63, 285),
	[2490] = Vector3.new(103, 63, 298),
	[2491] = Vector3.new(103, 63, 311),
	[2493] = Vector3.new(-218, 18, -61),
	[2494] = Vector3.new(-218, 18, -48),
	[2495] = Vector3.new(-218, 18, -35),
	[2496] = Vector3.new(-218, 18, -22),
	[2497] = Vector3.new(-218, 18, -9),
	[2498] = Vector3.new(-218, 18, 4),
	[2499] = Vector3.new(-218, 18, 17),
	[2500] = Vector3.new(-218, 18, 30),
	[2501] = Vector3.new(-218, 18, 43),
	[2502] = Vector3.new(-205, 18, -61),
	[2503] = Vector3.new(-205, 18, -48),
	[2504] = Vector3.new(-205, 18, -35),
	[2505] = Vector3.new(-205, 18, -22),
	[2506] = Vector3.new(-205, 18, -9),
	[2507] = Vector3.new(-205, 18, 4),
	[2508] = Vector3.new(-205, 18, 17),
	[2509] = Vector3.new(-205, 18, 30),
	[2510] = Vector3.new(-205, 18, 43),
	[2511] = Vector3.new(-192, 18, -61),
	[2512] = Vector3.new(-192, 18, -48),
	[2513] = Vector3.new(-192, 18, -35),
	[2514] = Vector3.new(-192, 18, -22),
	[2515] = Vector3.new(-192, 18, -9),
	[2516] = Vector3.new(-192, 18, 4),
	[2517] = Vector3.new(-192, 18, 17),
	[2518] = Vector3.new(-192, 18, 30),
	[2519] = Vector3.new(-192, 18, 43),
	[2520] = Vector3.new(-179, 18, -61),
	[2521] = Vector3.new(-179, 18, -48),
	[2522] = Vector3.new(-179, 18, -35),
	[2523] = Vector3.new(-179, 18, -22),
	[2524] = Vector3.new(-179, 18, -9),
	[2525] = Vector3.new(-179, 18, 4),
	[2526] = Vector3.new(-179, 18, 17),
	[2527] = Vector3.new(-179, 18, 30),
	[2528] = Vector3.new(-179, 18, 43),
	[2529] = Vector3.new(-166, 18, -61),
	[2530] = Vector3.new(-166, 18, -48),
	[2531] = Vector3.new(-166, 18, -35),
	[2532] = Vector3.new(-166, 18, -22),
	[2533] = Vector3.new(-166, 18, -9),
	[2534] = Vector3.new(-166, 18, 4),
	[2535] = Vector3.new(-166, 18, 17),
	[2536] = Vector3.new(-166, 18, 30),
	[2537] = Vector3.new(-166, 18, 43),
	[2538] = Vector3.new(-153, 18, -61),
	[2539] = Vector3.new(-153, 18, -48),
	[2540] = Vector3.new(-153, 18, -35),
	[2541] = Vector3.new(-153, 18, -22),
	[2542] = Vector3.new(-153, 18, -9),
	[2543] = Vector3.new(-153, 18, 4),
	[2544] = Vector3.new(-153, 18, 17),
	[2545] = Vector3.new(-153, 18, 30),
	[2546] = Vector3.new(-153, 18, 43),
	[2547] = Vector3.new(-140, 18, -61),
	[2548] = Vector3.new(-140, 18, -48),
	[2549] = Vector3.new(-140, 18, -35),
	[2550] = Vector3.new(-140, 18, -22),
	[2551] = Vector3.new(-140, 18, -9),
	[2552] = Vector3.new(-140, 18, 4),
	[2553] = Vector3.new(-140, 18, 17),
	[2554] = Vector3.new(-140, 18, 30),
	[2555] = Vector3.new(-140, 18, 43),
	[2556] = Vector3.new(378, 94, -221),
	[2557] = Vector3.new(378, 94, -208),
	[2558] = Vector3.new(378, 94, -195),
	[2559] = Vector3.new(378, 94, -182),
	[2560] = Vector3.new(378, 94, -169),
	[2561] = Vector3.new(378, 94, -156),
	[2562] = Vector3.new(378, 94, -143),
	[2563] = Vector3.new(378, 94, -130),
	[2564] = Vector3.new(391, 94, -221),
	[2565] = Vector3.new(391, 94, -208),
	[2566] = Vector3.new(391, 94, -195),
	[2567] = Vector3.new(391, 94, -182),
	[2568] = Vector3.new(391, 94, -169),
	[2569] = Vector3.new(391, 94, -156),
	[2570] = Vector3.new(391, 94, -143),
	[2571] = Vector3.new(391, 94, -130),
	[2572] = Vector3.new(404, 94, -221),
	[2573] = Vector3.new(404, 94, -208),
	[2574] = Vector3.new(404, 94, -195),
	[2575] = Vector3.new(404, 94, -182),
	[2576] = Vector3.new(404, 94, -169),
	[2577] = Vector3.new(404, 94, -156),
	[2578] = Vector3.new(404, 94, -143),
	[2579] = Vector3.new(404, 94, -130),
	[2580] = Vector3.new(417, 94, -221),
	[2581] = Vector3.new(417, 94, -208),
	[2582] = Vector3.new(417, 94, -195),
	[2583] = Vector3.new(417, 94, -182),
	[2584] = Vector3.new(417, 94, -169),
	[2585] = Vector3.new(417, 94, -156),
	[2586] = Vector3.new(417, 94, -143),
	[2587] = Vector3.new(417, 94, -130),
	[2588] = Vector3.new(430, 94, -221),
	[2589] = Vector3.new(430, 94, -208),
	[2590] = Vector3.new(430, 94, -195),
	[2591] = Vector3.new(430, 94, -182),
	[2592] = Vector3.new(430, 94, -169),
	[2593] = Vector3.new(430, 94, -156),
	[2594] = Vector3.new(430, 94, -143),
	[2595] = Vector3.new(430, 94, -130),
	[2596] = Vector3.new(443, 94, -221),
	[2597] = Vector3.new(443, 94, -208),
	[2598] = Vector3.new(443, 94, -195),
	[2599] = Vector3.new(443, 94, -182),
	[2600] = Vector3.new(443, 94, -169),
	[2601] = Vector3.new(443, 94, -156),
	[2602] = Vector3.new(443, 94, -143),
	[2603] = Vector3.new(443, 94, -130),
	[2604] = Vector3.new(456, 94, -221),
	[2605] = Vector3.new(456, 94, -208),
	[2606] = Vector3.new(456, 94, -195),
	[2607] = Vector3.new(456, 94, -182),
	[2608] = Vector3.new(456, 94, -169),
	[2609] = Vector3.new(456, 94, -156),
	[2610] = Vector3.new(456, 94, -143),
	[2611] = Vector3.new(456, 94, -130),
	[2612] = Vector3.new(469, 94, -221),
	[2613] = Vector3.new(469, 94, -208),
	[2614] = Vector3.new(469, 94, -195),
	[2615] = Vector3.new(469, 94, -182),
	[2616] = Vector3.new(469, 94, -169),
	[2617] = Vector3.new(469, 94, -156),
	[2618] = Vector3.new(469, 94, -143),
	[2619] = Vector3.new(469, 94, -130),
	[2620] = Vector3.new(-246, 2, 71),
	[2621] = Vector3.new(-246, 2, 84),
	[2622] = Vector3.new(-246, 2, 97),
	[2623] = Vector3.new(-246, 2, 110),
	[2624] = Vector3.new(-246, 2, 123),
	[2625] = Vector3.new(-246, 2, 136),
	[2626] = Vector3.new(-246, 2, 149),
	[2627] = Vector3.new(-246, 2, 162),
	[2628] = Vector3.new(-246, 2, 175),
	[2629] = Vector3.new(-246, 2, 188),
	[2630] = Vector3.new(-246, 2, 201),
	[2631] = Vector3.new(-246, 2, 214),
	[2632] = Vector3.new(-246, 2, 227),
	[2633] = Vector3.new(-246, 2, 240),
	[2635] = Vector3.new(-233, 2, 71),
	[2636] = Vector3.new(-233, 2, 84),
	[2637] = Vector3.new(-233, 2, 97),
	[2638] = Vector3.new(-233, 2, 110),
	[2639] = Vector3.new(-233, 2, 123),
	[2640] = Vector3.new(-233, 2, 136),
	[2641] = Vector3.new(-233, 2, 149),
	[2642] = Vector3.new(-233, 2, 162),
	[2643] = Vector3.new(-233, 2, 175),
	[2644] = Vector3.new(-233, 2, 188),
	[2645] = Vector3.new(-233, 2, 201),
	[2646] = Vector3.new(-233, 2, 214),
	[2647] = Vector3.new(-233, 2, 227),
	[2648] = Vector3.new(-233, 2, 240),
	[2649] = Vector3.new(-233, 2, 253),
	[2650] = Vector3.new(-220, 2, 71),
	[2651] = Vector3.new(-220, 2, 84),
	[2652] = Vector3.new(-220, 2, 97),
	[2653] = Vector3.new(-220, 2, 110),
	[2654] = Vector3.new(-220, 2, 123),
	[2655] = Vector3.new(-220, 2, 136),
	[2656] = Vector3.new(-220, 2, 149),
	[2657] = Vector3.new(-220, 2, 162),
	[2658] = Vector3.new(-220, 2, 175),
	[2659] = Vector3.new(-220, 2, 188),
	[2660] = Vector3.new(-220, 2, 201),
	[2661] = Vector3.new(-220, 2, 214),
	[2662] = Vector3.new(-220, 2, 227),
	[2663] = Vector3.new(-220, 2, 240),
	[2664] = Vector3.new(-220, 2, 253),
	[2665] = Vector3.new(-207, 2, 71),
	[2666] = Vector3.new(-207, 2, 84),
	[2667] = Vector3.new(-207, 2, 97),
	[2668] = Vector3.new(-207, 2, 110),
	[2669] = Vector3.new(-207, 2, 123),
	[2670] = Vector3.new(-207, 2, 136),
	[2671] = Vector3.new(-207, 2, 149),
	[2672] = Vector3.new(-207, 2, 162),
	[2673] = Vector3.new(-207, 2, 175),
	[2674] = Vector3.new(-207, 2, 188),
	[2675] = Vector3.new(-207, 2, 201),
	[2676] = Vector3.new(-207, 2, 214),
	[2677] = Vector3.new(-207, 2, 227),
	[2678] = Vector3.new(-207, 2, 240),
	[2679] = Vector3.new(-207, 2, 253),
	[2680] = Vector3.new(-194, 2, 71),
	[2681] = Vector3.new(-194, 2, 84),
	[2682] = Vector3.new(-194, 2, 97),
	[2683] = Vector3.new(-194, 2, 110),
	[2684] = Vector3.new(-194, 2, 123),
	[2685] = Vector3.new(-194, 2, 136),
	[2686] = Vector3.new(-194, 2, 149),
	[2687] = Vector3.new(-194, 2, 162),
	[2688] = Vector3.new(-194, 2, 175),
	[2689] = Vector3.new(-194, 2, 188),
	[2690] = Vector3.new(-194, 2, 201),
	[2691] = Vector3.new(-194, 2, 214),
	[2692] = Vector3.new(-194, 2, 227),
	[2693] = Vector3.new(-194, 2, 240),
	[2694] = Vector3.new(-194, 2, 253),
	[2695] = Vector3.new(-181, 2, 71),
	[2696] = Vector3.new(-181, 2, 84),
	[2697] = Vector3.new(-181, 2, 97),
	[2698] = Vector3.new(-181, 2, 110),
	[2699] = Vector3.new(-181, 2, 123),
	[2700] = Vector3.new(-181, 2, 136),
	[2701] = Vector3.new(-181, 2, 149),
	[2702] = Vector3.new(-181, 2, 162),
	[2703] = Vector3.new(-181, 2, 175),
	[2704] = Vector3.new(-181, 2, 188),
	[2705] = Vector3.new(-181, 2, 201),
	[2706] = Vector3.new(-181, 2, 214),
	[2707] = Vector3.new(-181, 2, 227),
	[2708] = Vector3.new(-181, 2, 240),
	[2709] = Vector3.new(-181, 2, 253),
	[2710] = Vector3.new(-168, 2, 71),
	[2711] = Vector3.new(-168, 2, 84),
	[2712] = Vector3.new(-168, 2, 97),
	[2713] = Vector3.new(-168, 2, 110),
	[2714] = Vector3.new(-168, 2, 123),
	[2715] = Vector3.new(-168, 2, 136),
	[2716] = Vector3.new(-168, 2, 149),
	[2717] = Vector3.new(-168, 2, 162),
	[2718] = Vector3.new(-168, 2, 175),
	[2719] = Vector3.new(-168, 2, 188),
	[2720] = Vector3.new(-168, 2, 201),
	[2721] = Vector3.new(-168, 2, 214),
	[2722] = Vector3.new(-168, 2, 227),
	[2723] = Vector3.new(-168, 2, 240),
	[2724] = Vector3.new(-168, 2, 253),
	[2725] = Vector3.new(-283, 17, 380),
	[2726] = Vector3.new(314, 134, 20),
	[2727] = Vector3.new(219, 2, 150),
	[2728] = Vector3.new(123, 2, 140),
	[2729] = Vector3.new(34, 6, 336),
	[2730] = Vector3.new(31, 14, 350),
	[2731] = Vector3.new(18, 14, 360),
	[2732] = Vector3.new(87, 12, 332),
	[2733] = Vector3.new(69, 12, 335),
	[2734] = Vector3.new(59, 14, 343),
	[2735] = Vector3.new(61, 14, 357),
	[2736] = Vector3.new(50, 14, 373),
	[2737] = Vector3.new(27, 14, 397),
	[2738] = Vector3.new(5, 14, 406),
	[2739] = Vector3.new(29, 14, 374),
	[2740] = Vector3.new(82, 25, 348),
	[2741] = Vector3.new(74, 26, 367),
	[2742] = Vector3.new(63, 25, 384),
	[2743] = Vector3.new(40, 33, 426),
	[2744] = Vector3.new(3, 32, 418),
	[2745] = Vector3.new(52, 32, 458),
	[2746] = Vector3.new(68, 32, 452),
	[2747] = Vector3.new(226, 45, 481),
	[2748] = Vector3.new(206, 45, 464),
	[2749] = Vector3.new(186, 45, 445),
	[2750] = Vector3.new(152, 45, 443),
	[2751] = Vector3.new(169, 45, 461),
	[2752] = Vector3.new(190, 45, 484),
	[2753] = Vector3.new(169, 45, 503),
	[2754] = Vector3.new(148, 45, 480),
	[2755] = Vector3.new(131, 45, 462),
	[2756] = Vector3.new(140, 32, 405),
	[2757] = Vector3.new(151, 32, 417),
	[2758] = Vector3.new(129, 33, 437),
	[2759] = Vector3.new(114, 33, 426),
	[2760] = Vector3.new(96, 32, 440),
	[2761] = Vector3.new(107, 32, 457),
	[2762] = Vector3.new(95, 32, 468),
	[2763] = Vector3.new(96, 32, 488),
	[2764] = Vector3.new(121, 33, 495),
	[2765] = Vector3.new(137, 33, 512),
	[2766] = Vector3.new(119, 43, 468),
	[2767] = Vector3.new(81, 32, 447),
	[2768] = Vector3.new(76, 32, 466),
	[2769] = Vector3.new(165, 32, 521),
	[2770] = Vector3.new(176, 32, 545),
	[2771] = Vector3.new(170, 32, 573),
	[2772] = Vector3.new(166, 32, 706),
	[2773] = Vector3.new(107, 32, 701),
	[2774] = Vector3.new(19, 32, 692),
	[2775] = Vector3.new(16, 50, 627),
	[2776] = Vector3.new(14, 66, 554),
	[2777] = Vector3.new(14, 66, 535),
	[2778] = Vector3.new(14, 72, 515),
	[2779] = Vector3.new(14, 73, 484),
	[2780] = Vector3.new(8, 72, 461),
	[2781] = Vector3.new(-7, 63, 460),
	[2782] = Vector3.new(32, 72, 492),
	[2783] = Vector3.new(146, 32, 527),
	[2784] = Vector3.new(150, 32, 557),
	[2785] = Vector3.new(166, 32, 558),
	[2786] = Vector3.new(135, 32, 557),
	[2787] = Vector3.new(123, 32, 556),
	[2788] = Vector3.new(122, 32, 544),
	[2789] = Vector3.new(133, 32, 544),
	[2790] = Vector3.new(122, 33, 530),
	[2791] = Vector3.new(132, 32, 530),
	[2792] = Vector3.new(33, 22, 414),
	[2793] = Vector3.new(27, 11, 348),
	[2794] = Vector3.new(16, 11, 353),
	[2795] = Vector3.new(75, 5, 293),
	[2796] = Vector3.new(-213, 13, 341),
	[2797] = Vector3.new(-222, 17, 351),
	[2798] = Vector3.new(-233, 18, 349),
	[2799] = Vector3.new(-237, 18, 339),
	[2800] = Vector3.new(-247, 18, 341),
	[2801] = Vector3.new(-245, 18, 351),
	[2802] = Vector3.new(-233, 17, 365),
	[2803] = Vector3.new(-233, 18, 387),
	[2804] = Vector3.new(-261, 17, 326),
	[2805] = Vector3.new(-232, 4, 278),
	[2806] = Vector3.new(-233, 4, 265),
	[2807] = Vector3.new(-222, 4, 270),
	[2808] = Vector3.new(-209, 4, 267),
	[2809] = Vector3.new(-131, 5, 254),
	[2810] = Vector3.new(-131, 5, 239),
	[2811] = Vector3.new(-131, 5, 227),
	[2812] = Vector3.new(-144, 5, 253),
	[2813] = Vector3.new(-144, 5, 238),
	[2814] = Vector3.new(-157, 4, 253),
	[2815] = Vector3.new(-155, 5, 238),
	[2816] = Vector3.new(-152, 4, 219),
	[2817] = Vector3.new(-141, 5, 223),
	[2818] = Vector3.new(11, 8, 146),
	[2819] = Vector3.new(-1, 8, 146),
	[2820] = Vector3.new(-14, 8, 146),
	[2821] = Vector3.new(11, 11, 132),
	[2822] = Vector3.new(-1, 11, 132),
	[2823] = Vector3.new(-14, 11, 132),
	[2824] = Vector3.new(11, 14, 117),
	[2825] = Vector3.new(-1, 14, 117),
	[2826] = Vector3.new(-14, 14, 117),
	[2827] = Vector3.new(11, 17, 102),
	[2828] = Vector3.new(-1, 17, 102),
	[2829] = Vector3.new(-14, 17, 102),
	[2830] = Vector3.new(11, 20, 87),
	[2831] = Vector3.new(-1, 20, 87),
	[2832] = Vector3.new(-14, 20, 87),
	[2833] = Vector3.new(11, 20, 72),
	[2834] = Vector3.new(-1, 20, 72),
	[2835] = Vector3.new(-11, 20, 75),
	[2836] = Vector3.new(10, 20, 58),
	[2837] = Vector3.new(-2, 20, 57),
	[2838] = Vector3.new(-21, 20, 70),
	[2839] = Vector3.new(-15, 20, 57),
	[2840] = Vector3.new(-281, 17, 362),
	[2841] = Vector3.new(-290, 19, 351),
	[2842] = Vector3.new(-281, 19, 343),
	[2843] = Vector3.new(-261, 17, 364),
	[2844] = Vector3.new(-259, 17, 342),
	[2845] = Vector3.new(-238, 17, 356),
	[2846] = Vector3.new(-200, 6, 337),
	[2847] = Vector3.new(-47, 5, 287),
	[2848] = Vector3.new(-52, 5, 278),
	[2849] = Vector3.new(-42, 5, 278),
	[2850] = Vector3.new(-221, 14, 343),
	[2851] = Vector3.new(-225, 4, 319),
	[2852] = Vector3.new(-256, 17, 337),
	[2853] = Vector3.new(-265, 17, 343),
	[2854] = Vector3.new(55, 2, 128),
	[2855] = Vector3.new(-206, 5, 323),
	[2856] = Vector3.new(-202, 3, 328),
	[2857] = Vector3.new(-221, 15, 348),
	[2858] = Vector3.new(-216, 4, 319),
	[2859] = Vector3.new(56, 5, 218),
	[2860] = Vector3.new(104, 34, 180),
	[2861] = Vector3.new(78, 23, 149),
	[2862] = Vector3.new(256, 34, 156),
	[2863] = Vector3.new(259, 33, 184),
	[2864] = Vector3.new(282, 33, 183),
	[2865] = Vector3.new(261, 45, 252),
	[2866] = Vector3.new(261, 45, 240),
	[2867] = Vector3.new(261, 45, 227),
	[2868] = Vector3.new(261, 45, 215),
	[2869] = Vector3.new(261, 40, 202),
	[2870] = Vector3.new(278, 45, 252),
	[2871] = Vector3.new(278, 46, 240),
	[2872] = Vector3.new(278, 46, 227),
	[2873] = Vector3.new(282, 40, 204),
	[2874] = Vector3.new(292, 48, 219),
	[2875] = Vector3.new(102, 19, 173),
	[2876] = Vector3.new(102, 19, 186),
	[2877] = Vector3.new(60, 4, 218),
	[2878] = Vector3.new(288, 47, 202),
	[2879] = Vector3.new(247, 4, 107),
	[2880] = Vector3.new(247, 4, 94),
	[2881] = Vector3.new(262, 4, 94),
	[2882] = Vector3.new(262, 4, 107),
	[2883] = Vector3.new(279, 4, 133),
	[2884] = Vector3.new(291, 4, 133),
	[2885] = Vector3.new(304, 4, 133),
	[2886] = Vector3.new(345, 4, 77),
	[2887] = Vector3.new(331, 4, 66),
	[2888] = Vector3.new(345, 13, 101),
	[2889] = Vector3.new(344, 24, 131),
	[2890] = Vector3.new(289, 48, 132),
	[2891] = Vector3.new(266, 58, 131),
	[2892] = Vector3.new(268, 58, 118),
	[2893] = Vector3.new(319, 58, 133),
	[2894] = Vector3.new(286, 58, 112),
	[2895] = Vector3.new(304, 62, 105),
	[2896] = Vector3.new(273, 58, 85),
	[2897] = Vector3.new(256, 58, 77),
	[2898] = Vector3.new(256, 58, 91),
	[2899] = Vector3.new(256, 58, 115),
	[2900] = Vector3.new(256, 58, 131),
	[2901] = Vector3.new(247, 49, 103),
	[2902] = Vector3.new(-76, 20, 56),
	[2903] = Vector3.new(-95, 20, 56),
	[2904] = Vector3.new(167, 20, 51),
	[2905] = Vector3.new(205, 28, 6),
	[2906] = Vector3.new(206, 36, 32),
	[2907] = Vector3.new(209, 41, 51),
	[2908] = Vector3.new(217, 41, 49),
	[2909] = Vector3.new(216, 41, 55),
	[2910] = Vector3.new(234, 41, 55),
	[2911] = Vector3.new(217, 48, 27),
	[2912] = Vector3.new(217, 54, 9),
	[2913] = Vector3.new(217, 61, -14),
	[2914] = Vector3.new(217, 68, -37),
	[2915] = Vector3.new(217, 68, -60),
	[2916] = Vector3.new(236, 49, 27),
	[2917] = Vector3.new(237, 54, 8),
	[2918] = Vector3.new(238, 62, -16),
	[2919] = Vector3.new(239, 68, -38),
	[2920] = Vector3.new(241, 68, -63),
	[2921] = Vector3.new(217, 68, -81),
	[2922] = Vector3.new(250, 68, -36),
	[2923] = Vector3.new(251, 68, -15),
	[2924] = Vector3.new(251, 68, 14),
	[2925] = Vector3.new(251, 75, 24),
	[2926] = Vector3.new(251, 71, 35),
	[2927] = Vector3.new(256, 67, 52),
	[2928] = Vector3.new(250, 64, 62),
	[2929] = Vector3.new(262, 70, 66),
	[2930] = Vector3.new(275, 70, 66),
	[2931] = Vector3.new(289, 70, 66),
	[2932] = Vector3.new(303, 70, 66),
	[2933] = Vector3.new(317, 70, 66),
	[2934] = Vector3.new(317, 84, 80),
	[2935] = Vector3.new(303, 83, 80),
	[2936] = Vector3.new(289, 83, 80),
	[2937] = Vector3.new(275, 83, 80),
	[2938] = Vector3.new(262, 83, 80),
	[2939] = Vector3.new(275, 92, 93),
	[2940] = Vector3.new(289, 92, 93),
	[2941] = Vector3.new(303, 92, 93),
	[2942] = Vector3.new(317, 92, 93),
	[2943] = Vector3.new(317, 92, 116),
	[2944] = Vector3.new(303, 92, 116),
	[2945] = Vector3.new(289, 92, 116),
	[2946] = Vector3.new(275, 92, 116),
	[2947] = Vector3.new(262, 83, 128),
	[2948] = Vector3.new(275, 83, 128),
	[2949] = Vector3.new(289, 83, 128),
	[2950] = Vector3.new(303, 83, 128),
	[2951] = Vector3.new(317, 83, 128),
	[2952] = Vector3.new(317, 70, 142),
	[2953] = Vector3.new(303, 70, 142),
	[2954] = Vector3.new(289, 70, 142),
	[2955] = Vector3.new(275, 70, 142),
	[2956] = Vector3.new(251, 20, 61),
	[2957] = Vector3.new(252, 20, 49),
	[2958] = Vector3.new(254, 20, 37),
	[2959] = Vector3.new(258, 29, 36),
	[2960] = Vector3.new(266, 29, 37),
	[2961] = Vector3.new(266, 29, 49),
	[2962] = Vector3.new(279, 29, 49),
	[2963] = Vector3.new(279, 29, 37),
	[2964] = Vector3.new(294, 37, 49),
	[2965] = Vector3.new(294, 37, 37),
	[2966] = Vector3.new(314, 37, 49),
	[2967] = Vector3.new(314, 37, 37),
	[2968] = Vector3.new(-124, 20, 20),
	[2969] = Vector3.new(-106, 33, -23),
	[2970] = Vector3.new(-115, 33, -23),
	[2971] = Vector3.new(-122, 33, -23),
	[2972] = Vector3.new(-130, 33, -23),
	[2973] = Vector3.new(-129, 33, -34),
	[2974] = Vector3.new(-122, 33, -34),
	[2975] = Vector3.new(-115, 33, -34),
	[2976] = Vector3.new(-106, 33, -34),
	[2977] = Vector3.new(-129, 28, -13),
	[2978] = Vector3.new(-118, 26, -14),
	[2979] = Vector3.new(-112, 25, -13),
	[2980] = Vector3.new(-113, 20, -4),
	[2981] = Vector3.new(163, 20, 50),
	[2982] = Vector3.new(107, 22, -64),
	[2983] = Vector3.new(69, 19, 48),
	[2984] = Vector3.new(62, 19, 52),
	[2985] = Vector3.new(66, 19, 62),
	[2986] = Vector3.new(52, 19, 56),
	[2987] = Vector3.new(72, 19, 61),
	[2988] = Vector3.new(37, 19, 59),
	[2989] = Vector3.new(31, 19, 53),
	[2990] = Vector3.new(284, 66, -72),
	[2991] = Vector3.new(284, 88, -51),
	[2992] = Vector3.new(284, 88, -46),
	[2993] = Vector3.new(284, 6, -46),
	[2994] = Vector3.new(403, 6, -37),
	[2995] = Vector3.new(166, 67, -158),
	[2996] = Vector3.new(166, 66, -68),
	[2997] = Vector3.new(148, 66, -68),
	[2998] = Vector3.new(223, 66, -154),
	[2999] = Vector3.new(234, 66, -154),
	[3000] = Vector3.new(247, 66, -154),
	[3001] = Vector3.new(260, 66, -154),
	[3002] = Vector3.new(273, 66, -154),
	[3003] = Vector3.new(286, 66, -154),
	[3004] = Vector3.new(299, 66, -154),
	[3005] = Vector3.new(312, 66, -154),
	[3006] = Vector3.new(325, 66, -154),
	[3007] = Vector3.new(338, 66, -154),
	[3008] = Vector3.new(310, 66, -142),
	[3009] = Vector3.new(326, 66, -142),
	[3010] = Vector3.new(342, 66, -142),
	[3011] = Vector3.new(296, 66, -133),
	[3012] = Vector3.new(296, 66, -120),
	[3013] = Vector3.new(296, 66, -107),
	[3014] = Vector3.new(296, 66, -94),
	[3015] = Vector3.new(296, 66, -81),
	[3016] = Vector3.new(296, 66, -72),
	[3017] = Vector3.new(272, 66, -72),
	[3018] = Vector3.new(272, 66, -62),
	[3019] = Vector3.new(279, 66, -62),
	[3020] = Vector3.new(302, 66, -35),
	[3021] = Vector3.new(283, 66, -35),
	[3022] = Vector3.new(261, 66, -36),
	[3023] = Vector3.new(261, 66, -53),
	[3024] = Vector3.new(302, 66, -62),
	[3025] = Vector3.new(293, 82, -45),
	[3026] = Vector3.new(270, 82, -45),
	[3027] = Vector3.new(342, 66, -126),
	[3028] = Vector3.new(342, 66, -112),
	[3029] = Vector3.new(359, 66, -126),
	[3030] = Vector3.new(359, 66, -112),
	[3031] = Vector3.new(374, 66, -106),
	[3032] = Vector3.new(374, 66, -84),
	[3033] = Vector3.new(395, 66, -71),
	[3034] = Vector3.new(418, 66, -74),
	[3035] = Vector3.new(431, 70, -81),
	[3036] = Vector3.new(310, 74, -120),
	[3037] = Vector3.new(326, 74, -120),
	[3038] = Vector3.new(326, 79, -104),
	[3039] = Vector3.new(310, 79, -104),
	[3040] = Vector3.new(310, 84, -90),
	[3041] = Vector3.new(326, 84, -90),
	[3042] = Vector3.new(326, 89, -75),
	[3043] = Vector3.new(310, 89, -75),
	[3044] = Vector3.new(310, 94, -60),
	[3045] = Vector3.new(326, 94, -60),
	[3046] = Vector3.new(326, 99, -45),
	[3047] = Vector3.new(310, 99, -45),
	[3048] = Vector3.new(310, 103, -28),
	[3049] = Vector3.new(326, 103, -28),
	[3050] = Vector3.new(336, 91, -76),
	[3051] = Vector3.new(336, 91, -90),
	[3052] = Vector3.new(349, 92, -84),
	[3053] = Vector3.new(364, 91, -76),
	[3054] = Vector3.new(363, 92, -90),
	[3055] = Vector3.new(349, 91, -98),
	[3056] = Vector3.new(326, 103, -18),
	[3057] = Vector3.new(310, 103, -18),
	[3058] = Vector3.new(310, 103, -5),
	[3059] = Vector3.new(326, 103, -5),
	[3060] = Vector3.new(287, 103, -25),
	[3061] = Vector3.new(287, 103, -14),
	[3062] = Vector3.new(287, 103, -2),
	[3063] = Vector3.new(275, 103, 0),
	[3064] = Vector3.new(263, 103, 0),
	[3065] = Vector3.new(285, 103, 12),
	[3066] = Vector3.new(275, 103, 12),
	[3067] = Vector3.new(263, 103, 12),
	[3068] = Vector3.new(284, 103, 26),
	[3069] = Vector3.new(275, 103, 26),
	[3070] = Vector3.new(263, 103, 26),
	[3071] = Vector3.new(275, 109, -10),
	[3072] = Vector3.new(275, 110, -30),
	[3073] = Vector3.new(264, 110, -30),
	[3074] = Vector3.new(265, 109, -11),
	[3075] = Vector3.new(264, 110, -21),
	[3076] = Vector3.new(314, 133, 4),
	[3077] = Vector3.new(314, 135, 31),
	[3078] = Vector3.new(296, 122, 12),
	[3079] = Vector3.new(296, 122, 39),
	[3080] = Vector3.new(329, 69, -184),
	[3081] = Vector3.new(329, 72, -199),
	[3082] = Vector3.new(365, 93, -215),
	[3083] = Vector3.new(370, 85, -240),
	[3084] = Vector3.new(372, 88, -250),
	[3085] = Vector3.new(374, 88, -269),
	[3086] = Vector3.new(392, 88, -271),
	[3087] = Vector3.new(411, 88, -273),
	[3088] = Vector3.new(430, 88, -275),
	[3089] = Vector3.new(447, 88, -276),
	[3090] = Vector3.new(394, 88, -259),
	[3091] = Vector3.new(413, 88, -259),
	[3092] = Vector3.new(436, 88, -259),
	[3093] = Vector3.new(478, 88, -253),
	[3094] = Vector3.new(487, 88, -240),
	[3095] = Vector3.new(443, 101, -288),
	[3096] = Vector3.new(421, 101, -286),
	[3097] = Vector3.new(400, 101, -284),
	[3098] = Vector3.new(387, 101, -283),
	[3099] = Vector3.new(402, 101, -302),
	[3100] = Vector3.new(384, 101, -323),
	[3101] = Vector3.new(404, 117, -316),
	[3102] = Vector3.new(389, 116, -331),
	[3103] = Vector3.new(384, 115, -340),
	[3104] = Vector3.new(401, 116, -358),
	[3105] = Vector3.new(417, 117, -374),
	[3106] = Vector3.new(432, 117, -389),
	[3107] = Vector3.new(448, 117, -405),
	[3108] = Vector3.new(455, 123, -413),
	[3109] = Vector3.new(461, 130, -408),
	[3110] = Vector3.new(462, 130, -381),
	[3111] = Vector3.new(402, 130, -334),
	[3112] = Vector3.new(417, 130, -353),
	[3113] = Vector3.new(432, 130, -372),
	[3114] = Vector3.new(447, 130, -391),
	[3115] = Vector3.new(417, 130, -323),
	[3116] = Vector3.new(423, 131, -333),
	[3117] = Vector3.new(431, 130, -314),
	[3118] = Vector3.new(485, 130, -406),
	[3119] = Vector3.new(457, 130, -356),
	[3120] = Vector3.new(445, 133, -303),
	[3121] = Vector3.new(444, 130, -338),
	[3122] = Vector3.new(447, 130, -332),
	[3123] = Vector3.new(460, 137, -320),
	[3124] = Vector3.new(461, 137, -313),
	[3125] = Vector3.new(494, 138, -345),
	[3126] = Vector3.new(504, 138, -324),
	[3127] = Vector3.new(496, 138, -365),
	[3128] = Vector3.new(523, 138, -316),
	[3129] = Vector3.new(554, 142, -363),
	[3130] = Vector3.new(535, 138, -384),
	[3131] = Vector3.new(464, 130, -295),
	[3132] = Vector3.new(475, 130, -289),
	[3133] = Vector3.new(514, 130, -276),
	[3134] = Vector3.new(562, 130, -300),
	[3135] = Vector3.new(609, 130, -324),
	[3136] = Vector3.new(613, 123, -332),
	[3137] = Vector3.new(609, 112, -340),
	[3138] = Vector3.new(600, 104, -352),
	[3139] = Vector3.new(599, 104, -362),
	[3140] = Vector3.new(617, 104, -372),
	[3141] = Vector3.new(603, 104, -382),
	[3142] = Vector3.new(-304, 66, -65),
	[3143] = Vector3.new(-396, 66, -107),
	[3144] = Vector3.new(-402, 66, -96),
	[3145] = Vector3.new(-447, 68, -103),
	[3146] = Vector3.new(-422, 68, -91),
	[3147] = Vector3.new(-405, 79, -110),
	[3148] = Vector3.new(-411, 79, -110),
	[3149] = Vector3.new(-424, 79, -110),
	[3150] = Vector3.new(-437, 79, -110),
	[3151] = Vector3.new(-416, 79, -102),
	[3152] = Vector3.new(-407, 88, -206),
	[3153] = Vector3.new(-418, 88, -206),
	[3154] = Vector3.new(-407, 88, -219),
	[3155] = Vector3.new(-418, 88, -219),
	[3156] = Vector3.new(-428, 89, -225),
	[3157] = Vector3.new(-417, 89, -233),
	[3158] = Vector3.new(-415, 89, -246),
	[3159] = Vector3.new(-423, 96, -247),
	[3160] = Vector3.new(-424, 96, -235),
	[3161] = Vector3.new(-431, 96, -236),
	[3162] = Vector3.new(-433, 96, -245),
	[3163] = Vector3.new(-441, 103, -233),
	[3164] = Vector3.new(-436, 103, -206),
	[3165] = Vector3.new(-432, 110, -196),
	[3166] = Vector3.new(-406, 110, -196),
	[3167] = Vector3.new(-194, 87, -224),
	[3168] = Vector3.new(-141, 110, -224),
	[3169] = Vector3.new(-116, 118, -224),
	[3170] = Vector3.new(-117, 118, -186),
	[3171] = Vector3.new(-117, 118, -169),
	[3172] = Vector3.new(-95, 118, -166),
	[3173] = Vector3.new(-87, 118, -147),
	[3174] = Vector3.new(-87, 118, -95),
	[3175] = Vector3.new(-79, 118, -86),
	[3176] = Vector3.new(-103, 119, -81),
	[3177] = Vector3.new(17, 148, -83),
	[3178] = Vector3.new(84, 176, -81),
	[3179] = Vector3.new(99, 177, -71),
	[3180] = Vector3.new(45, 161, -71),
	[3181] = Vector3.new(17, 148, -71),
	[3182] = Vector3.new(-34, 125, -71),
	[3183] = Vector3.new(17, 148, -60),
	[3184] = Vector3.new(17, 88, -60),
	[3185] = Vector3.new(-88, 118, -125),
	[3186] = Vector3.new(-97, 127, -103),
	[3187] = Vector3.new(-97, 127, -122),
	[3188] = Vector3.new(-105, 128, -114),
	[3189] = Vector3.new(-118, 127, -114),
	[3190] = Vector3.new(-113, 119, -81),
	[3191] = Vector3.new(-113, 119, -71),
	[3192] = Vector3.new(-103, 119, -71),
	[3193] = Vector3.new(-454, 66, -8),
	[3194] = Vector3.new(-454, 66, 6),
	[3195] = Vector3.new(-365, 68, -66),
	[3196] = Vector3.new(-360, 68, -55),
	[3197] = Vector3.new(-358, 68, 55),
	[3198] = Vector3.new(-358, 68, 73),
	[3199] = Vector3.new(-378, 68, 70),
	[3200] = Vector3.new(-414, 63, 81),
	[3201] = Vector3.new(-327, 68, -70),
	[3202] = Vector3.new(-351, 68, -69),
	[3203] = Vector3.new(-317, 68, -65),
	[3204] = Vector3.new(-328, 54, -26),
	[3205] = Vector3.new(-328, 36, 21),
	[3206] = Vector3.new(-328, 20, 77),
	[3207] = Vector3.new(-350, 54, -26),
	[3208] = Vector3.new(-350, 36, 21),
	[3209] = Vector3.new(-350, 20, 77),
	[3210] = Vector3.new(-445, 42, 111),
	[3211] = Vector3.new(-392, 20, 111),
	[3212] = Vector3.new(-392, 20, 97),
	[3213] = Vector3.new(-419, 25, 103),
	[3214] = Vector3.new(-420, 23, 154),
	[3215] = Vector3.new(-420, 25, 140),
	[3216] = Vector3.new(-435, 41, 131),
	[3217] = Vector3.new(-436, 37, 157),
	[3218] = Vector3.new(-460, 41, 132),
	[3219] = Vector3.new(-472, 47, 130),
	[3220] = Vector3.new(-474, 60, 112),
	[3221] = Vector3.new(-449, 41, 143),
	[3222] = Vector3.new(-477, 48, 143),
	[3223] = Vector3.new(-446, 37, 160),
	[3224] = Vector3.new(-462, 37, 158),
	[3225] = Vector3.new(-483, 37, 162),
	[3226] = Vector3.new(-446, 30, 172),
	[3227] = Vector3.new(-464, 30, 168),
	[3228] = Vector3.new(-491, 30, 172),
	[3229] = Vector3.new(-456, 30, 165),
	[3230] = Vector3.new(-429, 30, 95),
	[3231] = Vector3.new(-439, 37, 91),
	[3232] = Vector3.new(-450, 37, 86),
	[3233] = Vector3.new(-464, 37, 86),
	[3234] = Vector3.new(-483, 37, 83),
	[3235] = Vector3.new(-426, 30, 85),
	[3236] = Vector3.new(-414, 26, 90),
	[3237] = Vector3.new(-407, 26, 126),
	[3238] = Vector3.new(-438, 30, 79),
	[3239] = Vector3.new(-458, 30, 81),
	[3240] = Vector3.new(-468, 30, 81),
	[3241] = Vector3.new(-263, 18, 159),
	[3242] = Vector3.new(-263, 18, 174),
	[3243] = Vector3.new(-278, 18, 174),
	[3244] = Vector3.new(-263, 18, 189),
	[3245] = Vector3.new(-278, 18, 189),
	[3246] = Vector3.new(-263, 18, 204),
	[3247] = Vector3.new(-278, 18, 204),
	[3248] = Vector3.new(-263, 18, 219),
	[3249] = Vector3.new(-278, 18, 219),
	[3250] = Vector3.new(-263, 18, 234),
	[3251] = Vector3.new(-278, 18, 234),
	[3252] = Vector3.new(-285, 18, 189),
	[3253] = Vector3.new(-285, 18, 204),
	[3254] = Vector3.new(-285, 18, 221),
	[3255] = Vector3.new(-268, 18, 247),
	[3256] = Vector3.new(-262, 18, 245),
	[3257] = Vector3.new(-268, 27, 262),
	[3258] = Vector3.new(-249, 27, 270),
	[3259] = Vector3.new(-251, 27, 253),
	[3260] = Vector3.new(-282, 20, 245),
	[3261] = Vector3.new(-263, 30, 134),
	[3262] = Vector3.new(-263, 50, 88),
	[3263] = Vector3.new(-238, 34, 77),
	[3264] = Vector3.new(-206, 34, 77),
	[3265] = Vector3.new(-194, 29, 63),
	[3266] = Vector3.new(-269, 51, 70),
	[3267] = Vector3.new(-275, 51, 58),
	[3268] = Vector3.new(-293, 51, 52),
	[3269] = Vector3.new(-312, 51, 52),
	[3270] = Vector3.new(-312, 69, 36),
	[3271] = Vector3.new(-315, 68, 5),
	[3272] = Vector3.new(-308, 68, 5),
	[3273] = Vector3.new(-280, 74, 0),
	[3274] = Vector3.new(-268, 74, 0),
	[3275] = Vector3.new(-251, 55, -1),
	[3276] = Vector3.new(-228, 55, -1),
	[3277] = Vector3.new(-260, 45, -52),
	[3278] = Vector3.new(-260, 45, -23),
	[3279] = Vector3.new(-260, 45, 3),
	[3280] = Vector3.new(-259, 45, 23),
	[3281] = Vector3.new(-267, 51, 81),
	[3282] = Vector3.new(-276, 51, 74),
	[3283] = Vector3.new(-287, 51, 73),
	[3284] = Vector3.new(-298, 51, 80),
	[3285] = Vector3.new(-311, 51, 80),
	[3286] = Vector3.new(-306, 68, -13),
	[3287] = Vector3.new(-298, 74, 4),
	[3288] = Vector3.new(-285, 74, 22),
	[3289] = Vector3.new(-317, 68, -26),
	[3290] = Vector3.new(-339, 44, 271),
	[3291] = Vector3.new(-321, 44, 271),
	[3292] = Vector3.new(-339, 66, 253),
	[3293] = Vector3.new(-397, 28, 128),
	[3294] = Vector3.new(-353, 73, 222),
	[3295] = Vector3.new(-353, 73, 213),
	[3296] = Vector3.new(-353, 73, 204),
	[3297] = Vector3.new(-184, 28, 53),
	[3298] = Vector3.new(-229, 35, 50),
	[3299] = Vector3.new(-227, 68, -54),
	[3300] = Vector3.new(-318, 51, 45),
	[3301] = Vector3.new(-307, 51, 44),
	[3302] = Vector3.new(-304, 52, 52),
	[3303] = Vector3.new(-340, 46, 256),
	[3304] = Vector3.new(-331, 46, 259),
	[3305] = Vector3.new(-350, 46, 259),
	[3306] = Vector3.new(-467, 47, 125),
	[3307] = Vector3.new(-471, 47, 125),
	[3308] = Vector3.new(-483, 47, 125),
	[3309] = Vector3.new(-483, 47, 130),
	[3310] = Vector3.new(-477, 47, 133),
	[3311] = Vector3.new(-468, 47, 134),
	[3312] = Vector3.new(-471, 116, -71),
	[3313] = Vector3.new(-456, 116, -71),
	[3314] = Vector3.new(-441, 116, -71),
	[3315] = Vector3.new(-426, 116, -71),
	[3316] = Vector3.new(-411, 116, -71),
	[3317] = Vector3.new(-396, 116, -71),
	[3320] = Vector3.new(-471, 116, -56),
	[3321] = Vector3.new(-456, 116, -56),
	[3322] = Vector3.new(-441, 116, -56),
	[3323] = Vector3.new(-426, 116, -56),
	[3324] = Vector3.new(-411, 116, -56),
	[3325] = Vector3.new(-396, 116, -56),
	[3326] = Vector3.new(-381, 116, -56),
	[3328] = Vector3.new(-471, 116, -41),
	[3329] = Vector3.new(-456, 116, -41),
	[3330] = Vector3.new(-441, 116, -41),
	[3331] = Vector3.new(-426, 116, -41),
	[3332] = Vector3.new(-411, 116, -41),
	[3333] = Vector3.new(-396, 116, -41),
	[3334] = Vector3.new(-381, 116, -41),
	[3335] = Vector3.new(-366, 116, -41),
	[3336] = Vector3.new(-471, 116, -26),
	[3337] = Vector3.new(-456, 116, -26),
	[3338] = Vector3.new(-441, 116, -26),
	[3339] = Vector3.new(-426, 116, -26),
	[3340] = Vector3.new(-411, 116, -26),
	[3341] = Vector3.new(-396, 116, -26),
	[3342] = Vector3.new(-381, 116, -26),
	[3343] = Vector3.new(-366, 116, -26),
	[3344] = Vector3.new(-471, 116, -11),
	[3345] = Vector3.new(-456, 116, -11),
	[3346] = Vector3.new(-441, 116, -11),
	[3347] = Vector3.new(-426, 116, -11),
	[3348] = Vector3.new(-411, 116, -11),
	[3349] = Vector3.new(-396, 116, -11),
	[3350] = Vector3.new(-381, 116, -11),
	[3351] = Vector3.new(-366, 116, -11),
	[3352] = Vector3.new(-471, 116, 4),
	[3353] = Vector3.new(-456, 116, 4),
	[3354] = Vector3.new(-441, 116, 4),
	[3355] = Vector3.new(-426, 116, 4),
	[3356] = Vector3.new(-411, 116, 4),
	[3357] = Vector3.new(-396, 116, 4),
	[3358] = Vector3.new(-381, 116, 4),
	[3359] = Vector3.new(-366, 116, 4),
	[3360] = Vector3.new(-471, 116, 19),
	[3361] = Vector3.new(-456, 116, 19),
	[3362] = Vector3.new(-441, 116, 19),
	[3363] = Vector3.new(-426, 116, 19),
	[3364] = Vector3.new(-411, 116, 19),
	[3365] = Vector3.new(-396, 116, 19),
	[3366] = Vector3.new(-381, 116, 19),
	[3367] = Vector3.new(-366, 116, 19),
	[3368] = Vector3.new(-471, 116, 34),
	[3370] = Vector3.new(-441, 116, 34),
	[3371] = Vector3.new(-426, 116, 34),
	[3372] = Vector3.new(-411, 116, 34),
	[3373] = Vector3.new(-396, 116, 34),
	[3374] = Vector3.new(-381, 116, 34),
	[3375] = Vector3.new(-366, 116, 34),
	[3376] = Vector3.new(-471, 116, 49),
	[3377] = Vector3.new(-456, 116, 49),
	[3378] = Vector3.new(-441, 116, 49),
	[3379] = Vector3.new(-426, 116, 49),
	[3380] = Vector3.new(-411, 116, 49),
	[3381] = Vector3.new(-396, 116, 49),
	[3382] = Vector3.new(-381, 116, 49),
	[3383] = Vector3.new(-366, 116, 49),
	[3384] = Vector3.new(-471, 116, 64),
	[3385] = Vector3.new(-456, 116, 64),
	[3386] = Vector3.new(-441, 116, 64),
	[3387] = Vector3.new(-426, 116, 64),
	[3388] = Vector3.new(-411, 116, 64),
	[3389] = Vector3.new(-396, 116, 64),
	[3390] = Vector3.new(-381, 116, 64),
	[3392] = Vector3.new(-463, 116, 40),
	[3393] = Vector3.new(-451, 116, 28),
	[3394] = Vector3.new(-457, 116, 33),
	[3395] = Vector3.new(16, 176, -88),
	[3396] = Vector3.new(-17, 176, -179),
	[3397] = Vector3.new(-39, 177, -189),
	[3398] = Vector3.new(-4, 176, -189),
	[3399] = Vector3.new(-51, 184, -210),
	[3400] = Vector3.new(-29, 184, -210),
	[3401] = Vector3.new(-2, 184, -210),
	[3402] = Vector3.new(-2, 184, -224),
	[3403] = Vector3.new(-34, 184, -227),
	[3404] = Vector3.new(-11, 184, -238),
	[3405] = Vector3.new(-39, 194, -241),
	[3406] = Vector3.new(-38, 206, -250),
	[3407] = Vector3.new(-130, 232, -250),
	[3408] = Vector3.new(-340, 134, -250),
	[3409] = Vector3.new(-340, 132, -265),
	[3410] = Vector3.new(-340, 132, -292),
	[3411] = Vector3.new(-340, 132, -301),
	[3412] = Vector3.new(-340, 132, -338),
	[3413] = Vector3.new(-340, 132, -349),
	[3414] = Vector3.new(-340, 132, -380),
	[3415] = Vector3.new(-20, 176, -188),
	[3416] = Vector3.new(-25, 176, -198),
	[3417] = Vector3.new(10, 179, -232),
	[3418] = Vector3.new(10, 179, -208),
	[3419] = Vector3.new(142, 182, -219),
	[3420] = Vector3.new(125, 182, -232),
	[3421] = Vector3.new(201, 162, -199),
	[3422] = Vector3.new(132, 170, -179),
	[3423] = Vector3.new(132, 170, -187),
	[3424] = Vector3.new(144, 169, -182),
	[3425] = Vector3.new(153, 160, -185),
	[3426] = Vector3.new(163, 160, -154),
	[3427] = Vector3.new(200, 160, -162),
	[3428] = Vector3.new(225, 160, -196),
	[3429] = Vector3.new(147, 160, -162),
	[3430] = Vector3.new(49, 229, -408),
	[3431] = Vector3.new(44, 232, -418),
	[3432] = Vector3.new(23, 229, -409),
	[3433] = Vector3.new(21, 232, -418),
	[3434] = Vector3.new(94, 229, -424),
	[3435] = Vector3.new(140, 229, -455),
	[3436] = Vector3.new(152, 231, -450),
	[3437] = Vector3.new(163, 231, -444),
	[3438] = Vector3.new(173, 241, -429),
	[3439] = Vector3.new(182, 241, -422),
	[3440] = Vector3.new(187, 248, -398),
	[3441] = Vector3.new(187, 248, -387),
	[3442] = Vector3.new(186, 256, -368),
	[3443] = Vector3.new(185, 256, -354),
	[3444] = Vector3.new(184, 263, -340),
	[3445] = Vector3.new(179, 263, -329),
	[3446] = Vector3.new(172, 273, -318),
	[3447] = Vector3.new(163, 273, -309),
	[3448] = Vector3.new(154, 279, -295),
	[3449] = Vector3.new(144, 279, -289),
	[3450] = Vector3.new(131, 285, -277),
	[3451] = Vector3.new(119, 285, -278),
	[3452] = Vector3.new(90, 310, -284),
	[3453] = Vector3.new(34, 304, -298),
	[3454] = Vector3.new(-18, 310, -283),
	[3455] = Vector3.new(-17, 313, -270),
	[3456] = Vector3.new(34, 304, -325),
	[3457] = Vector3.new(35, 199, -330),
	[3458] = Vector3.new(21, 192, -300),
	[3459] = Vector3.new(11, 195, -301),
	[3460] = Vector3.new(-46, 195, -303),
	[3461] = Vector3.new(-86, 183, -323),
	[3462] = Vector3.new(-92, 183, -296),
	[3463] = Vector3.new(-60, 183, -305),
	[3464] = Vector3.new(33, 236, -512),
	[3465] = Vector3.new(-494, 52, 410),
	[3466] = Vector3.new(-300, 17, 343),
	[3467] = Vector3.new(-324, 33, 349),
	[3468] = Vector3.new(-413, 50, 412),
	[3469] = Vector3.new(-434, 50, 407),
	[3470] = Vector3.new(-380, 72, 458),
	[3471] = Vector3.new(-381, 72, 446),
	[3472] = Vector3.new(-406, 50, 387),
	[3473] = Vector3.new(-320, 95, 471),
	[3474] = Vector3.new(-320, 95, 481),
	[3475] = Vector3.new(-320, 95, 491),
	[3476] = Vector3.new(-320, 95, 501),
	[3477] = Vector3.new(-320, 95, 511),
	[3478] = Vector3.new(-328, 95, 471),
	[3479] = Vector3.new(-328, 95, 481),
	[3480] = Vector3.new(-328, 95, 491),
	[3481] = Vector3.new(-328, 95, 501),
	[3482] = Vector3.new(-328, 95, 511),
	[3483] = Vector3.new(-328, 95, 521),
	[3484] = Vector3.new(-336, 95, 471),
	[3485] = Vector3.new(-336, 95, 481),
	[3486] = Vector3.new(-336, 95, 491),
	[3487] = Vector3.new(-336, 95, 501),
	[3488] = Vector3.new(-336, 95, 511),
	[3489] = Vector3.new(-336, 95, 521),
	[3490] = Vector3.new(-344, 95, 471),
	[3491] = Vector3.new(-344, 95, 481),
	[3492] = Vector3.new(-344, 95, 491),
	[3493] = Vector3.new(-344, 95, 501),
	[3494] = Vector3.new(-344, 95, 511),
	[3495] = Vector3.new(-344, 95, 521),
	[3496] = Vector3.new(-352, 95, 471),
	[3497] = Vector3.new(-352, 95, 481),
	[3498] = Vector3.new(-352, 95, 491),
	[3499] = Vector3.new(-352, 95, 501),
	[3500] = Vector3.new(-352, 95, 511),
	[3501] = Vector3.new(-352, 95, 521),
	[3502] = Vector3.new(-360, 95, 471),
	[3503] = Vector3.new(-360, 95, 481),
	[3504] = Vector3.new(-360, 95, 491),
	[3505] = Vector3.new(-360, 95, 501),
	[3506] = Vector3.new(-360, 95, 511),
	[3507] = Vector3.new(-360, 95, 521),
	[3508] = Vector3.new(-368, 95, 471),
	[3509] = Vector3.new(-368, 95, 481),
	[3510] = Vector3.new(-368, 95, 491),
	[3511] = Vector3.new(-368, 95, 501),
	[3512] = Vector3.new(-368, 95, 511),
	[3513] = Vector3.new(-376, 95, 471),
	[3514] = Vector3.new(-376, 95, 481),
	[3515] = Vector3.new(-376, 95, 491),
	[3516] = Vector3.new(-376, 95, 501),
	[3517] = Vector3.new(-376, 95, 511),
	[3518] = Vector3.new(-384, 95, 471),
	[3519] = Vector3.new(-384, 95, 481),
	[3520] = Vector3.new(-384, 95, 491),
	[3521] = Vector3.new(-384, 95, 501),
	[3522] = Vector3.new(-392, 95, 471),
	[3523] = Vector3.new(-392, 95, 481),
	[3524] = Vector3.new(-392, 95, 491),
	[3525] = Vector3.new(-392, 95, 501),
	[3526] = Vector3.new(-400, 95, 471),
	[3527] = Vector3.new(-400, 95, 481),
	[3528] = Vector3.new(-400, 95, 491),
	[3529] = Vector3.new(-400, 95, 501),
	[3530] = Vector3.new(-408, 95, 471),
	[3531] = Vector3.new(-408, 95, 481),
	[3532] = Vector3.new(-408, 95, 491),
	[3533] = Vector3.new(-416, 95, 471),
	[3534] = Vector3.new(-416, 95, 481),
	[3535] = Vector3.new(-416, 95, 491),
	[3536] = Vector3.new(-424, 95, 471),
	[3537] = Vector3.new(-424, 95, 481),
	[3538] = Vector3.new(-432, 95, 471),
	[3539] = Vector3.new(-432, 95, 481),
	[3540] = Vector3.new(-344, 95, 528),
	[3541] = Vector3.new(-433, 109, 604),
	[3542] = Vector3.new(-433, 109, 594),
	[3543] = Vector3.new(-433, 109, 584),
	[3544] = Vector3.new(-433, 109, 574),
	[3545] = Vector3.new(-433, 109, 564),
	[3546] = Vector3.new(-433, 109, 554),
	[3547] = Vector3.new(-433, 109, 544),
	[3548] = Vector3.new(-433, 109, 534),
	[3549] = Vector3.new(-433, 109, 524),
	[3550] = Vector3.new(-433, 109, 514),
	[3551] = Vector3.new(-433, 109, 504),
	[3552] = Vector3.new(-433, 109, 494),
	[3553] = Vector3.new(-423, 109, 604),
	[3554] = Vector3.new(-423, 109, 594),
	[3555] = Vector3.new(-423, 109, 584),
	[3556] = Vector3.new(-423, 109, 574),
	[3557] = Vector3.new(-423, 109, 564),
	[3558] = Vector3.new(-423, 109, 554),
	[3559] = Vector3.new(-423, 109, 544),
	[3560] = Vector3.new(-423, 109, 534),
	[3561] = Vector3.new(-423, 109, 524),
	[3562] = Vector3.new(-423, 109, 514),
	[3563] = Vector3.new(-423, 109, 504),
	[3564] = Vector3.new(-413, 109, 594),
	[3565] = Vector3.new(-413, 109, 584),
	[3566] = Vector3.new(-413, 109, 574),
	[3568] = Vector3.new(-413, 109, 554),
	[3569] = Vector3.new(-413, 109, 544),
	[3570] = Vector3.new(-413, 109, 534),
	[3571] = Vector3.new(-413, 109, 524),
	[3572] = Vector3.new(-413, 109, 514),
	[3573] = Vector3.new(-403, 109, 584),
	[3574] = Vector3.new(-403, 109, 574),
	[3576] = Vector3.new(-403, 109, 554),
	[3577] = Vector3.new(-403, 109, 544),
	[3578] = Vector3.new(-403, 109, 534),
	[3579] = Vector3.new(-403, 109, 524),
	[3580] = Vector3.new(-403, 109, 514),
	[3581] = Vector3.new(-393, 109, 574),
	[3583] = Vector3.new(-393, 109, 554),
	[3584] = Vector3.new(-393, 109, 544),
	[3585] = Vector3.new(-393, 109, 534),
	[3586] = Vector3.new(-393, 109, 524),
	[3587] = Vector3.new(-393, 109, 514),
	[3588] = Vector3.new(-383, 109, 564),
	[3589] = Vector3.new(-383, 109, 554),
	[3590] = Vector3.new(-383, 109, 544),
	[3591] = Vector3.new(-383, 109, 534),
	[3592] = Vector3.new(-383, 109, 524),
	[3593] = Vector3.new(-373, 109, 554),
	[3594] = Vector3.new(-373, 109, 544),
	[3595] = Vector3.new(-373, 109, 534),
	[3596] = Vector3.new(-373, 109, 524),
	[3597] = Vector3.new(-363, 109, 544),
	[3598] = Vector3.new(-363, 109, 534),
	[3599] = Vector3.new(-353, 109, 534),
	[3600] = Vector3.new(-413, 109, 504),
	[3601] = Vector3.new(-184, 72, 509),
	[3602] = Vector3.new(-138, 72, 499),
	[3603] = Vector3.new(-178, 73, 533),
	[3604] = Vector3.new(-368, 81, 459),
	[3605] = Vector3.new(-368, 81, 449),
	[3606] = Vector3.new(-483, 142, 411),
	[3607] = Vector3.new(-543, 123, 462),
	[3608] = Vector3.new(-534, 123, 462),
	[3609] = Vector3.new(-525, 123, 462),
	[3610] = Vector3.new(-516, 123, 462),
	[3611] = Vector3.new(-507, 123, 462),
	[3612] = Vector3.new(-498, 123, 462),
	[3613] = Vector3.new(-489, 123, 462),
	[3614] = Vector3.new(-480, 123, 462),
	[3615] = Vector3.new(-471, 123, 462),
	[3616] = Vector3.new(-462, 123, 462),
	[3617] = Vector3.new(-453, 123, 462),
	[3618] = Vector3.new(-444, 123, 462),
	[3619] = Vector3.new(-204, 17, 370),
	[3620] = Vector3.new(-315, 82, 415),
	[3621] = Vector3.new(-285, 79, 416),
	[3622] = Vector3.new(-370, 88, 436),
	[3623] = Vector3.new(-352, 89, 431),
	[3624] = Vector3.new(-334, 89, 423),
	[3625] = Vector3.new(-335, 88, 406),
	[3626] = Vector3.new(-350, 88, 411),
	[3627] = Vector3.new(-371, 87, 420),
	[3628] = Vector3.new(-378, 81, 410),
	[3629] = Vector3.new(-387, 81, 395),
	[3630] = Vector3.new(-393, 81, 374),
	[3631] = Vector3.new(-398, 92, 361),
	[3632] = Vector3.new(-410, 101, 349),
	[3633] = Vector3.new(-394, 91, 348),
	[3634] = Vector3.new(-394, 90, 308),
	[3635] = Vector3.new(-353, 46, 350),
	[3636] = Vector3.new(-458, 122, 347),
	[3637] = Vector3.new(131, 65, 281),
	[3638] = Vector3.new(142, 65, 270),
	[3639] = Vector3.new(114, 65, 296),
	[3640] = Vector3.new(152, 65, 259),
	[3641] = Vector3.new(121, 65, 259),
	[3642] = Vector3.new(127, 65, 311),
	[3643] = Vector3.new(146, 65, 297),
	[3644] = Vector3.new(129, 65, 335),
	[3645] = Vector3.new(173, 66, 309),
	[3646] = Vector3.new(175, 65, 329),
	[3647] = Vector3.new(157, 65, 345),
	[3648] = Vector3.new(165, 71, 353),
	[3649] = Vector3.new(182, 71, 338),
	[3650] = Vector3.new(192, 71, 351),
	[3651] = Vector3.new(177, 71, 364),
	[3652] = Vector3.new(197, 77, 357),
	[3653] = Vector3.new(183, 77, 370),
	[3654] = Vector3.new(204, 77, 391),
	[3655] = Vector3.new(216, 77, 381),
	[3656] = Vector3.new(221, 84, 387),
	[3657] = Vector3.new(209, 84, 397),
	[3658] = Vector3.new(236, 84, 407),
	[3659] = Vector3.new(228, 84, 414),
	[3660] = Vector3.new(242, 89, 414),
	[3661] = Vector3.new(234, 89, 420),
	[3662] = Vector3.new(252, 91, 435),
	[3663] = Vector3.new(158, 65, 327),
	[3664] = Vector3.new(276, 25251, -715),
	[3665] = Vector3.new(284, 25253, -723),
	[3666] = Vector3.new(277, 25255, -730),
	[3667] = Vector3.new(271, 25257, -725),
	[3668] = Vector3.new(263, 25255, -730),
	[3669] = Vector3.new(256, 25253, -723),
	[3670] = Vector3.new(264, 25251, -714),
	[3671] = Vector3.new(271, 25283, -837),
	[3672] = Vector3.new(271, 25292, -844),
	[3673] = Vector3.new(258, 25285, -846),
	[3674] = Vector3.new(263, 25292, -848),
	[3675] = Vector3.new(285, 25285, -846),
	[3676] = Vector3.new(280, 25292, -848),
	[3677] = Vector3.new(286, 25290, -866),
	[3678] = Vector3.new(258, 25290, -866),
	[3679] = Vector3.new(271, 25292, -866),
}
end a.bm=function()local ab=a.cache.bm if not ab then ab={c=aa()}a.cache.bm=ab end return ab.c end end do local function aa()a.b()

const ac = a.bl()

const ad= a.bm()
local ae

const af= {
	workspace.Map,
	workspace.Gates,
	workspace:FindFirstChild"Leaderboards",
}

for ag, ah in workspace.Decorations:GetDescendants() do
	if ah:IsA"Model"then
		table.insert(af, ah)
	end
end

const ag = RaycastParams.new()
ag.FilterDescendantsInstances = af
ag.FilterType = Enum.RaycastFilterType.Include

const ah = 100
const ai = ah * ah

const function aj(
	ak,
	al,
	am,
	b
)
if am == ad then
		const c = ae or ac(ad)
		ae = c

const d = c(ak, ah, ag, b)
		return d, if d and al then c(al, nil, nil, b) else nil
	end

local c
local d = ai

local e
local f = math.huge

for g, i in am do
		if b and b[g] then
			continue
		end

const j = i - ak
		const k = j:Dot(j)

if k < d and not workspace:Raycast(ak, j, ag) then
			c = g
			d = k
		end

if al then
			const l = al - i
			const m = l:Dot(l)

if m < f then
				e = g
				f = m
			end
		end
	end

return c, e
end

return aj
end a.bn=function()local ab=a.cache.bn if not ab then ab={c=aa()}a.cache.bn=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.LocalPlayer

const ad = a.d()
.Button
const ae = a.N().WalkTo

return function(af)	const ag = ab.Humanoid
	const ah = ab.Root

const ai = workspace.Toys:FindFirstChild(af)
	const aj = if ai then ai:FindFirstChild"Platform"else nil

if not ai or not aj or not aj:IsA"BasePart"then
		return false
	end

const ak = aj.Position
	const al = ah.Position - ak

if al:Dot(al) > 144 and not ae(ag, ah, ak, 8, true) then
		return false
	end
local am, b =ad("Toys", true, ac, ai)
	if b == "Red" then
		return false
	end

ad("Toys", nil, ac, ai)
	task.wait(if af == "Red Cannon" then 0.1 else 1)
	return true
end
end a.bo=function()local ab=a.cache.bo if not ab then ab={c=aa()}a.cache.bo=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
.WaitWhile
const ad = a.bo()

const ae = a.N()const af = ae.HorizontalDistanceSquared
const ag = ae.Stopped
const ah = ae.MoveTowardFor
const ai = ae.WaitUntilLanded

return function(aj, ak, al)
if not ad"Red Cannon"then
		return false
	end

const am = ab.Character
	const b = ab.Humanoid
	const c = ab.Root

if al == 0 then

ac(function()
			return af(c.Position, aj) > 16
				and not ag(b)
		end, ak)
	else
		task.wait(ak)

if ag(b) then
			return false
		end

b.Jump = true
		b.Jump = false
		b.Jump = true
		b.Jump = false

if not ah(b, c, aj, al) then
			return false
		end

b.Jump = true
	end

return ai(am, b)
end
end a.bp=function()local ab=a.cache.bp if not ab then ab={c=aa()}a.cache.bp=ab end return ab.c end end do local function aa()
const ab = a.f()

const ac = a.N()
const ad = ac.Stopped
const ae = ac.WalkTo
const af = ac.Jump

const ag = Vector3.new(219, 4, 125)
const ah = Vector3.new(227, 4, 120)
const ai = Vector3.new(219, 18, 132)

return function(aj)
const ak, al = ab.Humanoid, ab.Root
	const am = workspace.Decorations.Misc:FindFirstChild"Blue Flower 5"

if not ae(ak, al, if am then ah else ag, 2) then
		return false
	end

task.wait(0.35)
	if ad(ak) then return false end
	af()

if am and not ae(ak, al, ai, 2) then
		return false
	end

return ae(ak, al, aj, 2)
end
end a.bq=function()local ab=a.cache.bq if not ab then ab={c=aa()}a.cache.bq=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()
const ad = ac.RunService.Heartbeat

const ae = a.N()
const af = ae.Stopped

const ag = a.O()
const ah = ag.ShiftLock

const ai = Vector3.new(1, 0, 0)
const aj = Vector3.new(0, 1, -0.5)
const ak = Vector3.new(0, -1, -0.5)
const al = Vector3.new(-340, 132, -378)

const function am(b, c)
const d, e, f = ab.Character, ab.Humanoid, ab.Root
	task.wait(0.3)

const g = os.clock() + 1
	while not d:FindFirstChild"Glider"and not af(e) and os.clock() < g do
		e.Jump = true
		ad:Wait()
		e.Jump = false
		ad:Wait()
	end

if d:FindFirstChild"Glider"then
		if not ae.MoveTowardFor(e, f, b, c) then
			return false
		end

e.Jump = true
		e.Jump = false
		return ae.WaitUntilLanded(d, e)
	end

return false
end

const function b(c, d)
const e = ab.Humanoid
	const f = workspace.CurrentCamera

if ah(true) then
		f.CFrame = CFrame.fromMatrix(f.CFrame.Position, ai, d)
		task.wait(0.2)

if not af(e) and ah(false) then
			return am(c, 0.8)
		end
	end

return false
end

return {
	DiamondGlider = function(c)
return am(c, 2.6)
	end,
	Diamond1 = function(c)
return b(c, aj)
	end,
	Diamond2 = function(c)
return ae.WalkTo(ab.Humanoid, ab.Root, al, 5) and b(c, ak)
	end,
	Diamond3 = function(c)
return b(c, ak)
	end,
}
end a.br=function()local ab=a.cache.br if not ab then ab={c=aa()}a.cache.br=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = Vector3.new(0, 0, 2)

const ad = a.N()
const ae = ad.Stopped
const af = ad.MoveTowardFor
const ag = ad.Jump
const ah = ad.WaitUntilLanded

const function ai(aj)
task.wait(0.5)
	return ah(ab.Character, ab.Humanoid)
end

const function aj(ak)
task.wait(0.2)
	const al, am = ab.Humanoid, ab.Root
	return af(al, am, ak, 0.2) and af(al, am, ak + ac, 0.2)
end

const function ak(al)
const am, b, c = ab.Character, ab.Humanoid, ab.Root
	task.wait(0.25)

if ae(b) then
		return false
	end

ag()
	return af(b, c, al, 1) and ah(am, b)
end

return {
	DropWait = ai,
	TunnelBearDrop = aj,
	Night = ak,
}
end a.bs=function()local ab=a.cache.bs if not ab then ab={c=aa()}a.cache.bs=ab end return ab.c end end do local function aa()
const ab = a.f()

const ac = a.a()
const ad = ac.RunService
const ae = ac.LocalPlayer

const af = a.N()
const ag = af.Stopped
const ah = af.Jump

const function ai(aj)
ab.Humanoid.Health = 0
	ae.CharacterAdded:Wait()

task.wait(1)
	return not ag(ab.Humanoid)
end

const function aj(ak, al)
const am, b = ab.Humanoid, ab.Root
	const c, d, e = ak.X, ak.Y, ak.Z + (if al then 10 else 0)
	const f = os.clock() + 2

while not ag(am) and os.clock() < f do
		const g = b.Position
		const i = math.abs(g.Y - d)

const j = c - g.X
		const k = e - g.Z
		const l = j * j + k * k

if
			al and i < 2 and am:GetState() == Enum.HumanoidStateType.Landed
			or not al and l < 16
		then
			return true
		end

if al or i > 2 then
			ah()
		end

am:Move(Vector3.new(j, 0, k).Unit, false)
		ad.PreRender:Wait()
	end

return false
end

const function ak(al)
return aj(al, false)
end

const function al(am)
return aj(am, true)
end

return {
	Reset = ai,
	MultiJump = ak,
	CoconutJump = al,
}
end a.bt=function()local ab=a.cache.bt if not ab then ab={c=aa()}a.cache.bt=ab end return ab.c end end do local function aa()
const ab = a.bp()
const ac = a.bo()

const ad= {
	KingBeetle = a.bq(),
}

const ae = {
a.br(),
a.bs(),
a.bt(),
}

for af, ag in ae do
	for ah, ai in ag do
		ad[ah] = ai
	end
end

const af= {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

const ag= {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}

return function(ah, ai)
const aj = ad[ah]
	if aj then
		return aj(ai)
	end

const ak = ag[ah]
	if ak then
		return ab(ai, ak.Delay, ak.Duration)
	end

const al = af[ah]
	if al then
		return ac(al)
	end

return nil
end
end a.bu=function()local ab=a.cache.bu if not ab then ab={c=aa()}a.cache.bu=ab end return ab.c end end do local function aa()
return {
	{ [8] = "", [2] = "", [2745] = "", [9] = "" },
	{ "", [3] = "", [9] = "", [8] = "", [10] = "" },
	{ [10] = "", [2] = "", [11] = "", [9] = "", [4] = "" },
	{ [12] = "", [10] = "", [11] = "", [5] = "", [3] = "" },
	{ [6] = "", [13] = "", [11] = "", [12] = "", [4] = "" },
	{ [7] = "", [13] = "", [12] = "", [5] = "", [14] = "" },
	{ [6] = "", [14] = "", [13] = "" },
	{ "", "", [9] = "", [15] = "", [2768] = "", [2745] = "", [16] = "" },
	{ "", "", "", [17] = "", [15] = "", [8] = "", [10] = "", [16] = "" },
	{ [17] = "", [9] = "", [16] = "", [2] = "", [3] = "", [11] = "", [18] = "", [4] = "" },
	{ [10] = "", [17] = "", [5] = "", [12] = "", [19] = "", [3] = "", [18] = "", [4] = "" },
	{ [6] = "", [18] = "", [13] = "", [20] = "", [19] = "", [11] = "", [5] = "", [4] = "" },
	{ [12] = "", [19] = "", [7] = "", [14] = "", [21] = "", [20] = "", [5] = "", [6] = "" },
	{ [6] = "", [13] = "", [21] = "", [20] = "", [7] = "" },
	{ [9] = "", [23] = "", [2768] = "", [8] = "", [2745] = "", [22] = "", [16] = "" },
	{ [17] = "", [9] = "", [23] = "", [15] = "", [8] = "", [10] = "", [22] = "", [24] = "" },
	{ [10] = "", [9] = "", [23] = "", [24] = "", [25] = "", [11] = "", [18] = "", [16] = "" },
	{ [17] = "", [24] = "", [12] = "", [25] = "", [19] = "", [11] = "", [26] = "", [10] = "" },
	{ [12] = "", [20] = "", [13] = "", [25] = "", [26] = "", [11] = "", [18] = "", [27] = "" },
	{ [12] = "", [26] = "", [13] = "", [21] = "", [19] = "", [28] = "", [14] = "", [27] = "" },
	{ [28] = "", [13] = "", [20] = "", [14] = "", [27] = "" },
	{ [2763] = "", [15] = "", [2768] = "", [23] = "", [2762] = "", [16] = "" },
	{ [17] = "", [31] = "", [2763] = "", [15] = "", [24] = "", [22] = "", [16] = "" },
	{ [17] = "", [23] = "", [25] = "", [18] = "", [32] = "", [31] = "", [16] = "" },
	{ [32] = "", [31] = "", [19] = "", [24] = "", [26] = "", [33] = "", [18] = "", [17] = "" },
	{ [32] = "", [34] = "", [19] = "", [25] = "", [33] = "", [20] = "", [18] = "", [27] = "" },
	{ [28] = "", [34] = "", [33] = "", [35] = "", [26] = "", [20] = "", [21] = "", [19] = "" },
	{ [34] = "", [35] = "", [21] = "", [20] = "", [27] = "" },
	[31] = { [32] = "", [23] = "", [25] = "", [38] = "", [39] = "", [2763] = "", [24] = "" },
	[32] = { [38] = "", [40] = "", [26] = "", [24] = "", [33] = "", [39] = "", [31] = "", [25] = "" },
	[33] = { [32] = "", [40] = "", [34] = "", [25] = "", [26] = "", [39] = "", [41] = "", [27] = "" },
	[34] = { [28] = "", [42] = "", [40] = "", [35] = "", [33] = "", [26] = "", [41] = "", [27] = "" },
	[35] = { [28] = "", [42] = "", [34] = "", [41] = "", [27] = "" },
	[38] = { [2764] = "", [2765] = "", [2763] = "", [2790] = "", [32] = "", [39] = "", [31] = "", [2791] = "" },
	[39] = { [32] = "", [40] = "", [2790] = "", [33] = "", [38] = "", [2765] = "", [31] = "", [2791] = "" },
	[40] = { [32] = "", [34] = "", [2790] = "", [2788] = "", [33] = "", [39] = "", [41] = "", [2765] = "" },
	[41] = { [2790] = "", [40] = "", [2787] = "", [35] = "", [33] = "", [2788] = "", [34] = "", [42] = "" },
	[42] = { [34] = "", [2787] = "", [35] = "", [41] = "", [2788] = "" },
	[43] = { [50] = "", [49] = "", [44] = "" },
	[44] = { [45] = "", [43] = "", [51] = "", [139] = "", [130] = "", [50] = "", [140] = "" },
	[45] = { [52] = "", [44] = "", [140] = "", [139] = "", [51] = "", [130] = "", [46] = "", [141] = "", [50] = "" },
	[46] = { [45] = "", [51] = "", [53] = "", [142] = "", [47] = "", [52] = "", [141] = "", [140] = "" },
	[47] = { [143] = "", [142] = "", [53] = "", [48] = "", [52] = "", [46] = "", [141] = "", [54] = "" },
	[48] = { [53] = "", [54] = "", [47] = "", [144] = "", [143] = "", [142] = "" },
	[49] = { [43] = "", [56] = "", [2982] = "", [50] = "" },
	[50] = { [43] = "", [56] = "", [51] = "", [45] = "", [57] = "", [49] = "", [44] = "" },
	[51] = { [57] = "", [56] = "", [46] = "", [58] = "", [52] = "", [50] = "", [44] = "", [45] = "" },
	[52] = { [58] = "", [57] = "", [51] = "", [59] = "", [47] = "", [46] = "", [53] = "", [45] = "" },
	[53] = { [59] = "", [60] = "", [58] = "", [54] = "", [47] = "", [52] = "", [48] = "", [46] = "" },
	[54] = { [59] = "", [142] = "", [144] = "", [60] = "", [53] = "", [143] = "", [47] = "", [48] = "" },
	[55] = { [56] = "", [62] = "", [61] = "" },
	[56] = { [57] = "", [55] = "", [51] = "", [62] = "", [63] = "", [50] = "", [49] = "", [61] = "" },
	[57] = { [58] = "", [56] = "", [51] = "", [63] = "", [62] = "", [50] = "", [52] = "", [64] = "" },
	[58] = { [57] = "", [64] = "", [51] = "", [63] = "", [53] = "", [52] = "", [65] = "", [59] = "" },
	[59] = { [58] = "", [60] = "", [53] = "", [54] = "", [66] = "", [65] = "", [64] = "", [52] = "" },
	[60] = { [59] = "", [53] = "", [54] = "", [66] = "", [65] = "" },
	[61] = { [56] = "", [62] = "", [67] = "", [55] = "", [68] = "" },
	[62] = { [57] = "", [56] = "", [69] = "", [68] = "", [63] = "", [67] = "", [55] = "", [61] = "" },
	[63] = { [57] = "", [56] = "", [69] = "", [62] = "", [70] = "", [68] = "", [58] = "", [64] = "" },
	[64] = { [57] = "", [59] = "", [69] = "", [63] = "", [70] = "", [65] = "", [71] = "", [58] = "" },
	[65] = { [58] = "", [64] = "", [70] = "", [60] = "", [71] = "", [72] = "", [66] = "", [59] = "" },
	[66] = { [72] = "", [60] = "", [71] = "", [65] = "", [59] = "" },
	[67] = { [68] = "", [62] = "", [73] = "", [74] = "", [61] = "" },
	[68] = { [73] = "", [63] = "", [69] = "", [62] = "", [75] = "", [67] = "", [74] = "", [61] = "" },
	[69] = { [68] = "", [64] = "", [75] = "", [62] = "", [70] = "", [63] = "", [76] = "", [74] = "" },
	[70] = { [75] = "", [64] = "", [69] = "", [63] = "", [71] = "", [65] = "", [76] = "", [77] = "" },
	[71] = { [72] = "", [64] = "", [76] = "", [66] = "", [70] = "", [65] = "", [77] = "", [78] = "" },
	[72] = { [78] = "", [71] = "", [65] = "", [77] = "", [66] = "" },
	[73] = { [80] = "", [79] = "", [67] = "", [68] = "", [74] = "" },
	[74] = { [81] = "", [69] = "", [75] = "", [68] = "", [79] = "", [73] = "", [80] = "", [67] = "" },
	[75] = { [81] = "", [80] = "", [69] = "", [68] = "", [70] = "", [82] = "", [76] = "", [74] = "" },
	[76] = { [81] = "", [83] = "", [69] = "", [71] = "", [70] = "", [75] = "", [77] = "", [82] = "" },
	[77] = { [78] = "", [83] = "", [71] = "", [72] = "", [70] = "", [84] = "", [76] = "", [82] = "" },
	[78] = { [72] = "", [83] = "", [71] = "", [163] = "", [77] = "", [84] = "" },
	[79] = { [85] = "", [80] = "", [73] = "", [86] = "", [74] = "" },
	[80] = { [81] = "", [85] = "", [75] = "", [87] = "", [79] = "", [73] = "", [86] = "", [74] = "" },
	[81] = { [86] = "", [82] = "", [75] = "", [80] = "", [87] = "", [88] = "", [76] = "", [74] = "" },
	[82] = { [81] = "", [83] = "", [75] = "", [87] = "", [89] = "", [77] = "", [76] = "", [88] = "" },
	[83] = { [78] = "", [90] = "", [88] = "", [84] = "", [89] = "", [76] = "", [77] = "", [82] = "" },
	[84] = { [78] = "", [83] = "", [167] = "", [90] = "", [163] = "", [77] = "", [89] = "" },
	[85] = { [80] = "", [79] = "", [91] = "", [86] = "" },
	[86] = { [85] = "", [93] = "", [81] = "", [80] = "", [79] = "", [87] = "", [92] = "" },
	[87] = { [81] = "", [92] = "", [88] = "", [80] = "", [82] = "", [94] = "", [86] = "", [93] = "" },
	[88] = { [81] = "", [83] = "", [93] = "", [95] = "", [87] = "", [94] = "", [89] = "", [82] = "" },
	[89] = { [94] = "", [83] = "", [88] = "", [96] = "", [90] = "", [95] = "", [84] = "", [82] = "" },
	[90] = { [83] = "", [96] = "", [167] = "", [163] = "", [89] = "", [95] = "", [84] = "", [171] = "" },
	[91] = { [85] = "", [97] = "", [92] = "" },
	[92] = { [99] = "", [98] = "", [87] = "", [91] = "", [86] = "", [93] = "" },
	[93] = { [98] = "", [100] = "", [88] = "", [94] = "", [87] = "", [99] = "", [86] = "", [92] = "" },
	[94] = { [99] = "", [101] = "", [88] = "", [89] = "", [87] = "", [95] = "", [100] = "", [93] = "" },
	[95] = { [102] = "", [101] = "", [88] = "", [96] = "", [89] = "", [94] = "", [90] = "", [100] = "" },
	[96] = { [102] = "", [101] = "", [90] = "", [89] = "", [95] = "", [167] = "", [171] = "" },
	[97] = { [91] = "", [98] = "" },
	[98] = { [97] = "", [93] = "", [99] = "", [92] = "" },
	[99] = { [98] = "", [100] = "", [94] = "", [93] = "", [92] = "" },
	[100] = { [101] = "", [94] = "", [95] = "", [99] = "", [2905] = "", [93] = "" },
	[101] = { [102] = "", [96] = "", [95] = "", [94] = "", [100] = "" },
	[102] = { [96] = "", [95] = "", [101] = "", [171] = "" },
	[103] = { [2462] = "", [112] = "", [104] = "", [113] = "", [2461] = "", [2460] = "" },
	[104] = { [2462] = "", [103] = "", [2461] = "", [113] = "", [105] = "", [114] = "", [112] = "", [2463] = "" },
	[105] = { [2462] = "", [106] = "", [104] = "", [114] = "", [113] = "", [2463] = "", [2464] = "", [115] = "" },
	[106] = { [2465] = "", [114] = "", [2463] = "", [107] = "", [105] = "", [116] = "", [2464] = "", [115] = "" },
	[107] = { [2466] = "", [106] = "", [117] = "", [115] = "", [2465] = "", [116] = "", [2464] = "", [108] = "" },
	[108] = { [2467] = "", [2466] = "", [117] = "", [107] = "", [118] = "", [116] = "", [109] = "", [2465] = "" },
	[109] = { [2468] = "", [119] = "", [110] = "", [2467] = "", [118] = "", [2466] = "", [117] = "", [108] = "" },
	[110] = { [2468] = "", [119] = "", [2467] = "", [118] = "", [2989] = "", [109] = "" },
	[112] = { [122] = "", [104] = "", [113] = "", [121] = "", [103] = "" },
	[113] = { [121] = "", [112] = "", [104] = "", [114] = "", [123] = "", [105] = "", [122] = "", [103] = "" },
	[114] = { [122] = "", [106] = "", [104] = "", [113] = "", [123] = "", [124] = "", [105] = "", [115] = "" },
	[115] = { [125] = "", [106] = "", [123] = "", [114] = "", [124] = "", [116] = "", [107] = "", [105] = "" },
	[116] = { [125] = "", [106] = "", [117] = "", [107] = "", [124] = "", [108] = "", [126] = "", [115] = "" },
	[117] = { [125] = "", [126] = "", [127] = "", [107] = "", [118] = "", [116] = "", [109] = "", [108] = "" },
	[118] = { [126] = "", [119] = "", [117] = "", [110] = "", [128] = "", [127] = "", [109] = "", [108] = "" },
	[119] = { [127] = "", [110] = "", [118] = "", [128] = "", [109] = "" },
	[121] = { [112] = "", [131] = "", [113] = "", [130] = "", [122] = "" },
	[122] = { [123] = "", [112] = "", [132] = "", [113] = "", [121] = "", [114] = "", [130] = "", [131] = "" },
	[123] = { [131] = "", [122] = "", [132] = "", [113] = "", [124] = "", [114] = "", [133] = "", [115] = "" },
	[124] = { [125] = "", [134] = "", [132] = "", [114] = "", [133] = "", [116] = "", [123] = "", [115] = "" },
	[125] = { [133] = "", [126] = "", [117] = "", [134] = "", [124] = "", [116] = "", [135] = "", [115] = "" },
	[126] = { [125] = "", [135] = "", [117] = "", [134] = "", [118] = "", [116] = "", [136] = "", [127] = "" },
	[127] = { [135] = "", [126] = "", [136] = "", [119] = "", [118] = "", [128] = "", [137] = "", [117] = "" },
	[128] = { [136] = "", [119] = "", [127] = "", [118] = "", [137] = "" },
	[130] = { [139] = "", [122] = "", [45] = "", [131] = "", [121] = "", [44] = "", [140] = "" },
	[131] = { [139] = "", [122] = "", [132] = "", [123] = "", [121] = "", [141] = "", [130] = "", [140] = "" },
	[132] = { [133] = "", [122] = "", [124] = "", [131] = "", [123] = "", [142] = "", [141] = "", [140] = "" },
	[133] = { [125] = "", [134] = "", [132] = "", [142] = "", [123] = "", [143] = "", [141] = "", [124] = "" },
	[134] = { [125] = "", [135] = "", [142] = "", [143] = "", [133] = "", [144] = "", [126] = "", [124] = "" },
	[135] = { [125] = "", [126] = "", [136] = "", [134] = "", [143] = "", [144] = "", [127] = "" },
	[136] = { [135] = "", [126] = "", [127] = "", [128] = "", [144] = "", [137] = "" },
	[137] = { [127] = "", [128] = "", [136] = "" },
	[139] = { [131] = "", [45] = "", [44] = "", [130] = "", [140] = "" },
	[140] = { [139] = "", [44] = "", [132] = "", [131] = "", [45] = "", [46] = "", [130] = "", [141] = "" },
	[141] = { [45] = "", [47] = "", [132] = "", [131] = "", [133] = "", [46] = "", [142] = "", [140] = "" },
	[142] = { [132] = "", [134] = "", [133] = "", [54] = "", [143] = "", [47] = "", [46] = "", [141] = "", [48] = "" },
	[143] = { [54] = "", [135] = "", [48] = "", [134] = "", [133] = "", [144] = "", [47] = "", [142] = "" },
	[144] = { [48] = "", [135] = "", [136] = "", [134] = "", [54] = "", [143] = "" },
	[146] = { [147] = "", [2983] = "", [2987] = "" },
	[147] = { [290] = "", [295] = "", [146] = "", [2987] = "", [2983] = "", [300] = "" },
	[148] = { [2551] = "", [2553] = "", [2980] = "", [149] = "", [153] = "", [2552] = "", [154] = "" },
	[149] = { [2552] = "", [2968] = "", [2554] = "", [2553] = "", [148] = "", [153] = "", [154] = "" },
	[151] = { [152] = "", [2555] = "", [156] = "", [157] = "", [2546] = "" },
	[152] = { [3297] = "", [1224] = "", [2555] = "", [151] = "", [156] = "", [1213] = "", [157] = "", [2546] = "" },
	[153] = {
		[2552] = "",
		[2393] = "",
		[148] = "",
		[2551] = "",
		[158] = "",
		[2980] = "",
		[149] = "",
		[2553] = "",
		[159] = "",
		[154] = "",
	},
	[154] = { [155] = "", [158] = "", [2968] = "", [159] = "", [149] = "", [153] = "", [148] = "", [160] = "" },
	[155] = { [159] = "", [2968] = "", [156] = "", [161] = "", [160] = "", [154] = "" },
	[156] = { [155] = "", [162] = "", [152] = "", [151] = "", [161] = "", [157] = "", [160] = "" },
	[157] = {
		[1224] = "",
		[151] = "",
		[156] = "",
		[162] = "",
		[152] = "",
		[161] = "",
		[1246] = "",
		[2555] = "",
		[1235] = "",
	},
	[158] = { [159] = "", [2393] = "", [2980] = "", [2392] = "", [153] = "", [2394] = "", [154] = "" },
	[159] = { [155] = "", [158] = "", [2393] = "", [160] = "", [2394] = "", [153] = "", [2395] = "", [154] = "" },
	[160] = { [159] = "", [155] = "", [2396] = "", [2394] = "", [161] = "", [156] = "", [2395] = "", [154] = "" },
	[161] = {
		[155] = "",
		[2405] = "",
		[156] = "",
		[157] = "",
		[160] = "",
		[162] = "",
		[2396] = "",
		[2903] = "",
		[2395] = "",
	},
	[162] = { [2903] = "", [1257] = "", [2396] = "", [1246] = "", [161] = "", [156] = "", [157] = "", [1235] = "" },
	[163] = { [78] = "", [168] = "", [90] = "", [84] = "", [167] = "", [164] = "" },
	[164] = { [163] = "", [169] = "", [168] = "", [165] = "", [167] = "" },
	[165] = { [164] = "", [166] = "", [2904] = "", [168] = "", [169] = "" },
	[166] = {
		[334] = "",
		[169] = "",
		[340] = "",
		[339] = "",
		[335] = "",
		[2904] = "",
		[329] = "",
		[330] = "",
		[345] = "",
		[165] = "",
	},
	[167] = { [164] = "", [163] = "", [96] = "", [168] = "", [90] = "", [172] = "", [84] = "", [171] = "" },
	[168] = { [164] = "", [172] = "", [169] = "", [171] = "", [163] = "", [165] = "", [167] = "", [173] = "" },
	[169] = { [164] = "", [166] = "", [2904] = "", [168] = "", [172] = "", [165] = "", [174] = "", [173] = "" },
	[171] = { [102] = "", [172] = "", [168] = "", [90] = "", [167] = "", [96] = "" },
	[172] = { [169] = "", [168] = "", [173] = "", [167] = "", [171] = "" },
	[173] = { [172] = "", [169] = "", [168] = "", [174] = "" },
	[174] = {
		[169] = "",
		[350] = "",
		[344] = "",
		[173] = "",
		[339] = "",
		[349] = "",
		[335] = "",
		[345] = "",
		[340] = "",
	},
	[176] = { [177] = "", [135] = "", [146] = "", [180] = "", [181] = "" },
	[177] = {
		[147] = "",
		[290] = "",
		[178] = "",
		[146] = "",
		[176] = "",
		[182] = "",
		[137] = "",
		[181] = "",
		[180] = "",
	},
	[178] = { [147] = "", [310] = "", [295] = "", [300] = "", [177] = "", [305] = "", [181] = "", [182] = "" },
	[179] = { [48] = "", [54] = "", [183] = "", [180] = "", [184] = "" },
	[180] = { [177] = "", [179] = "", [176] = "", [183] = "", [185] = "", [181] = "", [184] = "" },
	[181] = { [177] = "", [184] = "", [178] = "", [182] = "", [185] = "", [176] = "", [180] = "", [186] = "" },
	[182] = { [177] = "", [310] = "", [178] = "", [315] = "", [185] = "", [305] = "", [181] = "", [186] = "" },
	[183] = { [179] = "", [188] = "", [54] = "", [66] = "", [60] = "", [180] = "", [184] = "" },
	[184] = { [179] = "", [188] = "", [183] = "", [185] = "", [181] = "", [180] = "", [189] = "" },
	[185] = { [190] = "", [182] = "", [188] = "", [186] = "", [189] = "", [180] = "", [181] = "", [184] = "" },
	[186] = { [315] = "", [310] = "", [182] = "", [189] = "", [190] = "", [185] = "", [181] = "", [320] = "" },
	[188] = { [185] = "", [193] = "", [183] = "", [189] = "", [192] = "", [184] = "" },
	[189] = { [193] = "", [194] = "", [188] = "", [186] = "", [185] = "", [190] = "", [192] = "", [184] = "" },
	[190] = { [185] = "", [194] = "", [193] = "", [320] = "", [189] = "", [325] = "", [315] = "", [186] = "" },
	[192] = { [189] = "", [188] = "", [197] = "", [193] = "", [196] = "" },
	[193] = { [198] = "", [194] = "", [188] = "", [196] = "", [189] = "", [190] = "", [192] = "", [197] = "" },
	[194] = { [198] = "", [320] = "", [193] = "", [190] = "", [189] = "", [330] = "", [197] = "", [325] = "" },
	[195] = { [72] = "", [163] = "", [90] = "", [196] = "", [164] = "", [168] = "", [165] = "", [167] = "", [78] = "" },
	[196] = {
		[163] = "",
		[195] = "",
		[90] = "",
		[164] = "",
		[169] = "",
		[197] = "",
		[168] = "",
		[167] = "",
		[165] = "",
		[192] = "",
		[193] = "",
	},
	[197] = {
		[198] = "",
		[166] = "",
		[193] = "",
		[196] = "",
		[164] = "",
		[2904] = "",
		[168] = "",
		[165] = "",
		[192] = "",
		[194] = "",
	},
	[198] = {
		[166] = "",
		[193] = "",
		[169] = "",
		[335] = "",
		[194] = "",
		[197] = "",
		[165] = "",
		[330] = "",
		[325] = "",
	},
	[199] = { [2728] = "", [200] = "", [207] = "", [208] = "" },
	[200] = { [209] = "", [201] = "", [208] = "", [199] = "", [207] = "" },
	[201] = { [202] = "", [210] = "", [200] = "", [208] = "", [209] = "" },
	[202] = { [209] = "", [210] = "", [201] = "", [211] = "", [203] = "" },
	[203] = { [202] = "", [210] = "", [204] = "", [211] = "", [212] = "" },
	[204] = { [203] = "", [213] = "", [205] = "", [212] = "", [211] = "" },
	[205] = { [214] = "", [204] = "", [212] = "", [206] = "", [213] = "" },
	[206] = { [214] = "", [213] = "", [205] = "" },
	[207] = { [215] = "", [200] = "", [2728] = "", [208] = "", [199] = "", [216] = "" },
	[208] = { [209] = "", [217] = "", [201] = "", [215] = "", [216] = "", [200] = "", [207] = "", [199] = "" },
	[209] = { [202] = "", [217] = "", [201] = "", [216] = "", [200] = "", [208] = "", [210] = "", [218] = "" },
	[210] = { [209] = "", [203] = "", [201] = "", [211] = "", [219] = "", [217] = "", [202] = "", [218] = "" },
	[211] = { [202] = "", [210] = "", [204] = "", [203] = "", [219] = "", [220] = "", [212] = "", [218] = "" },
	[212] = { [205] = "", [203] = "", [204] = "", [211] = "", [219] = "", [220] = "", [213] = "", [221] = "" },
	[213] = { [220] = "", [214] = "", [204] = "", [205] = "", [212] = "", [206] = "", [222] = "", [221] = "" },
	[214] = { [213] = "", [205] = "", [222] = "", [206] = "", [221] = "" },
	[215] = { [223] = "", [224] = "", [216] = "", [207] = "", [208] = "" },
	[216] = { [209] = "", [217] = "", [215] = "", [224] = "", [223] = "", [208] = "", [207] = "", [225] = "" },
	[217] = { [209] = "", [210] = "", [226] = "", [225] = "", [224] = "", [216] = "", [208] = "", [218] = "" },
	[218] = { [209] = "", [217] = "", [226] = "", [211] = "", [219] = "", [225] = "", [227] = "", [210] = "" },
	[219] = { [227] = "", [210] = "", [228] = "", [211] = "", [212] = "", [220] = "", [226] = "", [218] = "" },
	[220] = { [227] = "", [229] = "", [228] = "", [211] = "", [219] = "", [213] = "", [212] = "", [221] = "" },
	[221] = { [228] = "", [229] = "", [213] = "", [230] = "", [212] = "", [220] = "", [214] = "", [222] = "" },
	[222] = { [214] = "", [213] = "", [230] = "", [229] = "", [221] = "" },
	[223] = { [232] = "", [231] = "", [224] = "", [216] = "", [215] = "" },
	[224] = { [231] = "", [223] = "", [215] = "", [225] = "", [217] = "", [216] = "", [233] = "", [232] = "" },
	[225] = { [232] = "", [217] = "", [226] = "", [224] = "", [233] = "", [216] = "", [234] = "", [218] = "" },
	[226] = { [227] = "", [217] = "", [234] = "", [225] = "", [219] = "", [233] = "", [235] = "", [218] = "" },
	[227] = { [234] = "", [236] = "", [226] = "", [228] = "", [219] = "", [220] = "", [235] = "", [218] = "" },
	[228] = { [227] = "", [236] = "", [235] = "", [237] = "", [219] = "", [220] = "", [229] = "", [221] = "" },
	[229] = { [238] = "", [236] = "", [228] = "", [237] = "", [222] = "", [220] = "", [230] = "", [221] = "" },
	[230] = { [229] = "", [237] = "", [222] = "", [238] = "", [221] = "" },
	[231] = { [232] = "", [224] = "", [239] = "", [240] = "", [223] = "" },
	[232] = { [225] = "", [223] = "", [231] = "", [224] = "", [241] = "", [239] = "", [233] = "", [240] = "" },
	[233] = { [240] = "", [232] = "", [234] = "", [224] = "", [241] = "", [226] = "", [242] = "", [225] = "" },
	[234] = { [227] = "", [241] = "", [226] = "", [225] = "", [242] = "", [243] = "", [233] = "", [235] = "" },
	[235] = { [227] = "", [236] = "", [234] = "", [228] = "", [242] = "", [243] = "", [244] = "", [226] = "" },
	[236] = { [227] = "", [229] = "", [228] = "", [237] = "", [243] = "", [244] = "", [245] = "", [235] = "" },
	[237] = { [244] = "", [236] = "", [228] = "", [246] = "", [230] = "", [238] = "", [245] = "", [229] = "" },
	[238] = { [229] = "", [230] = "", [246] = "", [245] = "", [237] = "" },
	[239] = { [240] = "", [231] = "", [247] = "", [232] = "", [248] = "" },
	[240] = { [247] = "", [232] = "", [231] = "", [248] = "", [241] = "", [239] = "", [233] = "", [249] = "" },
	[241] = { [250] = "", [232] = "", [249] = "", [233] = "", [242] = "", [248] = "", [234] = "", [240] = "" },
	[242] = { [250] = "", [249] = "", [234] = "", [233] = "", [241] = "", [243] = "", [251] = "", [235] = "" },
	[243] = { [250] = "", [236] = "", [234] = "", [252] = "", [242] = "", [244] = "", [251] = "", [235] = "" },
	[244] = { [251] = "", [236] = "", [253] = "", [237] = "", [252] = "", [243] = "", [245] = "", [235] = "" },
	[245] = { [252] = "", [236] = "", [253] = "", [237] = "", [238] = "", [244] = "", [254] = "", [246] = "" },
	[246] = { [253] = "", [237] = "", [238] = "", [245] = "", [254] = "" },
	[247] = { [240] = "", [248] = "", [239] = "", [256] = "", [255] = "" },
	[248] = { [255] = "", [240] = "", [249] = "", [247] = "", [241] = "", [239] = "", [257] = "", [256] = "" },
	[249] = { [250] = "", [240] = "", [256] = "", [248] = "", [241] = "", [242] = "", [257] = "", [258] = "" },
	[250] = { [259] = "", [242] = "", [249] = "", [257] = "", [241] = "", [243] = "", [251] = "", [258] = "" },
	[251] = { [250] = "", [258] = "", [244] = "", [259] = "", [242] = "", [243] = "", [252] = "", [260] = "" },
	[252] = { [259] = "", [245] = "", [253] = "", [261] = "", [244] = "", [243] = "", [251] = "", [260] = "" },
	[253] = { [260] = "", [254] = "", [252] = "", [246] = "", [262] = "", [244] = "", [245] = "", [261] = "" },
	[254] = { [253] = "", [246] = "", [262] = "", [245] = "", [261] = "" },
	[255] = { [263] = "", [247] = "", [2727] = "", [248] = "", [264] = "", [256] = "" },
	[256] = {
		[249] = "",
		[248] = "",
		[264] = "",
		[265] = "",
		[2727] = "",
		[257] = "",
		[263] = "",
		[247] = "",
		[255] = "",
	},
	[257] = { [250] = "", [265] = "", [249] = "", [248] = "", [264] = "", [258] = "", [266] = "", [256] = "" },
	[258] = { [250] = "", [265] = "", [249] = "", [257] = "", [267] = "", [251] = "", [266] = "", [259] = "" },
	[259] = { [250] = "", [266] = "", [252] = "", [260] = "", [267] = "", [268] = "", [251] = "", [258] = "" },
	[260] = { [259] = "", [252] = "", [253] = "", [269] = "", [267] = "", [268] = "", [251] = "", [261] = "" },
	[261] = { [268] = "", [254] = "", [253] = "", [270] = "", [262] = "", [252] = "", [269] = "", [260] = "" },
	[262] = { [253] = "", [269] = "", [270] = "", [254] = "", [261] = "" },
	[263] = { [271] = "", [2727] = "", [256] = "", [272] = "", [264] = "", [255] = "" },
	[264] = {
		[263] = "",
		[271] = "",
		[265] = "",
		[2727] = "",
		[257] = "",
		[273] = "",
		[272] = "",
		[256] = "",
		[255] = "",
	},
	[265] = { [272] = "", [274] = "", [258] = "", [257] = "", [266] = "", [273] = "", [264] = "", [256] = "" },
	[266] = { [259] = "", [265] = "", [273] = "", [257] = "", [267] = "", [275] = "", [274] = "", [258] = "" },
	[267] = { [259] = "", [274] = "", [260] = "", [268] = "", [276] = "", [275] = "", [266] = "", [258] = "" },
	[268] = { [259] = "", [276] = "", [261] = "", [277] = "", [267] = "", [275] = "", [269] = "", [260] = "" },
	[269] = { [276] = "", [261] = "", [278] = "", [270] = "", [262] = "", [268] = "", [277] = "", [260] = "" },
	[270] = { [277] = "", [262] = "", [278] = "", [269] = "", [261] = "" },
	[271] = { [264] = "", [263] = "", [272] = "" },
	[272] = { [271] = "", [265] = "", [263] = "", [264] = "", [273] = "" },
	[273] = { [265] = "", [266] = "", [274] = "", [264] = "", [272] = "" },
	[274] = { [265] = "", [267] = "", [275] = "", [266] = "", [273] = "" },
	[275] = { [274] = "", [276] = "", [268] = "", [266] = "", [267] = "" },
	[276] = { [269] = "", [267] = "", [275] = "", [277] = "", [268] = "" },
	[277] = { [270] = "", [276] = "", [268] = "", [278] = "", [269] = "" },
	[278] = { [270] = "", [269] = "", [277] = "" },
	[279] = { [285] = "", [280] = "", [284] = "" },
	[280] = { [285] = "", [281] = "", [286] = "", [279] = "", [284] = "" },
	[281] = { [285] = "", [287] = "", [286] = "", [282] = "", [280] = "" },
	[282] = { [283] = "", [281] = "", [286] = "", [288] = "", [287] = "" },
	[283] = { [288] = "", [287] = "", [2363] = "", [282] = "", [2361] = "" },
	[284] = { [290] = "", [285] = "", [279] = "", [289] = "", [280] = "" },
	[285] = { [291] = "", [290] = "", [279] = "", [281] = "", [286] = "", [289] = "", [280] = "", [284] = "" },
	[286] = { [290] = "", [285] = "", [281] = "", [292] = "", [282] = "", [287] = "", [280] = "", [291] = "" },
	[287] = { [293] = "", [288] = "", [281] = "", [292] = "", [286] = "", [283] = "", [282] = "", [291] = "" },
	[288] = { [2854] = "", [283] = "", [287] = "", [292] = "", [2361] = "", [2363] = "", [293] = "", [282] = "" },
	[289] = { [290] = "", [295] = "", [294] = "", [285] = "", [284] = "" },
	[290] = { [294] = "", [285] = "", [295] = "", [296] = "", [286] = "", [289] = "", [291] = "", [284] = "" },
	[291] = { [295] = "", [290] = "", [287] = "", [292] = "", [286] = "", [297] = "", [285] = "", [296] = "" },
	[292] = { [296] = "", [297] = "", [287] = "", [288] = "", [286] = "", [298] = "", [293] = "", [291] = "" },
	[293] = { [288] = "", [287] = "", [292] = "", [2854] = "", [2363] = "", [297] = "", [298] = "" },
	[294] = { [290] = "", [295] = "", [299] = "", [289] = "", [300] = "" },
	[295] = { [299] = "", [290] = "", [289] = "", [300] = "", [296] = "", [294] = "", [301] = "", [291] = "" },
	[296] = { [300] = "", [290] = "", [295] = "", [292] = "", [302] = "", [297] = "", [301] = "", [291] = "" },
	[297] = { [301] = "", [296] = "", [298] = "", [292] = "", [302] = "", [303] = "", [293] = "", [291] = "" },
	[298] = { [297] = "", [2854] = "", [292] = "", [302] = "", [293] = "", [303] = "" },
	[299] = { [304] = "", [295] = "", [300] = "", [294] = "", [305] = "" },
	[300] = { [304] = "", [296] = "", [295] = "", [299] = "", [306] = "", [294] = "", [301] = "", [305] = "" },
	[301] = { [307] = "", [296] = "", [295] = "", [300] = "", [297] = "", [305] = "", [306] = "", [302] = "" },
	[302] = { [307] = "", [297] = "", [298] = "", [306] = "", [308] = "", [296] = "", [301] = "", [303] = "" },
	[303] = { [307] = "", [297] = "", [298] = "", [308] = "", [302] = "" },
	[304] = { [309] = "", [299] = "", [305] = "", [300] = "", [310] = "" },
	[305] = { [309] = "", [304] = "", [306] = "", [299] = "", [311] = "", [310] = "", [301] = "", [300] = "" },
	[306] = { [307] = "", [310] = "", [312] = "", [300] = "", [311] = "", [305] = "", [301] = "", [302] = "" },
	[307] = { [313] = "", [303] = "", [306] = "", [312] = "", [311] = "", [308] = "", [301] = "", [302] = "" },
	[308] = { [307] = "", [312] = "", [303] = "", [313] = "", [302] = "" },
	[309] = { [310] = "", [314] = "", [305] = "", [315] = "", [304] = "" },
	[310] = { [316] = "", [304] = "", [306] = "", [314] = "", [311] = "", [305] = "", [315] = "", [309] = "" },
	[311] = { [316] = "", [310] = "", [306] = "", [312] = "", [315] = "", [305] = "", [317] = "", [307] = "" },
	[312] = { [307] = "", [316] = "", [306] = "", [308] = "", [311] = "", [313] = "", [317] = "", [318] = "" },
	[313] = { [307] = "", [312] = "", [317] = "", [308] = "", [318] = "" },
	[314] = { [309] = "", [319] = "", [310] = "", [315] = "", [320] = "" },
	[315] = { [316] = "", [309] = "", [314] = "", [319] = "", [311] = "", [321] = "", [310] = "", [320] = "" },
	[316] = { [310] = "", [321] = "", [317] = "", [312] = "", [311] = "", [322] = "", [315] = "", [320] = "" },
	[317] = { [316] = "", [321] = "", [323] = "", [312] = "", [311] = "", [322] = "", [313] = "", [318] = "" },
	[318] = { [323] = "", [312] = "", [322] = "", [313] = "", [317] = "" },
	[319] = { [314] = "", [324] = "", [325] = "", [315] = "", [320] = "" },
	[320] = { [316] = "", [321] = "", [319] = "", [324] = "", [326] = "", [314] = "", [315] = "", [325] = "" },
	[321] = { [316] = "", [325] = "", [317] = "", [327] = "", [326] = "", [322] = "", [315] = "", [320] = "" },
	[322] = { [316] = "", [321] = "", [323] = "", [328] = "", [326] = "", [318] = "", [317] = "", [327] = "" },
	[323] = { [328] = "", [327] = "", [322] = "", [317] = "", [318] = "" },
	[324] = { [319] = "", [329] = "", [330] = "", [320] = "", [325] = "" },
	[325] = { [331] = "", [321] = "", [319] = "", [324] = "", [329] = "", [330] = "", [326] = "", [320] = "" },
	[326] = { [330] = "", [321] = "", [331] = "", [322] = "", [327] = "", [332] = "", [325] = "", [320] = "" },
	[327] = { [331] = "", [321] = "", [333] = "", [328] = "", [323] = "", [322] = "", [326] = "", [332] = "" },
	[328] = { [323] = "", [332] = "", [322] = "", [333] = "", [327] = "" },
	[329] = { [334] = "", [335] = "", [324] = "", [330] = "", [325] = "" },
	[330] = { [334] = "", [331] = "", [335] = "", [324] = "", [329] = "", [336] = "", [326] = "", [325] = "" },
	[331] = { [332] = "", [327] = "", [335] = "", [336] = "", [337] = "", [330] = "", [326] = "", [325] = "" },
	[332] = { [336] = "", [338] = "", [331] = "", [328] = "", [337] = "", [333] = "", [326] = "", [327] = "" },
	[333] = { [328] = "", [337] = "", [332] = "", [338] = "", [327] = "" },
	[334] = { [339] = "", [335] = "", [329] = "", [330] = "", [340] = "" },
	[335] = { [334] = "", [341] = "", [331] = "", [336] = "", [329] = "", [330] = "", [339] = "", [340] = "" },
	[336] = { [331] = "", [341] = "", [335] = "", [342] = "", [337] = "", [330] = "", [332] = "", [340] = "" },
	[337] = { [333] = "", [341] = "", [331] = "", [336] = "", [343] = "", [332] = "", [338] = "", [342] = "" },
	[338] = { [333] = "", [343] = "", [337] = "", [332] = "", [342] = "" },
	[339] = { [334] = "", [345] = "", [344] = "", [335] = "", [340] = "" },
	[340] = { [339] = "", [341] = "", [335] = "", [336] = "", [346] = "", [344] = "", [334] = "", [345] = "" },
	[341] = { [346] = "", [345] = "", [335] = "", [336] = "", [337] = "", [347] = "", [342] = "", [340] = "" },
	[342] = { [346] = "", [341] = "", [343] = "", [336] = "", [337] = "", [348] = "", [338] = "", [347] = "" },
	[343] = { [342] = "", [348] = "", [337] = "", [338] = "", [347] = "" },
	[344] = { [339] = "", [349] = "", [345] = "", [350] = "", [340] = "" },
	[345] = { [339] = "", [341] = "", [349] = "", [350] = "", [351] = "", [344] = "", [346] = "", [340] = "" },
	[346] = { [351] = "", [341] = "", [345] = "", [342] = "", [350] = "", [352] = "", [347] = "", [340] = "" },
	[347] = { [352] = "", [341] = "", [351] = "", [342] = "", [348] = "", [343] = "", [353] = "", [346] = "" },
	[348] = { [352] = "", [353] = "", [342] = "", [343] = "", [347] = "" },
	[349] = { [354] = "", [350] = "", [344] = "", [345] = "", [355] = "" },
	[350] = { [351] = "", [349] = "", [345] = "", [355] = "", [354] = "", [344] = "", [356] = "", [346] = "" },
	[351] = { [346] = "", [357] = "", [345] = "", [350] = "", [355] = "", [352] = "", [356] = "", [347] = "" },
	[352] = { [351] = "", [357] = "", [346] = "", [353] = "", [348] = "", [358] = "", [356] = "", [347] = "" },
	[353] = { [352] = "", [357] = "", [348] = "", [358] = "", [347] = "" },
	[354] = { [360] = "", [349] = "", [355] = "", [350] = "", [359] = "" },
	[355] = { [360] = "", [349] = "", [354] = "", [350] = "", [359] = "", [351] = "", [356] = "", [361] = "" },
	[356] = { [351] = "", [361] = "", [360] = "", [350] = "", [362] = "", [352] = "", [357] = "", [355] = "" },
	[357] = { [351] = "", [353] = "", [361] = "", [363] = "", [362] = "", [358] = "", [356] = "", [352] = "" },
	[358] = { [352] = "", [357] = "", [2727] = "KingBeetle", [362] = "", [363] = "", [353] = "" },
	[359] = { [360] = "", [354] = "", [355] = "" },
	[360] = { [359] = "", [361] = "", [354] = "", [355] = "", [356] = "", [2880] = "" },
	[361] = { [360] = "", [357] = "", [355] = "", [362] = "", [2880] = "", [356] = "", [2879] = "" },
	[362] = { [2880] = "", [361] = "", [357] = "", [363] = "", [358] = "", [356] = "", [2879] = "" },
	[363] = { [362] = "", [357] = "", [358] = "", [2879] = "" },
	[364] = { [368] = "", [369] = "", [365] = "", [2881] = "" },
	[365] = { [369] = "", [2882] = "", [2881] = "", [370] = "", [364] = "", [368] = "", [366] = "" },
	[366] = { [371] = "", [367] = "", [365] = "", [2881] = "", [370] = "", [2882] = "", [369] = "" },
	[367] = { [371] = "", [370] = "", [2883] = "", [366] = "" },
	[368] = { [372] = "", [369] = "", [373] = "", [364] = "", [365] = "" },
	[369] = { [374] = "", [372] = "", [365] = "", [373] = "", [370] = "", [364] = "", [368] = "", [366] = "" },
	[370] = { [374] = "", [369] = "", [365] = "", [373] = "", [375] = "", [367] = "", [371] = "", [366] = "" },
	[371] = { [374] = "", [367] = "", [2883] = "", [375] = "", [370] = "", [2884] = "", [366] = "" },
	[372] = { [369] = "", [373] = "", [377] = "", [376] = "", [368] = "" },
	[373] = {
		[374] = "",
		[377] = "",
		[370] = "",
		[372] = "",
		[369] = "",
		[2885] = "",
		[376] = "",
		[368] = "",
		[378] = "",
	},
	[374] = { [371] = "", [369] = "", [373] = "", [377] = "", [375] = "", [370] = "", [379] = "", [378] = "" },
	[375] = { [374] = "", [2885] = "", [2884] = "", [379] = "", [370] = "", [371] = "", [378] = "" },
	[376] = { [372] = "", [381] = "", [377] = "", [380] = "", [373] = "" },
	[377] = { [372] = "", [380] = "", [381] = "", [382] = "", [374] = "", [376] = "", [373] = "", [378] = "" },
	[378] = { [374] = "", [381] = "", [373] = "", [382] = "", [377] = "", [375] = "", [383] = "", [379] = "" },
	[379] = { [374] = "", [383] = "", [382] = "", [375] = "", [2885] = "", [378] = "" },
	[380] = { [385] = "", [381] = "", [377] = "", [384] = "", [376] = "", [2887] = "" },
	[381] = { [385] = "", [384] = "", [376] = "", [382] = "", [377] = "", [380] = "", [386] = "", [378] = "" },
	[382] = { [385] = "", [379] = "", [381] = "", [386] = "", [377] = "", [383] = "", [378] = "" },
	[383] = { [382] = "", [379] = "", [378] = "" },
	[384] = { [385] = "", [381] = "", [2886] = "", [380] = "", [2887] = "" },
	[385] = { [381] = "", [386] = "", [380] = "", [382] = "", [384] = "" },
	[386] = { [385] = "", [381] = "", [382] = "", [387] = "" },
	[387] = { [386] = "" },
	[388] = { [392] = "", [391] = "", [389] = "" },
	[389] = { [392] = "", [393] = "", [388] = "", [391] = "", [390] = "" },
	[390] = { [2892] = "", [392] = "", [2896] = "", [2895] = "Jump1", [2894] = "", [393] = "", [389] = "" },
	[391] = { [394] = "", [392] = "", [395] = "", [388] = "", [389] = "" },
	[392] = { [394] = "", [390] = "", [396] = "", [393] = "", [395] = "", [388] = "", [391] = "", [389] = "" },
	[393] = { [2895] = "Jump1", [392] = "", [395] = "", [396] = "", [390] = "", [389] = "" },
	[394] = { [392] = "", [398] = "", [395] = "", [397] = "", [391] = "" },
	[395] = { [394] = "", [392] = "", [398] = "", [397] = "", [399] = "", [396] = "", [391] = "", [393] = "" },
	[396] = { [2895] = "Jump1", [392] = "", [398] = "", [395] = "", [399] = "", [393] = "" },
	[397] = { [394] = "", [398] = "", [395] = "" },
	[398] = { [394] = "", [395] = "", [399] = "", [396] = "", [397] = "" },
	[399] = { [395] = "", [396] = "", [398] = "" },
	[400] = { [1485] = "", [401] = "", [412] = "", [413] = "", [1488] = "", [1484] = "" },
	[401] = { [1485] = "", [412] = "", [413] = "", [414] = "", [400] = "", [402] = "" },
	[402] = { [403] = "", [401] = "", [413] = "", [414] = "", [415] = "" },
	[403] = { [402] = "", [404] = "", [416] = "", [414] = "", [415] = "" },
	[404] = { [405] = "", [417] = "", [416] = "", [403] = "", [415] = "" },
	[405] = { [417] = "", [418] = "", [406] = "", [416] = "", [404] = "" },
	[406] = { [419] = "", [417] = "", [418] = "", [405] = "", [407] = "" },
	[407] = { [420] = "", [1587] = "", [418] = "", [406] = "", [408] = "", [419] = "" },
	[408] = { [419] = "", [1587] = "", [407] = "", [420] = "", [1588] = "", [409] = "", [421] = "" },
	[409] = { [422] = "", [1587] = "", [421] = "", [1588] = "", [1589] = "", [420] = "", [408] = "", [410] = "" },
	[410] = {
		[1556] = "",
		[409] = "",
		[1589] = "",
		[411] = "",
		[422] = "",
		[1588] = "",
		[421] = "",
		[423] = "",
		[1586] = "",
	},
	[411] = { [1556] = "", [410] = "", [3195] = "", [1589] = "", [423] = "", [1557] = "", [422] = "" },
	[412] = { [1485] = "", [401] = "", [425] = "", [413] = "", [1488] = "", [1491] = "", [400] = "", [424] = "" },
	[413] = { [425] = "", [401] = "", [412] = "", [402] = "", [426] = "", [414] = "", [400] = "", [424] = "" },
	[414] = { [403] = "", [401] = "", [425] = "", [402] = "", [413] = "", [427] = "", [426] = "", [415] = "" },
	[415] = { [403] = "", [426] = "", [416] = "", [402] = "", [428] = "", [427] = "", [414] = "", [404] = "" },
	[416] = { [403] = "", [417] = "", [429] = "", [405] = "", [428] = "", [427] = "", [415] = "", [404] = "" },
	[417] = { [405] = "", [428] = "", [429] = "", [418] = "", [406] = "", [416] = "", [430] = "", [404] = "" },
	[418] = { [405] = "", [417] = "", [429] = "", [419] = "", [406] = "", [431] = "", [430] = "", [407] = "" },
	[419] = { [420] = "", [430] = "", [408] = "", [418] = "", [406] = "", [432] = "", [431] = "", [407] = "" },
	[420] = { [419] = "", [409] = "", [421] = "", [431] = "", [432] = "", [433] = "", [408] = "", [407] = "" },
	[421] = { [420] = "", [409] = "", [410] = "", [432] = "", [433] = "", [434] = "", [408] = "", [422] = "" },
	[422] = { [411] = "", [409] = "", [421] = "", [435] = "", [433] = "", [434] = "", [423] = "", [410] = "" },
	[423] = {
		[1556] = "",
		[3202] = "",
		[435] = "",
		[3195] = "",
		[434] = "",
		[422] = "",
		[410] = "",
		[3196] = "",
		[411] = "",
	},
	[424] = { [436] = "", [1491] = "", [425] = "", [413] = "", [1488] = "", [1494] = "", [437] = "", [412] = "" },
	[425] = { [438] = "", [436] = "", [412] = "", [413] = "", [414] = "", [437] = "", [426] = "", [424] = "" },
	[426] = { [438] = "", [437] = "", [425] = "", [413] = "", [439] = "", [427] = "", [414] = "", [415] = "" },
	[427] = { [439] = "", [438] = "", [416] = "", [426] = "", [428] = "", [440] = "", [414] = "", [415] = "" },
	[428] = { [439] = "", [417] = "", [441] = "", [429] = "", [440] = "", [427] = "", [416] = "", [415] = "" },
	[429] = { [440] = "", [417] = "", [442] = "", [418] = "", [428] = "", [416] = "", [430] = "", [441] = "" },
	[430] = { [419] = "", [417] = "", [441] = "", [418] = "", [443] = "", [442] = "", [431] = "", [429] = "" },
	[431] = { [419] = "", [444] = "", [420] = "", [418] = "", [432] = "", [442] = "", [430] = "", [443] = "" },
	[432] = { [419] = "", [444] = "", [421] = "", [443] = "", [433] = "", [420] = "", [431] = "", [445] = "" },
	[433] = { [420] = "", [444] = "", [421] = "", [422] = "", [432] = "", [434] = "", [446] = "", [445] = "" },
	[434] = { [422] = "", [445] = "", [421] = "", [435] = "", [433] = "", [423] = "", [447] = "", [446] = "" },
	[435] = { [422] = "", [3202] = "", [423] = "", [434] = "", [447] = "", [446] = "" },
	[436] = { [448] = "", [449] = "", [437] = "", [1494] = "", [1491] = "", [425] = "", [1497] = "", [424] = "" },
	[437] = { [436] = "", [449] = "", [425] = "", [448] = "", [438] = "", [450] = "", [426] = "", [424] = "" },
	[438] = { [439] = "", [449] = "", [425] = "", [427] = "", [451] = "", [450] = "", [426] = "", [437] = "" },
	[439] = { [438] = "", [450] = "", [440] = "", [452] = "", [428] = "", [451] = "", [426] = "", [427] = "" },
	[440] = { [439] = "", [451] = "", [429] = "", [453] = "", [428] = "", [452] = "", [427] = "", [441] = "" },
	[441] = { [452] = "", [428] = "", [454] = "", [442] = "", [453] = "", [440] = "", [430] = "", [429] = "" },
	[442] = { [453] = "", [431] = "", [441] = "", [443] = "", [454] = "", [455] = "", [430] = "", [429] = "" },
	[443] = { [454] = "", [444] = "", [456] = "", [455] = "", [432] = "", [442] = "", [430] = "", [431] = "" },
	[444] = { [445] = "", [433] = "", [456] = "", [457] = "", [432] = "", [455] = "", [431] = "", [443] = "" },
	[445] = { [434] = "", [444] = "", [456] = "", [457] = "", [432] = "", [458] = "", [433] = "", [446] = "" },
	[446] = { [457] = "", [434] = "", [459] = "", [435] = "", [433] = "", [458] = "", [447] = "", [445] = "" },
	[447] = { [3201] = "", [459] = "", [435] = "", [434] = "", [458] = "", [446] = "" },
	[448] = { [436] = "", [449] = "", [461] = "", [1500] = "", [437] = "", [1494] = "", [1497] = "", [460] = "" },
	[449] = { [436] = "", [460] = "", [437] = "", [438] = "", [462] = "", [450] = "", [461] = "", [448] = "" },
	[450] = { [438] = "", [449] = "", [462] = "", [461] = "", [463] = "", [451] = "", [439] = "", [437] = "" },
	[451] = { [438] = "", [464] = "", [462] = "", [440] = "", [463] = "", [450] = "", [452] = "", [439] = "" },
	[452] = { [439] = "", [464] = "", [463] = "", [440] = "", [453] = "", [451] = "", [465] = "", [441] = "" },
	[453] = { [465] = "", [464] = "", [442] = "", [466] = "", [454] = "", [452] = "", [440] = "", [441] = "" },
	[454] = { [465] = "", [443] = "", [467] = "", [455] = "", [466] = "", [442] = "", [453] = "", [441] = "" },
	[455] = { [466] = "", [444] = "", [456] = "", [468] = "", [467] = "", [442] = "", [454] = "", [443] = "" },
	[456] = { [445] = "", [444] = "", [468] = "", [457] = "", [467] = "", [455] = "", [469] = "", [443] = "" },
	[457] = { [468] = "", [444] = "", [456] = "", [469] = "", [470] = "", [458] = "", [446] = "", [445] = "" },
	[458] = { [469] = "", [446] = "", [459] = "", [457] = "", [470] = "", [471] = "", [447] = "", [445] = "" },
	[459] = { [3201] = "", [3203] = "", [470] = "", [471] = "", [458] = "", [447] = "", [446] = "" },
	[460] = { [1500] = "", [449] = "", [472] = "", [461] = "", [1497] = "", [1503] = "", [473] = "", [448] = "" },
	[461] = { [460] = "", [449] = "", [462] = "", [472] = "", [474] = "", [450] = "", [473] = "", [448] = "" },
	[462] = { [474] = "", [449] = "", [461] = "", [451] = "", [463] = "", [450] = "", [473] = "", [475] = "" },
	[463] = { [474] = "", [464] = "", [462] = "", [452] = "", [475] = "", [451] = "", [476] = "", [450] = "" },
	[464] = { [465] = "", [476] = "", [475] = "", [453] = "", [463] = "", [452] = "", [477] = "", [451] = "" },
	[465] = { [476] = "", [464] = "", [454] = "", [478] = "", [453] = "", [477] = "", [466] = "", [452] = "" },
	[466] = { [465] = "", [479] = "", [477] = "", [455] = "", [453] = "", [478] = "", [467] = "", [454] = "" },
	[467] = { [478] = "", [479] = "", [468] = "", [456] = "", [466] = "", [455] = "", [480] = "", [454] = "" },
	[468] = { [457] = "", [479] = "", [456] = "", [469] = "", [480] = "", [455] = "", [467] = "", [481] = "" },
	[469] = { [480] = "", [458] = "", [456] = "", [457] = "", [470] = "", [482] = "", [468] = "", [481] = "" },
	[470] = { [469] = "", [459] = "", [483] = "", [457] = "", [471] = "", [458] = "", [482] = "", [481] = "" },
	[471] = { [3142] = "", [483] = "", [459] = "", [470] = "", [458] = "", [482] = "", [3203] = "" },
	[472] = { [460] = "", [461] = "", [484] = "", [1506] = "", [1500] = "", [1503] = "", [473] = "", [485] = "" },
	[473] = { [460] = "", [486] = "", [472] = "", [484] = "", [462] = "", [474] = "", [485] = "", [461] = "" },
	[474] = { [485] = "", [486] = "", [461] = "", [463] = "", [475] = "", [487] = "", [473] = "", [462] = "" },
	[475] = { [474] = "", [476] = "", [462] = "", [486] = "", [463] = "", [488] = "", [464] = "", [487] = "" },
	[476] = { [465] = "", [464] = "", [489] = "", [487] = "", [475] = "", [488] = "", [477] = "", [463] = "" },
	[477] = { [465] = "", [476] = "", [489] = "", [488] = "", [466] = "", [478] = "", [490] = "", [464] = "" },
	[478] = { [465] = "", [479] = "", [489] = "", [467] = "", [466] = "", [477] = "", [490] = "", [491] = "" },
	[479] = { [467] = "", [492] = "", [468] = "", [480] = "", [466] = "", [478] = "", [490] = "", [491] = "" },
	[480] = { [491] = "", [492] = "", [468] = "", [469] = "", [467] = "", [479] = "", [493] = "", [481] = "" },
	[481] = { [470] = "", [492] = "", [468] = "", [469] = "", [480] = "", [482] = "", [493] = "", [494] = "" },
	[482] = { [494] = "", [471] = "", [483] = "", [469] = "", [470] = "", [495] = "", [493] = "", [481] = "" },
	[483] = { [3142] = "", [494] = "", [470] = "", [482] = "", [471] = "", [495] = "" },
	[484] = { [1509] = "", [497] = "", [472] = "", [1506] = "", [473] = "", [1503] = "", [485] = "", [496] = "" },
	[485] = { [474] = "", [497] = "", [472] = "", [484] = "", [498] = "", [486] = "", [473] = "", [496] = "" },
	[486] = { [474] = "", [497] = "", [487] = "", [499] = "", [475] = "", [498] = "", [485] = "", [473] = "" },
	[487] = { [474] = "", [486] = "", [499] = "", [476] = "", [475] = "", [488] = "", [498] = "", [500] = "" },
	[488] = { [501] = "", [476] = "", [500] = "", [499] = "", [475] = "", [477] = "", [489] = "", [487] = "" },
	[489] = { [501] = "", [476] = "", [500] = "", [502] = "", [478] = "", [477] = "", [490] = "", [488] = "" },
	[490] = { [503] = "", [479] = "", [489] = "", [502] = "", [501] = "", [477] = "", [478] = "", [491] = "" },
	[491] = { [503] = "", [479] = "", [504] = "", [502] = "", [480] = "", [478] = "", [490] = "", [492] = "" },
	[492] = { [504] = "", [479] = "", [505] = "", [503] = "", [480] = "", [481] = "", [493] = "", [491] = "" },
	[493] = { [506] = "", [492] = "", [505] = "", [494] = "", [480] = "", [482] = "", [504] = "", [481] = "" },
	[494] = { [506] = "", [505] = "", [507] = "", [483] = "", [495] = "", [482] = "", [493] = "", [481] = "" },
	[495] = { [506] = "", [483] = "", [494] = "", [482] = "", [3142] = "", [507] = "" },
	[496] = { [509] = "", [497] = "", [484] = "", [1506] = "", [1512] = "", [1509] = "", [485] = "" },
	[497] = { [509] = "", [486] = "", [484] = "", [498] = "", [510] = "", [485] = "", [496] = "" },
	[498] = { [509] = "", [497] = "", [499] = "", [511] = "", [487] = "", [510] = "", [485] = "", [486] = "" },
	[499] = { [512] = "", [486] = "", [487] = "", [511] = "", [510] = "", [488] = "", [498] = "", [500] = "" },
	[500] = { [512] = "", [489] = "", [499] = "", [511] = "", [488] = "", [501] = "", [487] = "" },
	[501] = { [512] = "", [514] = "", [500] = "", [502] = "", [488] = "", [490] = "", [489] = "" },
	[502] = { [501] = "", [515] = "", [489] = "", [514] = "", [503] = "", [490] = "", [491] = "" },
	[503] = { [504] = "", [515] = "", [514] = "", [502] = "", [492] = "", [516] = "", [490] = "", [491] = "" },
	[504] = { [503] = "", [492] = "", [505] = "", [516] = "", [517] = "", [493] = "", [491] = "" },
	[505] = { [504] = "", [517] = "", [516] = "", [518] = "", [494] = "", [506] = "", [493] = "", [492] = "" },
	[506] = { [517] = "", [519] = "", [505] = "", [494] = "", [518] = "", [507] = "", [493] = "", [495] = "" },
	[507] = { [506] = "", [519] = "", [494] = "", [518] = "", [495] = "" },
	[509] = { [497] = "", [520] = "", [522] = "", [521] = "", [510] = "", [498] = "", [496] = "" },
	[510] = { [509] = "", [522] = "", [499] = "", [511] = "", [523] = "", [521] = "", [498] = "", [497] = "" },
	[511] = { [512] = "", [522] = "", [499] = "", [500] = "", [523] = "", [510] = "", [498] = "", [524] = "" },
	[512] = { [501] = "", [523] = "", [500] = "", [511] = "", [524] = "", [499] = "" },
	[514] = { [501] = "", [515] = "", [525] = "", [502] = "", [527] = "", [503] = "", [526] = "" },
	[515] = { [503] = "", [514] = "", [502] = "", [526] = "", [527] = "" },
	[516] = { [503] = "", [505] = "", [517] = "", [529] = "", [527] = "", [528] = "", [504] = "" },
	[517] = { [504] = "", [529] = "", [505] = "", [516] = "", [530] = "", [506] = "", [528] = "", [518] = "" },
	[518] = { [506] = "", [517] = "", [505] = "", [530] = "", [529] = "", [507] = "", [519] = "", [531] = "" },
	[519] = { [506] = "", [507] = "", [518] = "", [3275] = "", [530] = "", [531] = "" },
	[520] = { [533] = "", [521] = "", [532] = "", [1512] = "", [1514] = "", [1515] = "", [509] = "" },
	[521] = { [533] = "", [522] = "", [520] = "", [532] = "", [534] = "", [510] = "", [509] = "" },
	[522] = { [509] = "", [521] = "", [533] = "", [511] = "", [523] = "", [510] = "", [535] = "", [534] = "" },
	[523] = { [536] = "", [522] = "", [534] = "", [511] = "", [535] = "", [510] = "", [524] = "", [512] = "" },
	[524] = { [536] = "", [535] = "", [511] = "", [523] = "", [525] = "", [537] = "", [512] = "" },
	[525] = { [536] = "", [514] = "", [526] = "", [538] = "", [524] = "", [537] = "" },
	[526] = { [527] = "", [515] = "", [514] = "", [539] = "", [525] = "", [538] = "", [537] = "" },
	[527] = { [516] = "", [515] = "", [539] = "", [540] = "", [526] = "", [538] = "", [528] = "", [514] = "" },
	[528] = { [517] = "", [539] = "", [516] = "", [541] = "", [527] = "", [529] = "", [540] = "" },
	[529] = { [540] = "", [517] = "", [518] = "", [516] = "", [541] = "", [542] = "", [528] = "", [530] = "" },
	[530] = { [543] = "", [529] = "", [519] = "", [518] = "", [541] = "", [517] = "", [542] = "", [531] = "" },
	[531] = { [519] = "", [3275] = "", [518] = "", [3299] = "", [542] = "", [543] = "", [530] = "" },
	[532] = { [533] = "", [521] = "", [544] = "", [545] = "", [1515] = "", [520] = "" },
	[533] = { [544] = "", [521] = "", [520] = "", [545] = "", [522] = "", [546] = "", [534] = "", [532] = "" },
	[534] = { [533] = "", [522] = "", [545] = "", [546] = "", [535] = "", [523] = "", [547] = "", [521] = "" },
	[535] = { [536] = "", [534] = "", [524] = "", [546] = "", [547] = "", [523] = "", [548] = "", [522] = "" },
	[536] = { [547] = "", [549] = "", [525] = "", [537] = "", [535] = "", [523] = "", [524] = "", [548] = "" },
	[537] = { [536] = "", [549] = "", [548] = "", [526] = "", [525] = "", [538] = "", [524] = "", [550] = "" },
	[538] = { [527] = "", [549] = "", [539] = "", [526] = "", [525] = "", [551] = "", [537] = "", [550] = "" },
	[539] = { [550] = "", [527] = "", [552] = "", [540] = "", [526] = "", [538] = "", [528] = "", [551] = "" },
	[540] = { [551] = "", [529] = "", [539] = "", [552] = "", [541] = "", [527] = "", [528] = "", [553] = "" },
	[541] = { [552] = "", [529] = "", [530] = "", [540] = "", [553] = "", [554] = "", [528] = "", [542] = "" },
	[542] = { [553] = "", [554] = "", [529] = "", [530] = "", [541] = "", [555] = "", [543] = "", [531] = "" },
	[543] = { [542] = "", [3275] = "", [530] = "", [555] = "", [3299] = "", [554] = "", [531] = "" },
	[544] = { [533] = "", [556] = "", [532] = "", [545] = "", [557] = "" },
	[545] = { [533] = "", [558] = "", [544] = "", [546] = "", [556] = "", [534] = "", [557] = "", [532] = "" },
	[546] = { [533] = "", [558] = "", [557] = "", [545] = "", [547] = "", [535] = "", [559] = "", [534] = "" },
	[547] = { [536] = "", [534] = "", [558] = "", [546] = "", [559] = "", [535] = "", [548] = "", [560] = "" },
	[548] = { [536] = "", [549] = "", [559] = "", [535] = "", [547] = "", [561] = "", [537] = "", [560] = "" },
	[549] = { [536] = "", [561] = "", [537] = "", [550] = "", [562] = "", [538] = "", [548] = "", [560] = "" },
	[550] = { [561] = "", [549] = "", [539] = "", [551] = "", [563] = "", [538] = "", [537] = "", [562] = "" },
	[551] = { [562] = "", [540] = "", [539] = "", [552] = "", [563] = "", [538] = "", [550] = "", [564] = "" },
	[552] = { [563] = "", [541] = "", [539] = "", [540] = "", [553] = "", [551] = "", [565] = "", [564] = "" },
	[553] = { [564] = "", [554] = "", [565] = "", [540] = "", [541] = "", [542] = "", [566] = "", [552] = "" },
	[554] = { [542] = "", [566] = "", [565] = "", [553] = "", [543] = "", [555] = "", [541] = "" },
	[555] = { [543] = "", [566] = "", [542] = "", [554] = "" },
	[556] = { [557] = "", [545] = "", [569] = "", [568] = "", [544] = "" },
	[557] = { [568] = "", [556] = "", [544] = "", [545] = "", [569] = "", [546] = "", [570] = "", [558] = "" },
	[558] = { [569] = "", [547] = "", [557] = "", [545] = "", [559] = "", [571] = "", [570] = "", [546] = "" },
	[559] = { [570] = "", [558] = "", [547] = "", [546] = "", [571] = "", [572] = "", [548] = "", [560] = "" },
	[560] = { [571] = "", [561] = "", [549] = "", [573] = "", [559] = "", [572] = "", [548] = "", [547] = "" },
	[561] = { [572] = "", [549] = "", [550] = "", [574] = "", [562] = "", [573] = "", [548] = "", [560] = "" },
	[562] = { [573] = "", [561] = "", [574] = "", [549] = "", [563] = "", [551] = "", [550] = "", [575] = "" },
	[563] = { [552] = "", [574] = "", [576] = "", [564] = "", [562] = "", [551] = "", [550] = "", [575] = "" },
	[564] = { [576] = "", [553] = "", [565] = "", [552] = "", [563] = "", [551] = "", [577] = "", [575] = "" },
	[565] = { [576] = "", [554] = "", [566] = "", [552] = "", [577] = "", [578] = "", [553] = "", [564] = "" },
	[566] = { [554] = "", [565] = "", [577] = "", [553] = "", [578] = "", [555] = "", [579] = "" },
	[568] = { [556] = "", [581] = "", [569] = "", [580] = "", [557] = "" },
	[569] = { [580] = "", [556] = "", [581] = "", [570] = "", [568] = "", [558] = "", [582] = "", [557] = "" },
	[570] = { [581] = "", [558] = "", [557] = "", [559] = "", [569] = "", [583] = "", [582] = "", [571] = "" },
	[571] = { [584] = "", [558] = "", [559] = "", [570] = "", [583] = "", [572] = "", [582] = "", [560] = "" },
	[572] = { [585] = "", [561] = "", [583] = "", [573] = "", [571] = "", [584] = "", [559] = "", [560] = "" },
	[573] = { [585] = "", [561] = "", [584] = "", [586] = "", [574] = "", [572] = "", [562] = "", [560] = "" },
	[574] = { [585] = "", [561] = "", [587] = "", [586] = "", [563] = "", [573] = "", [562] = "", [575] = "" },
	[575] = { [586] = "", [574] = "", [564] = "", [576] = "", [563] = "", [588] = "", [562] = "", [587] = "" },
	[576] = { [587] = "", [589] = "", [565] = "", [564] = "", [588] = "", [577] = "", [563] = "", [575] = "" },
	[577] = { [588] = "", [589] = "", [565] = "", [564] = "", [590] = "", [578] = "", [566] = "", [576] = "" },
	[578] = { [579] = "", [589] = "", [565] = "", [591] = "", [590] = "", [577] = "", [566] = "" },
	[579] = { [566] = "", [591] = "", [590] = "", [578] = "" },
	[580] = { [592] = "", [581] = "", [568] = "", [569] = "", [593] = "" },
	[581] = { [582] = "", [592] = "", [594] = "", [570] = "", [568] = "", [569] = "", [580] = "", [593] = "" },
	[582] = { [583] = "", [571] = "", [581] = "", [570] = "", [569] = "", [595] = "", [594] = "", [593] = "" },
	[583] = { [594] = "", [572] = "", [596] = "", [570] = "", [595] = "", [584] = "", [582] = "", [571] = "" },
	[584] = { [585] = "", [595] = "", [573] = "", [597] = "", [583] = "", [572] = "", [596] = "", [571] = "" },
	[585] = { [596] = "", [574] = "", [572] = "", [586] = "", [597] = "", [573] = "", [598] = "", [584] = "" },
	[586] = { [585] = "", [574] = "", [599] = "", [597] = "", [575] = "", [573] = "", [598] = "", [587] = "" },
	[587] = { [600] = "", [574] = "", [599] = "", [586] = "", [588] = "", [576] = "", [598] = "", [575] = "" },
	[588] = { [577] = "", [589] = "", [599] = "", [576] = "", [601] = "", [600] = "", [587] = "", [575] = "" },
	[589] = { [600] = "", [590] = "", [602] = "", [576] = "", [588] = "", [578] = "", [577] = "", [601] = "" },
	[590] = { [579] = "", [589] = "", [601] = "", [591] = "", [602] = "", [578] = "", [603] = "", [577] = "" },
	[591] = { [579] = "", [590] = "", [603] = "", [602] = "", [578] = "" },
	[592] = { [604] = "", [581] = "", [605] = "", [580] = "", [593] = "" },
	[593] = { [604] = "", [592] = "", [581] = "", [606] = "", [582] = "", [594] = "", [580] = "", [605] = "" },
	[594] = { [607] = "", [605] = "", [581] = "", [606] = "", [595] = "", [583] = "", [582] = "", [593] = "" },
	[595] = { [607] = "", [608] = "", [596] = "", [606] = "", [583] = "", [584] = "", [594] = "", [582] = "" },
	[596] = { [585] = "", [607] = "", [609] = "", [597] = "", [595] = "", [584] = "", [583] = "", [608] = "" },
	[597] = { [585] = "", [610] = "", [609] = "", [586] = "", [608] = "", [584] = "", [596] = "", [598] = "" },
	[598] = { [585] = "", [609] = "", [599] = "", [586] = "", [611] = "", [597] = "", [610] = "", [587] = "" },
	[599] = { [610] = "", [612] = "", [611] = "", [586] = "", [588] = "", [600] = "", [598] = "", [587] = "" },
	[600] = { [611] = "", [589] = "", [599] = "", [613] = "", [588] = "", [601] = "", [612] = "", [587] = "" },
	[601] = { [602] = "", [589] = "", [590] = "", [600] = "", [588] = "", [614] = "", [612] = "", [613] = "" },
	[602] = { [613] = "", [589] = "", [591] = "", [615] = "", [601] = "", [603] = "", [590] = "", [614] = "" },
	[603] = {
		[2541] = "",
		[591] = "",
		[590] = "",
		[2551] = "",
		[2531] = "",
		[615] = "",
		[2522] = "",
		[2540] = "",
		[602] = "",
		[614] = "",
	},
	[604] = { [592] = "", [617] = "", [593] = "", [616] = "", [605] = "" },
	[605] = { [616] = "", [604] = "", [592] = "", [606] = "", [617] = "", [618] = "", [594] = "", [593] = "" },
	[606] = { [607] = "", [617] = "", [605] = "", [618] = "", [595] = "", [619] = "", [594] = "", [593] = "" },
	[607] = { [618] = "", [596] = "", [620] = "", [606] = "", [595] = "", [619] = "", [594] = "", [608] = "" },
	[608] = { [607] = "", [619] = "", [609] = "", [597] = "", [595] = "", [621] = "", [596] = "", [620] = "" },
	[609] = { [620] = "", [598] = "", [622] = "", [610] = "", [608] = "", [621] = "", [596] = "", [597] = "" },
	[610] = { [621] = "", [599] = "", [609] = "", [623] = "", [622] = "", [597] = "", [598] = "", [611] = "" },
	[611] = { [622] = "", [600] = "", [599] = "", [624] = "", [623] = "", [612] = "", [598] = "", [610] = "" },
	[612] = { [623] = "", [624] = "", [599] = "", [600] = "", [601] = "", [613] = "", [625] = "", [611] = "" },
	[613] = { [624] = "", [602] = "", [626] = "", [600] = "", [601] = "", [614] = "", [612] = "", [625] = "" },
	[614] = { [625] = "", [615] = "", [602] = "", [613] = "", [601] = "", [603] = "", [626] = "", [627] = "" },
	[615] = { [2531] = "", [602] = "", [2540] = "", [2549] = "", [614] = "", [603] = "", [626] = "", [627] = "" },
	[616] = { [604] = "", [629] = "", [617] = "", [628] = "", [605] = "" },
	[617] = { [628] = "", [604] = "", [606] = "", [618] = "", [629] = "", [630] = "", [616] = "", [605] = "" },
	[618] = { [607] = "", [630] = "", [629] = "", [606] = "", [617] = "", [619] = "", [631] = "", [605] = "" },
	[619] = { [607] = "", [630] = "", [632] = "", [606] = "", [608] = "", [631] = "", [620] = "", [618] = "" },
	[620] = { [607] = "", [609] = "", [633] = "", [631] = "", [608] = "", [619] = "", [632] = "", [621] = "" },
	[621] = { [632] = "", [610] = "", [609] = "", [634] = "", [608] = "", [622] = "", [620] = "", [633] = "" },
	[622] = { [633] = "", [611] = "", [609] = "", [623] = "", [634] = "", [621] = "", [610] = "", [635] = "" },
	[623] = { [634] = "", [612] = "", [611] = "", [624] = "", [622] = "", [610] = "", [635] = "" },
	[624] = { [623] = "", [625] = "", [611] = "", [613] = "", [637] = "", [612] = "", [635] = "" },
	[625] = { [638] = "", [626] = "", [613] = "", [614] = "", [637] = "", [612] = "", [624] = "" },
	[626] = { [638] = "", [615] = "", [613] = "", [614] = "", [637] = "", [625] = "", [627] = "" },
	[627] = { [638] = "", [2540] = "", [2549] = "", [2548] = "", [615] = "", [2531] = "", [626] = "", [614] = "" },
	[628] = { [629] = "", [616] = "", [617] = "" },
	[629] = { [630] = "", [618] = "", [617] = "", [628] = "", [616] = "" },
	[630] = { [618] = "", [629] = "", [619] = "", [617] = "", [631] = "" },
	[631] = { [630] = "", [618] = "", [619] = "", [632] = "", [620] = "" },
	[632] = { [633] = "", [631] = "", [619] = "", [620] = "", [621] = "" },
	[633] = { [622] = "", [634] = "", [621] = "", [632] = "", [620] = "" },
	[634] = { [633] = "", [622] = "", [621] = "", [623] = "", [635] = "" },
	[635] = { [624] = "", [622] = "", [623] = "", [634] = "" },
	[637] = { [638] = "", [624] = "", [625] = "", [626] = "" },
	[638] = { [627] = "", [625] = "", [637] = "", [626] = "" },
	[640] = { [318] = "", [650] = "", [313] = "", [641] = "", [308] = "", [651] = "" },
	[641] = { [642] = "", [650] = "", [652] = "", [640] = "", [651] = "" },
	[642] = { [2861] = "", [2381] = "", [641] = "", [643] = "", [651] = "", [653] = "", [652] = "" },
	[643] = { [2860] = "", [2381] = "", [642] = "", [653] = "", [2382] = "", [652] = "", [654] = "", [644] = "" },
	[644] = { [2860] = "", [655] = "", [654] = "", [653] = "", [643] = "", [2383] = "", [645] = "", [2382] = "" },
	[645] = { [655] = "", [654] = "", [646] = "", [2383] = "", [2384] = "", [656] = "", [644] = "" },
	[646] = { [655] = "", [647] = "", [657] = "", [2385] = "", [2384] = "", [656] = "", [645] = "" },
	[647] = { [646] = "", [658] = "", [657] = "", [2386] = "", [2385] = "", [656] = "", [648] = "" },
	[648] = { [659] = "", [647] = "", [657] = "", [658] = "", [649] = "", [2386] = "" },
	[649] = { [659] = "", [658] = "", [648] = "" },
	[650] = { [313] = "", [318] = "", [323] = "", [641] = "", [661] = "", [660] = "", [640] = "", [651] = "" },
	[651] = { [660] = "", [662] = "", [642] = "", [641] = "", [661] = "", [650] = "", [640] = "", [652] = "" },
	[652] = { [661] = "", [662] = "", [642] = "", [641] = "", [643] = "", [653] = "", [663] = "", [651] = "" },
	[653] = {
		[664] = "",
		[654] = "",
		[2860] = "",
		[663] = "",
		[662] = "",
		[643] = "",
		[642] = "",
		[644] = "",
		[652] = "",
	},
	[654] = {
		[664] = "",
		[655] = "",
		[653] = "",
		[645] = "",
		[665] = "",
		[643] = "",
		[2860] = "",
		[663] = "",
		[644] = "",
	},
	[655] = { [664] = "", [646] = "", [654] = "", [666] = "", [656] = "", [665] = "", [645] = "", [644] = "" },
	[656] = { [646] = "", [655] = "", [647] = "", [657] = "", [667] = "", [666] = "", [645] = "", [665] = "" },
	[657] = { [666] = "", [646] = "", [647] = "", [668] = "", [667] = "", [658] = "", [656] = "", [648] = "" },
	[658] = { [659] = "", [667] = "", [647] = "", [657] = "", [669] = "", [668] = "", [649] = "", [648] = "" },
	[659] = { [658] = "", [668] = "", [669] = "", [649] = "", [648] = "" },
	[660] = { [328] = "", [318] = "", [323] = "", [650] = "", [661] = "", [670] = "", [671] = "", [651] = "" },
	[661] = { [670] = "", [672] = "", [652] = "", [650] = "", [660] = "", [662] = "", [671] = "", [651] = "" },
	[662] = { [671] = "", [672] = "", [673] = "", [653] = "", [661] = "", [652] = "", [663] = "", [651] = "" },
	[663] = { [664] = "", [672] = "", [654] = "", [653] = "", [673] = "", [674] = "", [662] = "", [652] = "" },
	[664] = { [674] = "", [655] = "", [654] = "", [653] = "", [673] = "", [675] = "", [663] = "", [665] = "" },
	[665] = { [664] = "", [655] = "", [654] = "", [674] = "", [656] = "", [676] = "", [666] = "", [675] = "" },
	[666] = { [676] = "", [655] = "", [675] = "", [657] = "", [677] = "", [667] = "", [656] = "", [665] = "" },
	[667] = { [677] = "", [676] = "", [658] = "", [657] = "", [678] = "", [668] = "", [656] = "", [666] = "" },
	[668] = { [678] = "", [677] = "", [658] = "", [657] = "", [669] = "", [659] = "", [667] = "", [679] = "" },
	[669] = { [659] = "", [658] = "", [668] = "", [679] = "", [678] = "" },
	[670] = { [681] = "", [333] = "", [323] = "", [671] = "", [660] = "", [328] = "", [661] = "", [680] = "" },
	[671] = { [681] = "", [672] = "", [680] = "", [670] = "", [660] = "", [661] = "", [682] = "", [662] = "" },
	[672] = { [681] = "", [682] = "", [683] = "", [671] = "", [661] = "", [673] = "", [663] = "", [662] = "" },
	[673] = { [674] = "", [672] = "", [664] = "", [682] = "", [683] = "", [684] = "", [663] = "", [662] = "" },
	[674] = { [664] = "", [683] = "", [665] = "", [685] = "", [673] = "", [684] = "", [663] = "", [675] = "" },
	[675] = { [674] = "", [676] = "", [666] = "", [686] = "", [684] = "", [664] = "", [685] = "", [665] = "" },
	[676] = { [677] = "", [685] = "", [667] = "", [687] = "", [686] = "", [675] = "", [666] = "", [665] = "" },
	[677] = { [687] = "", [686] = "", [676] = "", [668] = "", [678] = "", [688] = "", [666] = "", [667] = "" },
	[678] = { [677] = "", [687] = "", [669] = "", [668] = "", [689] = "", [688] = "", [667] = "", [679] = "" },
	[679] = { [678] = "", [668] = "", [689] = "", [688] = "", [669] = "" },
	[680] = { [681] = "", [690] = "", [333] = "", [670] = "", [338] = "", [328] = "", [691] = "", [671] = "" },
	[681] = { [680] = "", [672] = "", [690] = "", [670] = "", [682] = "", [692] = "", [691] = "", [671] = "" },
	[682] = { [681] = "", [672] = "", [673] = "", [671] = "", [683] = "", [692] = "", [691] = "", [693] = "" },
	[683] = { [694] = "", [672] = "", [692] = "", [682] = "", [673] = "", [693] = "", [674] = "", [684] = "" },
	[684] = { [694] = "", [674] = "", [683] = "", [695] = "", [673] = "", [693] = "", [685] = "", [675] = "" },
	[685] = { [695] = "", [694] = "", [676] = "", [696] = "", [684] = "", [674] = "", [686] = "", [675] = "" },
	[686] = { [676] = "", [695] = "", [677] = "", [697] = "", [687] = "", [696] = "", [685] = "", [675] = "" },
	[687] = { [676] = "", [696] = "", [678] = "", [697] = "", [698] = "", [688] = "", [686] = "", [677] = "" },
	[688] = { [677] = "", [697] = "", [678] = "", [699] = "", [689] = "", [698] = "", [679] = "", [687] = "" },
	[689] = { [678] = "", [699] = "", [688] = "", [679] = "", [698] = "" },
	[690] = { [680] = "", [701] = "", [700] = "", [343] = "", [338] = "", [333] = "", [691] = "", [681] = "" },
	[691] = { [680] = "", [701] = "", [702] = "", [682] = "", [700] = "", [692] = "", [681] = "", [690] = "" },
	[692] = { [681] = "", [701] = "", [702] = "", [682] = "", [703] = "", [693] = "", [691] = "", [683] = "" },
	[693] = { [694] = "", [684] = "", [702] = "", [682] = "", [703] = "", [692] = "", [683] = "", [704] = "" },
	[694] = { [695] = "", [703] = "", [705] = "", [684] = "", [683] = "", [693] = "", [685] = "", [704] = "" },
	[695] = { [694] = "", [696] = "", [705] = "", [686] = "", [684] = "", [706] = "", [685] = "", [704] = "" },
	[696] = { [706] = "", [705] = "", [707] = "", [697] = "", [687] = "", [695] = "", [685] = "", [686] = "" },
	[697] = { [687] = "", [706] = "", [707] = "", [688] = "", [686] = "", [698] = "", [696] = "", [708] = "" },
	[698] = { [687] = "", [709] = "", [707] = "", [697] = "", [689] = "", [688] = "", [699] = "", [708] = "" },
	[699] = { [709] = "", [689] = "", [698] = "", [688] = "", [708] = "" },
	[700] = { [710] = "", [701] = "", [343] = "", [711] = "", [348] = "", [338] = "", [691] = "", [690] = "" },
	[701] = { [710] = "", [690] = "", [700] = "", [711] = "", [712] = "", [692] = "", [691] = "", [702] = "" },
	[702] = { [713] = "", [701] = "", [693] = "", [711] = "", [703] = "", [692] = "", [691] = "", [712] = "" },
	[703] = { [694] = "", [712] = "", [702] = "", [714] = "", [692] = "", [693] = "", [713] = "", [704] = "" },
	[704] = { [694] = "", [715] = "", [705] = "", [713] = "", [703] = "", [693] = "", [714] = "", [695] = "" },
	[705] = { [694] = "", [715] = "", [716] = "", [714] = "", [695] = "", [706] = "", [696] = "", [704] = "" },
	[706] = { [695] = "", [715] = "", [705] = "", [697] = "", [716] = "", [707] = "", [696] = "", [717] = "" },
	[707] = { [706] = "", [708] = "", [716] = "", [697] = "", [718] = "", [698] = "", [696] = "", [717] = "" },
	[708] = { [709] = "", [699] = "", [707] = "", [697] = "", [718] = "", [698] = "", [719] = "", [717] = "" },
	[709] = { [699] = "", [718] = "", [698] = "", [719] = "", [708] = "" },
	[710] = { [721] = "", [701] = "", [700] = "", [711] = "", [720] = "" },
	[711] = { [721] = "", [701] = "", [700] = "", [720] = "", [702] = "", [712] = "", [722] = "", [710] = "" },
	[712] = { [721] = "", [701] = "", [702] = "", [711] = "", [703] = "", [723] = "", [722] = "", [713] = "" },
	[713] = { [722] = "", [712] = "", [723] = "", [702] = "", [703] = "", [724] = "", [714] = "", [704] = "" },
	[714] = { [723] = "", [715] = "", [705] = "", [725] = "", [703] = "", [724] = "", [713] = "", [704] = "" },
	[715] = { [706] = "", [716] = "", [705] = "", [725] = "", [726] = "", [724] = "", [714] = "", [704] = "" },
	[716] = { [706] = "", [715] = "", [705] = "", [726] = "", [725] = "", [707] = "", [727] = "", [717] = "" },
	[717] = { [706] = "", [707] = "", [716] = "", [726] = "", [718] = "", [728] = "", [727] = "", [708] = "" },
	[718] = { [728] = "", [717] = "", [707] = "", [719] = "", [729] = "", [709] = "", [727] = "", [708] = "" },
	[719] = { [728] = "", [729] = "", [709] = "", [718] = "", [708] = "" },
	[720] = { [721] = "", [730] = "", [731] = "", [711] = "", [710] = "" },
	[721] = { [720] = "", [712] = "", [730] = "", [711] = "", [732] = "", [710] = "", [722] = "", [731] = "" },
	[722] = { [721] = "", [712] = "", [723] = "", [711] = "", [731] = "", [713] = "", [732] = "", [733] = "" },
	[723] = { [732] = "", [712] = "", [733] = "", [714] = "", [713] = "", [724] = "", [722] = "", [734] = "" },
	[724] = { [733] = "", [715] = "", [723] = "", [725] = "", [735] = "", [713] = "", [714] = "", [734] = "" },
	[725] = { [736] = "", [715] = "", [716] = "", [726] = "", [734] = "", [724] = "", [714] = "", [735] = "" },
	[726] = { [736] = "", [715] = "", [716] = "", [725] = "", [735] = "", [717] = "", [727] = "", [737] = "" },
	[727] = { [728] = "", [736] = "", [716] = "", [726] = "", [718] = "", [738] = "", [737] = "", [717] = "" },
	[728] = { [738] = "", [737] = "", [729] = "", [719] = "", [718] = "", [727] = "", [717] = "" },
	[729] = { [728] = "", [719] = "", [718] = "", [738] = "" },
	[730] = { [720] = "", [731] = "", [741] = "", [721] = "", [740] = "", [2879] = "" },
	[731] = { [720] = "", [740] = "", [730] = "", [742] = "", [741] = "", [722] = "", [732] = "", [721] = "" },
	[732] = { [721] = "", [723] = "", [733] = "", [731] = "", [741] = "", [743] = "", [722] = "", [742] = "" },
	[733] = { [743] = "", [744] = "", [723] = "", [742] = "", [732] = "", [724] = "", [722] = "", [734] = "" },
	[734] = { [723] = "", [744] = "", [733] = "", [725] = "", [745] = "", [724] = "", [743] = "", [735] = "" },
	[735] = { [736] = "", [745] = "", [746] = "", [725] = "", [744] = "", [724] = "", [726] = "", [734] = "" },
	[736] = { [726] = "", [745] = "", [746] = "", [725] = "", [747] = "", [737] = "", [727] = "", [735] = "" },
	[737] = { [736] = "", [746] = "", [747] = "", [726] = "", [748] = "", [728] = "", [727] = "", [738] = "" },
	[738] = { [728] = "", [729] = "", [747] = "", [748] = "", [727] = "", [737] = "" },
	[740] = {
		[352] = "",
		[357] = "",
		[363] = "",
		[2879] = "",
		[751] = "",
		[730] = "",
		[731] = "",
		[741] = "",
		[750] = "",
	},
	[741] = { [751] = "", [742] = "", [730] = "", [731] = "", [732] = "", [750] = "", [740] = "" },
	[742] = { [733] = "", [753] = "", [731] = "", [741] = "", [743] = "", [732] = "", [752] = "" },
	[743] = { [752] = "", [744] = "", [733] = "", [742] = "", [754] = "", [753] = "", [732] = "", [734] = "" },
	[744] = { [753] = "", [745] = "", [733] = "", [755] = "", [754] = "", [735] = "", [743] = "", [734] = "" },
	[745] = { [736] = "", [744] = "", [746] = "", [755] = "", [754] = "", [756] = "", [735] = "", [734] = "" },
	[746] = { [736] = "", [745] = "", [747] = "", [755] = "", [737] = "", [756] = "", [757] = "", [735] = "" },
	[747] = { [736] = "", [756] = "", [746] = "", [738] = "", [748] = "", [757] = "", [758] = "", [737] = "" },
	[748] = { [738] = "", [757] = "", [747] = "", [758] = "", [737] = "" },
	[750] = { [751] = "", [741] = "", [363] = "", [740] = "", [2879] = "" },
	[751] = { [760] = "", [2862] = "", [741] = "", [750] = "", [740] = "", [752] = "" },
	[752] = { [751] = "", [760] = "", [753] = "", [742] = "", [761] = "", [743] = "", [2862] = "" },
	[753] = { [744] = "", [761] = "", [742] = "", [754] = "", [2863] = "", [743] = "", [752] = "" },
	[754] = { [744] = "", [753] = "", [755] = "", [2863] = "", [743] = "", [745] = "" },
	[755] = { [745] = "", [746] = "", [754] = "", [756] = "", [744] = "" },
	[756] = { [745] = "", [746] = "", [755] = "", [757] = "", [747] = "" },
	[757] = { [746] = "", [748] = "", [756] = "", [758] = "", [747] = "" },
	[758] = { [747] = "", [748] = "", [757] = "" },
	[760] = { [751] = "", [761] = "", [762] = "", [2862] = "", [752] = "", [763] = "" },
	[761] = { [2864] = "", [760] = "", [753] = "", [2862] = "", [762] = "", [2863] = "", [752] = "", [763] = "" },
	[762] = { [760] = "", [765] = "", [761] = "", [763] = "", [764] = "" },
	[763] = { [761] = "", [765] = "", [762] = "", [2864] = "", [760] = "", [764] = "" },
	[764] = { [766] = "", [765] = "", [762] = "", [767] = "", [763] = "" },
	[765] = { [766] = "", [764] = "", [762] = "", [767] = "", [763] = "" },
	[766] = { [765] = "", [769] = "", [768] = "", [767] = "", [764] = "" },
	[767] = { [766] = "", [765] = "", [769] = "", [768] = "", [764] = "" },
	[768] = { [766] = "", [769] = "", [767] = "", [771] = "", [770] = "" },
	[769] = { [766] = "", [768] = "", [770] = "", [767] = "", [771] = "" },
	[770] = { [769] = "", [768] = "", [772] = "", [773] = "", [771] = "" },
	[771] = { [770] = "", [769] = "", [768] = "", [772] = "", [773] = "" },
	[772] = { [774] = "", [770] = "", [771] = "", [773] = "", [775] = "" },
	[773] = { [771] = "", [774] = "", [770] = "", [772] = "", [775] = "" },
	[774] = { [772] = "", [775] = "", [773] = "" },
	[775] = { [772] = "", [773] = "", [774] = "" },
	[776] = { [779] = "", [761] = "", [765] = "", [2863] = "", [777] = "", [778] = "", [763] = "" },
	[777] = { [776] = "", [2878] = "", [2874] = "", [778] = "", [2863] = "", [779] = "" },
	[778] = { [779] = "", [765] = "", [780] = "", [781] = "", [777] = "", [767] = "", [776] = "" },
	[779] = { [776] = "", [2878] = "", [780] = "", [781] = "", [778] = "", [777] = "" },
	[780] = { [782] = "", [769] = "", [767] = "", [781] = "", [778] = "", [783] = "", [779] = "" },
	[781] = { [779] = "", [780] = "", [782] = "", [778] = "", [783] = "" },
	[782] = { [771] = "", [769] = "", [780] = "", [781] = "", [783] = "" },
	[783] = { [782] = "", [780] = "", [781] = "" },
	[786] = { [789] = "", [779] = "", [781] = "", [777] = "", [787] = "", [788] = "" },
	[787] = { [789] = "", [786] = "", [788] = "" },
	[788] = { [779] = "", [790] = "", [781] = "", [787] = "", [783] = "", [786] = "", [791] = "", [789] = "" },
	[789] = { [790] = "", [787] = "", [788] = "", [786] = "", [791] = "" },
	[790] = { [789] = "", [781] = "", [793] = "", [788] = "", [792] = "", [791] = "", [783] = "" },
	[791] = { [789] = "", [790] = "", [793] = "", [788] = "", [792] = "" },
	[792] = { [790] = "", [783] = "", [793] = "", [791] = "" },
	[793] = { [792] = "", [790] = "", [791] = "" },
	[794] = { [798] = "", [797] = "", [786] = "", [791] = "", [789] = "", [795] = "", [787] = "", [788] = "" },
	[795] = { [798] = "", [799] = "", [796] = "", [789] = "", [787] = "", [797] = "", [794] = "" },
	[796] = { [798] = "", [795] = "", [799] = "" },
	[797] = {
		[789] = "",
		[790] = "",
		[787] = "",
		[793] = "",
		[794] = "",
		[800] = "",
		[791] = "",
		[798] = "",
		[788] = "",
		[795] = "",
	},
	[798] = { [800] = "", [797] = "", [796] = "", [802] = "", [795] = "", [799] = "", [794] = "" },
	[799] = { [798] = "", [802] = "", [796] = "", [795] = "" },
	[800] = {
		[798] = "",
		[803] = "",
		[790] = "",
		[793] = "",
		[792] = "",
		[797] = "",
		[791] = "",
		[804] = "",
		[789] = "",
	},
	[802] = { [798] = "", [805] = "", [799] = "" },
	[803] = { [804] = "", [800] = "", [791] = "", [793] = "", [792] = "" },
	[804] = { [805] = "", [803] = "", [793] = "", [800] = "" },
	[805] = { [802] = "", [804] = "" },
	[806] = { [3621] = "Jump", [807] = "", [813] = "", [2176] = "Jump1", [3620] = "Jump", [814] = "" },
	[807] = { [814] = "", [813] = "", [815] = "", [806] = "", [2177] = "Jump1", [808] = "", [2176] = "Jump1" },
	[808] = { [814] = "", [815] = "", [816] = "", [2178] = "Jump1", [2177] = "Jump1", [807] = "", [809] = "" },
	[809] = { [2178] = "Jump1", [810] = "", [808] = "", [815] = "", [816] = "", [817] = "" },
	[810] = { [809] = "", [811] = "", [816] = "", [818] = "", [817] = "" },
	[811] = { [819] = "", [812] = "", [810] = "", [818] = "", [817] = "" },
	[812] = { [811] = "", [819] = "", [818] = "" },
	[813] = { [3621] = "Jump", [814] = "", [820] = "", [806] = "", [3620] = "Jump", [821] = "", [807] = "" },
	[814] = { [822] = "", [807] = "", [813] = "", [820] = "", [806] = "", [815] = "", [821] = "", [808] = "" },
	[815] = { [822] = "", [814] = "", [808] = "", [821] = "", [823] = "", [809] = "", [816] = "", [807] = "" },
	[816] = { [822] = "", [810] = "", [808] = "", [824] = "", [823] = "", [815] = "", [809] = "", [817] = "" },
	[817] = { [825] = "", [810] = "", [809] = "", [824] = "", [811] = "", [823] = "", [816] = "", [818] = "" },
	[818] = { [825] = "", [810] = "", [812] = "", [824] = "", [811] = "", [826] = "", [819] = "", [817] = "" },
	[819] = { [825] = "", [811] = "", [826] = "", [818] = "", [812] = "" },
	[820] = { [3621] = "Jump", [814] = "", [813] = "", [827] = "", [828] = "", [821] = "" },
	[821] = { [822] = "", [814] = "", [820] = "", [827] = "", [828] = "", [815] = "", [829] = "", [813] = "" },
	[822] = { [830] = "", [814] = "", [828] = "", [816] = "", [823] = "", [815] = "", [821] = "", [829] = "" },
	[823] = { [830] = "", [829] = "", [822] = "", [824] = "", [831] = "", [815] = "", [816] = "", [817] = "" },
	[824] = { [825] = "", [832] = "", [830] = "", [818] = "", [823] = "", [831] = "", [816] = "", [817] = "" },
	[825] = { [831] = "", [832] = "", [819] = "", [824] = "", [833] = "", [826] = "", [818] = "", [817] = "" },
	[826] = { [825] = "", [819] = "", [833] = "", [818] = "", [832] = "" },
	[827] = { [2840] = "", [820] = "", [2843] = "", [828] = "", [835] = "", [821] = "", [834] = "" },
	[828] = { [822] = "", [829] = "", [820] = "", [827] = "", [834] = "", [835] = "", [821] = "", [836] = "" },
	[829] = { [822] = "", [835] = "", [823] = "", [837] = "", [828] = "", [836] = "", [821] = "", [830] = "" },
	[830] = { [822] = "", [829] = "", [836] = "", [837] = "", [823] = "", [831] = "", [824] = "", [838] = "" },
	[831] = { [830] = "", [832] = "", [839] = "", [824] = "", [838] = "", [837] = "", [825] = "", [823] = "" },
	[832] = { [825] = "", [826] = "", [839] = "", [824] = "", [838] = "", [831] = "", [840] = "", [833] = "" },
	[833] = { [840] = "", [832] = "", [839] = "", [826] = "", [825] = "" },
	[834] = { [2840] = "", [842] = "", [827] = "", [828] = "", [835] = "", [2843] = "", [841] = "" },
	[835] = { [841] = "", [829] = "", [842] = "", [827] = "", [828] = "", [834] = "", [836] = "", [843] = "" },
	[836] = { [844] = "", [829] = "", [842] = "", [837] = "", [828] = "", [835] = "", [830] = "", [843] = "" },
	[837] = { [844] = "", [829] = "", [845] = "", [830] = "", [838] = "", [836] = "", [831] = "", [843] = "" },
	[838] = { [830] = "", [832] = "", [845] = "", [837] = "", [846] = "", [831] = "", [844] = "", [839] = "" },
	[839] = { [840] = "", [832] = "", [845] = "", [833] = "", [846] = "", [831] = "", [838] = "", [847] = "" },
	[840] = { [832] = "", [839] = "", [833] = "", [846] = "", [847] = "" },
	[841] = { [2840] = "", [849] = "", [842] = "", [3619] = "", [835] = "", [834] = "", [2843] = "", [848] = "" },
	[842] = { [848] = "", [836] = "", [849] = "", [850] = "", [843] = "", [834] = "", [835] = "", [841] = "" },
	[843] = { [844] = "", [849] = "", [842] = "", [837] = "", [851] = "", [836] = "", [850] = "", [835] = "" },
	[844] = { [850] = "", [838] = "", [845] = "", [837] = "", [851] = "", [836] = "", [852] = "", [843] = "" },
	[845] = { [844] = "", [851] = "", [852] = "", [837] = "", [838] = "", [839] = "", [853] = "", [846] = "" },
	[846] = { [840] = "", [852] = "", [845] = "", [854] = "", [838] = "", [839] = "", [853] = "", [847] = "" },
	[847] = { [840] = "", [839] = "", [846] = "", [853] = "", [854] = "" },
	[848] = { [2840] = "", [849] = "", [855] = "", [3619] = "", [842] = "", [856] = "", [2843] = "", [841] = "" },
	[849] = { [855] = "", [843] = "", [842] = "", [857] = "", [850] = "", [856] = "", [848] = "", [841] = "" },
	[850] = { [858] = "", [856] = "", [842] = "", [844] = "", [851] = "", [857] = "", [849] = "", [843] = "" },
	[851] = { [858] = "", [857] = "", [850] = "", [845] = "", [859] = "", [852] = "", [844] = "", [843] = "" },
	[852] = { [844] = "", [858] = "", [845] = "", [846] = "", [851] = "", [860] = "", [853] = "", [859] = "" },
	[853] = { [859] = "", [845] = "", [852] = "", [854] = "", [860] = "", [861] = "", [846] = "", [847] = "" },
	[854] = { [860] = "", [846] = "", [861] = "", [853] = "", [847] = "" },
	[855] = { [856] = "", [863] = "", [862] = "", [3619] = "", [849] = "", [848] = "" },
	[856] = { [857] = "", [850] = "", [849] = "", [863] = "", [862] = "", [864] = "", [855] = "", [848] = "" },
	[857] = { [858] = "", [865] = "", [849] = "", [863] = "", [851] = "", [864] = "", [856] = "", [850] = "" },
	[858] = { [866] = "", [865] = "", [857] = "", [852] = "", [851] = "", [864] = "", [859] = "", [850] = "" },
	[859] = { [858] = "", [865] = "", [852] = "", [860] = "", [866] = "", [867] = "", [853] = "", [851] = "" },
	[860] = { [868] = "", [866] = "", [852] = "", [854] = "", [867] = "", [861] = "", [853] = "", [859] = "" },
	[861] = { [868] = "", [854] = "", [860] = "", [853] = "", [867] = "" },
	[862] = { [3619] = "", [856] = "", [855] = "", [863] = "" },
	[863] = { [855] = "", [862] = "", [864] = "", [857] = "", [856] = "" },
	[864] = { [858] = "", [865] = "", [857] = "", [863] = "", [856] = "" },
	[865] = { [858] = "", [3601] = "", [857] = "", [866] = "", [864] = "", [859] = "" },
	[866] = { [858] = "", [865] = "", [3602] = "", [867] = "", [3601] = "", [860] = "", [859] = "" },
	[867] = { [868] = "", [3601] = "", [3602] = "", [859] = "", [861] = "", [860] = "", [866] = "" },
	[868] = { [3602] = "", [3601] = "", [867] = "", [861] = "", [860] = "" },
	[869] = { [873] = "", [2811] = "", [1256] = "", [870] = "", [1234] = "", [874] = "", [1245] = "" },
	[870] = { [873] = "", [2810] = "", [871] = "", [2811] = "", [869] = "", [874] = "", [875] = "" },
	[871] = { [2811] = "", [2810] = "", [874] = "", [876] = "", [870] = "", [872] = "", [875] = "" },
	[872] = { [2245] = "", [2810] = "", [2252] = "", [871] = "", [876] = "", [2238] = "", [875] = "", [2809] = "" },
	[873] = { [1256] = "", [1267] = "", [1245] = "", [877] = "", [870] = "", [869] = "", [874] = "", [878] = "" },
	[874] = { [873] = "", [877] = "", [871] = "", [878] = "", [870] = "", [869] = "", [875] = "", [879] = "" },
	[875] = { [878] = "", [872] = "", [880] = "", [871] = "", [870] = "", [879] = "", [874] = "", [876] = "" },
	[876] = { [2245] = "", [880] = "", [871] = "", [2252] = "", [879] = "", [872] = "", [875] = "" },
	[877] = { [873] = "", [1278] = "", [1267] = "", [878] = "", [882] = "", [1256] = "", [881] = "", [874] = "" },
	[878] = { [873] = "", [881] = "", [875] = "", [877] = "", [882] = "", [879] = "", [874] = "", [883] = "" },
	[879] = { [882] = "", [876] = "", [874] = "", [878] = "", [883] = "", [880] = "", [875] = "", [884] = "" },
	[880] = { [883] = "", [876] = "", [879] = "", [875] = "", [884] = "" },
	[881] = { [1278] = "", [1289] = "", [1267] = "", [877] = "", [882] = "", [878] = "", [886] = "", [885] = "" },
	[882] = { [878] = "", [879] = "", [886] = "", [877] = "", [883] = "", [887] = "", [881] = "", [885] = "" },
	[883] = { [886] = "", [879] = "", [888] = "", [878] = "", [882] = "", [887] = "", [880] = "", [884] = "" },
	[884] = { [887] = "", [883] = "", [879] = "", [880] = "", [888] = "" },
	[885] = { [1300] = "", [1289] = "", [1278] = "", [890] = "", [882] = "", [886] = "", [881] = "", [889] = "" },
	[886] = { [889] = "", [883] = "", [891] = "", [890] = "", [882] = "", [887] = "", [881] = "", [885] = "" },
	[887] = { [890] = "", [884] = "", [892] = "", [888] = "", [882] = "", [883] = "", [886] = "", [891] = "" },
	[888] = { [892] = "", [883] = "", [887] = "", [891] = "", [884] = "" },
	[889] = { [1311] = "", [893] = "", [1300] = "", [1289] = "", [886] = "", [894] = "", [890] = "", [885] = "" },
	[890] = { [889] = "", [893] = "", [891] = "", [895] = "", [894] = "", [887] = "", [886] = "", [885] = "" },
	[891] = { [894] = "", [890] = "", [892] = "", [895] = "", [896] = "", [887] = "", [886] = "", [888] = "" },
	[892] = { [2287] = "", [2280] = "", [2273] = "", [895] = "", [891] = "", [887] = "", [896] = "", [888] = "" },
	[893] = { [1322] = "", [1311] = "", [1300] = "", [894] = "", [897] = "", [898] = "", [890] = "", [889] = "" },
	[894] = { [899] = "", [893] = "", [891] = "", [895] = "", [897] = "", [898] = "", [890] = "", [889] = "" },
	[895] = { [899] = "", [894] = "", [892] = "", [900] = "", [896] = "", [898] = "", [890] = "", [891] = "" },
	[896] = { [899] = "", [2280] = "", [892] = "", [895] = "", [2294] = "", [2287] = "", [900] = "", [891] = "" },
	[897] = { [2182] = "", [893] = "", [902] = "", [1322] = "", [1311] = "", [898] = "", [901] = "", [894] = "" },
	[898] = { [899] = "", [893] = "", [902] = "", [895] = "", [897] = "", [903] = "", [901] = "", [894] = "" },
	[899] = { [904] = "", [903] = "", [902] = "", [895] = "", [900] = "", [898] = "", [896] = "", [894] = "" },
	[900] = { [904] = "", [2294] = "", [895] = "", [2287] = "", [903] = "", [896] = "", [899] = "" },
	[901] = { [906] = "", [2186] = "", [902] = "", [2182] = "", [897] = "", [898] = "", [1322] = "", [905] = "" },
	[902] = { [906] = "", [905] = "", [907] = "", [899] = "", [897] = "", [898] = "", [901] = "", [903] = "" },
	[903] = { [899] = "", [906] = "", [907] = "", [900] = "", [904] = "", [898] = "", [908] = "", [902] = "" },
	[904] = { [899] = "", [907] = "", [900] = "", [903] = "", [908] = "" },
	[905] = { [906] = "", [2182] = "", [902] = "", [2190] = "", [910] = "", [2186] = "", [901] = "", [909] = "" },
	[906] = { [905] = "", [907] = "", [902] = "", [911] = "", [910] = "", [903] = "", [901] = "", [909] = "" },
	[907] = { [906] = "", [910] = "", [911] = "", [904] = "", [912] = "", [903] = "", [908] = "", [902] = "" },
	[908] = { [904] = "", [907] = "", [912] = "", [903] = "", [911] = "" },
	[909] = { [906] = "", [914] = "", [905] = "", [2190] = "", [910] = "", [2186] = "", [913] = "", [2194] = "" },
	[910] = { [906] = "", [914] = "", [911] = "", [913] = "", [905] = "", [907] = "", [915] = "", [909] = "" },
	[911] = { [906] = "", [914] = "", [907] = "", [908] = "", [910] = "", [916] = "", [915] = "", [912] = "" },
	[912] = { [916] = "", [907] = "", [915] = "", [908] = "", [911] = "" },
	[913] = { [2198] = "", [914] = "", [2194] = "", [2190] = "", [910] = "", [918] = "", [917] = "", [909] = "" },
	[914] = { [919] = "", [917] = "", [911] = "", [915] = "", [910] = "", [918] = "", [913] = "", [909] = "" },
	[915] = { [919] = "", [914] = "", [911] = "", [912] = "", [910] = "", [918] = "", [916] = "", [920] = "" },
	[916] = { [919] = "", [911] = "", [912] = "", [915] = "", [920] = "" },
	[917] = { [2202] = "", [922] = "", [2198] = "", [921] = "", [914] = "", [918] = "", [913] = "", [2194] = "" },
	[918] = { [919] = "", [914] = "", [921] = "", [915] = "", [913] = "", [922] = "", [917] = "", [923] = "" },
	[919] = { [924] = "", [914] = "", [922] = "", [916] = "", [920] = "", [918] = "", [915] = "", [923] = "" },
	[920] = { [924] = "", [916] = "", [919] = "", [915] = "", [923] = "" },
	[921] = { [2202] = "", [922] = "", [2859] = "", [2198] = "", [918] = "", [917] = "" },
	[922] = { [919] = "", [2859] = "", [921] = "", [918] = "", [917] = "", [923] = "" },
	[923] = { [924] = "", [922] = "", [918] = "", [919] = "", [920] = "" },
	[924] = { [919] = "", [923] = "", [920] = "" },
	[925] = { [3458] = "", [3457] = "", [936] = "", [3417] = "Jump", [937] = "" },
	[929] = { [939] = "", [3396] = "", [941] = "", [930] = "", [3398] = "", [940] = "" },
	[930] = { [931] = "", [3396] = "", [929] = "", [940] = "", [942] = "", [941] = "" },
	[931] = { [943] = "", [942] = "", [932] = "", [930] = "", [941] = "" },
	[932] = { [931] = "", [943] = "", [944] = "", [942] = "", [933] = "" },
	[933] = { [945] = "", [944] = "", [943] = "", [934] = "", [932] = "" },
	[934] = { [945] = "", [946] = "", [935] = "", [944] = "", [933] = "" },
	[935] = { [945] = "", [946] = "", [3395] = "", [934] = "" },
	[936] = { [3458] = "", [3457] = "", [925] = "", [937] = "", [947] = "", [948] = "" },
	[937] = { [938] = "", [936] = "", [949] = "", [925] = "", [947] = "", [948] = "" },
	[938] = { [939] = "", [3418] = "Jump", [949] = "", [950] = "", [937] = "", [948] = "" },
	[939] = { [938] = "", [3418] = "Jump", [929] = "", [949] = "", [950] = "", [951] = "", [940] = "" },
	[940] = { [950] = "", [939] = "", [930] = "", [929] = "", [951] = "", [952] = "", [941] = "" },
	[941] = { [951] = "", [931] = "", [953] = "", [929] = "", [942] = "", [952] = "", [930] = "", [940] = "" },
	[942] = { [954] = "", [931] = "", [943] = "", [952] = "", [953] = "", [932] = "", [930] = "", [941] = "" },
	[943] = { [954] = "", [931] = "", [953] = "", [933] = "", [944] = "", [932] = "", [942] = "", [955] = "" },
	[944] = { [945] = "", [954] = "", [943] = "", [956] = "", [934] = "", [932] = "", [955] = "", [933] = "" },
	[945] = { [955] = "", [944] = "", [956] = "", [935] = "", [934] = "", [957] = "", [946] = "", [933] = "" },
	[946] = { [945] = "", [956] = "", [934] = "", [957] = "", [935] = "" },
	[947] = { [3458] = "", [958] = "", [936] = "", [3430] = "", [3457] = "", [937] = "", [959] = "", [948] = "" },
	[948] = { [958] = "", [959] = "", [936] = "", [949] = "", [938] = "", [937] = "", [947] = "", [960] = "" },
	[949] = { [959] = "", [938] = "", [939] = "", [961] = "", [950] = "", [937] = "", [960] = "", [948] = "" },
	[950] = { [960] = "", [939] = "", [940] = "", [949] = "", [938] = "", [951] = "", [962] = "", [961] = "" },
	[951] = { [961] = "", [939] = "", [941] = "", [963] = "", [952] = "", [950] = "", [962] = "", [940] = "" },
	[952] = { [962] = "", [964] = "", [942] = "", [951] = "", [953] = "", [941] = "", [963] = "", [940] = "" },
	[953] = { [954] = "", [964] = "", [943] = "", [963] = "", [965] = "", [952] = "", [942] = "", [941] = "" },
	[954] = { [965] = "", [944] = "", [943] = "", [964] = "", [966] = "", [955] = "", [942] = "", [953] = "" },
	[955] = { [954] = "", [944] = "", [943] = "", [965] = "", [945] = "", [967] = "", [966] = "", [956] = "" },
	[956] = { [945] = "", [944] = "", [966] = "", [946] = "", [968] = "", [957] = "", [967] = "", [955] = "" },
	[957] = { [945] = "", [946] = "", [956] = "", [967] = "", [968] = "" },
	[958] = { [970] = "", [959] = "", [969] = "", [947] = "", [948] = "" },
	[959] = { [970] = "", [958] = "", [969] = "", [949] = "", [971] = "", [960] = "", [947] = "", [948] = "" },
	[960] = { [970] = "", [959] = "", [961] = "", [949] = "", [972] = "", [950] = "", [971] = "", [948] = "" },
	[961] = { [971] = "", [960] = "", [951] = "", [949] = "", [972] = "", [950] = "", [962] = "", [973] = "" },
	[962] = { [974] = "", [972] = "", [952] = "", [951] = "", [973] = "", [950] = "", [963] = "", [961] = "" },
	[963] = { [974] = "", [964] = "", [973] = "", [951] = "", [975] = "", [952] = "", [962] = "", [953] = "" },
	[964] = { [965] = "", [976] = "", [974] = "", [954] = "", [975] = "", [952] = "", [963] = "", [953] = "" },
	[965] = { [954] = "", [976] = "", [977] = "", [955] = "", [975] = "", [964] = "", [966] = "", [953] = "" },
	[966] = { [965] = "", [978] = "", [956] = "", [976] = "", [977] = "", [954] = "", [967] = "", [955] = "" },
	[967] = { [977] = "", [978] = "", [956] = "", [979] = "", [957] = "", [968] = "", [966] = "", [955] = "" },
	[968] = { [978] = "", [956] = "", [979] = "", [967] = "", [957] = "" },
	[969] = { [970] = "", [958] = "", [981] = "", [980] = "", [959] = "" },
	[970] = { [969] = "", [959] = "", [960] = "", [981] = "", [980] = "", [982] = "", [971] = "", [958] = "" },
	[971] = { [970] = "", [960] = "", [981] = "", [983] = "", [959] = "", [972] = "", [982] = "", [961] = "" },
	[972] = { [982] = "", [960] = "", [962] = "", [983] = "", [984] = "", [973] = "", [971] = "", [961] = "" },
	[973] = { [974] = "", [972] = "", [963] = "", [983] = "", [985] = "", [984] = "", [962] = "", [961] = "" },
	[974] = { [984] = "", [964] = "", [986] = "", [985] = "", [975] = "", [962] = "", [963] = "", [973] = "" },
	[975] = { [974] = "", [964] = "", [985] = "", [965] = "", [963] = "", [976] = "", [986] = "", [987] = "" },
	[976] = { [965] = "", [964] = "", [986] = "", [988] = "", [975] = "", [977] = "", [966] = "", [987] = "" },
	[977] = { [965] = "", [976] = "", [978] = "", [988] = "", [967] = "", [989] = "", [966] = "", [987] = "" },
	[978] = { [989] = "", [990] = "", [988] = "", [979] = "", [968] = "", [966] = "", [967] = "", [977] = "" },
	[979] = { [989] = "", [978] = "", [990] = "", [967] = "", [968] = "" },
	[980] = { [969] = "", [992] = "", [981] = "", [991] = "", [970] = "" },
	[981] = { [969] = "", [992] = "", [991] = "", [971] = "", [980] = "", [993] = "", [982] = "", [970] = "" },
	[982] = { [970] = "", [993] = "", [994] = "", [981] = "", [992] = "", [972] = "", [971] = "", [983] = "" },
	[983] = { [993] = "", [972] = "", [994] = "", [995] = "", [971] = "", [984] = "", [982] = "", [973] = "" },
	[984] = { [974] = "", [972] = "", [994] = "", [983] = "", [996] = "", [985] = "", [995] = "", [973] = "" },
	[985] = { [974] = "", [995] = "", [997] = "", [996] = "", [975] = "", [986] = "", [984] = "", [973] = "" },
	[986] = { [974] = "", [998] = "", [996] = "", [997] = "", [975] = "", [976] = "", [987] = "", [985] = "" },
	[987] = { [997] = "", [998] = "", [976] = "", [988] = "", [975] = "", [999] = "", [986] = "", [977] = "" },
	[988] = { [989] = "", [976] = "", [998] = "", [978] = "", [987] = "", [999] = "", [1000] = "", [977] = "" },
	[989] = { [990] = "", [978] = "", [979] = "", [988] = "", [1001] = "", [999] = "", [1000] = "", [977] = "" },
	[990] = { [989] = "", [978] = "", [3179] = "", [979] = "", [3178] = "", [1000] = "", [1001] = "" },
	[991] = { [1003] = "", [992] = "", [981] = "", [980] = "" },
	[992] = { [1003] = "", [993] = "", [982] = "", [981] = "", [980] = "", [1004] = "", [991] = "" },
	[993] = { [1003] = "", [992] = "", [994] = "", [981] = "", [983] = "", [1004] = "", [982] = "", [1005] = "" },
	[994] = { [995] = "", [993] = "", [1006] = "", [983] = "", [984] = "", [1004] = "", [982] = "", [1005] = "" },
	[995] = { [985] = "", [1005] = "", [994] = "", [983] = "", [1006] = "", [996] = "", [984] = "", [1007] = "" },
	[996] = { [1008] = "", [986] = "", [1006] = "", [995] = "", [997] = "", [1007] = "", [984] = "", [985] = "" },
	[997] = { [1008] = "", [998] = "", [1007] = "", [996] = "", [987] = "", [1009] = "", [986] = "", [985] = "" },
	[998] = { [1008] = "", [1009] = "", [988] = "", [997] = "", [1010] = "", [999] = "", [986] = "", [987] = "" },
	[999] = { [1011] = "", [998] = "", [1009] = "", [988] = "", [989] = "", [1010] = "", [1000] = "", [987] = "" },
	[1000] = { [1011] = "", [990] = "", [1010] = "", [988] = "", [1001] = "", [999] = "", [1012] = "", [989] = "" },
	[1001] = { [989] = "", [990] = "", [3179] = "", [3178] = "", [1011] = "", [1012] = "", [1000] = "" },
	[1003] = { [1015] = "", [992] = "", [993] = "", [1004] = "", [991] = "" },
	[1004] = { [1015] = "", [993] = "", [994] = "", [1016] = "", [1005] = "", [1003] = "", [992] = "" },
	[1005] = { [1015] = "", [993] = "", [994] = "", [1016] = "", [995] = "", [1004] = "", [1017] = "", [1006] = "" },
	[1006] = { [1016] = "", [1005] = "", [994] = "", [995] = "", [996] = "", [1018] = "", [1017] = "", [1007] = "" },
	[1007] = { [1008] = "", [1018] = "", [1006] = "", [995] = "", [997] = "", [1019] = "", [1017] = "", [996] = "" },
	[1008] = { [1019] = "", [1009] = "", [1018] = "", [996] = "", [998] = "", [1020] = "", [997] = "", [1007] = "" },
	[1009] = { [1020] = "", [998] = "", [1019] = "", [997] = "", [1021] = "", [999] = "", [1010] = "", [1008] = "" },
	[1010] = { [1021] = "", [1009] = "", [1020] = "", [1011] = "", [1022] = "", [999] = "", [1000] = "", [998] = "" },
	[1011] = { [1023] = "", [1010] = "", [1021] = "", [1001] = "", [1012] = "", [999] = "", [1000] = "", [1022] = "" },
	[1012] = { [1023] = "", [1022] = "", [3179] = "", [1001] = "", [3178] = "", [1000] = "", [1011] = "" },
	[1015] = { [1003] = "", [1016] = "", [1004] = "", [1005] = "", [3419] = "Jump" },
	[1016] = { [1015] = "", [1005] = "", [1006] = "", [3424] = "", [1004] = "", [1017] = "" },
	[1017] = { [1005] = "", [1006] = "", [1016] = "", [3424] = "", [3423] = "", [1018] = "", [1007] = "" },
	[1018] = { [1019] = "", [1006] = "", [3424] = "", [3422] = "", [1008] = "", [1017] = "", [1007] = "" },
	[1019] = { [1020] = "", [1009] = "", [1018] = "", [3429] = "", [1008] = "", [1007] = "" },
	[1020] = { [1019] = "", [1009] = "", [3429] = "", [3426] = "", [1010] = "", [1008] = "", [1021] = "" },
	[1021] = { [1020] = "", [1010] = "", [1011] = "", [1009] = "", [1022] = "" },
	[1022] = { [1021] = "", [1010] = "", [1011] = "", [1012] = "", [1023] = "" },
	[1023] = { [1011] = "", [1022] = "", [1012] = "" },
	[1027] = { [1034] = "", [1028] = "", [1033] = "", [1032] = "" },
	[1028] = { [1035] = "", [1027] = "", [1033] = "", [1034] = "", [1029] = "" },
	[1029] = { [1035] = "", [1028] = "", [1034] = "" },
	[1030] = { [1037] = "", [1036] = "", [1031] = "" },
	[1031] = { [1032] = "", [1036] = "", [1037] = "", [1038] = "", [1030] = "" },
	[1032] = { [1037] = "", [1039] = "", [1031] = "", [1027] = "", [1033] = "", [1038] = "" },
	[1033] = { [1032] = "", [1039] = "", [1038] = "", [1027] = "", [1040] = "", [1028] = "", [1034] = "" },
	[1034] = { [1035] = "", [1028] = "", [1039] = "", [1029] = "", [1027] = "", [1033] = "", [1040] = "", [1041] = "" },
	[1035] = { [1034] = "", [1028] = "", [1040] = "", [1041] = "", [1029] = "" },
	[1036] = { [3396] = "", [1031] = "", [1037] = "", [1030] = "" },
	[1037] = { [1032] = "", [1038] = "", [1031] = "", [1036] = "", [1030] = "" },
	[1038] = { [1032] = "", [1039] = "", [1031] = "", [1037] = "", [1033] = "" },
	[1039] = { [1032] = "", [1034] = "", [1038] = "", [1040] = "", [1033] = "" },
	[1040] = { [1034] = "", [1039] = "", [1041] = "", [1035] = "", [1033] = "" },
	[1041] = { [1034] = "", [1040] = "", [1035] = "" },
	[1048] = { [1049] = "", [1060] = "", [1059] = "" },
	[1049] = { [1060] = "", [1050] = "", [1059] = "", [1048] = "", [1061] = "" },
	[1050] = { [1060] = "", [1062] = "", [1051] = "", [1049] = "", [1061] = "" },
	[1051] = { [1050] = "", [1063] = "", [1062] = "", [1052] = "", [1061] = "" },
	[1052] = { [1064] = "", [1053] = "", [1063] = "", [1051] = "", [1062] = "" },
	[1053] = { [1064] = "", [1052] = "", [1063] = "", [1054] = "", [1065] = "" },
	[1054] = { [1055] = "", [1064] = "", [1053] = "", [1066] = "", [1065] = "" },
	[1055] = { [1054] = "", [1066] = "", [1067] = "", [1056] = "", [1065] = "" },
	[1056] = { [1055] = "", [1057] = "", [1066] = "", [1068] = "", [1067] = "" },
	[1057] = { [1067] = "", [1069] = "", [1068] = "", [1058] = "", [1056] = "" },
	[1058] = { [1068] = "", [1069] = "", [1057] = "" },
	[1059] = { [1070] = "", [1048] = "", [1071] = "", [1049] = "", [1060] = "" },
	[1060] = { [1070] = "", [1050] = "", [1048] = "", [1071] = "", [1072] = "", [1049] = "", [1061] = "", [1059] = "" },
	[1061] = { [1071] = "", [1051] = "", [1060] = "", [1050] = "", [1073] = "", [1049] = "", [1062] = "", [1072] = "" },
	[1062] = { [1072] = "", [1052] = "", [1073] = "", [1050] = "", [1063] = "", [1051] = "", [1074] = "", [1061] = "" },
	[1063] = { [1073] = "", [1053] = "", [1064] = "", [1052] = "", [1075] = "", [1051] = "", [1074] = "", [1062] = "" },
	[1064] = { [1074] = "", [1076] = "", [1075] = "", [1052] = "", [1063] = "", [1053] = "", [1054] = "", [1065] = "" },
	[1065] = { [1055] = "", [1076] = "", [1064] = "", [1053] = "", [1066] = "", [1077] = "", [1054] = "", [1075] = "" },
	[1066] = { [1055] = "", [1076] = "", [1056] = "", [1067] = "", [1078] = "", [1077] = "", [1054] = "", [1065] = "" },
	[1067] = { [1055] = "", [1077] = "", [1079] = "", [1057] = "", [1066] = "", [1068] = "", [1056] = "", [1078] = "" },
	[1068] = { [1067] = "", [1058] = "", [1079] = "", [1057] = "", [1078] = "", [1069] = "", [1056] = "", [1080] = "" },
	[1069] = { [1079] = "", [1057] = "", [1068] = "", [1058] = "", [1080] = "" },
	[1070] = { [1081] = "", [1071] = "", [1082] = "", [1060] = "", [1059] = "" },
	[1071] = { [1070] = "", [1081] = "", [1060] = "", [1072] = "", [1061] = "", [1082] = "", [1083] = "", [1059] = "" },
	[1072] = { [1083] = "", [1082] = "", [1060] = "", [1071] = "", [1084] = "", [1062] = "", [1073] = "", [1061] = "" },
	[1073] = { [1083] = "", [1085] = "", [1084] = "", [1072] = "", [1063] = "", [1062] = "", [1074] = "", [1061] = "" },
	[1074] = { [1084] = "", [1085] = "", [1075] = "", [1073] = "", [1063] = "", [1062] = "", [1064] = "", [1086] = "" },
	[1075] = { [1085] = "", [1076] = "", [1064] = "", [1086] = "", [1063] = "", [1087] = "", [1074] = "", [1065] = "" },
	[1076] = { [1088] = "", [1087] = "", [1064] = "", [1086] = "", [1066] = "", [1077] = "", [1075] = "", [1065] = "" },
	[1077] = { [1087] = "", [1076] = "", [1078] = "", [1089] = "", [1066] = "", [1088] = "", [1067] = "", [1065] = "" },
	[1078] = { [1088] = "", [1068] = "", [1079] = "", [1089] = "", [1066] = "", [1077] = "", [1067] = "", [1090] = "" },
	[1079] = { [1067] = "", [1069] = "", [1091] = "", [1089] = "", [1078] = "", [1068] = "", [1090] = "", [1080] = "" },
	[1080] = { [1079] = "", [1090] = "", [1068] = "", [1069] = "", [1091] = "" },
	[1081] = { [1070] = "", [1071] = "", [1082] = "", [1093] = "", [1092] = "" },
	[1082] = { [1070] = "", [1092] = "", [1081] = "", [1071] = "", [1072] = "", [1094] = "", [1083] = "", [1093] = "" },
	[1083] = { [1093] = "", [1073] = "", [1094] = "", [1071] = "", [1072] = "", [1082] = "", [1084] = "", [1095] = "" },
	[1084] = { [1083] = "", [1085] = "", [1094] = "", [1072] = "", [1096] = "", [1073] = "", [1074] = "", [1095] = "" },
	[1085] = { [1084] = "", [1097] = "", [1075] = "", [1073] = "", [1096] = "", [1086] = "", [1074] = "", [1095] = "" },
	[1086] = { [1096] = "", [1085] = "", [1075] = "", [1076] = "", [1097] = "", [1098] = "", [1074] = "", [1087] = "" },
	[1087] = { [1097] = "", [1076] = "", [1075] = "", [1086] = "", [1098] = "", [1088] = "", [1077] = "", [1099] = "" },
	[1088] = { [1098] = "", [1076] = "", [1099] = "", [1089] = "", [1078] = "", [1077] = "", [1100] = "", [1087] = "" },
	[1089] = { [1099] = "", [1079] = "", [1101] = "", [1090] = "", [1078] = "", [1088] = "", [1100] = "", [1077] = "" },
	[1090] = { [1100] = "", [1101] = "", [1079] = "", [1089] = "", [1078] = "", [1091] = "", [1102] = "", [1080] = "" },
	[1091] = { [1079] = "", [1101] = "", [1102] = "", [1090] = "", [1080] = "" },
	[1092] = { [1081] = "", [1082] = "", [1093] = "" },
	[1093] = { [1083] = "", [1081] = "", [1094] = "", [1082] = "", [1092] = "" },
	[1094] = { [1083] = "", [1084] = "", [1082] = "", [1095] = "", [1093] = "" },
	[1095] = { [1083] = "", [1085] = "", [1094] = "", [1084] = "", [1096] = "" },
	[1096] = { [1085] = "", [1086] = "", [1084] = "", [1097] = "", [1095] = "" },
	[1097] = { [1087] = "", [1086] = "", [1096] = "", [1098] = "", [1085] = "" },
	[1098] = { [1087] = "", [1099] = "", [1086] = "", [1097] = "", [1088] = "", [1110] = "" },
	[1099] = { [1087] = "", [1110] = "", [1089] = "", [1098] = "", [1088] = "", [1100] = "", [1111] = "" },
	[1100] = { [1110] = "", [1101] = "", [1099] = "", [1089] = "", [1112] = "", [1088] = "", [1090] = "", [1111] = "" },
	[1101] = { [1102] = "", [1113] = "", [1111] = "", [1089] = "", [1112] = "", [1091] = "", [1090] = "", [1100] = "" },
	[1102] = { [1113] = "", [1101] = "", [1112] = "", [1091] = "", [1090] = "", [3433] = "" },
	[1110] = { [1100] = "", [1099] = "", [1122] = "", [1098] = "", [1121] = "", [3464] = "Jump", [1111] = "" },
	[1111] = { [1122] = "", [1101] = "", [1099] = "", [1123] = "", [1112] = "", [1121] = "", [1100] = "", [1110] = "" },
	[1112] = { [1122] = "", [1113] = "", [1101] = "", [1102] = "", [1123] = "", [1124] = "", [1100] = "", [1111] = "" },
	[1113] = { [3433] = "", [1101] = "", [3431] = "", [1112] = "", [1124] = "", [1102] = "", [1123] = "" },
	[1121] = { [1133] = "", [1110] = "", [1111] = "", [1122] = "", [3464] = "Jump", [1132] = "" },
	[1122] = { [1134] = "", [1111] = "", [1110] = "", [1112] = "", [1123] = "", [1121] = "", [1133] = "", [1132] = "" },
	[1123] = { [1134] = "", [1113] = "", [1111] = "", [1135] = "", [1112] = "", [1124] = "", [1122] = "", [1133] = "" },
	[1124] = { [1134] = "", [1113] = "", [1135] = "", [1123] = "", [3431] = "", [3433] = "", [1112] = "" },
	[1132] = { [1143] = "", [1133] = "", [3464] = "Jump", [1121] = "", [1122] = "", [1144] = "" },
	[1133] = { [1134] = "", [1143] = "", [1145] = "", [1144] = "", [1123] = "", [1121] = "", [1122] = "", [1132] = "" },
	[1134] = { [1144] = "", [1145] = "", [1133] = "", [1135] = "", [1123] = "", [1124] = "", [1122] = "", [1146] = "" },
	[1135] = { [1134] = "", [1145] = "", [3433] = "", [1123] = "", [1124] = "", [3431] = "", [1146] = "" },
	[1143] = { [1154] = "", [1153] = "", [1133] = "", [3464] = "Jump", [1155] = "", [1144] = "", [1132] = "" },
	[1144] = { [1134] = "", [1143] = "", [1133] = "", [1154] = "", [1156] = "", [1155] = "", [1145] = "", [1132] = "" },
	[1145] = { [1134] = "", [1155] = "", [1133] = "", [1157] = "", [1135] = "", [1156] = "", [1144] = "", [1146] = "" },
	[1146] = { [1134] = "", [1145] = "", [1135] = "", [1156] = "", [3431] = "", [1157] = "" },
	[1147] = { [1159] = "", [1158] = "", [1148] = "" },
	[1148] = { [1147] = "", [1149] = "", [1158] = "", [1160] = "", [1159] = "" },
	[1149] = { [1150] = "", [1159] = "", [1160] = "", [1148] = "", [1161] = "" },
	[1150] = { [1161] = "", [1162] = "", [1160] = "", [1151] = "", [1149] = "" },
	[1151] = { [1150] = "", [1163] = "", [1152] = "", [1161] = "", [1162] = "" },
	[1152] = { [1163] = "", [1162] = "", [1151] = "", [1164] = "", [1153] = "" },
	[1153] = { [1164] = "", [1165] = "", [1152] = "", [1163] = "", [1143] = "", [1154] = "" },
	[1154] = { [1164] = "", [1153] = "", [1165] = "", [1143] = "", [1155] = "", [1144] = "", [1166] = "" },
	[1155] = { [1154] = "", [1143] = "", [1145] = "", [1165] = "", [1167] = "", [1156] = "", [1144] = "", [1166] = "" },
	[1156] = { [1167] = "", [1166] = "", [1145] = "", [1157] = "", [1168] = "", [1155] = "", [1144] = "", [1146] = "" },
	[1157] = { [1167] = "", [1145] = "", [1168] = "", [1156] = "", [3431] = "", [1146] = "" },
	[1158] = { [1169] = "", [1159] = "", [1170] = "", [1148] = "", [1147] = "" },
	[1159] = { [1169] = "", [1147] = "", [1149] = "", [1158] = "", [1160] = "", [1148] = "", [1171] = "", [1170] = "" },
	[1160] = { [1150] = "", [1159] = "", [1172] = "", [1170] = "", [1161] = "", [1148] = "", [1149] = "", [1171] = "" },
	[1161] = { [1171] = "", [1150] = "", [1172] = "", [1173] = "", [1160] = "", [1151] = "", [1149] = "", [1162] = "" },
	[1162] = { [1174] = "", [1161] = "", [1163] = "", [1152] = "", [1172] = "", [1151] = "", [1173] = "", [1150] = "" },
	[1163] = { [1174] = "", [1162] = "", [1175] = "", [1152] = "", [1173] = "", [1151] = "", [1153] = "", [1164] = "" },
	[1164] = { [1154] = "", [1153] = "", [1163] = "", [1152] = "", [1176] = "", [1174] = "", [1165] = "", [1175] = "" },
	[1165] = { [1154] = "", [1164] = "", [1175] = "", [1177] = "", [1176] = "", [1155] = "", [1153] = "", [1166] = "" },
	[1166] = { [1154] = "", [1178] = "", [1165] = "", [1156] = "", [1176] = "", [1155] = "", [1167] = "", [1177] = "" },
	[1167] = { [1177] = "", [1179] = "", [1178] = "", [1168] = "", [1157] = "", [1155] = "", [1156] = "", [1166] = "" },
	[1168] = { [1167] = "", [1179] = "", [1178] = "", [1157] = "", [1156] = "" },
	[1169] = { [1159] = "", [1158] = "", [1181] = "", [1170] = "", [1180] = "" },
	[1170] = { [1169] = "", [1159] = "", [1180] = "", [1158] = "", [1181] = "", [1160] = "", [1171] = "", [1182] = "" },
	[1171] = { [1181] = "", [1159] = "", [1172] = "", [1170] = "", [1160] = "", [1161] = "", [1183] = "", [1182] = "" },
	[1172] = { [1182] = "", [1161] = "", [1184] = "", [1162] = "", [1160] = "", [1173] = "", [1171] = "", [1183] = "" },
	[1173] = { [1174] = "", [1162] = "", [1172] = "", [1161] = "", [1163] = "", [1185] = "", [1184] = "", [1183] = "" },
	[1174] = { [1185] = "", [1173] = "", [1163] = "", [1184] = "", [1164] = "", [1175] = "", [1186] = "", [1162] = "" },
	[1175] = { [1174] = "", [1164] = "", [1163] = "", [1185] = "", [1176] = "", [1165] = "", [1186] = "", [1187] = "" },
	[1176] = { [1187] = "", [1164] = "", [1175] = "", [1188] = "", [1166] = "", [1165] = "", [1186] = "", [1177] = "" },
	[1177] = { [1167] = "", [1187] = "", [1165] = "", [1188] = "", [1176] = "", [1189] = "", [1178] = "", [1166] = "" },
	[1178] = { [1167] = "", [1179] = "", [1189] = "", [1168] = "", [1188] = "", [1177] = "", [1190] = "", [1166] = "" },
	[1179] = { [1167] = "", [1178] = "", [1168] = "", [1190] = "", [1189] = "" },
	[1180] = { [1169] = "", [1192] = "", [1170] = "", [1181] = "", [1191] = "" },
	[1181] = { [1169] = "", [1192] = "", [1191] = "", [1170] = "", [1193] = "", [1182] = "", [1171] = "", [1180] = "" },
	[1182] = { [1192] = "", [1194] = "", [1172] = "", [1170] = "", [1193] = "", [1181] = "", [1171] = "", [1183] = "" },
	[1183] = { [1195] = "", [1194] = "", [1172] = "", [1173] = "", [1193] = "", [1184] = "", [1171] = "", [1182] = "" },
	[1184] = { [1185] = "", [1173] = "", [1172] = "", [1194] = "", [1174] = "", [1196] = "", [1195] = "", [1183] = "" },
	[1185] = { [1196] = "", [1173] = "", [1184] = "", [1195] = "", [1197] = "", [1175] = "", [1186] = "", [1174] = "" },
	[1186] = { [1185] = "", [1196] = "", [1175] = "", [1176] = "", [1197] = "", [1198] = "", [1187] = "", [1174] = "" },
	[1187] = { [1197] = "", [1199] = "", [1175] = "", [1188] = "", [1176] = "", [1198] = "", [1186] = "", [1177] = "" },
	[1188] = { [1198] = "", [1199] = "", [1187] = "", [1178] = "", [1176] = "", [1200] = "", [1189] = "", [1177] = "" },
	[1189] = { [1199] = "", [1179] = "", [1178] = "", [1188] = "", [1201] = "", [1200] = "", [1190] = "", [1177] = "" },
	[1190] = { [1179] = "", [1189] = "", [1201] = "", [1200] = "", [1178] = "" },
	[1191] = { [1181] = "", [1192] = "", [1180] = "" },
	[1192] = { [1191] = "", [1193] = "", [1182] = "", [1181] = "", [1180] = "" },
	[1193] = { [1194] = "", [1181] = "", [1183] = "", [1192] = "", [1182] = "" },
	[1194] = { [1195] = "", [1184] = "", [1193] = "", [1183] = "", [1182] = "" },
	[1195] = { [1196] = "", [1194] = "", [1184] = "", [1185] = "", [1183] = "" },
	[1196] = { [1185] = "", [1195] = "", [1184] = "", [1197] = "", [1186] = "" },
	[1197] = { [1196] = "", [1198] = "", [1187] = "", [1186] = "", [1185] = "" },
	[1198] = { [1199] = "", [1187] = "", [1188] = "", [1197] = "", [1186] = "" },
	[1199] = { [1187] = "", [1188] = "", [1200] = "", [1189] = "", [1198] = "" },
	[1200] = { [1199] = "", [1189] = "", [1188] = "", [1201] = "", [1190] = "" },
	[1201] = { [3435] = "", [1200] = "", [1190] = "", [1189] = "" },
	[1202] = { [1214] = "", [1203] = "", [1213] = "" },
	[1203] = { [1204] = "", [1214] = "", [1213] = "", [1202] = "", [1215] = "" },
	[1204] = { [1205] = "", [1216] = "", [1214] = "", [1203] = "", [1215] = "" },
	[1205] = { [1217] = "", [1216] = "", [1206] = "", [1204] = "", [1215] = "" },
	[1206] = { [1218] = "", [1217] = "", [1205] = "", [1216] = "", [1207] = "" },
	[1207] = { [1218] = "", [1219] = "", [1217] = "", [1206] = "", [1208] = "" },
	[1208] = { [1220] = "", [1219] = "", [1209] = "", [2717] = "", [1218] = "", [2716] = "", [1207] = "" },
	[1209] = { [1220] = "", [1221] = "", [2718] = "", [1210] = "", [2717] = "", [2716] = "", [1208] = "", [1219] = "" },
	[1210] = { [1220] = "", [1221] = "", [1209] = "", [1211] = "", [2718] = "", [2717] = "", [1222] = "" },
	[1211] = { [1223] = "", [1221] = "", [1210] = "", [1222] = "" },
	[1213] = { [1225] = "", [1224] = "", [1214] = "", [1203] = "", [1202] = "" },
	[1214] = { [1225] = "", [1224] = "", [1204] = "", [1226] = "", [1203] = "", [1213] = "", [1202] = "", [1215] = "" },
	[1215] = { [1225] = "", [1205] = "", [1204] = "", [1214] = "", [1203] = "", [1216] = "", [1227] = "", [1226] = "" },
	[1216] = { [1226] = "", [1204] = "", [1205] = "", [1228] = "", [1217] = "", [1206] = "", [1227] = "", [1215] = "" },
	[1217] = { [1218] = "", [1227] = "", [1205] = "", [1216] = "", [1206] = "", [1207] = "", [1228] = "" },
	[1218] = { [1219] = "", [1217] = "", [1208] = "", [1206] = "", [1207] = "", [1228] = "" },
	[1219] = { [1218] = "", [1209] = "", [1208] = "", [1220] = "", [1207] = "", [1231] = "" },
	[1220] = { [1232] = "", [1219] = "", [1209] = "", [1210] = "", [1221] = "", [1208] = "", [1231] = "" },
	[1221] = { [1220] = "", [1231] = "", [1209] = "", [1210] = "", [1233] = "", [1211] = "", [1232] = "", [1222] = "" },
	[1222] = { [1232] = "", [1221] = "", [1211] = "", [1210] = "", [1233] = "", [1234] = "", [1223] = "" },
	[1223] = { [1211] = "", [1233] = "", [1234] = "", [1222] = "" },
	[1224] = { [1225] = "", [1236] = "", [1214] = "", [1213] = "", [1235] = "" },
	[1225] = { [1235] = "", [1224] = "", [1214] = "", [1215] = "", [1237] = "", [1213] = "", [1236] = "", [1226] = "" },
	[1226] = { [1225] = "", [1236] = "", [1214] = "", [1238] = "", [1216] = "", [1237] = "", [1227] = "", [1215] = "" },
	[1227] = { [1238] = "", [1228] = "", [1217] = "", [1226] = "", [1216] = "", [1237] = "", [1239] = "", [1215] = "" },
	[1228] = { [1218] = "", [1238] = "", [1217] = "", [1240] = "", [1216] = "", [1227] = "", [1239] = "" },
	[1231] = { [1220] = "", [1219] = "", [1232] = "", [1221] = "", [1241] = "", [1243] = "", [1242] = "" },
	[1232] = { [1220] = "", [1221] = "", [1242] = "", [1222] = "", [1243] = "", [1244] = "", [1233] = "", [1231] = "" },
	[1233] = { [1243] = "", [1221] = "", [1232] = "", [1223] = "", [1245] = "", [1244] = "", [1234] = "", [1222] = "" },
	[1234] = { [869] = "", [1223] = "", [1245] = "", [1244] = "", [1233] = "", [1222] = "" },
	[1235] = { [1225] = "", [1236] = "", [1246] = "", [1224] = "", [1247] = "" },
	[1236] = { [1225] = "", [1247] = "", [1224] = "", [1226] = "", [1246] = "", [1237] = "", [1248] = "", [1235] = "" },
	[1237] = { [1225] = "", [1236] = "", [1249] = "", [1247] = "", [1227] = "", [1238] = "", [1248] = "", [1226] = "" },
	[1238] = { [1248] = "", [1228] = "", [1249] = "", [1239] = "", [1250] = "", [1237] = "", [1227] = "", [1226] = "" },
	[1239] = { [1238] = "", [1249] = "", [1240] = "", [1250] = "", [1251] = "", [1227] = "", [1228] = "" },
	[1240] = { [1251] = "", [1250] = "", [1252] = "", [1241] = "", [1239] = "", [1228] = "" },
	[1241] = { [1253] = "", [1251] = "", [1240] = "", [1252] = "", [1242] = "", [1231] = "" },
	[1242] = { [1253] = "", [1252] = "", [1232] = "", [1243] = "", [1241] = "", [1254] = "", [1231] = "" },
	[1243] = { [1253] = "", [1233] = "", [1232] = "", [1255] = "", [1242] = "", [1244] = "", [1254] = "", [1231] = "" },
	[1244] = { [1256] = "", [1245] = "", [1232] = "", [1234] = "", [1243] = "", [1255] = "", [1254] = "", [1233] = "" },
	[1245] = { [1256] = "", [873] = "", [869] = "", [1233] = "", [1244] = "", [1255] = "", [1234] = "" },
	[1246] = { [1257] = "", [1247] = "", [1236] = "", [1258] = "", [1235] = "" },
	[1247] = { [1257] = "", [1236] = "", [1237] = "", [1259] = "", [1246] = "", [1258] = "", [1248] = "", [1235] = "" },
	[1248] = { [1238] = "", [1247] = "", [1249] = "", [1258] = "", [1236] = "", [1237] = "", [1260] = "", [1259] = "" },
	[1249] = { [1238] = "", [1248] = "", [1239] = "", [1261] = "", [1250] = "", [1237] = "", [1260] = "", [1259] = "" },
	[1250] = { [1238] = "", [1260] = "", [1249] = "", [1240] = "", [1251] = "", [1261] = "", [1239] = "", [1262] = "" },
	[1251] = { [1261] = "", [1252] = "", [1240] = "", [1263] = "", [1250] = "", [1241] = "", [1239] = "", [1262] = "" },
	[1252] = { [1251] = "", [1253] = "", [1240] = "", [1242] = "", [1263] = "", [1241] = "", [1264] = "", [1262] = "" },
	[1253] = { [1263] = "", [1243] = "", [1265] = "", [1242] = "", [1252] = "", [1264] = "", [1254] = "", [1241] = "" },
	[1254] = { [1253] = "", [1264] = "", [1244] = "", [1265] = "", [1242] = "", [1255] = "", [1243] = "", [1266] = "" },
	[1255] = { [1256] = "", [1265] = "", [1245] = "", [1267] = "", [1243] = "", [1244] = "", [1254] = "", [1266] = "" },
	[1256] = { [873] = "", [877] = "", [869] = "", [1267] = "", [1245] = "", [1255] = "", [1244] = "", [1266] = "" },
	[1257] = { [1247] = "", [1246] = "", [1258] = "", [1269] = "", [1268] = "" },
	[1258] = { [1247] = "", [1257] = "", [1248] = "", [1270] = "", [1246] = "", [1268] = "", [1269] = "", [1259] = "" },
	[1259] = { [1271] = "", [1247] = "", [1249] = "", [1270] = "", [1269] = "", [1258] = "", [1248] = "", [1260] = "" },
	[1260] = { [1271] = "", [1272] = "", [1249] = "", [1270] = "", [1250] = "", [1261] = "", [1248] = "", [1259] = "" },
	[1261] = { [1272] = "", [1271] = "", [1249] = "", [1251] = "", [1250] = "", [1273] = "", [1260] = "", [1262] = "" },
	[1262] = { [1251] = "", [1272] = "", [1252] = "", [1263] = "", [1250] = "", [1261] = "", [1274] = "", [1273] = "" },
	[1263] = { [1251] = "", [1273] = "", [1253] = "", [1275] = "", [1252] = "", [1264] = "", [1274] = "", [1262] = "" },
	[1264] = { [1253] = "", [1274] = "", [1265] = "", [1276] = "", [1252] = "", [1275] = "", [1254] = "", [1263] = "" },
	[1265] = { [1253] = "", [1277] = "", [1275] = "", [1255] = "", [1276] = "", [1264] = "", [1254] = "", [1266] = "" },
	[1266] = { [1256] = "", [1277] = "", [1276] = "", [1267] = "", [1265] = "", [1255] = "", [1254] = "", [1278] = "" },
	[1267] = { [1256] = "", [1277] = "", [873] = "", [877] = "", [1278] = "", [1255] = "", [881] = "", [1266] = "" },
	[1268] = { [1257] = "", [1280] = "", [1258] = "", [1269] = "", [1279] = "" },
	[1269] = { [1279] = "", [1257] = "", [1259] = "", [1270] = "", [1280] = "", [1258] = "", [1268] = "", [1281] = "" },
	[1270] = { [1271] = "", [1281] = "", [1260] = "", [1282] = "", [1280] = "", [1258] = "", [1269] = "", [1259] = "" },
	[1271] = { [1272] = "", [1281] = "", [1261] = "", [1270] = "", [1283] = "", [1282] = "", [1260] = "", [1259] = "" },
	[1272] = { [1271] = "", [1282] = "", [1262] = "", [1284] = "", [1260] = "", [1261] = "", [1283] = "", [1273] = "" },
	[1273] = { [1272] = "", [1285] = "", [1283] = "", [1284] = "", [1263] = "", [1261] = "", [1274] = "", [1262] = "" },
	[1274] = { [1286] = "", [1285] = "", [1264] = "", [1284] = "", [1263] = "", [1275] = "", [1273] = "", [1262] = "" },
	[1275] = { [1286] = "", [1285] = "", [1265] = "", [1287] = "", [1263] = "", [1264] = "", [1274] = "", [1276] = "" },
	[1276] = { [1286] = "", [1277] = "", [1264] = "", [1288] = "", [1265] = "", [1275] = "", [1287] = "", [1266] = "" },
	[1277] = { [1287] = "", [1289] = "", [1278] = "", [1267] = "", [1276] = "", [1265] = "", [1288] = "", [1266] = "" },
	[1278] = { [885] = "", [1277] = "", [881] = "", [1267] = "", [877] = "", [1289] = "", [1288] = "", [1266] = "" },
	[1279] = { [1291] = "", [1290] = "", [1280] = "", [1268] = "", [1269] = "" },
	[1280] = { [1291] = "", [1290] = "", [1292] = "", [1270] = "", [1281] = "", [1268] = "", [1269] = "", [1279] = "" },
	[1281] = { [1292] = "", [1291] = "", [1271] = "", [1270] = "", [1280] = "", [1282] = "", [1269] = "" },
	[1282] = { [1272] = "", [1270] = "", [1294] = "", [1271] = "", [1283] = "", [1281] = "" },
	[1283] = { [1271] = "", [1273] = "", [1284] = "", [1272] = "", [1282] = "", [1294] = "", [1295] = "" },
	[1284] = { [1272] = "", [1285] = "", [1294] = "", [1274] = "", [1296] = "", [1295] = "", [1283] = "", [1273] = "" },
	[1285] = { [1296] = "", [1295] = "", [1286] = "", [1284] = "", [1297] = "", [1275] = "", [1274] = "", [1273] = "" },
	[1286] = { [1298] = "", [1285] = "", [1296] = "", [1297] = "", [1276] = "", [1275] = "", [1274] = "", [1287] = "" },
	[1287] = { [1286] = "", [1277] = "", [1299] = "", [1297] = "", [1276] = "", [1275] = "", [1288] = "", [1298] = "" },
	[1288] = { [1298] = "", [1277] = "", [1278] = "", [1300] = "", [1276] = "", [1299] = "", [1287] = "", [1289] = "" },
	[1289] = { [889] = "", [1277] = "", [1288] = "", [881] = "", [1278] = "", [1299] = "", [1300] = "", [885] = "" },
	[1290] = { [1291] = "", [1302] = "", [1280] = "", [1301] = "", [1279] = "" },
	[1291] = { [1292] = "", [1302] = "", [1301] = "", [1290] = "", [1280] = "", [1281] = "", [1303] = "", [1279] = "" },
	[1292] = { [1291] = "", [1302] = "", [1304] = "", [1280] = "", [1303] = "", [1281] = "" },
	[1294] = { [1304] = "", [1306] = "", [1284] = "", [1283] = "", [1282] = "", [1305] = "", [1295] = "" },
	[1295] = { [1306] = "", [1285] = "", [1305] = "", [1284] = "", [1307] = "", [1296] = "", [1283] = "", [1294] = "" },
	[1296] = { [1307] = "", [1285] = "", [1306] = "", [1284] = "", [1286] = "", [1308] = "", [1297] = "", [1295] = "" },
	[1297] = { [1296] = "", [1308] = "", [1307] = "", [1286] = "", [1309] = "", [1298] = "", [1287] = "", [1285] = "" },
	[1298] = { [1286] = "", [1309] = "", [1310] = "", [1297] = "", [1308] = "", [1299] = "", [1287] = "", [1288] = "" },
	[1299] = { [1298] = "", [1289] = "", [1310] = "", [1309] = "", [1311] = "", [1300] = "", [1287] = "", [1288] = "" },
	[1300] = { [893] = "", [1289] = "", [1310] = "", [889] = "", [1311] = "", [1299] = "", [1288] = "", [885] = "" },
	[1301] = { [1291] = "", [1302] = "", [1313] = "", [1290] = "", [1312] = "" },
	[1302] = { [1291] = "", [1301] = "", [1313] = "", [1290] = "", [1314] = "", [1292] = "", [1303] = "", [1312] = "" },
	[1303] = { [1291] = "", [1302] = "", [1313] = "", [1315] = "", [1292] = "", [1314] = "", [1304] = "" },
	[1304] = { [1292] = "", [1314] = "", [1294] = "", [1315] = "", [1305] = "", [1303] = "", [1316] = "" },
	[1305] = { [1306] = "", [1317] = "", [1295] = "", [1315] = "", [1316] = "", [1294] = "", [1304] = "" },
	[1306] = { [1307] = "", [1316] = "", [1317] = "", [1296] = "", [1318] = "", [1305] = "", [1294] = "", [1295] = "" },
	[1307] = { [1306] = "", [1308] = "", [1317] = "", [1297] = "", [1318] = "", [1296] = "", [1319] = "", [1295] = "" },
	[1308] = { [1307] = "", [1309] = "", [1298] = "", [1297] = "", [1318] = "", [1320] = "", [1319] = "", [1296] = "" },
	[1309] = { [1298] = "", [1320] = "", [1310] = "", [1297] = "", [1299] = "", [1321] = "", [1319] = "", [1308] = "" },
	[1310] = { [1298] = "", [1309] = "", [1320] = "", [1300] = "", [1322] = "", [1321] = "", [1311] = "", [1299] = "" },
	[1311] = { [1321] = "", [893] = "", [1310] = "", [1322] = "", [897] = "", [1299] = "", [1300] = "", [889] = "" },
	[1312] = { [1301] = "", [1313] = "", [1302] = "" },
	[1313] = { [1301] = "", [1303] = "", [1302] = "", [1314] = "", [1312] = "" },
	[1314] = { [1302] = "", [1313] = "", [1315] = "", [1303] = "", [1304] = "" },
	[1315] = { [1305] = "", [1316] = "", [1314] = "", [1303] = "", [1304] = "" },
	[1316] = { [1306] = "", [1317] = "", [1315] = "", [1305] = "", [1304] = "" },
	[1317] = { [1306] = "", [1318] = "", [1307] = "", [1305] = "", [1316] = "" },
	[1318] = { [1306] = "", [1308] = "", [1317] = "", [1319] = "", [1307] = "" },
	[1319] = { [1307] = "", [1320] = "", [2179] = "", [1308] = "", [1318] = "", [2180] = "", [1309] = "", [2820] = "" },
	[1320] = { [2181] = "", [1309] = "", [1310] = "", [2180] = "", [2179] = "", [1321] = "", [1319] = "", [1308] = "" },
	[1321] = { [2182] = "", [1320] = "", [1310] = "", [1311] = "", [2180] = "", [2181] = "", [1322] = "", [1309] = "" },
	[1322] = { [2182] = "", [893] = "", [1310] = "", [2181] = "", [897] = "", [1321] = "", [1311] = "", [901] = "" },
	[1323] = { [1335] = "", [1334] = "", [3608] = "", [3609] = "", [3607] = "", [1324] = "" },
	[1324] = { [1335] = "", [1336] = "", [1334] = "", [1323] = "", [1325] = "" },
	[1325] = { [1324] = "", [1336] = "", [1326] = "", [1335] = "", [1337] = "" },
	[1326] = { [1336] = "", [1327] = "", [1338] = "", [1325] = "", [1337] = "" },
	[1327] = { [1339] = "", [1328] = "", [1326] = "", [1338] = "", [1337] = "" },
	[1328] = { [1329] = "", [1327] = "", [1339] = "", [1338] = "", [1340] = "" },
	[1329] = { [1339] = "", [1328] = "", [1340] = "", [1330] = "", [1341] = "" },
	[1330] = { [1331] = "", [1340] = "", [1329] = "", [1342] = "", [1341] = "" },
	[1331] = { [1330] = "", [1341] = "", [1343] = "", [1332] = "", [1342] = "" },
	[1332] = { [1331] = "", [1333] = "", [1343] = "", [1344] = "", [1342] = "" },
	[1333] = { [1343] = "", [1344] = "", [1332] = "" },
	[1334] = {
		[3608] = "",
		[1345] = "",
		[1323] = "",
		[3609] = "",
		[1346] = "",
		[1335] = "",
		[3611] = "",
		[1324] = "",
		[3610] = "",
	},
	[1335] = { [1324] = "", [1336] = "", [1334] = "", [1345] = "", [1323] = "", [1325] = "", [1346] = "", [1347] = "" },
	[1336] = { [1335] = "", [1346] = "", [1347] = "", [1348] = "", [1326] = "", [1324] = "", [1325] = "", [1337] = "" },
	[1337] = { [1347] = "", [1336] = "", [1349] = "", [1327] = "", [1326] = "", [1338] = "", [1325] = "", [1348] = "" },
	[1338] = { [1339] = "", [1328] = "", [1350] = "", [1327] = "", [1326] = "", [1348] = "", [1349] = "", [1337] = "" },
	[1339] = { [1329] = "", [1328] = "", [1350] = "", [1327] = "", [1349] = "", [1351] = "", [1338] = "", [1340] = "" },
	[1340] = { [1339] = "", [1328] = "", [1350] = "", [1330] = "", [1352] = "", [1329] = "", [1351] = "", [1341] = "" },
	[1341] = { [1329] = "", [1340] = "", [1331] = "", [1330] = "", [1352] = "", [1353] = "", [1351] = "", [1342] = "" },
	[1342] = { [1331] = "", [1352] = "", [1332] = "", [1330] = "", [1353] = "", [1343] = "", [1354] = "", [1341] = "" },
	[1343] = { [1354] = "", [1355] = "", [1333] = "", [1332] = "", [1353] = "", [1344] = "", [1331] = "", [1342] = "" },
	[1344] = { [1354] = "", [1332] = "", [1343] = "", [1333] = "", [1355] = "" },
	[1345] = {
		[3612] = "",
		[1357] = "",
		[1356] = "",
		[1442] = "Jump1",
		[1346] = "",
		[1335] = "",
		[3611] = "",
		[1334] = "",
		[3610] = "",
	},
	[1346] = { [1335] = "", [1357] = "", [1334] = "", [1356] = "", [1336] = "", [1358] = "", [1347] = "", [1345] = "" },
	[1347] = { [1335] = "", [1336] = "", [1359] = "", [1357] = "", [1337] = "", [1346] = "", [1358] = "", [1348] = "" },
	[1348] = { [1360] = "", [1336] = "", [1359] = "", [1358] = "", [1338] = "", [1349] = "", [1347] = "", [1337] = "" },
	[1349] = { [1360] = "", [1359] = "", [1350] = "", [1339] = "", [1361] = "", [1348] = "", [1338] = "", [1337] = "" },
	[1350] = { [1339] = "", [1362] = "", [1360] = "", [1340] = "", [1361] = "", [1351] = "", [1349] = "", [1338] = "" },
	[1351] = { [1339] = "", [1362] = "", [1350] = "", [1340] = "", [1352] = "", [1361] = "", [1341] = "", [1363] = "" },
	[1352] = { [1364] = "", [1362] = "", [1342] = "", [1340] = "", [1353] = "", [1363] = "", [1351] = "", [1341] = "" },
	[1353] = { [1364] = "", [1363] = "", [1354] = "", [1365] = "", [1352] = "", [1343] = "", [1342] = "", [1341] = "" },
	[1354] = { [1364] = "", [1366] = "", [1344] = "", [1365] = "", [1353] = "", [1343] = "", [1355] = "", [1342] = "" },
	[1355] = { [1354] = "", [1366] = "", [1344] = "", [1343] = "", [1365] = "" },
	[1356] = {
		[3612] = "",
		[1357] = "",
		[1368] = "",
		[1346] = "",
		[3613] = "",
		[3611] = "",
		[3614] = "",
		[1450] = "Jump1",
		[1367] = "",
		[1345] = "",
	},
	[1357] = { [1367] = "", [1345] = "", [1356] = "", [1347] = "", [1369] = "", [1368] = "", [1346] = "", [1358] = "" },
	[1358] = { [1370] = "", [1357] = "", [1359] = "", [1347] = "", [1369] = "", [1368] = "", [1346] = "", [1348] = "" },
	[1359] = { [1360] = "", [1369] = "", [1371] = "", [1349] = "", [1370] = "", [1358] = "", [1347] = "", [1348] = "" },
	[1360] = { [1370] = "", [1350] = "", [1359] = "", [1372] = "", [1361] = "", [1371] = "", [1349] = "", [1348] = "" },
	[1361] = { [1360] = "", [1362] = "", [1350] = "", [1371] = "", [1351] = "", [1373] = "", [1349] = "", [1372] = "" },
	[1362] = { [1374] = "", [1372] = "", [1350] = "", [1352] = "", [1361] = "", [1373] = "", [1351] = "", [1363] = "" },
	[1363] = { [1374] = "", [1362] = "", [1373] = "", [1375] = "", [1352] = "", [1353] = "", [1351] = "", [1364] = "" },
	[1364] = { [1354] = "", [1374] = "", [1376] = "", [1375] = "", [1352] = "", [1365] = "", [1353] = "", [1363] = "" },
	[1365] = { [1364] = "", [1366] = "", [1355] = "", [1375] = "", [1353] = "", [1377] = "", [1354] = "", [1376] = "" },
	[1366] = { [1354] = "", [1365] = "", [1377] = "", [1376] = "", [1355] = "" },
	[1367] = {
		[3612] = "",
		[1357] = "",
		[1356] = "",
		[1368] = "",
		[3613] = "",
		[1379] = "",
		[3614] = "",
		[1450] = "Jump1",
		[1458] = "Jump1",
		[3615] = "",
		[1378] = "",
	},
	[1368] = { [1367] = "", [1379] = "", [1356] = "", [1378] = "", [1369] = "", [1380] = "", [1358] = "", [1357] = "" },
	[1369] = { [1379] = "", [1357] = "", [1380] = "", [1359] = "", [1370] = "", [1368] = "", [1358] = "", [1381] = "" },
	[1370] = { [1360] = "", [1382] = "", [1359] = "", [1380] = "", [1381] = "", [1371] = "", [1358] = "", [1369] = "" },
	[1371] = { [1360] = "", [1382] = "", [1359] = "", [1381] = "", [1370] = "", [1361] = "", [1383] = "", [1372] = "" },
	[1372] = { [1360] = "", [1362] = "", [1371] = "", [1382] = "", [1383] = "", [1384] = "", [1373] = "", [1361] = "" },
	[1373] = { [1374] = "", [1362] = "", [1385] = "", [1383] = "", [1384] = "", [1363] = "", [1361] = "", [1372] = "" },
	[1374] = { [1364] = "", [1362] = "", [1385] = "", [1375] = "", [1384] = "", [1386] = "", [1373] = "", [1363] = "" },
	[1375] = { [1374] = "", [1365] = "", [1385] = "", [1387] = "", [1376] = "", [1386] = "", [1364] = "", [1363] = "" },
	[1376] = { [1364] = "", [1366] = "", [1375] = "", [1365] = "", [1377] = "", [1386] = "", [1387] = "", [1388] = "" },
	[1377] = { [1366] = "", [1365] = "", [1387] = "", [1388] = "", [1376] = "" },
	[1378] = {
		[3615] = "",
		[1389] = "",
		[1368] = "",
		[1390] = "",
		[3616] = "",
		[1379] = "",
		[3614] = "",
		[1458] = "Jump1",
		[1466] = "Jump1",
		[3617] = "",
		[1367] = "",
	},
	[1379] = { [1367] = "", [1389] = "", [1378] = "", [1380] = "", [1369] = "", [1368] = "", [1390] = "", [1391] = "" },
	[1380] = { [1381] = "", [1379] = "", [1370] = "", [1392] = "", [1369] = "", [1368] = "", [1390] = "", [1391] = "" },
	[1381] = { [1370] = "", [1392] = "", [1380] = "", [1371] = "", [1369] = "", [1393] = "", [1382] = "", [1391] = "" },
	[1382] = { [1393] = "", [1392] = "", [1371] = "", [1394] = "", [1381] = "", [1383] = "", [1370] = "", [1372] = "" },
	[1383] = { [1393] = "", [1382] = "", [1371] = "", [1384] = "", [1394] = "", [1395] = "", [1373] = "", [1372] = "" },
	[1384] = { [1374] = "", [1394] = "", [1395] = "", [1396] = "", [1383] = "", [1385] = "", [1373] = "", [1372] = "" },
	[1385] = { [1374] = "", [1397] = "", [1395] = "", [1375] = "", [1384] = "", [1386] = "", [1373] = "", [1396] = "" },
	[1386] = { [1374] = "", [1387] = "", [1385] = "", [1375] = "", [1396] = "", [1398] = "", [1397] = "", [1376] = "" },
	[1387] = { [1397] = "", [1388] = "", [1399] = "", [1375] = "", [1377] = "", [1386] = "", [1398] = "", [1376] = "" },
	[1388] = { [1387] = "", [1377] = "", [1399] = "", [1398] = "", [1376] = "" },
	[1389] = {
		[1401] = "",
		[1378] = "",
		[3618] = "",
		[1390] = "",
		[3616] = "",
		[1379] = "",
		[3617] = "",
		[1466] = "Jump1",
		[1474] = "Jump1",
		[1400] = "",
		[3615] = "",
	},
	[1390] = {
		[1401] = "",
		[1389] = "",
		[1402] = "",
		[1400] = "",
		[1379] = "",
		[3551] = "",
		[1378] = "",
		[1380] = "",
		[1391] = "",
	},
	[1391] = {
		[1401] = "",
		[1402] = "",
		[1390] = "",
		[1392] = "",
		[3551] = "",
		[1403] = "",
		[1381] = "",
		[1380] = "",
		[1379] = "",
		[3550] = "",
	},
	[1392] = {
		[1382] = "",
		[1393] = "",
		[3549] = "",
		[3551] = "",
		[3550] = "",
		[1402] = "",
		[1403] = "",
		[1381] = "",
		[1404] = "",
		[1380] = "",
		[1391] = "",
	},
	[1393] = {
		[1382] = "",
		[3547] = "",
		[3548] = "",
		[3549] = "",
		[3551] = "",
		[3550] = "",
		[1392] = "",
		[1383] = "",
		[1403] = "",
		[1394] = "",
		[1404] = "",
		[1381] = "",
		[1405] = "",
	},
	[1394] = {
		[1406] = "",
		[1382] = "",
		[1395] = "",
		[3546] = "",
		[3549] = "",
		[3547] = "",
		[3548] = "",
		[1393] = "",
		[1383] = "",
		[1404] = "",
		[1384] = "",
		[1405] = "",
	},
	[1395] = {
		[1406] = "",
		[3547] = "",
		[1385] = "",
		[3546] = "",
		[1407] = "",
		[3548] = "",
		[3545] = "",
		[1394] = "",
		[1384] = "",
		[1383] = "",
		[1396] = "",
		[1405] = "",
	},
	[1396] = {
		[1406] = "",
		[3547] = "",
		[1385] = "",
		[3544] = "",
		[1386] = "",
		[1407] = "",
		[3545] = "",
		[3546] = "",
		[1384] = "",
		[1395] = "",
		[1397] = "",
		[1408] = "",
	},
	[1397] = {
		[1385] = "",
		[1387] = "",
		[3544] = "",
		[1386] = "",
		[3543] = "",
		[1407] = "",
		[3542] = "",
		[1396] = "",
		[1409] = "",
		[1398] = "",
		[1408] = "",
	},
	[1398] = {
		[1410] = "",
		[1387] = "",
		[1386] = "",
		[1388] = "",
		[3542] = "",
		[3541] = "",
		[1408] = "",
		[1409] = "",
		[1397] = "",
		[1399] = "",
	},
	[1399] = { [1410] = "", [1387] = "", [1409] = "", [1398] = "", [1388] = "" },
	[1400] = {
		[3533] = "",
		[1389] = "",
		[3535] = "",
		[3534] = "",
		[1390] = "",
		[2152] = "",
		[2153] = "",
		[3617] = "",
		[2158] = "",
		[1401] = "",
		[3618] = "",
	},
	[1401] = {
		[3533] = "",
		[1389] = "",
		[1402] = "",
		[3535] = "",
		[3534] = "",
		[3536] = "",
		[1390] = "",
		[2152] = "",
		[1400] = "",
		[2153] = "",
		[1391] = "",
	},
	[1402] = {
		[1401] = "",
		[3536] = "",
		[1390] = "",
		[3563] = "",
		[1392] = "",
		[2153] = "",
		[1403] = "",
		[3537] = "",
		[3531] = "",
		[1391] = "",
	},
	[1403] = {
		[1393] = "",
		[3561] = "",
		[3524] = "",
		[3563] = "",
		[1392] = "",
		[3562] = "",
		[1404] = "",
		[1402] = "",
		[1391] = "",
	},
	[1404] = { [3561] = "", [1392] = "", [1393] = "", [1403] = "", [1394] = "", [3562] = "", [3560] = "", [1405] = "" },
	[1405] = { [1406] = "", [3561] = "", [1393] = "", [3560] = "", [1394] = "", [1404] = "", [1395] = "", [3559] = "" },
	[1406] = { [1407] = "", [3559] = "", [1395] = "", [3560] = "", [1394] = "", [3558] = "", [1396] = "", [1405] = "" },
	[1407] = { [1406] = "", [1395] = "", [1397] = "", [1396] = "", [3558] = "", [1408] = "", [3559] = "" },
	[1408] = { [1407] = "", [1398] = "", [3558] = "", [1396] = "", [3556] = "", [1397] = "", [1409] = "" },
	[1409] = { [3557] = "", [1410] = "", [3566] = "", [1408] = "", [1399] = "", [1397] = "", [1398] = "" },
	[1410] = { [1398] = "", [3565] = "", [3554] = "", [1399] = "", [1409] = "", [3555] = "" },
	[1411] = { [1420] = "", [1412] = "", [1419] = "" },
	[1412] = { [1421] = "", [1419] = "", [1413] = "", [1420] = "", [1411] = "" },
	[1413] = { [1414] = "", [1421] = "", [1420] = "", [1412] = "", [1422] = "" },
	[1414] = { [1422] = "", [1413] = "", [1421] = "", [1423] = "", [1415] = "" },
	[1415] = { [1414] = "", [1422] = "", [1416] = "", [1424] = "", [1423] = "" },
	[1416] = { [1425] = "", [1417] = "", [1423] = "", [1424] = "", [1415] = "" },
	[1417] = { [1425] = "", [1418] = "", [1416] = "", [1426] = "", [1424] = "" },
	[1418] = { [1323] = "", [1425] = "", [1426] = "", [1417] = "" },
	[1419] = { [1428] = "", [1412] = "", [1427] = "", [1420] = "", [1411] = "" },
	[1420] = { [1428] = "", [1412] = "", [1419] = "", [1427] = "", [1413] = "", [1421] = "", [1429] = "", [1411] = "" },
	[1421] = { [1414] = "", [1412] = "", [1428] = "", [1430] = "", [1420] = "", [1422] = "", [1429] = "", [1413] = "" },
	[1422] = { [1414] = "", [1430] = "", [1421] = "", [1415] = "", [1413] = "", [1431] = "", [1429] = "", [1423] = "" },
	[1423] = { [1414] = "", [1422] = "", [1430] = "", [1416] = "", [1432] = "", [1424] = "", [1431] = "", [1415] = "" },
	[1424] = { [1431] = "", [1425] = "", [1417] = "", [1433] = "", [1432] = "", [1416] = "", [1423] = "", [1415] = "" },
	[1425] = { [1432] = "", [1434] = "", [1418] = "", [1417] = "", [1416] = "", [1433] = "", [1426] = "", [1424] = "" },
	[1426] = { [1434] = "", [1334] = "", [1417] = "", [1418] = "", [1323] = "", [1433] = "", [1425] = "" },
	[1427] = { [1428] = "", [1419] = "", [1420] = "", [1435] = "" },
	[1428] = { [1435] = "", [1421] = "", [1427] = "", [1419] = "", [1420] = "", [1429] = "", [1437] = "" },
	[1429] = { [1428] = "", [1421] = "", [1422] = "", [1420] = "", [1438] = "", [1430] = "", [1437] = "" },
	[1430] = { [1439] = "", [1422] = "", [1437] = "", [1423] = "", [1438] = "", [1421] = "", [1429] = "", [1431] = "" },
	[1431] = { [1439] = "", [1430] = "", [1438] = "", [1424] = "", [1432] = "", [1422] = "", [1423] = "" },
	[1432] = { [1439] = "", [1425] = "", [1424] = "", [1433] = "", [1431] = "", [1423] = "" },
	[1433] = { [1425] = "", [1426] = "", [1434] = "", [1432] = "", [1442] = "", [1424] = "" },
	[1434] = { [1345] = "", [1425] = "", [1334] = "", [1433] = "", [1323] = "", [1442] = "", [1426] = "" },
	[1435] = { [1428] = "", [1427] = "", [1444] = "", [1443] = "" },
	[1437] = { [1428] = "", [1430] = "", [1444] = "", [3606] = "", [1438] = "", [1429] = "", [1445] = "" },
	[1438] = { [1439] = "", [1430] = "", [3606] = "", [1445] = "", [1431] = "", [1429] = "", [1437] = "" },
	[1439] = { [1430] = "", [3606] = "", [1438] = "", [1448] = "", [1432] = "", [1431] = "" },
	[1442] = { [1449] = "", [1434] = "", [1334] = "", [1433] = "", [1356] = "", [1345] = "", [1450] = "" },
	[1443] = { [1435] = "", [1451] = "", [1444] = "", [1452] = "" },
	[1444] = { [1435] = "", [1451] = "", [1437] = "", [1445] = "", [1453] = "", [1443] = "", [1452] = "" },
	[1445] = { [1452] = "", [1453] = "", [3606] = "", [1438] = "", [1444] = "", [1437] = "" },
	[1448] = { [1449] = "", [3606] = "", [1457] = "", [1439] = "", [1456] = "" },
	[1449] = { [1456] = "", [1450] = "", [1442] = "", [1458] = "", [1448] = "", [1457] = "" },
	[1450] = { [1449] = "", [1458] = "", [1356] = "", [1367] = "", [1345] = "", [1442] = "", [1457] = "" },
	[1451] = { [1443] = "", [1444] = "", [1460] = "", [1452] = "", [1459] = "" },
	[1452] = { [1444] = "", [1451] = "", [1443] = "", [1461] = "", [1445] = "", [1460] = "", [1453] = "", [1459] = "" },
	[1453] = { [1462] = "", [1460] = "", [1444] = "", [3606] = "", [1445] = "", [1461] = "", [1452] = "" },
	[1456] = { [1449] = "", [1465] = "", [3606] = "", [1463] = "", [1457] = "", [1464] = "", [1448] = "" },
	[1457] = { [1449] = "", [1465] = "", [1464] = "", [1450] = "", [1466] = "", [1458] = "", [1456] = "", [1448] = "" },
	[1458] = { [1449] = "", [1466] = "", [1356] = "", [1378] = "", [1367] = "", [1457] = "", [1465] = "", [1450] = "" },
	[1459] = { [1451] = "", [1468] = "", [1460] = "", [1467] = "", [1452] = "" },
	[1460] = { [1469] = "", [1451] = "", [1468] = "", [1459] = "", [1453] = "", [1461] = "", [1467] = "", [1452] = "" },
	[1461] = { [1469] = "", [1468] = "", [1453] = "", [3606] = "", [1470] = "", [1460] = "", [1462] = "", [1452] = "" },
	[1462] = { [1471] = "", [1469] = "", [1453] = "", [3606] = "", [1463] = "", [1470] = "", [1461] = "" },
	[1463] = { [1462] = "", [3606] = "", [1472] = "", [1471] = "", [1470] = "", [1464] = "", [1456] = "" },
	[1464] = { [1471] = "", [1465] = "", [1473] = "", [1472] = "", [3606] = "", [1463] = "", [1457] = "", [1456] = "" },
	[1465] = { [1474] = "", [1466] = "", [1473] = "", [1472] = "", [1458] = "", [1457] = "", [1464] = "", [1456] = "" },
	[1466] = { [1474] = "", [1458] = "", [1473] = "", [1389] = "", [1378] = "", [1457] = "", [1367] = "", [1465] = "" },
	[1467] = { [1476] = "", [1475] = "", [1460] = "", [1468] = "", [1459] = "" },
	[1468] = { [1476] = "", [1477] = "", [1461] = "", [1475] = "", [1469] = "", [1460] = "", [1467] = "", [1459] = "" },
	[1469] = { [1462] = "", [1477] = "", [1468] = "", [1476] = "", [1461] = "", [1460] = "", [1470] = "", [1478] = "" },
	[1470] = { [1469] = "", [1477] = "", [1461] = "", [1471] = "", [1479] = "", [1463] = "", [1462] = "", [1478] = "" },
	[1471] = { [1462] = "", [1478] = "", [1480] = "", [1472] = "", [1464] = "", [1470] = "", [1463] = "", [1479] = "" },
	[1472] = { [1471] = "", [1465] = "", [1480] = "", [1479] = "", [1481] = "", [1463] = "", [1473] = "", [1464] = "" },
	[1473] = { [1474] = "", [1465] = "", [1481] = "", [1472] = "", [1480] = "", [1466] = "", [1482] = "", [1464] = "" },
	[1474] = { [1482] = "", [1466] = "", [1473] = "", [1400] = "", [1389] = "", [1378] = "", [1481] = "", [1465] = "" },
	[1475] = { [1476] = "", [1468] = "", [3631] = "", [3632] = "", [1467] = "", [3472] = "" },
	[1476] = { [1469] = "", [1477] = "", [1468] = "", [2103] = "", [1475] = "", [1467] = "", [3472] = "" },
	[1477] = {
		[1469] = "",
		[1468] = "",
		[1470] = "",
		[3472] = "",
		[1476] = "",
		[2103] = "",
		[2106] = "",
		[2105] = "",
		[3468] = "",
		[1478] = "",
	},
	[1478] = {
		[1469] = "",
		[1477] = "",
		[2105] = "",
		[1470] = "",
		[3472] = "",
		[1471] = "",
		[3468] = "",
		[2107] = "",
		[2106] = "",
		[2103] = "",
		[1479] = "",
	},
	[1479] = {
		[2106] = "",
		[2105] = "",
		[1472] = "",
		[1470] = "",
		[3472] = "",
		[1471] = "",
		[2103] = "",
		[1480] = "",
		[2149] = "",
		[2148] = "",
		[2107] = "",
		[3468] = "",
		[1478] = "",
	},
	[1480] = {
		[2148] = "",
		[1481] = "",
		[2149] = "",
		[1471] = "",
		[3468] = "",
		[1473] = "",
		[2106] = "",
		[2158] = "",
		[2153] = "",
		[1472] = "",
		[1479] = "",
	},
	[1481] = {
		[2158] = "",
		[1472] = "",
		[2154] = "",
		[2152] = "",
		[1474] = "",
		[2153] = "",
		[2107] = "",
		[2156] = "",
		[1482] = "",
		[1480] = "",
		[1473] = "",
	},
	[1482] = {
		[2158] = "",
		[1389] = "",
		[2155] = "",
		[2154] = "",
		[2159] = "",
		[1400] = "",
		[1473] = "",
		[2107] = "",
		[2156] = "",
		[1474] = "",
		[1481] = "",
		[2153] = "",
	},
	[1483] = { [1486] = "", [1487] = "", [1484] = "" },
	[1484] = { [1485] = "", [1487] = "", [1488] = "", [1486] = "", [400] = "", [1483] = "" },
	[1485] = { [401] = "", [1487] = "", [1488] = "", [412] = "", [400] = "", [1484] = "" },
	[1486] = { [1487] = "", [1489] = "", [1484] = "", [1490] = "", [1483] = "" },
	[1487] = { [1486] = "", [1491] = "", [1490] = "", [1489] = "", [1488] = "", [1485] = "", [1484] = "", [1483] = "" },
	[1488] = { [1485] = "", [1491] = "", [1487] = "", [424] = "", [412] = "", [1490] = "", [400] = "", [1484] = "" },
	[1489] = { [1493] = "", [1490] = "", [1487] = "", [1486] = "", [1492] = "" },
	[1490] = { [1493] = "", [1491] = "", [1487] = "", [1489] = "", [1488] = "", [1492] = "", [1494] = "", [1486] = "" },
	[1491] = { [1493] = "", [1494] = "", [1490] = "", [436] = "", [1488] = "", [1487] = "", [412] = "", [424] = "" },
	[1492] = { [1493] = "", [1490] = "", [1489] = "", [1495] = "", [1496] = "" },
	[1493] = { [1495] = "", [1494] = "", [1490] = "", [1489] = "", [1491] = "", [1496] = "", [1497] = "", [1492] = "" },
	[1494] = { [1493] = "", [1491] = "", [1490] = "", [1496] = "", [448] = "", [436] = "", [1497] = "", [424] = "" },
	[1495] = { [1493] = "", [1498] = "", [1492] = "", [1496] = "", [1499] = "" },
	[1496] = { [1493] = "", [1494] = "", [1492] = "", [1498] = "", [1500] = "", [1497] = "", [1495] = "", [1499] = "" },
	[1497] = { [1500] = "", [1494] = "", [1499] = "", [1496] = "", [460] = "", [1493] = "", [436] = "", [448] = "" },
	[1498] = { [1501] = "", [1499] = "", [1496] = "", [1495] = "", [1502] = "" },
	[1499] = { [1500] = "", [1498] = "", [1501] = "", [1496] = "", [1497] = "", [1503] = "", [1495] = "", [1502] = "" },
	[1500] = { [460] = "", [472] = "", [1499] = "", [1496] = "", [1502] = "", [1503] = "", [1497] = "", [448] = "" },
	[1501] = { [1505] = "", [1498] = "", [1499] = "", [1504] = "", [1502] = "" },
	[1502] = { [1505] = "", [1498] = "", [1499] = "", [1506] = "", [1504] = "", [1503] = "", [1500] = "", [1501] = "" },
	[1503] = { [1500] = "", [484] = "", [1499] = "", [1506] = "", [472] = "", [460] = "", [1502] = "", [1505] = "" },
	[1504] = { [1501] = "", [1508] = "", [1507] = "", [1502] = "", [1505] = "" },
	[1505] = { [1501] = "", [1507] = "", [1508] = "", [1506] = "", [1503] = "", [1504] = "", [1502] = "", [1509] = "" },
	[1506] = { [1505] = "", [1508] = "", [1509] = "", [484] = "", [472] = "", [1503] = "", [1502] = "", [496] = "" },
	[1507] = { [1505] = "", [1508] = "", [1510] = "", [1504] = "", [1511] = "" },
	[1508] = { [1507] = "", [1510] = "", [1509] = "", [1506] = "", [1512] = "", [1511] = "", [1505] = "", [1504] = "" },
	[1509] = { [1512] = "", [1508] = "", [1506] = "", [1505] = "", [1511] = "", [484] = "", [496] = "" },
	[1510] = { [1514] = "", [1508] = "", [1511] = "", [1507] = "", [1513] = "" },
	[1511] = { [1514] = "", [1507] = "", [1508] = "", [1510] = "", [1509] = "", [1515] = "", [1512] = "", [1513] = "" },
	[1512] = { [1514] = "", [520] = "", [1508] = "", [1509] = "", [1511] = "", [1515] = "", [496] = "" },
	[1513] = { [1514] = "", [1511] = "", [1510] = "" },
	[1514] = { [1512] = "", [520] = "", [1510] = "", [3167] = "", [1511] = "", [1515] = "", [1513] = "" },
	[1515] = { [1514] = "", [520] = "", [532] = "", [1511] = "", [1512] = "", [3167] = "" },
	[1517] = { [1528] = "", [1526] = "", [1527] = "", [1518] = "" },
	[1518] = { [1517] = "", [1519] = "", [1529] = "", [1527] = "", [1528] = "" },
	[1519] = { [1528] = "", [1520] = "", [1518] = "", [1530] = "", [1529] = "" },
	[1520] = { [1531] = "", [1519] = "", [3193] = "", [1530] = "", [3194] = "", [1529] = "", [1521] = "" },
	[1521] = { [1531] = "", [1532] = "", [1520] = "", [1530] = "", [1522] = "", [3194] = "", [3193] = "" },
	[1522] = { [1531] = "", [1532] = "", [1523] = "", [1533] = "", [1521] = "" },
	[1523] = { [1534] = "", [1533] = "", [1522] = "", [1532] = "" },
	[1526] = { [1517] = "", [1527] = "", [1537] = "", [1536] = "" },
	[1527] = { [1517] = "", [1526] = "", [1518] = "", [1537] = "", [1536] = "", [1538] = "", [1528] = "" },
	[1528] = { [1517] = "", [1519] = "", [1537] = "", [1518] = "", [1538] = "", [1529] = "", [1539] = "", [1527] = "" },
	[1529] = { [1528] = "", [1519] = "", [1520] = "", [1518] = "", [1540] = "", [1538] = "", [1539] = "", [1530] = "" },
	[1530] = { [1531] = "", [1519] = "", [1520] = "", [1529] = "", [1540] = "", [1541] = "", [1539] = "", [1521] = "" },
	[1531] = { [1542] = "", [1541] = "", [1520] = "", [1530] = "", [1540] = "", [1522] = "", [1532] = "", [1521] = "" },
	[1532] = { [1531] = "", [1541] = "", [1523] = "", [1542] = "", [1533] = "", [1522] = "", [1543] = "", [1521] = "" },
	[1533] = { [1542] = "", [1532] = "", [1523] = "", [1544] = "", [1534] = "", [1522] = "", [1543] = "" },
	[1534] = { [1545] = "", [1543] = "", [1523] = "", [1533] = "", [1544] = "" },
	[1536] = { [1547] = "", [1526] = "", [1546] = "", [1537] = "", [1527] = "" },
	[1537] = { [1547] = "", [1526] = "", [1546] = "", [1527] = "", [1538] = "", [1536] = "", [1528] = "", [1548] = "" },
	[1538] = { [1528] = "", [1547] = "", [1529] = "", [1527] = "", [1537] = "", [1548] = "", [1539] = "", [1549] = "" },
	[1539] = { [1528] = "", [1550] = "", [1530] = "", [1529] = "", [1538] = "", [1548] = "", [1540] = "", [1549] = "" },
	[1540] = { [1531] = "", [1541] = "", [1549] = "", [1529] = "", [1551] = "", [1530] = "", [1539] = "", [1550] = "" },
	[1541] = { [1531] = "", [1532] = "", [1551] = "", [1530] = "", [1540] = "", [1552] = "", [1542] = "", [1550] = "" },
	[1542] = { [1531] = "", [1541] = "", [1551] = "", [1533] = "", [1552] = "", [1553] = "", [1543] = "", [1532] = "" },
	[1543] = { [1554] = "", [1532] = "", [1534] = "", [1533] = "", [1552] = "", [1544] = "", [1553] = "", [1542] = "" },
	[1544] = { [1545] = "", [1534] = "", [1553] = "", [1533] = "", [1555] = "", [1543] = "", [1554] = "" },
	[1545] = { [1534] = "", [1544] = "", [1554] = "", [1555] = "" },
	[1546] = { [1547] = "", [1536] = "", [1537] = "", [1557] = "", [1556] = "" },
	[1547] = { [1556] = "", [1538] = "", [1558] = "", [1546] = "", [1537] = "", [1557] = "", [1548] = "", [1536] = "" },
	[1548] = { [1547] = "", [1557] = "", [1538] = "", [1558] = "", [1537] = "", [1559] = "", [1539] = "", [1549] = "" },
	[1549] = { [1548] = "", [1540] = "", [1560] = "", [1558] = "", [1538] = "", [1559] = "", [1539] = "", [1550] = "" },
	[1550] = { [1551] = "", [1541] = "", [1560] = "", [1561] = "", [1540] = "", [1559] = "", [1539] = "", [1549] = "" },
	[1551] = { [1562] = "", [1541] = "", [1560] = "", [1542] = "", [1540] = "", [1552] = "", [1561] = "", [1550] = "" },
	[1552] = { [1551] = "", [1541] = "", [1553] = "", [1542] = "", [1562] = "", [1563] = "", [1543] = "", [1561] = "" },
	[1553] = { [1562] = "", [1563] = "", [1544] = "", [1542] = "", [1552] = "", [1564] = "", [1543] = "", [1554] = "" },
	[1554] = { [1545] = "", [1553] = "", [1563] = "", [1544] = "", [1565] = "", [1555] = "", [1543] = "", [1564] = "" },
	[1555] = { [1545] = "", [1554] = "", [1544] = "", [1565] = "", [1564] = "" },
	[1556] = { [1547] = "", [410] = "", [1546] = "", [3195] = "", [1557] = "", [423] = "", [411] = "" },
	[1557] = { [1556] = "", [411] = "", [1546] = "", [3195] = "", [1548] = "", [1547] = "", [1558] = "" },
	[1558] = { [1547] = "", [1559] = "", [1557] = "", [1548] = "", [1549] = "" },
	[1559] = { [1560] = "", [1558] = "", [1548] = "", [1550] = "", [1549] = "" },
	[1560] = { [1561] = "", [1551] = "", [1559] = "", [1550] = "", [1549] = "" },
	[1561] = { [1560] = "", [1562] = "", [1552] = "", [1551] = "", [1550] = "" },
	[1562] = { [1563] = "", [1551] = "", [1553] = "", [1552] = "", [1561] = "" },
	[1563] = { [1564] = "", [1562] = "", [1554] = "", [1552] = "", [1553] = "" },
	[1564] = { [1554] = "", [1565] = "", [1553] = "", [1555] = "", [1563] = "" },
	[1565] = { [1554] = "", [1555] = "", [1564] = "" },
	[1566] = { [1570] = "", [1567] = "", [1569] = "" },
	[1567] = { [1566] = "", [1568] = "", [1570] = "", [1569] = "", [1571] = "" },
	[1568] = { [1571] = "", [1567] = "", [1570] = "" },
	[1569] = { [1566] = "", [1573] = "", [3145] = "", [1567] = "", [1570] = "" },
	[1570] = { [1566] = "", [1573] = "", [1569] = "", [1568] = "", [1571] = "", [1567] = "", [1574] = "" },
	[1571] = { [1573] = "", [1568] = "", [1570] = "", [1567] = "", [1574] = "" },
	[1573] = { [3145] = "", [1571] = "", [1569] = "", [1576] = "", [1570] = "", [1577] = "", [1574] = "" },
	[1574] = { [1573] = "", [1577] = "", [1571] = "", [1576] = "", [1570] = "" },
	[1576] = { [3146] = "", [1573] = "", [1580] = "", [1577] = "", [3149] = "Jump", [3145] = "", [1574] = "" },
	[1577] = { [1573] = "", [1580] = "", [1576] = "", [1574] = "" },
	[1580] = { [1583] = "", [1576] = "", [3146] = "", [1577] = "" },
	[1583] = { [3151] = "Jump", [3146] = "", [3144] = "", [1580] = "", [1585] = "", [1586] = "" },
	[1585] = { [1583] = "", [1587] = "", [3144] = "", [1589] = "", [3143] = "", [1588] = "", [1586] = "" },
	[1586] = { [1583] = "", [1588] = "", [1589] = "", [410] = "", [1585] = "" },
	[1587] = { [3143] = "", [1588] = "", [409] = "", [407] = "", [408] = "", [1585] = "" },
	[1588] = { [410] = "", [1587] = "", [409] = "", [1589] = "", [1586] = "", [408] = "", [1585] = "" },
	[1589] = { [1588] = "", [410] = "", [409] = "", [411] = "", [1586] = "", [1585] = "" },
	[1590] = { [1593] = "", [1591] = "", [1592] = "" },
	[1591] = { [1593] = "", [1566] = "", [1590] = "", [1592] = "" },
	[1592] = { [1593] = "", [1591] = "", [1590] = "", [1594] = "", [1595] = "" },
	[1593] = { [1595] = "", [1591] = "", [1592] = "", [1590] = "", [1594] = "", [1569] = "" },
	[1594] = { [1595] = "", [1597] = "", [1592] = "", [1596] = "", [1593] = "" },
	[1595] = { [1593] = "", [1597] = "", [1592] = "", [1594] = "", [1596] = "" },
	[1596] = { [1595] = "", [1597] = "", [1599] = "", [1594] = "", [1598] = "" },
	[1597] = { [1595] = "", [1598] = "", [1599] = "", [1596] = "", [3150] = "", [1594] = "" },
	[1598] = { [1600] = "", [1597] = "", [1599] = "", [1596] = "", [1601] = "" },
	[1599] = { [1600] = "", [1597] = "", [3149] = "", [1598] = "", [1596] = "", [1601] = "" },
	[1600] = { [1614] = "", [1598] = "", [1599] = "", [1603] = "", [1602] = "", [1601] = "" },
	[1601] = { [1600] = "", [1598] = "", [1599] = "", [3148] = "", [1603] = "", [1602] = "" },
	[1602] = {
		[1604] = "",
		[1603] = "",
		[1601] = "",
		[3147] = "",
		[1614] = "",
		[1605] = "",
		[1613] = "",
		[1600] = "",
		[1623] = "",
	},
	[1603] = { [1600] = "", [1605] = "", [1614] = "", [1604] = "", [1602] = "", [1601] = "" },
	[1604] = { [1623] = "", [1614] = "", [1622] = "", [1605] = "", [406] = "", [1603] = "", [1602] = "", [407] = "" },
	[1605] = { [1587] = "", [1623] = "", [1604] = "", [408] = "", [1602] = "", [1603] = "", [407] = "" },
	[1606] = { [3157] = "", [1615] = "", [1607] = "", [1616] = "", [3158] = "" },
	[1607] = { [3157] = "", [3158] = "", [1617] = "", [1615] = "", [1606] = "", [1616] = "", [1608] = "" },
	[1608] = {
		[3152] = "",
		[1607] = "",
		[3154] = "",
		[3158] = "",
		[1617] = "",
		[3157] = "",
		[1618] = "",
		[1616] = "",
		[1609] = "",
	},
	[1609] = {
		[3152] = "",
		[3155] = "",
		[1608] = "",
		[3154] = "",
		[1610] = "",
		[1619] = "",
		[1618] = "",
		[3158] = "",
		[1617] = "",
	},
	[1610] = { [1620] = "", [1619] = "", [1611] = "", [1618] = "", [1609] = "" },
	[1611] = { [1620] = "", [1621] = "", [1619] = "", [1612] = "", [1610] = "" },
	[1612] = { [1620] = "", [1621] = "", [1611] = "", [1622] = "", [1613] = "" },
	[1613] = { [1614] = "", [1622] = "", [1612] = "", [1621] = "", [1602] = "", [1623] = "" },
	[1614] = { [1604] = "", [1603] = "", [1613] = "", [1600] = "", [1622] = "", [1602] = "", [1623] = "" },
	[1615] = { [1484] = "", [1607] = "", [1606] = "", [1616] = "", [1483] = "" },
	[1616] = { [1485] = "", [1606] = "", [1617] = "", [1615] = "", [1607] = "", [1608] = "", [1484] = "" },
	[1617] = { [1485] = "", [400] = "", [1607] = "", [1618] = "", [1608] = "", [1616] = "", [1609] = "" },
	[1618] = { [401] = "", [1619] = "", [1617] = "", [1610] = "", [1608] = "", [400] = "", [1609] = "" },
	[1619] = { [1620] = "", [401] = "", [402] = "", [1611] = "", [1618] = "", [1610] = "", [1609] = "" },
	[1620] = { [403] = "", [1621] = "", [1619] = "", [1611] = "", [402] = "", [1612] = "", [1610] = "" },
	[1621] = { [1620] = "", [1622] = "", [404] = "", [1611] = "", [403] = "", [1612] = "", [1613] = "" },
	[1622] = { [405] = "", [1614] = "", [1621] = "", [1604] = "", [1612] = "", [404] = "", [1623] = "", [1613] = "" },
	[1623] = { [405] = "", [1614] = "", [1622] = "", [1604] = "", [406] = "", [1605] = "", [1602] = "", [1613] = "" },
	[1624] = { [1625] = "", [1629] = "", [1628] = "" },
	[1625] = { [1626] = "", [1629] = "", [1630] = "", [1628] = "", [1624] = "" },
	[1626] = { [1631] = "", [1629] = "", [1625] = "", [1630] = "", [1627] = "" },
	[1627] = { [1631] = "", [1626] = "", [1630] = "", [1641] = "", [1636] = "Jump" },
	[1628] = { [1624] = "", [1632] = "", [1629] = "", [1625] = "", [1633] = "" },
	[1629] = { [1632] = "", [1624] = "", [1633] = "", [1628] = "", [1625] = "", [1630] = "", [1626] = "", [1634] = "" },
	[1630] = { [1631] = "", [1626] = "", [1633] = "", [1629] = "", [1625] = "", [1635] = "", [1627] = "", [1634] = "" },
	[1631] = {
		[1641] = "Jump",
		[1626] = "",
		[1646] = "",
		[1636] = "",
		[1634] = "",
		[1630] = "",
		[1627] = "",
		[1635] = "",
	},
	[1632] = { [1633] = "", [1628] = "", [3163] = "", [1629] = "", [3160] = "", [3159] = "" },
	[1633] = { [1632] = "", [1628] = "", [3163] = "", [1630] = "", [1629] = "", [1634] = "" },
	[1634] = { [1631] = "", [3164] = "", [1633] = "", [1629] = "", [3155] = "", [1630] = "", [3163] = "", [1635] = "" },
	[1635] = { [1631] = "", [1651] = "", [1646] = "Jump", [3164] = "", [1630] = "", [1641] = "", [1634] = "" },
	[1636] = { [1631] = "", [1637] = "", [1641] = "", [1627] = "" },
	[1637] = { [1638] = "", [1641] = "", [1636] = "" },
	[1638] = { [1644] = "", [1639] = "", [1637] = "" },
	[1639] = { [1644] = "", [1640] = "", [1638] = "", [1645] = "" },
	[1640] = { [1644] = "", [1639] = "", [1592] = "", [1590] = "", [1645] = "" },
	[1641] = { [1631] = "", [1637] = "", [1646] = "", [1635] = "", [1627] = "", [1636] = "" },
	[1644] = { [1639] = "", [1640] = "", [1650] = "", [1638] = "", [1649] = "", [1645] = "" },
	[1645] = { [1644] = "", [1640] = "", [1592] = "", [1639] = "", [1594] = "", [1649] = "", [1650] = "" },
	[1646] = { [1631] = "", [1651] = "", [1635] = "", [1652] = "", [3165] = "", [1641] = "" },
	[1649] = { [1650] = "", [1645] = "", [1655] = "", [1644] = "" },
	[1650] = { [1644] = "", [1596] = "", [1594] = "", [1655] = "", [1649] = "", [1645] = "" },
	[1651] = { [3166] = "", [1635] = "", [1646] = "", [1652] = "", [3165] = "", [1656] = "", [1657] = "" },
	[1652] = { [1658] = "", [1651] = "", [1646] = "", [1656] = "", [1657] = "" },
	[1655] = { [1650] = "", [1598] = "", [1659] = "", [1596] = "", [1649] = "", [1660] = "" },
	[1656] = { [1651] = "", [3166] = "", [1652] = "", [1662] = "", [3165] = "", [1661] = "", [1657] = "" },
	[1657] = { [1658] = "", [1651] = "", [1661] = "", [1652] = "", [1662] = "", [1656] = "", [1663] = "" },
	[1658] = { [1662] = "", [1652] = "", [1663] = "", [1659] = "", [1664] = "", [1657] = "" },
	[1659] = { [1658] = "", [1665] = "", [1663] = "", [1655] = "", [1664] = "", [1660] = "" },
	[1660] = { [1600] = "", [1598] = "", [1664] = "", [1655] = "", [1665] = "", [1659] = "" },
	[1661] = { [3166] = "", [1611] = "", [1662] = "", [1656] = "", [1610] = "", [1657] = "" },
	[1662] = { [1658] = "", [1612] = "", [1611] = "", [1663] = "", [1656] = "", [1661] = "", [1657] = "" },
	[1663] = { [1658] = "", [1613] = "", [1612] = "", [1662] = "", [1659] = "", [1664] = "", [1657] = "" },
	[1664] = { [1658] = "", [1614] = "", [1613] = "", [1663] = "", [1660] = "", [1665] = "", [1659] = "" },
	[1665] = { [1600] = "", [1614] = "", [1602] = "", [1660] = "", [1664] = "", [1659] = "" },
	[1667] = { [1668] = "", [1671] = "" },
	[1668] = { [1667] = "", [1669] = "" },
	[1669] = { [1668] = "", [1675] = "" },
	[1671] = { [1667] = "", [1676] = "" },
	[1675] = { [1680] = "", [1669] = "" },
	[1676] = { [1681] = "", [1671] = "", [1682] = "" },
	[1680] = { [1675] = "", [1685] = "", [1684] = "" },
	[1681] = { [1687] = "", [1682] = "", [1676] = "", [1686] = "" },
	[1682] = { [1681] = "", [1688] = "", [1683] = "", [1686] = "", [1676] = "", [1687] = "" },
	[1683] = { [1687] = "", [1688] = "", [1689] = "", [1682] = "", [1684] = "" },
	[1684] = { [1690] = "", [1688] = "", [1683] = "", [1689] = "", [1685] = "", [1680] = "" },
	[1685] = { [1690] = "", [1689] = "", [1680] = "", [1684] = "" },
	[1686] = { [1681] = "", [1692] = "", [1682] = "", [1691] = "", [1687] = "" },
	[1687] = { [1681] = "", [1688] = "", [1683] = "", [1692] = "", [1691] = "", [1682] = "", [1693] = "", [1686] = "" },
	[1688] = { [1692] = "", [1684] = "", [1683] = "", [1689] = "", [1694] = "", [1682] = "", [1693] = "", [1687] = "" },
	[1689] = { [1693] = "", [1688] = "", [1683] = "", [1690] = "", [1685] = "", [1694] = "", [1695] = "", [1684] = "" },
	[1690] = { [1689] = "", [1685] = "", [1694] = "", [1695] = "", [1684] = "" },
	[1691] = { [1692] = "", [1687] = "", [3193] = "", [1686] = "" },
	[1692] = { [1691] = "", [1688] = "", [3193] = "", [3194] = "", [1693] = "", [1687] = "", [1686] = "" },
	[1693] = { [1688] = "", [3193] = "", [1692] = "", [3194] = "", [1694] = "", [1689] = "", [1687] = "" },
	[1694] = { [1688] = "", [1689] = "", [3194] = "", [1693] = "", [1690] = "", [1695] = "" },
	[1695] = { [3194] = "", [1694] = "", [1690] = "", [1689] = "" },
	[1696] = { [1697] = "", [1704] = "", [1703] = "" },
	[1697] = { [1704] = "", [1698] = "", [1705] = "", [1696] = "", [1703] = "" },
	[1698] = { [1704] = "", [1699] = "", [1705] = "", [1697] = "", [1706] = "" },
	[1699] = { [1698] = "", [1707] = "", [1705] = "", [1706] = "", [1700] = "" },
	[1700] = { [1699] = "", [1707] = "", [1706] = "", [1701] = "", [1708] = "" },
	[1701] = { [1702] = "", [1708] = "", [1709] = "", [1700] = "", [1707] = "" },
	[1702] = { [1709] = "", [1701] = "", [1708] = "" },
	[1703] = { [1704] = "", [1696] = "", [1697] = "", [1710] = "", [1711] = "" },
	[1704] = { [1710] = "", [1698] = "", [1712] = "", [1703] = "", [1696] = "", [1705] = "", [1697] = "", [1711] = "" },
	[1705] = { [1704] = "", [1698] = "", [1697] = "", [1699] = "", [1712] = "", [1706] = "", [1713] = "", [1711] = "" },
	[1706] = { [1714] = "", [1698] = "", [1707] = "", [1705] = "", [1712] = "", [1700] = "", [1713] = "", [1699] = "" },
	[1707] = { [1714] = "", [1699] = "", [1708] = "", [1715] = "", [1713] = "", [1706] = "", [1700] = "", [1701] = "" },
	[1708] = { [1702] = "", [1714] = "", [1707] = "", [1715] = "", [1709] = "", [1716] = "", [1701] = "", [1700] = "" },
	[1709] = { [1702] = "", [1708] = "", [1715] = "", [1716] = "", [1701] = "", [2998] = "" },
	[1710] = { [1717] = "", [1703] = "", [1718] = "", [1704] = "", [1711] = "" },
	[1711] = { [1704] = "", [1717] = "", [1719] = "", [1703] = "", [1710] = "", [1718] = "", [1705] = "", [1712] = "" },
	[1712] = { [1704] = "", [1718] = "", [1719] = "", [1705] = "", [1720] = "", [1706] = "", [1713] = "", [1711] = "" },
	[1713] = { [1714] = "", [1721] = "", [1707] = "", [1705] = "", [1712] = "", [1706] = "", [1719] = "", [1720] = "" },
	[1714] = { [1708] = "", [1721] = "", [1707] = "", [1715] = "", [1722] = "", [1706] = "", [1713] = "", [1720] = "" },
	[1715] = { [1714] = "", [1721] = "", [1707] = "", [1709] = "", [1722] = "", [1716] = "", [1723] = "", [1708] = "" },
	[1716] = { [2999] = "", [1708] = "", [1715] = "", [1723] = "", [2998] = "", [1722] = "", [1709] = "" },
	[1717] = { [1725] = "", [1710] = "", [1718] = "", [1724] = "", [1711] = "" },
	[1718] = { [1717] = "", [1724] = "", [1719] = "", [1725] = "", [1710] = "", [1712] = "", [1726] = "", [1711] = "" },
	[1719] = { [1720] = "", [1713] = "", [1727] = "", [1725] = "", [1712] = "", [1718] = "", [1726] = "", [1711] = "" },
	[1720] = { [1728] = "", [1721] = "", [1719] = "", [1726] = "", [1712] = "", [1714] = "", [1713] = "", [1727] = "" },
	[1721] = { [1728] = "", [1727] = "", [1715] = "", [1729] = "", [1722] = "", [1714] = "", [1713] = "", [1720] = "" },
	[1722] = { [1714] = "", [1721] = "", [1728] = "", [1715] = "", [1723] = "", [1716] = "", [1730] = "", [1729] = "" },
	[1723] = { [1730] = "", [3000] = "", [2999] = "", [1715] = "", [1722] = "", [1716] = "", [2998] = "", [1729] = "" },
	[1724] = { [1717] = "", [1731] = "", [1725] = "", [1718] = "", [1732] = "" },
	[1725] = { [1717] = "", [1731] = "", [1732] = "", [1719] = "", [1726] = "", [1718] = "", [1724] = "", [1733] = "" },
	[1726] = { [1732] = "", [1720] = "", [1719] = "", [1725] = "", [1734] = "", [1718] = "", [1727] = "", [1733] = "" },
	[1727] = { [1728] = "", [1721] = "", [1719] = "", [1733] = "", [1734] = "", [1735] = "", [1726] = "", [1720] = "" },
	[1728] = { [1734] = "", [1721] = "", [1722] = "", [1729] = "", [1736] = "", [1735] = "", [1727] = "", [1720] = "" },
	[1729] = { [1728] = "", [1721] = "", [1722] = "", [1723] = "", [1736] = "", [1737] = "", [1730] = "", [1735] = "" },
	[1730] = { [2999] = "", [1737] = "", [1736] = "", [1729] = "", [1722] = "", [3000] = "", [3001] = "", [1723] = "" },
	[1731] = { [1739] = "", [1732] = "", [1738] = "", [1724] = "", [1725] = "" },
	[1732] = { [1739] = "", [1738] = "", [1731] = "", [1725] = "", [1726] = "", [1740] = "", [1724] = "", [1733] = "" },
	[1733] = { [1740] = "", [1739] = "", [1732] = "", [1725] = "", [1734] = "", [1727] = "", [1726] = "", [1741] = "" },
	[1734] = { [1741] = "", [1740] = "", [1728] = "", [1726] = "", [1735] = "", [1742] = "", [1727] = "", [1733] = "" },
	[1735] = { [1728] = "", [1741] = "", [1736] = "", [1729] = "", [1734] = "", [1742] = "", [1727] = "", [1743] = "" },
	[1736] = { [1728] = "", [1737] = "", [1744] = "", [1729] = "", [1730] = "", [1742] = "", [1743] = "", [1735] = "" },
	[1737] = { [1730] = "", [3000] = "", [1743] = "", [1729] = "", [1736] = "", [3002] = "", [3001] = "", [1744] = "" },
	[1738] = { [1739] = "", [1746] = "", [1731] = "", [1745] = "", [1732] = "" },
	[1739] = { [1740] = "", [1746] = "", [1732] = "", [1738] = "", [1745] = "", [1733] = "", [1731] = "", [1747] = "" },
	[1740] = { [1739] = "", [1748] = "", [1732] = "", [1746] = "", [1734] = "", [1741] = "", [1747] = "", [1733] = "" },
	[1741] = { [1740] = "", [1748] = "", [1747] = "", [1735] = "", [1734] = "", [1742] = "", [1749] = "", [1733] = "" },
	[1742] = { [1741] = "", [1749] = "", [1748] = "", [1736] = "", [1734] = "", [1743] = "", [1750] = "", [1735] = "" },
	[1743] = { [1749] = "", [1737] = "", [1751] = "", [1744] = "", [1736] = "", [1742] = "", [1750] = "", [1735] = "" },
	[1744] = { [3003] = "", [1737] = "", [1750] = "", [3001] = "", [1736] = "", [3002] = "", [1751] = "", [1743] = "" },
	[1745] = { [1752] = "", [1746] = "", [1738] = "", [1739] = "", [1753] = "" },
	[1746] = { [1739] = "", [1752] = "", [1740] = "", [1738] = "", [1745] = "", [1754] = "", [1753] = "", [1747] = "" },
	[1747] = { [1739] = "", [1746] = "", [1753] = "", [1754] = "", [1741] = "", [1755] = "", [1748] = "", [1740] = "" },
	[1748] = { [1740] = "", [1749] = "", [1756] = "", [1754] = "", [1742] = "", [1755] = "", [1741] = "", [1747] = "" },
	[1749] = { [1741] = "", [1748] = "", [1756] = "", [1755] = "", [1743] = "", [1742] = "", [1750] = "", [1757] = "" },
	[1750] = { [1744] = "", [1749] = "", [1756] = "", [1758] = "", [1757] = "", [1742] = "", [1751] = "", [1743] = "" },
	[1751] = { [1758] = "", [3003] = "", [1744] = "", [1757] = "", [3004] = "", [3002] = "", [1750] = "", [1743] = "" },
	[1752] = { [1760] = "", [1753] = "", [1745] = "", [1746] = "", [1759] = "" },
	[1753] = { [1752] = "", [1760] = "", [1759] = "", [1754] = "", [1745] = "", [1746] = "", [1761] = "", [1747] = "" },
	[1754] = { [1760] = "", [1746] = "", [1748] = "", [1753] = "", [1761] = "", [1755] = "", [1762] = "", [1747] = "" },
	[1755] = { [1749] = "", [1748] = "", [1756] = "", [1754] = "", [1761] = "", [1763] = "", [1762] = "", [1747] = "" },
	[1756] = { [1762] = "", [1748] = "", [1749] = "", [1763] = "", [1764] = "", [1755] = "", [1750] = "", [1757] = "" },
	[1757] = { [1765] = "", [1749] = "", [1756] = "", [1763] = "", [1751] = "", [1764] = "", [1750] = "", [1758] = "" },
	[1758] = { [1765] = "", [3003] = "", [3005] = "", [1750] = "", [3004] = "", [1764] = "", [1751] = "", [1757] = "" },
	[1759] = { [1752] = "", [1760] = "", [1753] = "" },
	[1760] = { [1752] = "", [1753] = "", [1761] = "", [1754] = "", [1759] = "" },
	[1761] = { [1760] = "", [1753] = "", [1755] = "", [1762] = "", [1754] = "" },
	[1762] = { [1756] = "", [1754] = "", [1761] = "", [1755] = "", [3081] = "", [1763] = "" },
	[1763] = { [3080] = "", [1756] = "", [3081] = "", [1764] = "", [1755] = "", [1762] = "", [1757] = "" },
	[1764] = { [1765] = "", [1756] = "", [1763] = "", [3080] = "", [1758] = "", [1757] = "" },
	[1765] = { [3005] = "", [3004] = "", [1764] = "", [1758] = "", [1757] = "" },
	[1766] = { [1771] = "", [1767] = "", [1772] = "" },
	[1767] = { [1766] = "", [1773] = "", [1768] = "", [1771] = "", [1772] = "" },
	[1768] = { [1767] = "", [1769] = "", [1773] = "", [1774] = "", [1772] = "" },
	[1769] = { [1773] = "", [1770] = "", [1775] = "", [1774] = "", [1768] = "" },
	[1770] = { [1769] = "", [2997] = "", [1775] = "", [1774] = "" },
	[1771] = { [1777] = "", [1767] = "", [1776] = "", [1766] = "", [1772] = "" },
	[1772] = { [1777] = "", [1766] = "", [1767] = "", [1776] = "", [1773] = "", [1778] = "", [1771] = "", [1768] = "" },
	[1773] = { [1778] = "", [1777] = "", [1767] = "", [1779] = "", [1769] = "", [1772] = "", [1774] = "", [1768] = "" },
	[1774] = { [1779] = "", [1778] = "", [1770] = "", [1769] = "", [1773] = "", [1780] = "", [1775] = "", [1768] = "" },
	[1775] = { [1779] = "", [2997] = "", [2996] = "", [1769] = "", [1780] = "", [1774] = "", [1770] = "" },
	[1776] = { [1777] = "", [1782] = "", [1772] = "", [1771] = "", [1781] = "" },
	[1777] = { [1778] = "", [1781] = "", [1773] = "", [1776] = "", [1782] = "", [1783] = "", [1771] = "", [1772] = "" },
	[1778] = { [1777] = "", [1782] = "", [1773] = "", [1784] = "", [1783] = "", [1779] = "", [1774] = "", [1772] = "" },
	[1779] = { [1778] = "", [1785] = "", [1783] = "", [1775] = "", [1784] = "", [1780] = "", [1774] = "", [1773] = "" },
	[1780] = { [1779] = "", [1785] = "", [2997] = "", [1784] = "", [2996] = "", [1774] = "", [1775] = "" },
	[1781] = { [1777] = "", [1776] = "", [1782] = "", [2995] = "", [1786] = "", [1787] = "" },
	[1782] = { [1777] = "", [1786] = "", [1778] = "", [1776] = "", [1783] = "", [1788] = "", [1787] = "", [1781] = "" },
	[1783] = { [1777] = "", [1778] = "", [1779] = "", [1784] = "", [1782] = "", [1789] = "", [1787] = "", [1788] = "" },
	[1784] = { [1778] = "", [1785] = "", [1788] = "", [1790] = "", [1783] = "", [1789] = "", [1780] = "", [1779] = "" },
	[1785] = { [1779] = "", [2997] = "", [1790] = "", [1784] = "", [1780] = "", [2996] = "", [1789] = "" },
	[1786] = { [1782] = "", [1787] = "", [1781] = "" },
	[1787] = { [1792] = "", [1788] = "", [1783] = "", [1793] = "", [1782] = "", [1786] = "", [1781] = "" },
	[1788] = { [1793] = "", [1792] = "", [1784] = "", [1794] = "", [1782] = "", [1789] = "", [1787] = "", [1783] = "" },
	[1789] = { [1788] = "", [1785] = "", [1793] = "", [1790] = "", [1783] = "", [1784] = "", [1795] = "", [1794] = "" },
	[1790] = { [2997] = "", [1785] = "", [2996] = "", [1784] = "", [1789] = "", [1795] = "", [1794] = "" },
	[1792] = { [1793] = "", [1798] = "", [1797] = "", [1788] = "", [1787] = "" },
	[1793] = { [1792] = "", [1798] = "", [1799] = "", [1797] = "", [1794] = "", [1789] = "", [1787] = "", [1788] = "" },
	[1794] = { [1793] = "", [1800] = "", [1798] = "", [1790] = "", [1788] = "", [1789] = "", [1795] = "", [1799] = "" },
	[1795] = { [1799] = "", [1800] = "", [1790] = "", [1794] = "", [1789] = "", [2996] = "" },
	[1797] = { [1792] = "", [1803] = "", [1802] = "", [1793] = "", [1801] = "", [1798] = "" },
	[1798] = { [1792] = "", [1802] = "", [1804] = "", [1797] = "", [1794] = "", [1799] = "", [1793] = "", [1803] = "" },
	[1799] = { [1793] = "", [1798] = "", [1803] = "", [1804] = "", [1794] = "", [1805] = "", [1795] = "", [1800] = "" },
	[1800] = { [1799] = "", [1804] = "", [1794] = "", [2921] = "", [1795] = "", [1805] = "" },
	[1801] = { [1807] = "", [1806] = "", [1802] = "", [2999] = "", [2998] = "", [1797] = "" },
	[1802] = { [1807] = "", [1806] = "", [1797] = "", [1808] = "", [1798] = "", [1801] = "", [1803] = "" },
	[1803] = { [1799] = "", [1798] = "", [1807] = "", [1797] = "", [1808] = "", [1802] = "", [1804] = "", [1809] = "" },
	[1804] = { [1803] = "", [1798] = "", [1808] = "", [1800] = "", [1810] = "", [1805] = "", [1799] = "", [1809] = "" },
	[1805] = { [1799] = "", [1800] = "", [1804] = "", [1810] = "", [2921] = "", [2920] = "", [1809] = "" },
	[1806] = { [1807] = "", [3000] = "", [2999] = "", [1802] = "", [2998] = "", [1812] = "", [1801] = "", [1811] = "" },
	[1807] = { [1803] = "", [1806] = "", [1811] = "", [1802] = "", [1808] = "", [1813] = "", [1801] = "", [1812] = "" },
	[1808] = { [1807] = "", [1814] = "", [1812] = "", [1802] = "", [1804] = "", [1813] = "", [1803] = "", [1809] = "" },
	[1809] = { [1803] = "", [1814] = "", [1813] = "", [1804] = "", [1808] = "", [1805] = "", [1815] = "", [1810] = "" },
	[1810] = { [1805] = "", [1815] = "", [2915] = "", [1804] = "", [1814] = "", [2921] = "", [2920] = "", [1809] = "" },
	[1811] = { [1807] = "", [1816] = "", [1806] = "", [1817] = "", [3000] = "", [2999] = "", [3001] = "", [1812] = "" },
	[1812] = { [1807] = "", [1806] = "", [1816] = "", [1817] = "", [1808] = "", [1818] = "", [1813] = "", [1811] = "" },
	[1813] = { [1807] = "", [1814] = "", [1809] = "", [1817] = "", [1808] = "", [1818] = "", [1819] = "", [1812] = "" },
	[1814] = { [1808] = "", [1815] = "", [1810] = "", [1813] = "", [1819] = "", [1818] = "", [1820] = "", [1809] = "" },
	[1815] = { [1814] = "", [2920] = "", [2915] = "", [1810] = "", [1819] = "", [1820] = "", [1809] = "" },
	[1816] = { [3000] = "", [1812] = "", [1821] = "", [1817] = "", [1822] = "", [3002] = "", [3001] = "", [1811] = "" },
	[1817] = { [1823] = "", [1816] = "", [1821] = "", [1813] = "", [1822] = "", [1818] = "", [1812] = "", [1811] = "" },
	[1818] = { [1823] = "", [1814] = "", [1822] = "", [1813] = "", [1819] = "", [1824] = "", [1817] = "", [1812] = "" },
	[1819] = { [1823] = "", [1814] = "", [1815] = "", [1813] = "", [1825] = "", [1818] = "", [1820] = "", [1824] = "" },
	[1820] = { [1815] = "", [3023] = "", [3017] = "", [1819] = "", [1825] = "", [1814] = "", [1824] = "" },
	[1821] = { [3003] = "", [1826] = "", [3001] = "", [1817] = "", [1822] = "", [3002] = "", [1827] = "", [1816] = "" },
	[1822] = { [1823] = "", [1816] = "", [1821] = "", [1817] = "", [1826] = "", [1818] = "", [1827] = "", [1828] = "" },
	[1823] = { [1824] = "", [1829] = "", [1819] = "", [1817] = "", [1822] = "", [1818] = "", [1827] = "", [1828] = "" },
	[1824] = { [1823] = "", [1829] = "", [1830] = "", [1825] = "", [1819] = "", [1818] = "", [1820] = "", [1828] = "" },
	[1825] = { [1829] = "", [1830] = "", [3023] = "", [1819] = "", [3017] = "", [1820] = "", [1824] = "" },
	[1826] = { [3011] = "", [3003] = "", [1821] = "", [3008] = "", [1822] = "", [3002] = "", [1827] = "", [3004] = "" },
	[1827] = { [1823] = "", [1826] = "", [1821] = "", [1822] = "", [3012] = "", [3011] = "", [1828] = "" },
	[1828] = { [1823] = "", [1829] = "", [3013] = "", [1822] = "", [3012] = "", [1827] = "", [1824] = "" },
	[1829] = { [1823] = "", [1830] = "", [1828] = "", [3013] = "", [1825] = "", [3014] = "", [1824] = "" },
	[1830] = { [1829] = "", [2990] = "", [3017] = "", [3015] = "", [1825] = "", [3014] = "", [1824] = "" },
	[1831] = { [1838] = "", [1832] = "", [3212] = "", [1839] = "" },
	[1832] = { [1840] = "", [1831] = "", [1839] = "", [1833] = "", [3212] = "", [3211] = "", [1838] = "" },
	[1833] = { [3237] = "Jump1", [1840] = "", [1839] = "", [3293] = "Jump", [1832] = "", [3211] = "", [1841] = "" },
	[1838] = { [1831] = "", [1839] = "", [1845] = "", [1832] = "", [3212] = "", [1846] = "" },
	[1839] = {
		[1847] = "",
		[3212] = "",
		[1833] = "",
		[1840] = "",
		[1831] = "",
		[3211] = "",
		[1838] = "",
		[1832] = "",
		[1845] = "",
		[1846] = "",
	},
	[1840] = { [3211] = "", [1847] = "", [1848] = "", [1839] = "", [1833] = "", [1832] = "", [1846] = "", [1841] = "" },
	[1841] = { [1847] = "", [1840] = "", [1848] = "", [1833] = "", [1842] = "", [1849] = "" },
	[1842] = { [1848] = "", [1841] = "", [1843] = "", [1850] = "", [1849] = "" },
	[1843] = { [1844] = "", [1851] = "", [1842] = "", [1850] = "", [1849] = "" },
	[1844] = { [1851] = "", [1843] = "", [1850] = "" },
	[1845] = { [1846] = "", [1839] = "", [1838] = "", [1852] = "", [3209] = "", [1853] = "" },
	[1846] = { [1854] = "", [1847] = "", [1840] = "", [1839] = "", [1845] = "", [1852] = "", [1838] = "", [1853] = "" },
	[1847] = { [1853] = "", [1840] = "", [1846] = "", [1839] = "", [1841] = "", [1854] = "", [1848] = "", [1855] = "" },
	[1848] = { [1854] = "", [1840] = "", [1841] = "", [1856] = "", [1842] = "", [1849] = "", [1847] = "", [1855] = "" },
	[1849] = { [1841] = "", [1857] = "", [1848] = "", [1843] = "", [1842] = "", [1850] = "", [1856] = "", [1855] = "" },
	[1850] = { [1856] = "", [1844] = "", [1851] = "", [1843] = "", [1857] = "", [1858] = "", [1842] = "", [1849] = "" },
	[1851] = { [1858] = "", [1843] = "", [1844] = "", [1850] = "", [1857] = "" },
	[1852] = { [3209] = "", [1846] = "", [3206] = "", [1845] = "", [1860] = "", [1853] = "", [1859] = "" },
	[1853] = { [1852] = "", [1854] = "", [1846] = "", [1861] = "", [1845] = "", [1860] = "", [1847] = "", [1859] = "" },
	[1854] = { [1862] = "", [1847] = "", [1846] = "", [1861] = "", [1848] = "", [1860] = "", [1855] = "", [1853] = "" },
	[1855] = { [1861] = "", [1847] = "", [1848] = "", [1862] = "", [1854] = "", [1863] = "", [1856] = "", [1849] = "" },
	[1856] = { [1864] = "", [1863] = "", [1848] = "", [1862] = "", [1857] = "", [1850] = "", [1855] = "", [1849] = "" },
	[1857] = { [1851] = "", [1863] = "", [1856] = "", [1865] = "", [1864] = "", [1850] = "", [1858] = "", [1849] = "" },
	[1858] = { [1865] = "", [1857] = "", [1850] = "", [1864] = "", [1851] = "" },
	[1859] = { [3209] = "", [1860] = "", [3206] = "", [1867] = "", [1866] = "", [1852] = "", [1853] = "" },
	[1860] = { [1866] = "", [1854] = "", [1859] = "", [1861] = "", [1867] = "", [1852] = "", [1868] = "", [1853] = "" },
	[1861] = { [1855] = "", [1854] = "", [1869] = "", [1862] = "", [1867] = "", [1860] = "", [1868] = "", [1853] = "" },
	[1862] = { [1863] = "", [1854] = "", [1869] = "", [1861] = "", [1856] = "", [1870] = "", [1868] = "", [1855] = "" },
	[1863] = { [1869] = "", [1870] = "", [1856] = "", [1862] = "", [1864] = "", [1857] = "", [1871] = "", [1855] = "" },
	[1864] = { [1870] = "", [1863] = "", [1856] = "", [1858] = "", [1871] = "", [1872] = "", [1865] = "", [1857] = "" },
	[1865] = { [1858] = "", [1864] = "", [1871] = "", [1857] = "", [1872] = "" },
	[1866] = { [1874] = "", [1873] = "", [1867] = "", [1860] = "", [3206] = "", [1859] = "" },
	[1867] = { [1874] = "", [1873] = "", [1875] = "", [1861] = "", [1860] = "", [1866] = "", [1868] = "", [1859] = "" },
	[1868] = { [1874] = "", [1862] = "", [1869] = "", [1861] = "", [1867] = "", [1860] = "", [1875] = "", [1876] = "" },
	[1869] = { [1875] = "", [1870] = "", [1876] = "", [1861] = "", [1877] = "", [1863] = "", [1868] = "", [1862] = "" },
	[1870] = { [1876] = "", [1863] = "", [1869] = "", [1862] = "", [1877] = "", [1864] = "", [1878] = "", [1871] = "" },
	[1871] = { [1877] = "", [1870] = "", [1872] = "", [1865] = "", [1864] = "", [1879] = "", [1863] = "", [1878] = "" },
	[1872] = { [1879] = "", [1865] = "", [1871] = "", [1878] = "", [1864] = "" },
	[1873] = { [1874] = "", [1867] = "", [1880] = "", [1881] = "", [1866] = "" },
	[1874] = { [1880] = "", [1868] = "", [1882] = "", [1873] = "", [1867] = "", [1866] = "", [1881] = "", [1875] = "" },
	[1875] = { [1874] = "", [1881] = "", [1882] = "", [1869] = "", [1867] = "", [1883] = "", [1868] = "", [1876] = "" },
	[1876] = { [1882] = "", [1870] = "", [1869] = "", [1883] = "", [1877] = "", [1884] = "", [1868] = "", [1875] = "" },
	[1877] = { [1883] = "", [1870] = "", [1876] = "", [1878] = "", [1871] = "", [1884] = "", [1885] = "", [1869] = "" },
	[1878] = { [1879] = "", [1870] = "", [1886] = "", [1872] = "", [1877] = "", [1884] = "", [1885] = "", [1871] = "" },
	[1879] = { [1878] = "", [1886] = "", [1871] = "", [1885] = "", [1872] = "" },
	[1880] = { [1874] = "", [1888] = "", [1873] = "", [1887] = "", [1881] = "" },
	[1881] = { [1874] = "", [1887] = "", [1888] = "", [1873] = "", [1889] = "", [1880] = "", [1875] = "", [1882] = "" },
	[1882] = { [1874] = "", [1888] = "", [1883] = "", [1876] = "", [1889] = "", [1890] = "", [1881] = "", [1875] = "" },
	[1883] = { [1889] = "", [1890] = "", [1876] = "", [1891] = "", [1877] = "", [1884] = "", [1875] = "", [1882] = "" },
	[1884] = { [1892] = "", [1878] = "", [1883] = "", [1890] = "", [1877] = "", [1885] = "", [1891] = "", [1876] = "" },
	[1885] = { [1892] = "", [1878] = "", [1886] = "", [1879] = "", [1877] = "", [1884] = "", [1891] = "", [1893] = "" },
	[1886] = { [1892] = "", [1879] = "", [1893] = "", [1885] = "", [1878] = "" },
	[1887] = { [1888] = "", [1895] = "", [1880] = "", [1881] = "", [1894] = "" },
	[1888] = { [1894] = "", [1896] = "", [1882] = "", [1889] = "", [1895] = "", [1887] = "", [1881] = "", [1880] = "" },
	[1889] = { [1895] = "", [1883] = "", [1882] = "", [1888] = "", [1896] = "", [1890] = "", [1881] = "", [1897] = "" },
	[1890] = { [1896] = "", [1882] = "", [1883] = "", [1898] = "", [1889] = "", [1884] = "", [1891] = "", [1897] = "" },
	[1891] = { [1892] = "", [1883] = "", [1890] = "", [1899] = "", [1898] = "", [1884] = "", [1885] = "", [1897] = "" },
	[1892] = { [1899] = "", [1900] = "", [1886] = "", [1898] = "", [1893] = "", [1884] = "", [1891] = "", [1885] = "" },
	[1893] = { [1892] = "", [1900] = "", [1886] = "", [3252] = "", [3243] = "", [1885] = "", [1899] = "" },
	[1894] = { [1895] = "", [1887] = "", [1888] = "" },
	[1895] = { [1888] = "", [1896] = "", [1887] = "", [1889] = "", [1894] = "" },
	[1896] = { [1888] = "", [1895] = "", [1890] = "", [1889] = "", [1897] = "" },
	[1897] = { [1890] = "", [1896] = "", [1889] = "", [1891] = "", [1898] = "" },
	[1898] = { [1899] = "", [1890] = "", [1892] = "", [1891] = "", [1897] = "" },
	[1899] = { [1892] = "", [1900] = "", [1898] = "", [3241] = "", [1891] = "", [1893] = "" },
	[1900] = { [1892] = "", [3242] = "", [1893] = "", [3243] = "", [3241] = "", [1899] = "" },
	[1906] = { [1911] = "", [1907] = "", [1912] = "" },
	[1907] = { [1911] = "", [1913] = "", [1906] = "", [1912] = "", [1908] = "" },
	[1908] = { [1914] = "", [1909] = "", [1907] = "", [1912] = "", [1913] = "" },
	[1909] = { [1914] = "", [1913] = "", [1915] = "", [1910] = "", [1908] = "" },
	[1910] = { [1914] = "", [1909] = "", [1915] = "" },
	[1911] = { [1916] = "", [1906] = "", [1907] = "", [1912] = "", [1917] = "" },
	[1912] = { [1917] = "", [1911] = "", [1916] = "", [1906] = "", [1907] = "", [1918] = "", [1913] = "", [1908] = "" },
	[1913] = { [1917] = "", [1918] = "", [1919] = "", [1909] = "", [1907] = "", [1914] = "", [1912] = "", [1908] = "" },
	[1914] = { [1910] = "", [1918] = "", [1920] = "", [1909] = "", [1913] = "", [1915] = "", [1919] = "", [1908] = "" },
	[1915] = { [1914] = "", [1909] = "", [1952] = "", [1919] = "", [1910] = "", [1920] = "" },
	[1916] = { [1922] = "", [1911] = "", [1921] = "", [1912] = "", [1917] = "" },
	[1917] = { [1922] = "", [1911] = "", [1916] = "", [1921] = "", [1913] = "", [1918] = "", [1912] = "", [1923] = "" },
	[1918] = { [1922] = "", [1914] = "", [1919] = "", [1917] = "", [1913] = "", [1924] = "", [1912] = "", [1923] = "" },
	[1919] = { [1923] = "", [1918] = "", [1915] = "", [1925] = "", [1913] = "", [1924] = "", [1914] = "", [1920] = "" },
	[1920] = { [1914] = "", [1925] = "", [1924] = "", [1919] = "", [1915] = "" },
	[1921] = { [1922] = "", [1916] = "", [1917] = "", [1927] = "", [1926] = "" },
	[1922] = { [1926] = "", [1918] = "", [1916] = "", [1917] = "", [1928] = "", [1921] = "", [1927] = "", [1923] = "" },
	[1923] = { [1922] = "", [1918] = "", [1927] = "", [1917] = "", [1928] = "", [1924] = "", [1919] = "", [1929] = "" },
	[1924] = { [1928] = "", [1918] = "", [1920] = "", [1929] = "", [1925] = "", [1930] = "", [1919] = "", [1923] = "" },
	[1925] = { [1929] = "", [1930] = "", [1924] = "", [1919] = "", [1920] = "" },
	[1926] = { [1922] = "", [1932] = "", [1927] = "", [1921] = "", [1931] = "" },
	[1927] = { [1922] = "", [1932] = "", [1926] = "", [1921] = "", [1928] = "", [1931] = "", [1923] = "", [1933] = "" },
	[1928] = { [1922] = "", [1932] = "", [1927] = "", [1929] = "", [1934] = "", [1924] = "", [1933] = "", [1923] = "" },
	[1929] = { [1933] = "", [1925] = "", [1935] = "", [1930] = "", [1934] = "", [1924] = "", [1928] = "", [1923] = "" },
	[1930] = { [1929] = "", [1925] = "", [1935] = "", [1934] = "", [1924] = "" },
	[1931] = { [1932] = "", [1927] = "", [1926] = "" },
	[1932] = { [3253] = "", [1927] = "", [3254] = "", [1931] = "", [1928] = "", [1926] = "", [1933] = "" },
	[1933] = { [3253] = "", [1932] = "", [1927] = "", [1929] = "", [1934] = "", [3254] = "", [1928] = "" },
	[1934] = { [3253] = "", [3254] = "", [1929] = "", [1928] = "", [1935] = "", [1930] = "", [1933] = "" },
	[1935] = { [1930] = "", [1934] = "", [1929] = "" },
	[1936] = { [1940] = "", [1937] = "" },
	[1937] = { [1936] = "", [1938] = "" },
	[1938] = { [1937] = "", [1943] = "", [1939] = "" },
	[1939] = { [1938] = "", [1943] = "" },
	[1940] = { [1936] = "", [1945] = "", [1944] = "" },
	[1943] = { [1947] = "", [1946] = "", [1938] = "", [1939] = "" },
	[1944] = { [1948] = "", [1940] = "", [1945] = "", [1949] = "" },
	[1945] = { [1948] = "", [1940] = "", [1946] = "", [1944] = "", [1949] = "", [1950] = "" },
	[1946] = { [1947] = "", [1950] = "", [1945] = "", [1949] = "", [1943] = "", [1951] = "" },
	[1947] = { [1950] = "", [1946] = "", [1951] = "", [1943] = "" },
	[1948] = { [1945] = "", [1944] = "", [1953] = "", [1949] = "", [1952] = "" },
	[1949] = { [1948] = "", [1950] = "", [1945] = "", [1944] = "", [1953] = "", [1946] = "", [1954] = "", [1952] = "" },
	[1950] = { [1947] = "", [1955] = "", [1945] = "", [1953] = "", [1949] = "", [1951] = "", [1954] = "", [1946] = "" },
	[1951] = { [1947] = "", [1955] = "", [1946] = "", [1954] = "", [1950] = "" },
	[1952] = { [1957] = "", [1915] = "", [1953] = "", [1956] = "", [1949] = "", [1948] = "" },
	[1953] = { [1948] = "", [1950] = "", [1957] = "", [1958] = "", [1949] = "", [1956] = "", [1954] = "", [1952] = "" },
	[1954] = { [1958] = "", [1950] = "", [1957] = "", [1959] = "", [1953] = "", [1955] = "", [1951] = "", [1949] = "" },
	[1955] = { [1958] = "", [1950] = "", [1959] = "", [1984] = "", [1982] = "", [1951] = "", [1954] = "" },
	[1956] = { [1957] = "", [1953] = "", [3290] = "", [1961] = "", [3305] = "", [1952] = "" },
	[1957] = { [1958] = "", [1962] = "", [1961] = "", [1953] = "", [1956] = "", [1954] = "", [1952] = "" },
	[1958] = { [1957] = "", [1962] = "", [1961] = "", [1959] = "", [1953] = "", [1955] = "", [1954] = "", [1963] = "" },
	[1959] = { [1958] = "", [1955] = "", [1984] = "", [1986] = "", [1963] = "", [1982] = "", [1954] = "", [1962] = "" },
	[1961] = { [1958] = "", [1962] = "", [1965] = "", [3290] = "", [3305] = "", [1956] = "", [1966] = "", [1957] = "" },
	[1962] = { [1957] = "", [1959] = "", [1965] = "", [1961] = "", [1963] = "", [1967] = "", [1966] = "", [1958] = "" },
	[1963] = { [1958] = "", [1962] = "", [1984] = "", [1959] = "", [1967] = "", [1986] = "", [1966] = "", [1988] = "" },
	[1965] = { [3291] = "", [1962] = "", [1970] = "", [1961] = "", [3304] = "", [3290] = "", [1966] = "", [1969] = "" },
	[1966] = { [1970] = "", [1962] = "", [1965] = "", [1961] = "", [1967] = "", [1963] = "", [1969] = "", [1971] = "" },
	[1967] = { [1986] = "", [1962] = "", [1970] = "", [1988] = "", [1963] = "", [1990] = "", [1966] = "", [1971] = "" },
	[1969] = { [3291] = "", [1970] = "", [1974] = "", [1973] = "", [1966] = "", [1965] = "" },
	[1970] = { [1969] = "", [1967] = "", [1965] = "", [1975] = "", [1974] = "", [1973] = "", [1966] = "", [1971] = "" },
	[1971] = { [1988] = "", [1990] = "", [1970] = "", [1992] = "", [1967] = "", [1974] = "", [1966] = "", [1975] = "" },
	[1973] = { [3291] = "", [1970] = "", [1978] = "", [1974] = "", [1977] = "", [1969] = "" },
	[1974] = { [1977] = "", [1975] = "", [1970] = "", [1978] = "", [1979] = "", [1973] = "", [1969] = "", [1971] = "" },
	[1975] = { [1990] = "", [1992] = "", [1970] = "", [1978] = "", [1979] = "", [1994] = "", [1974] = "", [1971] = "" },
	[1977] = { [3260] = "", [3257] = "", [1978] = "", [1973] = "", [1974] = "" },
	[1978] = { [2344] = "", [2343] = "", [1975] = "", [1979] = "", [1973] = "", [1977] = "", [1974] = "" },
	[1979] = { [2344] = "", [2343] = "", [1975] = "", [1978] = "", [1974] = "", [1996] = "", [1994] = "" },
	[1980] = { [1982] = "", [1981] = "" },
	[1981] = { [1980] = "", [1982] = "" },
	[1982] = { [1984] = "", [1980] = "", [1981] = "", [1985] = "" },
	[1984] = { [1987] = "", [1986] = "", [1982] = "", [1985] = "" },
	[1985] = { [1984] = "", [1987] = "", [1986] = "", [1982] = "" },
	[1986] = { [1984] = "", [1987] = "", [1988] = "", [1985] = "", [1989] = "" },
	[1987] = { [1984] = "", [1986] = "", [1988] = "", [1989] = "", [1985] = "" },
	[1988] = { [1987] = "", [1990] = "", [1986] = "", [1991] = "", [1989] = "" },
	[1989] = { [1987] = "", [1990] = "", [1986] = "", [1991] = "", [1988] = "" },
	[1990] = { [1988] = "", [1993] = "", [1992] = "", [1991] = "", [1989] = "" },
	[1991] = { [1990] = "", [1988] = "", [1993] = "", [1992] = "", [1989] = "" },
	[1992] = { [1990] = "", [1991] = "", [1993] = "", [1995] = "", [1994] = "" },
	[1993] = { [1990] = "", [1991] = "", [1994] = "", [3466] = "", [1995] = "", [1992] = "" },
	[1994] = { [1997] = "", [1992] = "", [1993] = "", [1996] = "", [1995] = "" },
	[1995] = { [1997] = "", [2842] = "", [1992] = "", [1994] = "", [3466] = "", [1996] = "", [1993] = "" },
	[1996] = { [2804] = "", [1997] = "", [1994] = "", [2348] = "", [1995] = "", [2347] = "" },
	[1997] = { [2804] = "", [2842] = "", [1994] = "", [1996] = "", [1995] = "" },
	[1998] = { [1999] = "", [2005] = "", [1843] = "", [1850] = "", [2006] = "" },
	[1999] = { [2006] = "", [2005] = "", [1998] = "" },
	[2005] = { [1857] = "", [2006] = "", [1843] = "", [2013] = "", [2012] = "", [1850] = "", [1998] = "", [1999] = "" },
	[2006] = { [2012] = "", [1999] = "", [2005] = "", [2013] = "", [1998] = "" },
	[2010] = { [2017] = "", [2011] = "", [2018] = "" },
	[2011] = { [1956] = "", [2010] = "", [2018] = "", [2017] = "", [1952] = "" },
	[2012] = { [1864] = "", [2020] = "", [2005] = "", [2013] = "", [1857] = "", [2019] = "", [1850] = "", [2006] = "" },
	[2013] = { [2019] = "", [2020] = "", [2005] = "", [2012] = "", [2006] = "" },
	[2017] = { [2024] = "", [2010] = "", [2023] = "", [2011] = "", [3292] = "", [2018] = "" },
	[2018] = { [1961] = "", [2024] = "", [2010] = "", [2017] = "", [2011] = "", [1956] = "", [3292] = "" },
	[2019] = { [1871] = "", [2020] = "", [1864] = "", [2013] = "", [2012] = "", [2027] = "", [1857] = "", [2026] = "" },
	[2020] = { [2026] = "", [2019] = "", [2013] = "", [2012] = "", [2027] = "", [2021] = "", [2028] = "" },
	[2021] = { [2020] = "", [2022] = "", [2028] = "", [3296] = "Jump1", [2029] = "", [2027] = "" },
	[2022] = { [2021] = "", [3295] = "Jump1", [2028] = "", [2023] = "", [2029] = "", [2030] = "" },
	[2023] = { [2024] = "", [2031] = "", [3294] = "Jump1", [2030] = "", [2029] = "", [2017] = "", [2022] = "" },
	[2024] = { [2031] = "", [2018] = "", [2023] = "", [3292] = "", [2030] = "", [2017] = "" },
	[2026] = { [2033] = "", [2020] = "", [1878] = "", [1871] = "", [2034] = "", [2027] = "", [1864] = "", [2019] = "" },
	[2027] = { [2033] = "", [2020] = "", [2021] = "", [2035] = "", [2034] = "", [2019] = "", [2026] = "", [2028] = "" },
	[2028] = { [2034] = "", [2020] = "", [2022] = "", [2035] = "", [2029] = "", [2021] = "", [2036] = "", [2027] = "" },
	[2029] = { [2023] = "", [2035] = "", [2022] = "", [2030] = "", [2037] = "", [2021] = "", [2036] = "", [2028] = "" },
	[2030] = { [2031] = "", [2024] = "", [2022] = "", [2023] = "", [2029] = "", [2038] = "", [2036] = "", [2037] = "" },
	[2031] = { [2039] = "", [2038] = "", [2037] = "", [2023] = "", [3292] = "", [2030] = "", [2024] = "" },
	[2033] = { [2026] = "", [1878] = "", [1871] = "", [2041] = "", [2034] = "", [2027] = "", [1885] = "", [2040] = "" },
	[2034] = { [2033] = "", [2035] = "", [2040] = "", [2041] = "", [2026] = "", [2027] = "", [2042] = "", [2028] = "" },
	[2035] = { [2042] = "", [2041] = "", [2029] = "", [2043] = "", [2034] = "", [2027] = "", [2036] = "", [2028] = "" },
	[2036] = { [2042] = "", [2035] = "", [2030] = "", [2043] = "", [2029] = "", [2044] = "", [2037] = "", [2028] = "" },
	[2037] = { [2043] = "", [2045] = "", [2031] = "", [2030] = "", [2029] = "", [2044] = "", [2036] = "", [2038] = "" },
	[2038] = { [2031] = "", [2039] = "", [2045] = "", [2037] = "", [2030] = "", [2046] = "", [2044] = "", [3292] = "" },
	[2039] = { [2045] = "", [2031] = "", [3292] = "", [2046] = "", [1973] = "", [1969] = "", [2038] = "" },
	[2040] = { [2033] = "", [1878] = "", [2041] = "", [2034] = "", [1885] = "" },
	[2041] = { [2033] = "", [2035] = "", [2034] = "", [2042] = "", [2040] = "" },
	[2042] = { [2035] = "", [2041] = "", [2034] = "", [2036] = "", [2043] = "" },
	[2043] = { [2042] = "", [2035] = "", [2044] = "", [2036] = "", [2037] = "" },
	[2044] = { [2043] = "", [2045] = "", [2038] = "", [2036] = "", [2037] = "" },
	[2045] = { [2039] = "", [2046] = "", [2044] = "", [2038] = "", [2037] = "" },
	[2046] = { [2039] = "", [2045] = "", [1973] = "", [1977] = "", [2038] = "" },
	[2047] = { [2048] = "", [2051] = "", [2052] = "" },
	[2048] = { [2052] = "", [2105] = "", [2053] = "", [2049] = "", [2051] = "", [2047] = "" },
	[2049] = { [2106] = "", [2048] = "", [2054] = "", [2053] = "", [2050] = "", [2105] = "", [2052] = "" },
	[2050] = { [2106] = "", [2105] = "", [2053] = "", [2049] = "", [2107] = "", [2054] = "" },
	[2051] = { [2056] = "", [2047] = "", [2048] = "", [2052] = "", [2055] = "" },
	[2052] = {
		[2048] = "",
		[2047] = "",
		[2051] = "",
		[3635] = "",
		[2056] = "",
		[2053] = "",
		[2049] = "",
		[2055] = "",
		[2057] = "",
	},
	[2053] = { [2056] = "", [2052] = "", [2054] = "", [2050] = "", [2049] = "", [2048] = "", [2057] = "" },
	[2054] = { [2053] = "", [2050] = "", [2049] = "", [2057] = "" },
	[2055] = { [2056] = "", [2052] = "", [2060] = "", [2051] = "", [2059] = "" },
	[2056] = { [2059] = "", [2052] = "", [2053] = "", [2057] = "", [2061] = "", [2060] = "", [2051] = "", [2055] = "" },
	[2057] = { [2053] = "", [2056] = "", [2054] = "", [2061] = "", [2062] = "", [2060] = "", [2052] = "" },
	[2059] = { [2056] = "", [2064] = "", [3468] = "", [3467] = "", [2063] = "", [2060] = "", [2055] = "" },
	[2060] = { [2063] = "", [2056] = "", [2064] = "", [2057] = "", [2061] = "", [2065] = "", [2059] = "", [2055] = "" },
	[2061] = { [2064] = "", [2056] = "", [2065] = "", [2062] = "", [2066] = "", [2060] = "", [2057] = "" },
	[2062] = { [2065] = "", [2061] = "", [2066] = "", [2057] = "" },
	[2063] = { [2068] = "", [2067] = "", [2064] = "", [2060] = "", [2059] = "" },
	[2064] = { [2068] = "", [2067] = "", [2065] = "", [2069] = "", [2061] = "", [2063] = "", [2060] = "", [2059] = "" },
	[2065] = { [2068] = "", [2062] = "", [2064] = "", [2070] = "", [2061] = "", [2066] = "", [2060] = "", [2069] = "" },
	[2066] = { [2065] = "", [2070] = "", [2061] = "", [2062] = "", [2069] = "" },
	[2067] = { [2068] = "", [2072] = "", [2064] = "", [2071] = "", [3466] = "", [2063] = "" },
	[2068] = { [2073] = "", [2067] = "", [2064] = "", [2065] = "", [2071] = "", [2069] = "", [2072] = "", [2063] = "" },
	[2069] = { [2068] = "", [2072] = "", [2064] = "", [2070] = "", [2074] = "", [2066] = "", [2073] = "", [2065] = "" },
	[2070] = { [2065] = "", [2074] = "", [2066] = "", [2073] = "", [2069] = "" },
	[2071] = { [2068] = "", [2067] = "", [2842] = "", [2072] = "" },
	[2072] = { [2068] = "", [2067] = "", [2073] = "", [2071] = "", [2069] = "" },
	[2073] = { [2068] = "", [2072] = "", [2074] = "", [2070] = "", [2069] = "" },
	[2074] = { [2070] = "", [2073] = "", [2069] = "" },
	[2075] = { [2079] = "", [2078] = "", [2076] = "" },
	[2076] = { [2077] = "", [2075] = "", [2080] = "", [2078] = "", [2079] = "" },
	[2077] = { [2080] = "", [2079] = "", [2076] = "" },
	[2078] = { [2075] = "", [2079] = "", [2082] = "", [2081] = "", [2076] = "" },
	[2079] = { [3465] = "", [2077] = "", [2082] = "", [2081] = "", [2075] = "", [2080] = "", [2078] = "", [2076] = "" },
	[2080] = { [2120] = "", [2077] = "", [2079] = "", [2082] = "", [3465] = "", [2076] = "" },
	[2081] = { [2082] = "", [2079] = "", [2084] = "", [2078] = "", [2085] = "" },
	[2082] = { [3465] = "", [2079] = "", [2084] = "", [2085] = "", [2080] = "", [2078] = "", [2081] = "" },
	[2084] = { [2085] = "", [2087] = "", [2088] = "", [2081] = "", [2082] = "" },
	[2085] = { [2082] = "", [2087] = "", [2088] = "", [2084] = "", [2081] = "", [3465] = "" },
	[2087] = { [2090] = "", [2085] = "", [2088] = "", [2091] = "", [2084] = "" },
	[2088] = { [2090] = "", [2085] = "", [2087] = "", [2084] = "", [3465] = "", [2091] = "" },
	[2090] = { [2093] = "", [2094] = "", [2087] = "", [2088] = "", [2091] = "" },
	[2091] = { [2090] = "", [2093] = "", [2094] = "", [2087] = "", [2088] = "" },
	[2093] = { [2090] = "", [2094] = "", [2097] = "", [2091] = "", [2096] = "" },
	[2094] = { [2090] = "", [2093] = "", [3469] = "", [2096] = "", [2097] = "", [2091] = "" },
	[2096] = { [2093] = "", [2094] = "", [2100] = "", [2097] = "", [2099] = "" },
	[2097] = { [2093] = "", [2096] = "", [2100] = "", [3469] = "", [2099] = "", [2094] = "" },
	[2099] = { [2103] = "", [2096] = "", [2100] = "", [2097] = "", [3472] = "" },
	[2100] = { [2103] = "", [2096] = "", [3468] = "", [3469] = "", [2097] = "", [2099] = "", [3472] = "" },
	[2103] = { [2107] = "", [3468] = "", [2105] = "", [2100] = "", [2106] = "", [2099] = "", [3472] = "" },
	[2105] = { [2106] = "", [2048] = "", [2103] = "", [2049] = "", [2050] = "", [3472] = "" },
	[2106] = { [2107] = "", [2103] = "", [2105] = "", [3468] = "", [2049] = "", [2050] = "", [3472] = "" },
	[2107] = { [2106] = "", [2103] = "", [3468] = "", [2050] = "" },
	[2120] = { [2121] = "", [3465] = "", [2080] = "" },
	[2121] = { [2122] = "", [2120] = "" },
	[2122] = { [2123] = "", [2121] = "" },
	[2123] = { [2124] = "", [2122] = "" },
	[2124] = { [2123] = "", [2125] = "" },
	[2125] = { [2126] = "", [2124] = "" },
	[2126] = { [2125] = "", [2127] = "" },
	[2127] = { [2126] = "", [2128] = "" },
	[2128] = { [2127] = "", [2129] = "" },
	[2129] = { [2130] = "", [2128] = "" },
	[2130] = { [2129] = "", [2131] = "" },
	[2131] = { [2130] = "" },
	[2144] = { [2148] = "", [2149] = "", [2145] = "" },
	[2145] = { [2146] = "", [2149] = "", [2144] = "", [2150] = "", [2148] = "" },
	[2146] = { [2147] = "", [2149] = "", [2151] = "", [2150] = "", [2145] = "" },
	[2147] = { [2146] = "", [2151] = "", [2150] = "" },
	[2148] = {
		[3471] = "",
		[2149] = "",
		[2144] = "",
		[2152] = "",
		[3470] = "",
		[3468] = "",
		[3469] = "",
		[2153] = "",
		[2145] = "",
	},
	[2149] = { [2148] = "", [2152] = "", [2153] = "", [2146] = "", [2144] = "", [2154] = "", [2150] = "", [2145] = "" },
	[2150] = { [2146] = "", [2153] = "", [2155] = "", [2149] = "", [2147] = "", [2154] = "", [2151] = "", [2145] = "" },
	[2151] = { [2146] = "", [2155] = "", [2154] = "", [2150] = "", [2147] = "" },
	[2152] = { [2148] = "", [3468] = "", [2153] = "", [2149] = "", [2156] = "", [2157] = "", [2107] = "" },
	[2153] = { [2148] = "", [2156] = "", [2150] = "", [2149] = "", [2158] = "", [2154] = "", [2157] = "", [2152] = "" },
	[2154] = { [2158] = "", [2157] = "", [2153] = "", [2149] = "", [2151] = "", [2159] = "", [2150] = "", [2155] = "" },
	[2155] = { [2158] = "", [2159] = "", [2154] = "", [2150] = "", [2151] = "" },
	[2156] = { [2153] = "", [2100] = "", [2050] = "", [2157] = "", [2152] = "" },
	[2157] = { [2158] = "", [2153] = "", [3471] = "", [3470] = "", [2156] = "", [2154] = "", [2152] = "" },
	[2158] = { [3470] = "", [2155] = "", [3471] = "", [2153] = "", [2154] = "", [2159] = "", [2157] = "" },
	[2159] = { [2158] = "", [3471] = "", [3470] = "", [2154] = "", [2155] = "" },
	[2168] = {
		[3623] = "Jump1",
		[3622] = "Jump1",
		[2170] = "",
		[3604] = "",
		[2172] = "",
		[3605] = "",
		[2171] = "",
		[2169] = "",
	},
	[2169] = { [2172] = "", [3604] = "", [2168] = "", [3605] = "", [2171] = "" },
	[2170] = { [2174] = "", [3624] = "Jump1", [2168] = "", [3623] = "Jump1", [2171] = "", [2173] = "" },
	[2171] = {
		[2174] = "",
		[2175] = "",
		[2173] = "",
		[2169] = "",
		[2168] = "",
		[3623] = "Jump1",
		[2172] = "",
		[2170] = "",
	},
	[2172] = { [2174] = "", [2175] = "", [2168] = "", [2171] = "", [2169] = "" },
	[2173] = {
		[2174] = "",
		[3624] = "Jump1",
		[2176] = "",
		[3623] = "Jump1",
		[3620] = "",
		[2177] = "",
		[2171] = "",
		[2170] = "",
	},
	[2174] = { [2176] = "", [2175] = "", [2178] = "", [2173] = "", [2172] = "", [2177] = "", [2171] = "", [2170] = "" },
	[2175] = { [2174] = "", [2178] = "", [2172] = "", [2177] = "", [2171] = "" },
	[2176] = { [2174] = "", [807] = "", [3624] = "Jump1", [3620] = "", [806] = "", [2177] = "", [2173] = "" },
	[2177] = { [807] = "", [2178] = "", [2173] = "", [2174] = "", [2175] = "", [2176] = "", [808] = "" },
	[2178] = { [2174] = "", [808] = "", [2177] = "", [809] = "", [2175] = "" },
	[2179] = { [2820] = "", [2180] = "", [2819] = "", [1320] = "", [2183] = "", [1319] = "", [2184] = "" },
	[2180] = { [1321] = "", [2183] = "", [2179] = "", [1320] = "", [2185] = "", [2181] = "", [1319] = "", [2184] = "" },
	[2181] = { [1322] = "", [2180] = "", [2185] = "", [1321] = "", [1320] = "", [2186] = "", [2182] = "", [2184] = "" },
	[2182] = { [1322] = "", [1321] = "", [2185] = "", [905] = "", [897] = "", [2186] = "", [901] = "", [2181] = "" },
	[2183] = { [2180] = "", [2179] = "", [2188] = "", [2184] = "", [2818] = "", [2819] = "", [2187] = "" },
	[2184] = { [2183] = "", [2180] = "", [2179] = "", [2188] = "", [2189] = "", [2181] = "", [2185] = "", [2187] = "" },
	[2185] = { [2188] = "", [2180] = "", [2186] = "", [2190] = "", [2189] = "", [2181] = "", [2182] = "", [2184] = "" },
	[2186] = { [901] = "", [905] = "", [2185] = "", [2190] = "", [2189] = "", [2181] = "", [2182] = "", [909] = "" },
	[2187] = { [2183] = "", [2818] = "", [2188] = "", [2191] = "", [2184] = "", [2819] = "", [2192] = "" },
	[2188] = { [2191] = "", [2183] = "", [2185] = "", [2193] = "", [2189] = "", [2192] = "", [2187] = "", [2184] = "" },
	[2189] = { [2192] = "", [2194] = "", [2185] = "", [2188] = "", [2193] = "", [2186] = "", [2190] = "", [2184] = "" },
	[2190] = { [2193] = "", [909] = "", [2185] = "", [905] = "", [2189] = "", [2186] = "", [913] = "", [2194] = "" },
	[2191] = { [2362] = "", [2195] = "", [2364] = "", [2188] = "", [2196] = "", [2192] = "", [2187] = "" },
	[2192] = { [2189] = "", [2195] = "", [2197] = "", [2188] = "", [2191] = "", [2193] = "", [2196] = "", [2187] = "" },
	[2193] = { [2196] = "", [2190] = "", [2194] = "", [2188] = "", [2189] = "", [2198] = "", [2197] = "", [2192] = "" },
	[2194] = { [917] = "", [2197] = "", [2189] = "", [2190] = "", [2193] = "", [2198] = "", [913] = "", [909] = "" },
	[2195] = { [2362] = "", [2200] = "", [2364] = "", [2192] = "", [2191] = "", [2366] = "", [2199] = "", [2196] = "" },
	[2196] = { [2199] = "", [2195] = "", [2193] = "", [2197] = "", [2191] = "", [2201] = "", [2200] = "", [2192] = "" },
	[2197] = { [2202] = "", [2196] = "", [2194] = "", [2201] = "", [2193] = "", [2198] = "", [2200] = "", [2192] = "" },
	[2198] = { [2202] = "", [921] = "", [917] = "", [2197] = "", [2193] = "", [2201] = "", [913] = "", [2194] = "" },
	[2199] = { [2195] = "", [2364] = "", [2366] = "", [2200] = "", [2196] = "" },
	[2200] = { [2195] = "", [2201] = "", [2197] = "", [2199] = "", [2196] = "" },
	[2201] = { [2202] = "", [2197] = "", [2198] = "", [2200] = "", [2196] = "" },
	[2202] = { [2197] = "", [921] = "", [2198] = "", [917] = "", [2201] = "" },
	[2203] = { [2210] = "", [2211] = "", [2808] = "", [2358] = "", [2204] = "" },
	[2204] = { [2210] = "", [2211] = "", [2205] = "", [2359] = "", [2212] = "", [2203] = "", [2358] = "", [2808] = "" },
	[2205] = {
		[2211] = "",
		[2355] = "",
		[2206] = "",
		[2359] = "",
		[2204] = "",
		[2212] = "",
		[2360] = "",
		[2358] = "",
		[2213] = "",
	},
	[2206] = { [2360] = "", [2205] = "", [2359] = "", [2214] = "", [2212] = "", [2207] = "", [2358] = "", [2213] = "" },
	[2207] = {
		[2360] = "",
		[2856] = "",
		[2206] = "",
		[2208] = "",
		[2213] = "",
		[2214] = "",
		[2855] = "",
		[2359] = "",
		[2357] = "",
		[2215] = "",
	},
	[2208] = { [2360] = "", [2856] = "", [2214] = "", [2207] = "", [2846] = "", [2215] = "" },
	[2210] = { [2211] = "", [2217] = "", [2203] = "", [2218] = "", [2204] = "" },
	[2211] = { [2210] = "", [2212] = "", [2219] = "", [2217] = "", [2205] = "", [2218] = "", [2203] = "", [2204] = "" },
	[2212] = { [2213] = "", [2205] = "", [2219] = "", [2211] = "", [2206] = "", [2218] = "", [2220] = "", [2204] = "" },
	[2213] = { [2221] = "", [2212] = "", [2219] = "", [2214] = "", [2206] = "", [2207] = "", [2220] = "", [2205] = "" },
	[2214] = { [2220] = "", [2222] = "", [2206] = "", [2215] = "", [2221] = "", [2207] = "", [2208] = "", [2213] = "" },
	[2215] = { [2221] = "", [2222] = "", [2214] = "", [2207] = "", [2208] = "", [2846] = "" },
	[2217] = { [2210] = "", [2211] = "" },
	[2218] = { [2210] = "", [2211] = "", [2224] = "", [2212] = "", [2226] = "", [2219] = "", [2225] = "" },
	[2219] = { [2225] = "", [2212] = "", [2227] = "", [2211] = "", [2226] = "", [2218] = "", [2220] = "", [2213] = "" },
	[2220] = { [2214] = "", [2212] = "", [2219] = "", [2228] = "", [2221] = "", [2226] = "", [2227] = "", [2213] = "" },
	[2221] = { [2215] = "", [2222] = "", [2227] = "", [2214] = "", [2229] = "", [2228] = "", [2220] = "", [2213] = "" },
	[2222] = { [2228] = "", [2214] = "", [2221] = "", [2229] = "", [2215] = "" },
	[2224] = { [2232] = "", [2231] = "", [2218] = "", [2812] = "", [2225] = "" },
	[2225] = { [2219] = "", [2232] = "", [2231] = "", [2218] = "", [2224] = "", [2226] = "", [2233] = "" },
	[2226] = { [2233] = "", [2232] = "", [2219] = "", [2234] = "", [2227] = "", [2218] = "", [2220] = "", [2225] = "" },
	[2227] = { [2233] = "", [2235] = "", [2219] = "", [2228] = "", [2221] = "", [2226] = "", [2220] = "", [2234] = "" },
	[2228] = { [2229] = "", [2222] = "", [2227] = "", [2235] = "", [2221] = "", [2236] = "", [2220] = "", [2234] = "" },
	[2229] = { [2235] = "", [2222] = "", [2228] = "", [2221] = "", [2236] = "" },
	[2231] = { [2232] = "", [2814] = "", [2239] = "", [2812] = "", [2224] = "", [2238] = "", [2225] = "" },
	[2232] = { [2238] = "", [2240] = "", [2226] = "", [2231] = "", [2233] = "", [2224] = "", [2239] = "", [2225] = "" },
	[2233] = { [2239] = "", [2232] = "", [2227] = "", [2241] = "", [2234] = "", [2226] = "", [2240] = "", [2225] = "" },
	[2234] = { [2228] = "", [2240] = "", [2227] = "", [2241] = "", [2242] = "", [2226] = "", [2235] = "", [2233] = "" },
	[2235] = { [2241] = "", [2229] = "", [2227] = "", [2228] = "", [2243] = "", [2242] = "", [2236] = "", [2234] = "" },
	[2236] = { [2242] = "", [2243] = "", [2228] = "", [2229] = "", [2235] = "" },
	[2238] = { [2239] = "", [2232] = "", [2809] = "", [2231] = "", [872] = "", [2812] = "", [2245] = "", [2246] = "" },
	[2239] = { [2240] = "", [2232] = "", [2233] = "", [2231] = "", [2247] = "", [2238] = "", [2245] = "", [2246] = "" },
	[2240] = { [2246] = "", [2232] = "", [2234] = "", [2239] = "", [2247] = "", [2248] = "", [2241] = "", [2233] = "" },
	[2241] = { [2247] = "", [2240] = "", [2235] = "", [2242] = "", [2248] = "", [2249] = "", [2234] = "", [2233] = "" },
	[2242] = { [2248] = "", [2249] = "", [2243] = "", [2235] = "", [2250] = "", [2241] = "", [2236] = "", [2234] = "" },
	[2243] = { [2249] = "", [2235] = "", [2250] = "", [2236] = "", [2242] = "" },
	[2245] = { [2253] = "", [2809] = "", [876] = "", [2239] = "", [2252] = "", [2238] = "", [872] = "", [2246] = "" },
	[2246] = { [2253] = "", [2240] = "", [2252] = "", [2239] = "", [2247] = "", [2238] = "", [2245] = "", [2254] = "" },
	[2247] = { [2254] = "", [2240] = "", [2253] = "", [2239] = "", [2248] = "", [2241] = "", [2255] = "", [2246] = "" },
	[2248] = { [2254] = "", [2240] = "", [2242] = "", [2241] = "", [2247] = "", [2256] = "", [2255] = "", [2249] = "" },
	[2249] = { [2250] = "", [2256] = "", [2243] = "", [2241] = "", [2248] = "", [2257] = "", [2255] = "", [2242] = "" },
	[2250] = { [2249] = "", [2243] = "", [2242] = "", [2256] = "", [2257] = "" },
	[2252] = { [2253] = "", [2259] = "", [872] = "", [876] = "", [2246] = "", [2245] = "", [2260] = "" },
	[2253] = { [2254] = "", [2247] = "", [2259] = "", [2261] = "", [2252] = "", [2260] = "", [2245] = "", [2246] = "" },
	[2254] = { [2253] = "", [2260] = "", [2248] = "", [2262] = "", [2247] = "", [2255] = "", [2261] = "", [2246] = "" },
	[2255] = { [2254] = "", [2256] = "", [2248] = "", [2249] = "", [2247] = "", [2263] = "", [2261] = "", [2262] = "" },
	[2256] = { [2262] = "", [2263] = "", [2250] = "", [2264] = "", [2248] = "", [2257] = "", [2255] = "", [2249] = "" },
	[2257] = { [2256] = "", [2263] = "", [2250] = "", [2264] = "", [2249] = "" },
	[2259] = { [2253] = "", [2267] = "", [2252] = "", [2260] = "" },
	[2260] = { [2253] = "", [2268] = "", [2259] = "", [2254] = "", [2252] = "", [2261] = "", [2267] = "" },
	[2261] = { [2253] = "", [2267] = "", [2269] = "", [2268] = "", [2262] = "", [2254] = "", [2255] = "", [2260] = "" },
	[2262] = { [2254] = "", [2263] = "", [2269] = "", [2268] = "", [2256] = "", [2255] = "", [2261] = "", [2270] = "" },
	[2263] = { [2269] = "", [2256] = "", [2271] = "", [2264] = "", [2262] = "", [2257] = "", [2255] = "", [2270] = "" },
	[2264] = { [2270] = "", [2256] = "", [2271] = "", [2263] = "", [2257] = "" },
	[2267] = { [2268] = "", [2274] = "", [2259] = "", [2275] = "", [2261] = "", [2260] = "" },
	[2268] = { [2274] = "", [2267] = "", [2269] = "", [2276] = "", [2262] = "", [2275] = "", [2261] = "", [2260] = "" },
	[2269] = { [2268] = "", [2263] = "", [2275] = "", [2270] = "", [2262] = "", [2277] = "", [2261] = "", [2276] = "" },
	[2270] = { [2271] = "", [2263] = "", [2269] = "", [2278] = "", [2262] = "", [2277] = "", [2264] = "", [2276] = "" },
	[2271] = { [2277] = "", [2263] = "", [2278] = "", [2264] = "", [2270] = "" },
	[2273] = { [2280] = "", [892] = "", [2848] = "", [2274] = "" },
	[2274] = { [2268] = "", [2280] = "", [2282] = "", [2273] = "", [2275] = "", [2848] = "", [2267] = "" },
	[2275] = { [2268] = "", [2282] = "", [2269] = "", [2276] = "", [2283] = "", [2274] = "", [2267] = "" },
	[2276] = { [2268] = "", [2284] = "", [2269] = "", [2282] = "", [2275] = "", [2283] = "", [2277] = "", [2270] = "" },
	[2277] = { [2285] = "", [2284] = "", [2269] = "", [2271] = "", [2278] = "", [2283] = "", [2276] = "", [2270] = "" },
	[2278] = { [2284] = "", [2271] = "", [2277] = "", [2285] = "", [2270] = "" },
	[2280] = { [2849] = "", [892] = "", [2273] = "", [2848] = "", [2287] = "", [896] = "", [2274] = "" },
	[2282] = { [2289] = "", [2290] = "", [2847] = "", [2283] = "", [2275] = "", [2276] = "", [2274] = "" },
	[2283] = { [2289] = "", [2284] = "", [2282] = "", [2291] = "", [2277] = "", [2275] = "", [2290] = "", [2276] = "" },
	[2284] = { [2290] = "", [2292] = "", [2285] = "", [2291] = "", [2278] = "", [2283] = "", [2277] = "", [2276] = "" },
	[2285] = { [2284] = "", [2291] = "", [2292] = "", [2278] = "", [2277] = "" },
	[2287] = { [2849] = "", [2280] = "", [892] = "", [2294] = "", [2848] = "", [2295] = "", [896] = "", [900] = "" },
	[2289] = { [2847] = "", [2290] = "", [2295] = "", [2296] = "", [2283] = "", [2282] = "", [2297] = "" },
	[2290] = { [2296] = "", [2289] = "", [2282] = "", [2291] = "", [2284] = "", [2283] = "", [2298] = "", [2297] = "" },
	[2291] = { [2285] = "", [2284] = "", [2290] = "", [2292] = "", [2299] = "", [2283] = "", [2298] = "", [2297] = "" },
	[2292] = { [2284] = "", [2285] = "", [2291] = "", [2299] = "", [2298] = "" },
	[2294] = { [2849] = "", [2302] = "", [2287] = "", [900] = "", [896] = "", [2295] = "" },
	[2295] = { [2303] = "", [2289] = "", [2296] = "", [2294] = "", [2287] = "", [2849] = "", [2302] = "" },
	[2296] = { [2303] = "", [2289] = "", [2290] = "", [2302] = "", [2295] = "", [2304] = "", [2297] = "" },
	[2297] = { [2303] = "", [2289] = "", [2296] = "", [2291] = "", [2305] = "", [2304] = "", [2298] = "", [2290] = "" },
	[2298] = { [2306] = "", [2292] = "", [2290] = "", [2291] = "", [2305] = "", [2304] = "", [2299] = "", [2297] = "" },
	[2299] = { [2306] = "", [2291] = "", [2305] = "", [2292] = "", [2298] = "" },
	[2302] = { [2303] = "", [2310] = "", [2296] = "", [2294] = "", [2309] = "", [2295] = "" },
	[2303] = { [2309] = "", [2302] = "", [2296] = "", [2310] = "", [2311] = "", [2295] = "", [2304] = "", [2297] = "" },
	[2304] = { [2303] = "", [2310] = "", [2296] = "", [2305] = "", [2311] = "", [2312] = "", [2298] = "", [2297] = "" },
	[2305] = { [2306] = "", [2311] = "", [2312] = "", [2313] = "", [2299] = "", [2304] = "", [2298] = "", [2297] = "" },
	[2306] = { [2312] = "", [2313] = "", [2299] = "", [2305] = "", [2298] = "" },
	[2309] = { [2316] = "", [2302] = "", [2303] = "", [2315] = "", [2310] = "", [2317] = "" },
	[2310] = { [2303] = "", [2302] = "", [2316] = "", [2304] = "", [2311] = "", [2309] = "", [2317] = "", [2318] = "" },
	[2311] = { [2303] = "", [2310] = "", [2312] = "", [2319] = "", [2305] = "", [2304] = "", [2317] = "", [2318] = "" },
	[2312] = { [2306] = "", [2305] = "", [2313] = "", [2319] = "", [2311] = "", [2304] = "", [2320] = "", [2318] = "" },
	[2313] = { [2306] = "", [2319] = "", [2312] = "", [2321] = "", [2305] = "", [2320] = "" },
	[2315] = { [2316] = "", [2323] = "", [2309] = "", [2322] = "" },
	[2316] = { [2324] = "", [2310] = "", [2323] = "", [2315] = "", [2322] = "", [2317] = "", [2309] = "" },
	[2317] = { [2324] = "", [2310] = "", [2323] = "", [2325] = "", [2311] = "", [2309] = "", [2316] = "", [2318] = "" },
	[2318] = { [2324] = "", [2310] = "", [2312] = "", [2319] = "", [2311] = "", [2325] = "", [2317] = "", [2326] = "" },
	[2319] = { [2320] = "", [2313] = "", [2312] = "", [2326] = "", [2311] = "", [2325] = "", [2318] = "" },
	[2320] = { [2326] = "", [2313] = "", [2319] = "", [2321] = "", [2312] = "" },
	[2321] = { [2313] = "", [2731] = "MultiJump", [2730] = "MultiJump", [2320] = "" },
	[2322] = { [2316] = "", [2323] = "", [2315] = "", [2330] = "", [2329] = "" },
	[2323] = { [2316] = "", [2324] = "", [2322] = "", [2315] = "", [2330] = "", [2331] = "", [2317] = "", [2329] = "" },
	[2324] = { [2316] = "", [2331] = "", [2323] = "", [2332] = "", [2330] = "", [2325] = "", [2317] = "", [2318] = "" },
	[2325] = { [2324] = "", [2319] = "", [2331] = "", [2332] = "", [2333] = "", [2326] = "", [2317] = "", [2318] = "" },
	[2326] = { [2333] = "", [2729] = "Jump", [2319] = "", [2320] = "", [2325] = "", [2332] = "", [2318] = "" },
	[2329] = { [2336] = "", [2322] = "", [2323] = "", [2330] = "", [2337] = "" },
	[2330] = { [2324] = "", [2338] = "", [2323] = "", [2336] = "", [2331] = "", [2337] = "", [2322] = "", [2329] = "" },
	[2331] = { [2324] = "", [2338] = "", [2323] = "", [2332] = "", [2330] = "", [2325] = "", [2337] = "", [2339] = "" },
	[2332] = { [2324] = "", [2338] = "", [2339] = "", [2326] = "", [2340] = "", [2325] = "", [2333] = "", [2331] = "" },
	[2333] = { [2340] = "", [2332] = "", [2326] = "", [2325] = "", [2339] = "", [2729] = "Jump" },
	[2336] = { [2330] = "", [2337] = "", [2329] = "" },
	[2337] = { [2338] = "", [2331] = "", [2330] = "", [2336] = "", [2329] = "" },
	[2338] = { [2339] = "", [2332] = "", [2330] = "", [2337] = "", [2795] = "", [2331] = "" },
	[2339] = { [2333] = "", [2338] = "", [2331] = "", [2332] = "", [2340] = "" },
	[2340] = { [2333] = "", [2339] = "", [2332] = "" },
	[2343] = { [2344] = "", [2346] = "", [2347] = "" },
	[2344] = { [2347] = "", [2343] = "", [2348] = "", [2346] = "" },
	[2346] = { [2347] = "", [2343] = "", [2349] = "", [2344] = "", [2350] = "" },
	[2347] = { [2350] = "", [2346] = "", [2351] = "", [2349] = "", [2344] = "", [2348] = "", [2343] = "" },
	[2348] = { [2347] = "", [2350] = "", [2344] = "", [2351] = "" },
	[2349] = { [2350] = "", [2352] = "", [2353] = "", [2805] = "", [2347] = "", [2346] = "" },
	[2350] = { [2347] = "", [2346] = "", [2353] = "", [2352] = "", [2349] = "", [2354] = "", [2348] = "", [2351] = "" },
	[2351] = { [2350] = "", [2354] = "", [2353] = "", [2348] = "", [2347] = "" },
	[2352] = { [2350] = "", [2805] = "", [2353] = "", [2355] = "", [2349] = "", [2356] = "" },
	[2353] = { [2350] = "", [2352] = "", [2354] = "", [2356] = "", [2349] = "", [2355] = "", [2357] = "", [2351] = "" },
	[2354] = { [2350] = "", [2353] = "", [2356] = "", [2851] = "", [2858] = "", [2357] = "", [2351] = "" },
	[2355] = {
		[2805] = "",
		[2359] = "",
		[2808] = "",
		[2205] = "",
		[2353] = "",
		[2356] = "",
		[2807] = "",
		[2358] = "",
		[2352] = "",
	},
	[2356] = { [2358] = "", [2352] = "", [2353] = "", [2355] = "", [2354] = "", [2360] = "", [2359] = "", [2357] = "" },
	[2357] = { [2858] = "", [2360] = "", [2354] = "", [2356] = "", [2851] = "", [2207] = "", [2359] = "", [2353] = "" },
	[2358] = {
		[2355] = "",
		[2206] = "",
		[2203] = "",
		[2359] = "",
		[2204] = "",
		[2205] = "",
		[2356] = "",
		[2807] = "",
		[2808] = "",
	},
	[2359] = {
		[2360] = "",
		[2355] = "",
		[2206] = "",
		[2357] = "",
		[2204] = "",
		[2205] = "",
		[2356] = "",
		[2207] = "",
		[2358] = "",
	},
	[2360] = {
		[2850] = "",
		[2796] = "",
		[2206] = "",
		[2359] = "",
		[2205] = "",
		[2855] = "",
		[2356] = "",
		[2858] = "",
		[2207] = "",
		[2208] = "",
		[2357] = "",
	},
	[2361] = { [2362] = "", [283] = "", [2364] = "", [2363] = "", [288] = "" },
	[2362] = { [2195] = "", [2364] = "", [2191] = "", [2363] = "", [2361] = "" },
	[2363] = { [2362] = "", [288] = "", [2364] = "", [2854] = "", [283] = "", [2366] = "", [2361] = "", [293] = "" },
	[2364] = { [2362] = "", [2195] = "", [2854] = "", [2199] = "", [2191] = "", [2363] = "", [2361] = "", [2366] = "" },
	[2366] = { [2195] = "", [2364] = "", [2363] = "", [2199] = "", [2854] = "" },
	[2367] = { [2375] = "", [2374] = "", [2861] = "Jump", [2200] = "", [2368] = "", [2199] = "" },
	[2368] = { [2376] = "", [2369] = "", [2374] = "", [2201] = "", [2367] = "", [2200] = "", [2375] = "" },
	[2369] = { [2376] = "", [2370] = "", [2201] = "", [2202] = "", [2375] = "", [2368] = "", [2377] = "" },
	[2370] = { [2376] = "", [2369] = "", [2378] = "", [2202] = "", [2371] = "", [921] = "", [2377] = "" },
	[2371] = {
		[2375] = "",
		[2370] = "",
		[2372] = "",
		[2378] = "",
		[2382] = "",
		[2859] = "",
		[2377] = "",
		[922] = "",
		[921] = "",
		[2379] = "",
	},
	[2372] = { [2379] = "", [2380] = "", [2378] = "", [923] = "", [922] = "", [2373] = "", [2371] = "" },
	[2373] = { [924] = "", [2379] = "", [2380] = "", [2372] = "", [923] = "" },
	[2374] = { [2375] = "", [2861] = "Jump", [2382] = "", [2367] = "", [2368] = "", [2381] = "" },
	[2375] = {
		[2383] = "",
		[2382] = "",
		[2368] = "",
		[2381] = "",
		[2376] = "",
		[2369] = "",
		[2374] = "",
		[2367] = "",
		[2371] = "",
	},
	[2376] = { [2375] = "", [2383] = "", [2369] = "", [2370] = "", [2382] = "", [2384] = "", [2368] = "", [2377] = "" },
	[2377] = { [2376] = "", [2370] = "", [2383] = "", [2378] = "", [2369] = "", [2384] = "", [2385] = "", [2371] = "" },
	[2378] = { [2377] = "", [2370] = "", [2372] = "", [2386] = "", [2379] = "", [2384] = "", [2385] = "", [2371] = "" },
	[2379] = { [2386] = "", [2373] = "", [2372] = "", [2378] = "", [2380] = "", [2385] = "", [2371] = "" },
	[2380] = { [2379] = "", [2372] = "", [2386] = "", [2373] = "" },
	[2381] = { [2375] = "", [2875] = "", [2374] = "", [2382] = "", [2861] = "Jump" },
	[2382] = { [2376] = "", [2383] = "", [2374] = "", [2371] = "", [2375] = "", [2860] = "", [2381] = "" },
	[2383] = { [2375] = "", [2876] = "", [2376] = "", [2382] = "", [2384] = "", [2377] = "" },
	[2384] = { [2376] = "", [2383] = "", [2378] = "", [2385] = "", [2377] = "" },
	[2385] = { [2379] = "", [2378] = "", [2384] = "", [2386] = "", [2377] = "" },
	[2386] = { [2379] = "", [2380] = "", [2378] = "", [2385] = "" },
	[2388] = { [2389] = "", [2398] = "", [2397] = "" },
	[2389] = { [2388] = "", [2390] = "", [2397] = "", [2398] = "", [2399] = "" },
	[2390] = { [2391] = "", [2400] = "", [2389] = "", [2398] = "", [2399] = "" },
	[2391] = { [2390] = "", [2400] = "", [2392] = "", [2399] = "", [2401] = "" },
	[2392] = { [2391] = "", [158] = "", [2393] = "", [2980] = "", [2402] = "", [2400] = "", [2401] = "" },
	[2393] = {
		[159] = "",
		[2403] = "",
		[2394] = "",
		[158] = "",
		[2980] = "",
		[2402] = "",
		[153] = "",
		[2392] = "",
		[2401] = "",
	},
	[2394] = { [2404] = "", [158] = "", [2393] = "", [159] = "", [2402] = "", [2403] = "", [2395] = "", [160] = "" },
	[2395] = { [2404] = "", [160] = "", [2396] = "", [2405] = "", [161] = "", [2403] = "", [159] = "", [2394] = "" },
	[2396] = { [2404] = "", [162] = "", [2903] = "", [2405] = "", [161] = "", [2902] = "", [2395] = "", [160] = "" },
	[2397] = { [2388] = "", [2406] = "", [2389] = "", [2407] = "", [2398] = "" },
	[2398] = { [2388] = "", [2408] = "", [2406] = "", [2397] = "", [2389] = "", [2407] = "", [2399] = "", [2390] = "" },
	[2399] = { [2391] = "", [2408] = "", [2400] = "", [2407] = "", [2389] = "", [2398] = "", [2409] = "", [2390] = "" },
	[2400] = { [2391] = "", [2409] = "", [2408] = "", [2392] = "", [2410] = "", [2390] = "", [2399] = "", [2401] = "" },
	[2401] = { [2391] = "", [2411] = "", [2400] = "", [2409] = "", [2410] = "", [2393] = "", [2402] = "", [2392] = "" },
	[2402] = { [2410] = "", [2411] = "", [2393] = "", [2394] = "", [2392] = "", [2403] = "", [2412] = "", [2401] = "" },
	[2403] = { [2404] = "", [2411] = "", [2393] = "", [2395] = "", [2402] = "", [2413] = "", [2412] = "", [2394] = "" },
	[2404] = { [2412] = "", [2414] = "", [2396] = "", [2405] = "", [2413] = "", [2403] = "", [2395] = "", [2394] = "" },
	[2405] = { [2404] = "", [2903] = "", [2396] = "", [2902] = "", [161] = "", [2414] = "", [2395] = "", [2413] = "" },
	[2406] = { [2397] = "", [2398] = "", [2407] = "", [2416] = "", [2415] = "" },
	[2407] = { [2415] = "", [2408] = "", [2416] = "", [2397] = "", [2417] = "", [2398] = "", [2399] = "", [2406] = "" },
	[2408] = { [2416] = "", [2409] = "", [2400] = "", [2418] = "", [2417] = "", [2407] = "", [2399] = "", [2398] = "" },
	[2409] = { [2417] = "", [2408] = "", [2400] = "", [2418] = "", [2410] = "", [2419] = "", [2399] = "", [2401] = "" },
	[2410] = { [2420] = "", [2409] = "", [2400] = "", [2418] = "", [2419] = "", [2402] = "", [2411] = "", [2401] = "" },
	[2411] = { [2420] = "", [2421] = "", [2419] = "", [2402] = "", [2410] = "", [2403] = "", [2412] = "", [2401] = "" },
	[2412] = { [2404] = "", [2411] = "", [2420] = "", [2422] = "", [2402] = "", [2403] = "", [2421] = "", [2413] = "" },
	[2413] = { [2404] = "", [2421] = "", [2414] = "", [2405] = "", [2423] = "", [2422] = "", [2412] = "", [2403] = "" },
	[2414] = { [2404] = "", [2405] = "", [2423] = "", [2422] = "", [2902] = "", [2413] = "" },
	[2415] = { [2406] = "", [2407] = "", [2424] = "", [2425] = "", [2416] = "" },
	[2416] = { [2424] = "", [2408] = "", [2426] = "", [2406] = "", [2417] = "", [2407] = "", [2425] = "", [2415] = "" },
	[2417] = { [2425] = "", [2408] = "", [2409] = "", [2416] = "", [2427] = "", [2407] = "", [2426] = "", [2418] = "" },
	[2418] = { [2417] = "", [2409] = "", [2410] = "", [2428] = "", [2427] = "", [2419] = "", [2426] = "", [2408] = "" },
	[2419] = { [2420] = "", [2409] = "", [2427] = "", [2418] = "", [2410] = "", [2411] = "", [2429] = "", [2428] = "" },
	[2420] = { [2430] = "", [2429] = "", [2410] = "", [2428] = "", [2419] = "", [2421] = "", [2412] = "", [2411] = "" },
	[2421] = { [2430] = "", [2411] = "", [2429] = "", [2420] = "", [2431] = "", [2422] = "", [2412] = "", [2413] = "" },
	[2422] = { [2431] = "", [2421] = "", [2430] = "", [2432] = "", [2423] = "", [2414] = "", [2412] = "", [2413] = "" },
	[2423] = { [2431] = "", [2902] = "", [2432] = "", [2422] = "", [2414] = "", [2413] = "" },
	[2424] = { [2434] = "", [2416] = "", [2433] = "", [2415] = "", [2425] = "" },
	[2425] = { [2433] = "", [2435] = "", [2434] = "", [2416] = "", [2417] = "", [2415] = "", [2426] = "", [2424] = "" },
	[2426] = { [2436] = "", [2418] = "", [2434] = "", [2416] = "", [2417] = "", [2435] = "", [2425] = "", [2427] = "" },
	[2427] = { [2428] = "", [2419] = "", [2437] = "", [2418] = "", [2436] = "", [2435] = "", [2426] = "", [2417] = "" },
	[2428] = { [2420] = "", [2429] = "", [2437] = "", [2418] = "", [2427] = "", [2438] = "", [2436] = "", [2419] = "" },
	[2429] = { [2420] = "", [2439] = "", [2437] = "", [2428] = "", [2419] = "", [2438] = "", [2421] = "", [2430] = "" },
	[2430] = { [2420] = "", [2429] = "", [2438] = "", [2431] = "", [2440] = "", [2422] = "", [2421] = "", [2439] = "" },
	[2431] = { [2430] = "", [2440] = "", [2439] = "", [2421] = "", [2423] = "", [2422] = "", [2441] = "", [2432] = "" },
	[2432] = { [2431] = "", [2440] = "", [2902] = "", [2423] = "", [2422] = "", [2441] = "" },
	[2433] = { [2434] = "", [2443] = "", [2442] = "", [2425] = "", [2424] = "" },
	[2434] = { [2442] = "", [2426] = "", [2443] = "", [2444] = "", [2433] = "", [2424] = "", [2425] = "", [2435] = "" },
	[2435] = { [2445] = "", [2443] = "", [2434] = "", [2427] = "", [2436] = "", [2444] = "", [2425] = "", [2426] = "" },
	[2436] = { [2445] = "", [2444] = "", [2437] = "", [2446] = "", [2427] = "", [2435] = "", [2426] = "", [2428] = "" },
	[2437] = { [2445] = "", [2429] = "", [2447] = "", [2428] = "", [2436] = "", [2438] = "", [2427] = "", [2446] = "" },
	[2438] = { [2430] = "", [2429] = "", [2437] = "", [2428] = "", [2448] = "", [2446] = "", [2439] = "", [2447] = "" },
	[2439] = { [2430] = "", [2429] = "", [2447] = "", [2431] = "", [2448] = "", [2438] = "", [2449] = "", [2440] = "" },
	[2440] = { [2430] = "", [2449] = "", [2448] = "", [2439] = "", [2450] = "", [2431] = "", [2441] = "", [2432] = "" },
	[2441] = { [2431] = "", [2440] = "", [2450] = "", [2449] = "", [2432] = "" },
	[2442] = { [2443] = "", [2433] = "", [2452] = "", [2434] = "", [2451] = "" },
	[2443] = { [2442] = "", [2435] = "", [2434] = "", [2444] = "", [2433] = "", [2452] = "", [2453] = "", [2451] = "" },
	[2444] = { [2445] = "", [2452] = "", [2443] = "", [2454] = "", [2436] = "", [2435] = "", [2453] = "", [2434] = "" },
	[2445] = { [2453] = "", [2437] = "", [2444] = "", [2446] = "", [2436] = "", [2435] = "", [2454] = "", [2455] = "" },
	[2446] = { [2445] = "", [2454] = "", [2437] = "", [2447] = "", [2436] = "", [2438] = "", [2456] = "", [2455] = "" },
	[2447] = { [2457] = "", [2439] = "", [2437] = "", [2446] = "", [2448] = "", [2438] = "", [2456] = "", [2455] = "" },
	[2448] = { [2458] = "", [2439] = "", [2447] = "", [2457] = "", [2440] = "", [2438] = "", [2456] = "", [2449] = "" },
	[2449] = { [2457] = "", [2440] = "", [2450] = "", [2458] = "", [2448] = "", [2459] = "", [2441] = "", [2439] = "" },
	[2450] = { [2837] = "", [2440] = "", [2459] = "", [2839] = "", [2458] = "", [2441] = "", [2449] = "" },
	[2451] = { [2461] = "", [2443] = "", [2442] = "", [2452] = "", [2460] = "" },
	[2452] = { [2462] = "", [2460] = "", [2443] = "", [2444] = "", [2461] = "", [2442] = "", [2453] = "", [2451] = "" },
	[2453] = { [2462] = "", [2461] = "", [2443] = "", [2445] = "", [2444] = "", [2452] = "", [2454] = "", [2463] = "" },
	[2454] = { [2445] = "", [2462] = "", [2444] = "", [2446] = "", [2464] = "", [2455] = "", [2453] = "", [2463] = "" },
	[2455] = { [2445] = "", [2464] = "", [2447] = "", [2446] = "", [2465] = "", [2456] = "", [2454] = "", [2463] = "" },
	[2456] = { [2457] = "", [2466] = "", [2447] = "", [2446] = "", [2465] = "", [2448] = "", [2464] = "", [2455] = "" },
	[2457] = { [2465] = "", [2466] = "", [2447] = "", [2458] = "", [2448] = "", [2449] = "", [2456] = "", [2467] = "" },
	[2458] = { [2468] = "", [2449] = "", [2466] = "", [2457] = "", [2448] = "", [2450] = "", [2459] = "", [2467] = "" },
	[2459] = { [2468] = "", [2449] = "", [2839] = "", [2458] = "", [2450] = "", [2837] = "", [2836] = "", [2467] = "" },
	[2460] = { [103] = "", [2452] = "", [2461] = "", [2451] = "" },
	[2461] = { [2462] = "", [103] = "", [104] = "", [2460] = "", [2452] = "", [2453] = "", [2451] = "" },
	[2462] = { [2454] = "", [103] = "", [2461] = "", [104] = "", [105] = "", [2452] = "", [2453] = "", [2463] = "" },
	[2463] = { [2462] = "", [106] = "", [104] = "", [2454] = "", [105] = "", [2464] = "", [2453] = "", [2455] = "" },
	[2464] = { [2456] = "", [106] = "", [105] = "", [107] = "", [2465] = "", [2463] = "", [2454] = "", [2455] = "" },
	[2465] = { [108] = "", [2466] = "", [107] = "", [2457] = "", [106] = "", [2464] = "", [2456] = "", [2455] = "" },
	[2466] = { [109] = "", [2467] = "", [107] = "", [2457] = "", [2465] = "", [2458] = "", [2456] = "", [108] = "" },
	[2467] = { [2468] = "", [2466] = "", [110] = "", [2457] = "", [2459] = "", [2458] = "", [109] = "", [108] = "" },
	[2468] = { [2837] = "", [2836] = "", [110] = "", [2458] = "", [2459] = "", [109] = "", [2467] = "" },
	[2470] = { [2471] = "", [2330] = "", [2331] = "", [2329] = "", [2476] = "", [2475] = "", [2477] = "" },
	[2471] = { [2330] = "", [2329] = "", [2331] = "", [2332] = "", [2476] = "", [2478] = "", [2477] = "", [2470] = "" },
	[2473] = { [2333] = "", [2480] = "", [2331] = "", [2332] = "", [2479] = "", [2474] = "" },
	[2474] = { [2333] = "", [2480] = "", [2473] = "", [2332] = "", [2479] = "", [2734] = "" },
	[2475] = { [923] = "", [2379] = "", [2481] = "", [2372] = "", [2476] = "", [2373] = "", [2482] = "", [2470] = "" },
	[2476] = { [2471] = "", [2483] = "", [2481] = "", [2477] = "", [2475] = "", [2482] = "", [2470] = "" },
	[2477] = { [2471] = "", [2482] = "", [2483] = "", [2484] = "", [2476] = "", [2478] = "", [2470] = "" },
	[2478] = { [2484] = "", [2483] = "", [2471] = "", [2479] = "", [2485] = "", [2477] = "" },
	[2479] = { [2484] = "", [2480] = "", [2473] = "", [2474] = "", [2486] = "", [2485] = "", [2478] = "" },
	[2480] = { [2740] = "", [2473] = "", [2734] = "", [2479] = "", [2485] = "", [2486] = "", [2474] = "" },
	[2481] = { [2373] = "", [2379] = "", [2372] = "", [2476] = "", [2488] = "", [2475] = "", [2482] = "", [2487] = "" },
	[2482] = { [2489] = "", [2487] = "", [2481] = "", [2477] = "", [2475] = "", [2488] = "", [2476] = "", [2483] = "" },
	[2483] = { [2489] = "", [2488] = "", [2478] = "", [2490] = "", [2476] = "", [2484] = "", [2482] = "", [2477] = "" },
	[2484] = { [2489] = "", [2483] = "", [2491] = "", [2490] = "", [2479] = "", [2485] = "", [2478] = "", [2477] = "" },
	[2485] = { [2484] = "", [2480] = "", [2490] = "", [2479] = "", [2491] = "", [2486] = "", [2478] = "" },
	[2486] = { [2740] = "", [2480] = "", [2733] = "", [2479] = "", [2485] = "", [2491] = "" },
	[2487] = {
		[2481] = "",
		[2385] = "",
		[648] = "",
		[2379] = "",
		[658] = "",
		[2488] = "",
		[3637] = "",
		[2482] = "",
		[3641] = "",
	},
	[2488] = {
		[2489] = "",
		[3637] = "",
		[3663] = "",
		[3641] = "",
		[3640] = "",
		[2481] = "",
		[3639] = "",
		[2483] = "",
		[2482] = "",
		[2487] = "",
	},
	[2489] = {
		[2484] = "",
		[3637] = "",
		[3641] = "",
		[3640] = "",
		[2490] = "",
		[3639] = "",
		[2488] = "",
		[2482] = "",
		[2483] = "",
	},
	[2490] = { [2489] = "", [2484] = "", [3639] = "", [2485] = "", [2491] = "", [2483] = "" },
	[2491] = { [2490] = "", [3639] = "", [2485] = "", [2486] = "", [2484] = "" },
	[2493] = { [2494] = "", [2502] = "", [2503] = "" },
	[2494] = { [2493] = "", [2502] = "", [2503] = "", [2504] = "", [2495] = "" },
	[2495] = { [2503] = "", [2496] = "", [2504] = "", [2505] = "", [2494] = "" },
	[2496] = { [2497] = "", [2506] = "", [2495] = "", [2505] = "", [2504] = "" },
	[2497] = { [2498] = "", [2496] = "", [2506] = "", [2505] = "", [2507] = "" },
	[2498] = { [2497] = "", [2499] = "", [2507] = "", [2506] = "", [2508] = "" },
	[2499] = { [2498] = "", [2507] = "", [2509] = "", [2500] = "", [2508] = "" },
	[2500] = { [2499] = "", [2509] = "", [2501] = "", [2510] = "", [2508] = "" },
	[2501] = { [2509] = "", [2510] = "", [2500] = "" },
	[2502] = { [2493] = "", [2494] = "", [2503] = "", [2511] = "", [2512] = "" },
	[2503] = { [2511] = "", [2493] = "", [2502] = "", [2495] = "", [2504] = "", [2494] = "", [2513] = "", [2512] = "" },
	[2504] = { [2512] = "", [2503] = "", [2494] = "", [2505] = "", [2496] = "", [2495] = "", [2513] = "", [2514] = "" },
	[2505] = { [2495] = "", [2497] = "", [2506] = "", [2515] = "", [2496] = "", [2504] = "", [2513] = "", [2514] = "" },
	[2506] = { [2507] = "", [2497] = "", [2498] = "", [2515] = "", [2496] = "", [2516] = "", [2505] = "", [2514] = "" },
	[2507] = { [2515] = "", [2497] = "", [2499] = "", [2498] = "", [2516] = "", [2517] = "", [2506] = "", [2508] = "" },
	[2508] = { [2516] = "", [2507] = "", [2499] = "", [2498] = "", [2517] = "", [2518] = "", [2509] = "", [2500] = "" },
	[2509] = { [2510] = "", [2501] = "", [2499] = "", [2519] = "", [2517] = "", [2518] = "", [2508] = "", [2500] = "" },
	[2510] = { [2501] = "", [2509] = "", [2518] = "", [2519] = "", [2500] = "" },
	[2511] = { [2520] = "", [2503] = "", [2521] = "", [2502] = "", [2512] = "" },
	[2512] = { [2520] = "", [2504] = "", [2502] = "", [2521] = "", [2522] = "", [2511] = "", [2513] = "", [2503] = "" },
	[2513] = { [2521] = "", [2503] = "", [2523] = "", [2514] = "", [2522] = "", [2504] = "", [2505] = "", [2512] = "" },
	[2514] = { [2522] = "", [2506] = "", [2524] = "", [2515] = "", [2523] = "", [2504] = "", [2513] = "", [2505] = "" },
	[2515] = { [2523] = "", [2507] = "", [2524] = "", [2516] = "", [2506] = "", [2525] = "", [2505] = "", [2514] = "" },
	[2516] = { [2526] = "", [2507] = "", [2524] = "", [2515] = "", [2506] = "", [2525] = "", [2517] = "", [2508] = "" },
	[2517] = { [2525] = "", [2527] = "", [2518] = "", [2509] = "", [2516] = "", [2526] = "", [2507] = "", [2508] = "" },
	[2518] = { [2528] = "", [2510] = "", [2527] = "", [2509] = "", [2517] = "", [2526] = "", [2519] = "", [2508] = "" },
	[2519] = { [2510] = "", [2509] = "", [2527] = "", [2528] = "", [2518] = "" },
	[2520] = { [2530] = "", [2529] = "", [2521] = "", [2511] = "", [2512] = "" },
	[2521] = { [2529] = "", [2530] = "", [2520] = "", [2531] = "", [2522] = "", [2511] = "", [2513] = "", [2512] = "" },
	[2522] = { [2530] = "", [2514] = "", [2531] = "", [2532] = "", [2523] = "", [2521] = "", [2513] = "", [2512] = "" },
	[2523] = { [2531] = "", [2515] = "", [2524] = "", [2532] = "", [2522] = "", [2533] = "", [2513] = "", [2514] = "" },
	[2524] = { [2532] = "", [2516] = "", [2523] = "", [2515] = "", [2533] = "", [2525] = "", [2534] = "", [2514] = "" },
	[2525] = { [2533] = "", [2517] = "", [2524] = "", [2515] = "", [2516] = "", [2526] = "", [2534] = "", [2535] = "" },
	[2526] = { [2517] = "", [2518] = "", [2527] = "", [2536] = "", [2516] = "", [2525] = "", [2534] = "", [2535] = "" },
	[2527] = { [2526] = "", [2537] = "", [2518] = "", [2519] = "", [2517] = "", [2536] = "", [2528] = "", [2535] = "" },
	[2528] = { [2527] = "", [2518] = "", [2519] = "", [2537] = "", [2536] = "", [3297] = "Jump1", [3265] = "Jump1" },
	[2529] = { [2520] = "", [2539] = "", [2521] = "", [2530] = "", [2538] = "" },
	[2530] = { [2520] = "", [2522] = "", [2539] = "", [2540] = "", [2529] = "", [2521] = "", [2531] = "", [2538] = "" },
	[2531] = { [2539] = "", [2523] = "", [2540] = "", [2532] = "", [2522] = "", [2521] = "", [2541] = "", [2530] = "" },
	[2532] = { [2542] = "", [2540] = "", [2531] = "", [2524] = "", [2522] = "", [2533] = "", [2523] = "", [2541] = "" },
	[2533] = { [2542] = "", [2541] = "", [2524] = "", [2532] = "", [2523] = "", [2543] = "", [2534] = "", [2525] = "" },
	[2534] = { [2542] = "", [2526] = "", [2524] = "", [2525] = "", [2533] = "", [2543] = "", [2544] = "", [2535] = "" },
	[2535] = { [2543] = "", [2536] = "", [2527] = "", [2545] = "", [2544] = "", [2526] = "", [2534] = "", [2525] = "" },
	[2536] = { [2546] = "", [2528] = "", [2527] = "", [2545] = "", [2537] = "", [2526] = "", [2544] = "", [2535] = "" },
	[2537] = { [2528] = "", [2545] = "", [3297] = "Jump", [2536] = "", [2527] = "", [2546] = "" },
	[2538] = { [2539] = "", [2529] = "", [2530] = "", [2547] = "", [2548] = "" },
	[2539] = { [2547] = "", [2531] = "", [2530] = "", [2549] = "", [2548] = "", [2540] = "", [2529] = "", [2538] = "" },
	[2540] = { [2550] = "", [2532] = "", [2531] = "", [2549] = "", [2548] = "", [2541] = "", [2530] = "", [2539] = "" },
	[2541] = { [2542] = "", [2549] = "", [2531] = "", [2532] = "", [2533] = "", [2551] = "", [2550] = "", [2540] = "" },
	[2542] = { [2551] = "", [2550] = "", [2541] = "", [2532] = "", [2533] = "", [2543] = "", [2534] = "", [2552] = "" },
	[2543] = { [2542] = "", [2551] = "", [2552] = "", [2553] = "", [2533] = "", [2544] = "", [2534] = "", [2535] = "" },
	[2544] = { [2553] = "", [2552] = "", [2536] = "", [2545] = "", [2554] = "", [2543] = "", [2534] = "", [2535] = "" },
	[2545] = { [2553] = "", [2554] = "", [2546] = "", [2555] = "", [2537] = "", [2536] = "", [2544] = "", [2535] = "" },
	[2546] = { [151] = "", [152] = "", [2545] = "", [2537] = "", [2536] = "", [2554] = "", [2555] = "" },
	[2547] = { [2548] = "", [2539] = "", [2538] = "" },
	[2548] = { [2539] = "", [2549] = "", [2547] = "", [2540] = "", [2538] = "" },
	[2549] = { [2539] = "", [2548] = "", [2541] = "", [2550] = "", [2540] = "" },
	[2550] = { [2551] = "", [2541] = "", [2549] = "", [2542] = "", [2540] = "" },
	[2551] = {
		[2552] = "",
		[2977] = "Jump",
		[2550] = "",
		[153] = "",
		[148] = "",
		[2543] = "",
		[2542] = "",
		[2541] = "",
	},
	[2552] = { [2551] = "", [153] = "", [2542] = "", [148] = "", [149] = "", [2543] = "", [2544] = "", [2553] = "" },
	[2553] = { [2552] = "", [2545] = "", [2543] = "", [2544] = "", [149] = "", [153] = "", [148] = "", [2554] = "" },
	[2554] = { [2553] = "", [2545] = "", [149] = "", [2555] = "", [2544] = "", [2546] = "" },
	[2555] = { [152] = "", [2545] = "", [151] = "", [2554] = "", [157] = "", [2546] = "" },
	[2556] = { [2564] = "", [2557] = "", [3090] = "", [3082] = "", [2565] = "" },
	[2557] = { [2566] = "", [2556] = "", [2558] = "", [3082] = "", [3080] = "", [2564] = "", [2565] = "" },
	[2558] = { [2566] = "", [3082] = "", [2557] = "", [2567] = "", [3081] = "", [3080] = "", [2559] = "", [2565] = "" },
	[2559] = { [2566] = "", [3081] = "", [2558] = "", [2567] = "", [2568] = "", [3080] = "", [3007] = "", [2560] = "" },
	[2560] = { [2561] = "", [3080] = "", [2567] = "", [2569] = "", [3007] = "", [2559] = "", [2568] = "" },
	[2561] = { [3010] = "", [2568] = "", [2560] = "", [2570] = "", [2569] = "", [2562] = "" },
	[2562] = { [2561] = "", [3029] = "", [2563] = "", [2569] = "", [2570] = "", [2571] = "", [3010] = "" },
	[2563] = { [3010] = "", [3029] = "", [2562] = "", [2570] = "", [2571] = "" },
	[2564] = { [2573] = "", [2556] = "", [2572] = "", [3090] = "", [2557] = "", [2565] = "" },
	[2565] = { [2573] = "", [2556] = "", [2557] = "", [2572] = "", [2558] = "", [2574] = "", [2566] = "", [2564] = "" },
	[2566] = { [2573] = "", [2574] = "", [2558] = "", [2567] = "", [2557] = "", [2575] = "", [2559] = "", [2565] = "" },
	[2567] = { [2566] = "", [2574] = "", [2558] = "", [2560] = "", [2568] = "", [2576] = "", [2559] = "", [2575] = "" },
	[2568] = { [2576] = "", [2561] = "", [2575] = "", [2567] = "", [2560] = "", [2577] = "", [2559] = "", [2569] = "" },
	[2569] = { [2561] = "", [2576] = "", [2562] = "", [2570] = "", [2560] = "", [2577] = "", [2578] = "", [2568] = "" },
	[2570] = { [2561] = "", [2571] = "", [2563] = "", [2579] = "", [2569] = "", [2577] = "", [2578] = "", [2562] = "" },
	[2571] = { [2563] = "", [2562] = "", [2570] = "", [2579] = "", [2578] = "" },
	[2572] = { [2573] = "", [2581] = "", [2580] = "", [3090] = "", [3091] = "", [2564] = "", [2565] = "" },
	[2573] = { [2564] = "", [2581] = "", [2572] = "", [2580] = "", [2566] = "", [2582] = "", [2574] = "", [2565] = "" },
	[2574] = { [2573] = "", [2582] = "", [2575] = "", [2567] = "", [2581] = "", [2583] = "", [2566] = "", [2565] = "" },
	[2575] = { [2566] = "", [2583] = "", [2582] = "", [2567] = "", [2568] = "", [2574] = "", [2576] = "", [2584] = "" },
	[2576] = { [2569] = "", [2583] = "", [2575] = "", [2567] = "", [2568] = "", [2577] = "", [2585] = "", [2584] = "" },
	[2577] = { [2576] = "", [2585] = "", [2569] = "", [2586] = "", [2568] = "", [2570] = "", [2578] = "", [2584] = "" },
	[2578] = { [2585] = "", [2571] = "", [2587] = "", [2579] = "", [2569] = "", [2577] = "", [2586] = "", [2570] = "" },
	[2579] = { [2587] = "", [2586] = "", [2570] = "", [2578] = "", [2571] = "" },
	[2580] = { [2573] = "", [2581] = "", [2572] = "", [2588] = "", [3092] = "", [3091] = "", [2589] = "" },
	[2581] = { [2573] = "", [2582] = "", [2580] = "", [2588] = "", [2574] = "", [2590] = "", [2589] = "", [2572] = "" },
	[2582] = { [2573] = "", [2581] = "", [2575] = "", [2589] = "", [2591] = "", [2590] = "", [2583] = "", [2574] = "" },
	[2583] = { [2592] = "", [2582] = "", [2575] = "", [2574] = "", [2576] = "", [2590] = "", [2591] = "", [2584] = "" },
	[2584] = { [2592] = "", [2583] = "", [2575] = "", [2591] = "", [2585] = "", [2577] = "", [2593] = "", [2576] = "" },
	[2585] = { [2576] = "", [2592] = "", [2578] = "", [2594] = "", [2593] = "", [2577] = "", [2586] = "", [2584] = "" },
	[2586] = { [2593] = "", [2595] = "", [2587] = "", [2579] = "", [2594] = "", [2577] = "", [2578] = "", [2585] = "" },
	[2587] = { [2595] = "", [2594] = "", [2586] = "", [2578] = "", [2579] = "" },
	[2588] = { [2581] = "", [2589] = "", [3092] = "", [2597] = "", [3091] = "", [2596] = "", [2580] = "" },
	[2589] = { [2596] = "", [2581] = "", [2580] = "", [2588] = "", [2597] = "", [2590] = "", [2582] = "", [2598] = "" },
	[2590] = { [2591] = "", [2582] = "", [2589] = "", [2583] = "", [2597] = "", [2599] = "", [2598] = "", [2581] = "" },
	[2591] = { [2592] = "", [2583] = "", [2598] = "", [2582] = "", [2600] = "", [2590] = "", [2599] = "", [2584] = "" },
	[2592] = { [2600] = "", [2591] = "", [2585] = "", [2601] = "", [2593] = "", [2599] = "", [2583] = "", [2584] = "" },
	[2593] = { [2592] = "", [2600] = "", [2602] = "", [2601] = "", [2585] = "", [2594] = "", [2586] = "", [2584] = "" },
	[2594] = { [2585] = "", [2595] = "", [2602] = "", [2587] = "", [2593] = "", [2603] = "", [2586] = "", [2601] = "" },
	[2595] = { [2587] = "", [2603] = "", [2602] = "", [2586] = "", [2594] = "" },
	[2596] = { [2604] = "", [2589] = "", [2588] = "", [2597] = "", [3092] = "", [2605] = "" },
	[2597] = { [2604] = "", [2598] = "", [2589] = "", [2588] = "", [2596] = "", [2590] = "", [2606] = "", [2605] = "" },
	[2598] = { [2605] = "", [2591] = "", [2606] = "", [2589] = "", [2597] = "", [2590] = "", [2599] = "", [2607] = "" },
	[2599] = { [2592] = "", [2598] = "", [2606] = "", [2608] = "", [2600] = "", [2590] = "", [2591] = "", [2607] = "" },
	[2600] = { [2592] = "", [2591] = "", [2607] = "", [2609] = "", [2593] = "", [2599] = "", [2601] = "", [2608] = "" },
	[2601] = { [2592] = "", [2600] = "", [2602] = "", [2609] = "", [2593] = "", [2594] = "", [2610] = "", [2608] = "" },
	[2602] = { [2611] = "", [2610] = "", [2609] = "", [2595] = "", [2593] = "", [2603] = "", [2594] = "", [2601] = "" },
	[2603] = { [2611] = "", [2595] = "", [2602] = "", [2594] = "", [2610] = "" },
	[2604] = { [3093] = "", [2597] = "", [2596] = "", [2613] = "", [2612] = "", [2605] = "" },
	[2605] = { [2604] = "", [2598] = "", [2606] = "", [2597] = "", [2596] = "", [2614] = "", [2612] = "", [2613] = "" },
	[2606] = { [2613] = "", [2598] = "", [2599] = "", [2615] = "", [2597] = "", [2614] = "", [2607] = "", [2605] = "" },
	[2607] = { [2614] = "", [2598] = "", [2606] = "", [2600] = "", [2615] = "", [2599] = "", [2616] = "", [2608] = "" },
	[2608] = { [2609] = "", [2600] = "", [2615] = "", [2601] = "", [2617] = "", [2599] = "", [2616] = "", [2607] = "" },
	[2609] = { [2608] = "", [2600] = "", [2618] = "", [2602] = "", [2610] = "", [2617] = "", [2616] = "", [2601] = "" },
	[2610] = { [2609] = "", [2617] = "", [2602] = "", [2603] = "", [2619] = "", [2611] = "", [2618] = "", [2601] = "" },
	[2611] = { [2610] = "", [2602] = "", [2619] = "", [2618] = "", [2603] = "" },
	[2612] = { [2604] = "", [3094] = "", [2605] = "", [3093] = "", [2613] = "" },
	[2613] = { [2604] = "", [2606] = "", [2614] = "", [2612] = "", [2605] = "" },
	[2614] = { [2615] = "", [2606] = "", [2607] = "", [2613] = "", [2605] = "" },
	[2615] = { [2606] = "", [2608] = "", [2614] = "", [2616] = "", [2607] = "" },
	[2616] = { [2609] = "", [2615] = "", [2617] = "", [2608] = "", [2607] = "" },
	[2617] = { [2609] = "", [2610] = "", [2618] = "", [2616] = "", [2608] = "" },
	[2618] = { [2609] = "", [2610] = "", [2619] = "", [2611] = "", [2617] = "" },
	[2619] = { [2611] = "", [2610] = "", [2618] = "" },
	[2620] = { [2636] = "", [2635] = "", [2621] = "" },
	[2621] = { [2622] = "", [2636] = "", [2637] = "", [2635] = "", [2620] = "" },
	[2622] = { [2638] = "", [2621] = "", [2636] = "", [2623] = "", [2637] = "" },
	[2623] = { [2638] = "", [2639] = "", [2624] = "", [2622] = "", [2637] = "" },
	[2624] = { [2638] = "", [2625] = "", [2623] = "", [2639] = "", [2640] = "" },
	[2625] = { [2626] = "", [2639] = "", [2640] = "", [2624] = "", [2641] = "" },
	[2626] = { [2625] = "", [2627] = "", [2640] = "", [2642] = "", [2641] = "" },
	[2627] = { [2626] = "", [2642] = "", [2628] = "", [2643] = "", [2641] = "" },
	[2628] = { [2629] = "", [2644] = "", [2643] = "", [2642] = "", [2627] = "" },
	[2629] = { [2645] = "", [2630] = "", [2644] = "", [2628] = "", [2643] = "" },
	[2630] = { [2645] = "", [2629] = "", [2644] = "", [2646] = "", [2631] = "" },
	[2631] = { [2645] = "", [2630] = "", [2647] = "", [2632] = "", [2646] = "" },
	[2632] = { [2648] = "", [2646] = "", [2647] = "", [2633] = "", [2631] = "" },
	[2633] = { [2649] = "", [2648] = "", [2632] = "", [2647] = "" },
	[2635] = { [2650] = "", [2636] = "", [2621] = "", [2651] = "", [2620] = "" },
	[2636] = { [2652] = "", [2622] = "", [2650] = "", [2621] = "", [2637] = "", [2651] = "", [2635] = "", [2620] = "" },
	[2637] = { [2652] = "", [2622] = "", [2636] = "", [2621] = "", [2623] = "", [2653] = "", [2638] = "", [2651] = "" },
	[2638] = { [2652] = "", [2622] = "", [2624] = "", [2623] = "", [2639] = "", [2653] = "", [2654] = "", [2637] = "" },
	[2639] = { [2653] = "", [2638] = "", [2625] = "", [2623] = "", [2655] = "", [2654] = "", [2640] = "", [2624] = "" },
	[2640] = { [2656] = "", [2655] = "", [2625] = "", [2626] = "", [2639] = "", [2654] = "", [2624] = "", [2641] = "" },
	[2641] = { [2655] = "", [2626] = "", [2625] = "", [2627] = "", [2656] = "", [2640] = "", [2657] = "", [2642] = "" },
	[2642] = { [2656] = "", [2657] = "", [2628] = "", [2658] = "", [2627] = "", [2643] = "", [2626] = "", [2641] = "" },
	[2643] = { [2629] = "", [2657] = "", [2642] = "", [2659] = "", [2627] = "", [2658] = "", [2644] = "", [2628] = "" },
	[2644] = { [2658] = "", [2645] = "", [2629] = "", [2630] = "", [2660] = "", [2643] = "", [2659] = "", [2628] = "" },
	[2645] = { [2659] = "", [2631] = "", [2629] = "", [2630] = "", [2660] = "", [2661] = "", [2644] = "", [2646] = "" },
	[2646] = { [2662] = "", [2645] = "", [2630] = "", [2647] = "", [2660] = "", [2661] = "", [2632] = "", [2631] = "" },
	[2647] = { [2661] = "", [2662] = "", [2633] = "", [2648] = "", [2646] = "", [2663] = "", [2632] = "", [2631] = "" },
	[2648] = { [2664] = "", [2662] = "", [2649] = "", [2647] = "", [2663] = "", [2633] = "", [2632] = "" },
	[2649] = { [2807] = "", [2664] = "", [2648] = "", [2663] = "", [2633] = "", [2806] = "" },
	[2650] = { [2666] = "", [2665] = "", [2636] = "", [2635] = "", [2651] = "" },
	[2651] = { [2652] = "", [2650] = "", [2666] = "", [2636] = "", [2665] = "", [2667] = "", [2635] = "", [2637] = "" },
	[2652] = { [2666] = "", [2667] = "", [2638] = "", [2636] = "", [2668] = "", [2653] = "", [2651] = "", [2637] = "" },
	[2653] = { [2652] = "", [2668] = "", [2667] = "", [2669] = "", [2639] = "", [2654] = "", [2638] = "", [2637] = "" },
	[2654] = { [2668] = "", [2669] = "", [2640] = "", [2638] = "", [2639] = "", [2653] = "", [2655] = "", [2670] = "" },
	[2655] = { [2641] = "", [2669] = "", [2656] = "", [2671] = "", [2639] = "", [2654] = "", [2640] = "", [2670] = "" },
	[2656] = { [2670] = "", [2655] = "", [2642] = "", [2671] = "", [2672] = "", [2640] = "", [2657] = "", [2641] = "" },
	[2657] = { [2673] = "", [2643] = "", [2642] = "", [2671] = "", [2656] = "", [2658] = "", [2672] = "", [2641] = "" },
	[2658] = { [2673] = "", [2657] = "", [2642] = "", [2674] = "", [2644] = "", [2643] = "", [2659] = "", [2672] = "" },
	[2659] = { [2673] = "", [2645] = "", [2643] = "", [2674] = "", [2644] = "", [2658] = "", [2660] = "", [2675] = "" },
	[2660] = { [2674] = "", [2645] = "", [2659] = "", [2676] = "", [2644] = "", [2661] = "", [2646] = "", [2675] = "" },
	[2661] = { [2675] = "", [2645] = "", [2677] = "", [2676] = "", [2660] = "", [2647] = "", [2662] = "", [2646] = "" },
	[2662] = { [2676] = "", [2648] = "", [2677] = "", [2647] = "", [2678] = "", [2661] = "", [2663] = "", [2646] = "" },
	[2663] = { [2677] = "", [2662] = "", [2649] = "", [2647] = "", [2679] = "", [2664] = "", [2648] = "", [2678] = "" },
	[2664] = { [2808] = "", [2806] = "", [2649] = "", [2648] = "", [2679] = "", [2663] = "", [2807] = "", [2678] = "" },
	[2665] = { [2650] = "", [2666] = "", [2681] = "", [2651] = "", [2680] = "" },
	[2666] = { [2652] = "", [2650] = "", [2680] = "", [2665] = "", [2681] = "", [2667] = "", [2682] = "", [2651] = "" },
	[2667] = { [2652] = "", [2668] = "", [2683] = "", [2666] = "", [2681] = "", [2653] = "", [2682] = "", [2651] = "" },
	[2668] = { [2652] = "", [2667] = "", [2684] = "", [2683] = "", [2654] = "", [2653] = "", [2682] = "", [2669] = "" },
	[2669] = { [2655] = "", [2668] = "", [2684] = "", [2683] = "", [2685] = "", [2654] = "", [2653] = "", [2670] = "" },
	[2670] = { [2686] = "", [2655] = "", [2684] = "", [2671] = "", [2656] = "", [2654] = "", [2685] = "", [2669] = "" },
	[2671] = { [2685] = "", [2686] = "", [2657] = "", [2687] = "", [2656] = "", [2672] = "", [2655] = "", [2670] = "" },
	[2672] = { [2688] = "", [2657] = "", [2686] = "", [2671] = "", [2656] = "", [2673] = "", [2658] = "", [2687] = "" },
	[2673] = { [2688] = "", [2657] = "", [2659] = "", [2674] = "", [2687] = "", [2658] = "", [2689] = "", [2672] = "" },
	[2674] = { [2688] = "", [2658] = "", [2659] = "", [2690] = "", [2660] = "", [2673] = "", [2689] = "", [2675] = "" },
	[2675] = { [2689] = "", [2691] = "", [2659] = "", [2674] = "", [2660] = "", [2661] = "", [2676] = "", [2690] = "" },
	[2676] = { [2690] = "", [2662] = "", [2691] = "", [2692] = "", [2660] = "", [2661] = "", [2677] = "", [2675] = "" },
	[2677] = { [2663] = "", [2662] = "", [2691] = "", [2676] = "", [2693] = "", [2661] = "", [2692] = "", [2678] = "" },
	[2678] = { [2692] = "", [2662] = "", [2677] = "", [2664] = "", [2679] = "", [2663] = "", [2694] = "", [2693] = "" },
	[2679] = { [2808] = "", [2694] = "", [2664] = "", [2693] = "", [2663] = "", [2807] = "", [2678] = "" },
	[2680] = { [2695] = "", [2696] = "", [2666] = "", [2665] = "", [2681] = "" },
	[2681] = { [2697] = "", [2667] = "", [2696] = "", [2666] = "", [2665] = "", [2695] = "", [2682] = "", [2680] = "" },
	[2682] = { [2697] = "", [2667] = "", [2696] = "", [2666] = "", [2681] = "", [2668] = "", [2698] = "", [2683] = "" },
	[2683] = { [2699] = "", [2668] = "", [2684] = "", [2697] = "", [2669] = "", [2698] = "", [2682] = "", [2667] = "" },
	[2684] = { [2699] = "", [2669] = "", [2698] = "", [2683] = "", [2668] = "", [2685] = "", [2700] = "", [2670] = "" },
	[2685] = { [2699] = "", [2669] = "", [2684] = "", [2671] = "", [2701] = "", [2686] = "", [2700] = "", [2670] = "" },
	[2686] = { [2701] = "", [2685] = "", [2672] = "", [2671] = "", [2687] = "", [2702] = "", [2700] = "", [2670] = "" },
	[2687] = { [2688] = "", [2686] = "", [2703] = "", [2671] = "", [2701] = "", [2702] = "", [2673] = "", [2672] = "" },
	[2688] = { [2702] = "", [2704] = "", [2703] = "", [2674] = "", [2689] = "", [2673] = "", [2687] = "", [2672] = "" },
	[2689] = { [2688] = "", [2675] = "", [2703] = "", [2674] = "", [2673] = "", [2704] = "", [2705] = "", [2690] = "" },
	[2690] = { [2706] = "", [2704] = "", [2691] = "", [2674] = "", [2676] = "", [2689] = "", [2705] = "", [2675] = "" },
	[2691] = { [2706] = "", [2690] = "", [2677] = "", [2676] = "", [2707] = "", [2692] = "", [2705] = "", [2675] = "" },
	[2692] = { [2706] = "", [2678] = "", [2677] = "", [2676] = "", [2708] = "", [2691] = "", [2707] = "", [2693] = "" },
	[2693] = { [2707] = "", [2694] = "", [2677] = "", [2709] = "", [2679] = "", [2692] = "", [2708] = "", [2678] = "" },
	[2694] = { [2708] = "", [2709] = "", [2679] = "", [2693] = "", [2678] = "" },
	[2695] = { [2696] = "", [2711] = "", [2681] = "", [2710] = "", [2680] = "" },
	[2696] = { [2695] = "", [2712] = "", [2710] = "", [2711] = "", [2681] = "", [2697] = "", [2682] = "", [2680] = "" },
	[2697] = { [2711] = "", [2712] = "", [2696] = "", [2683] = "", [2681] = "", [2713] = "", [2682] = "", [2698] = "" },
	[2698] = { [2697] = "", [2712] = "", [2684] = "", [2683] = "", [2713] = "", [2714] = "", [2682] = "", [2699] = "" },
	[2699] = { [2714] = "", [2685] = "", [2684] = "", [2683] = "", [2713] = "", [2700] = "", [2698] = "", [2715] = "" },
	[2700] = { [2699] = "", [2685] = "", [2684] = "", [2714] = "", [2686] = "", [2716] = "", [2701] = "", [2715] = "" },
	[2701] = { [2715] = "", [2686] = "", [2685] = "", [2717] = "", [2702] = "", [2716] = "", [2700] = "", [2687] = "" },
	[2702] = { [2688] = "", [2686] = "", [2703] = "", [2716] = "", [2701] = "", [2718] = "", [2717] = "", [2687] = "" },
	[2703] = { [2688] = "", [2717] = "", [2689] = "", [2702] = "", [2704] = "", [2718] = "", [2719] = "", [2687] = "" },
	[2704] = { [2688] = "", [2718] = "", [2703] = "", [2705] = "", [2720] = "", [2689] = "", [2719] = "", [2690] = "" },
	[2705] = { [2706] = "", [2719] = "", [2691] = "", [2689] = "", [2720] = "", [2704] = "", [2721] = "", [2690] = "" },
	[2706] = { [2720] = "", [2721] = "", [2691] = "", [2707] = "", [2722] = "", [2692] = "", [2705] = "", [2690] = "" },
	[2707] = { [2706] = "", [2723] = "", [2691] = "", [2708] = "", [2722] = "", [2692] = "", [2721] = "", [2693] = "" },
	[2708] = { [2723] = "", [2724] = "", [2694] = "", [2707] = "", [2722] = "", [2692] = "", [2709] = "", [2693] = "" },
	[2709] = { [2724] = "", [2708] = "", [2723] = "", [2694] = "", [2693] = "" },
	[2710] = { [2695] = "", [2696] = "", [2711] = "" },
	[2711] = { [2695] = "", [2712] = "", [2696] = "", [2710] = "", [2697] = "" },
	[2712] = { [2697] = "", [2696] = "", [2711] = "", [2713] = "", [2698] = "" },
	[2713] = { [2714] = "", [2712] = "", [2699] = "", [2698] = "", [2697] = "" },
	[2714] = { [2699] = "", [2700] = "", [2713] = "", [2698] = "", [2715] = "" },
	[2715] = { [2714] = "", [2701] = "", [2716] = "", [2700] = "", [2699] = "" },
	[2716] = { [1208] = "", [2701] = "", [1209] = "", [2717] = "", [2702] = "", [2700] = "", [2715] = "" },
	[2717] = { [1209] = "", [2701] = "", [2703] = "", [1210] = "", [2718] = "", [2702] = "", [1208] = "", [2716] = "" },
	[2718] = { [1209] = "", [2703] = "", [1210] = "", [2704] = "", [2702] = "", [2717] = "", [2719] = "" },
	[2719] = { [2703] = "", [2720] = "", [2718] = "", [2705] = "", [2704] = "" },
	[2720] = { [2706] = "", [2721] = "", [2704] = "", [2719] = "", [2705] = "" },
	[2721] = { [2706] = "", [2707] = "", [2720] = "", [2705] = "", [2722] = "" },
	[2722] = { [2723] = "", [2708] = "", [2707] = "", [2721] = "", [2706] = "" },
	[2723] = { [2724] = "", [2708] = "", [2707] = "", [2722] = "", [2709] = "" },
	[2724] = { [2708] = "", [2709] = "", [2723] = "" },
	[2725] = { [2840] = "", [2804] = "", [2843] = "" },
	[2726] = { [3076] = "", [3078] = "", [3077] = "", [3079] = "" },
	[2727] = { [255] = "", [264] = "", [263] = "", [256] = "" },
	[2728] = { [207] = "", [199] = "", [318] = "Jump" },
	[2729] = { [2333] = "", [2730] = "Jump", [2319] = "", [2326] = "" },
	[2730] = { [2736] = "", [2731] = "", [2321] = "", [2734] = "", [2739] = "", [2738] = "", [2729] = "" },
	[2731] = { [2738] = "", [2321] = "", [2794] = "", [2739] = "", [2793] = "", [2730] = "" },
	[2732] = { [2733] = "" },
	[2733] = { [2734] = "", [2735] = "", [2732] = "" },
	[2734] = { [2733] = "", [2739] = "", [2730] = "", [2735] = "", [2729] = "" },
	[2735] = { [2734] = "", [2736] = "", [2729] = "", [2733] = "" },
	[2736] = { [2739] = "", [2730] = "", [2737] = "", [2735] = "" },
	[2737] = { [2738] = "", [2739] = "", [2736] = "" },
	[2738] = { [2737] = "", [2744] = "", [2730] = "", [2739] = "", [2731] = "" },
	[2739] = { [2736] = "", [2737] = "", [2734] = "", [2730] = "", [2731] = "", [2738] = "" },
	[2740] = { [2734] = "", [2732] = "", [2735] = "" },
	[2741] = { [2736] = "", [2742] = "", [2740] = "", [2735] = "" },
	[2742] = { [2736] = "", [2741] = "", [2735] = "" },
	[2743] = { [2746] = "", [2744] = "", [2737] = "", [2745] = "" },
	[2744] = { [2738] = "", [2743] = "", [2745] = "", [2746] = "" },
	[2745] = { "", [2743] = "", [2737] = "", [15] = "", [8] = "", [2744] = "", [2746] = "", [2768] = "" },
	[2746] = { [2743] = "", [2767] = "", [2746] = "", [2744] = "", [2745] = "", [2768] = "" },
	[2747] = { [2748] = "", [2752] = "" },
	[2748] = { [2752] = "", [2747] = "", [2749] = "", [2751] = "" },
	[2749] = { [2748] = "", [2751] = "" },
	[2750] = { [2755] = "", [2754] = "", [2751] = "" },
	[2751] = { [2748] = "", [2753] = "", [2754] = "", [2750] = "", [2749] = "", [2755] = "", [2752] = "" },
	[2752] = { [2748] = "", [2753] = "", [2754] = "", [2747] = "", [2751] = "" },
	[2753] = { [2770] = "", [2754] = "", [2752] = "", [2769] = "", [2751] = "" },
	[2754] = { [2753] = "", [2752] = "", [2750] = "", [2755] = "", [2751] = "" },
	[2755] = { [2766] = "", [2750] = "", [2754] = "", [2751] = "" },
	[2756] = { [2757] = "", [2759] = "" },
	[2757] = { [2758] = "", [2756] = "" },
	[2758] = { [2757] = "", [2759] = "", [2760] = "", [2761] = "" },
	[2759] = { [2761] = "", [2760] = "", [2758] = "", [2756] = "" },
	[2760] = { [2767] = "", [2759] = "", [2758] = "", [2761] = "" },
	[2761] = { [2758] = "", [2767] = "", [2759] = "", [2760] = "", [2762] = "" },
	[2762] = { [2761] = "", [2767] = "", [2763] = "", [22] = "", [2768] = "" },
	[2763] = { [2764] = "", [23] = "", [2762] = "", [38] = "", [22] = "", [31] = "", [2766] = "" },
	[2764] = { [2790] = "", [38] = "", [2765] = "", [2763] = "", [2791] = "" },
	[2765] = { [2764] = "", [40] = "", [2790] = "", [38] = "", [39] = "", [2783] = "", [2791] = "" },
	[2766] = { [2764] = "", [2763] = "", [38] = "", [2762] = "", [2755] = "" },
	[2767] = { [2761] = "", [2746] = "", [2760] = "", [2762] = "", [2768] = "" },
	[2768] = { [8] = "", [22] = "", [15] = "", [2746] = "", [2767] = "", [2762] = "", [2745] = "" },
	[2769] = { [2783] = "", [2770] = "" },
	[2770] = { [2771] = "", [2769] = "", [2785] = "" },
	[2771] = { [2772] = "", [2770] = "", [2785] = "" },
	[2772] = { [2771] = "", [2773] = "" },
	[2773] = { [2772] = "", [2774] = "" },
	[2774] = { [2773] = "", [2775] = "" },
	[2775] = { [2774] = "", [2776] = "" },
	[2776] = { [6] = "", [2777] = "", [4] = "", [5] = "", [2775] = "" },
	[2777] = { [2776] = "", [2778] = "Jump1", [6] = "", [5] = "", [4] = "" },
	[2778] = { [2] = "", [3] = "", [4] = "", [5] = "", [2782] = "", [2779] = "", [2777] = "" },
	[2779] = { [2782] = "", [2781] = "", [2778] = "", [2780] = "" },
	[2780] = { [2781] = "", [2737] = "", [2744] = "", [2782] = "", [2779] = "" },
	[2781] = { [2779] = "Jump", [2744] = "" },
	[2782] = { [10] = "", [9] = "", [2778] = "", [2780] = "", [8] = "", [11] = "", [2779] = "" },
	[2783] = { [2784] = "", [2789] = "", [2769] = "", [2765] = "", [2791] = "" },
	[2784] = { [2783] = "", [2791] = "", [2789] = "", [2785] = "" },
	[2785] = { [2771] = "", [2784] = "", [2786] = "", [2770] = "" },
	[2786] = { [2789] = "", [2787] = "", [2785] = "" },
	[2787] = { [41] = "", [42] = "", [2786] = "", [2788] = "" },
	[2788] = { [42] = "", [2787] = "", [2790] = "", [2789] = "", [41] = "", [40] = "" },
	[2789] = { [2783] = "", [2784] = "", [2790] = "", [2788] = "", [2786] = "" },
	[2790] = {
		[2764] = "",
		[40] = "",
		[2789] = "",
		[38] = "",
		[39] = "",
		[2791] = "",
		[2788] = "",
		[2765] = "",
		[41] = "",
	},
	[2791] = { [2764] = "", [2784] = "", [2790] = "", [38] = "", [2765] = "", [39] = "", [2783] = "" },
	[2792] = {},
	[2793] = { [2320] = "", [2333] = "", [2731] = "Jump", [2321] = "" },
	[2794] = { [2731] = "Jump", [2321] = "" },
	[2795] = { [2338] = "" },
	[2796] = { [2850] = "", [2360] = "", [2797] = "", [2855] = "", [3619] = "", [2856] = "", [2846] = "" },
	[2797] = { [2850] = "", [2798] = "", [2802] = "", [3619] = "", [2845] = "", [2796] = "" },
	[2798] = { [2797] = "", [2845] = "", [2799] = "", [2800] = "", [2844] = "", [3619] = "", [2801] = "", [2857] = "" },
	[2799] = { [2798] = "", [2800] = "", [2801] = "" },
	[2800] = { [2798] = "", [2799] = "", [2844] = "", [2801] = "" },
	[2801] = { [2798] = "", [2799] = "", [2845] = "", [2802] = "", [2800] = "", [2844] = "", [2843] = "" },
	[2802] = { [2845] = "", [2797] = "", [3619] = "", [2803] = "", [2843] = "", [2801] = "" },
	[2803] = { [2802] = "" },
	[2804] = {
		[2350] = "",
		[1997] = "",
		[2354] = "",
		[2853] = "",
		[1996] = "",
		[2351] = "",
		[2353] = "",
		[2852] = "",
		[2844] = "",
		[2842] = "",
		[2347] = "",
		[2725] = "",
	},
	[2805] = { [2352] = "", [2355] = "", [2349] = "", [2807] = "", [2806] = "" },
	[2806] = { [2807] = "", [2805] = "", [2649] = "", [2664] = "" },
	[2807] = { [2808] = "", [2805] = "", [2649] = "", [2664] = "", [2679] = "", [2355] = "", [2358] = "", [2806] = "" },
	[2808] = { [2355] = "", [2358] = "", [2664] = "", [2679] = "", [2203] = "", [2807] = "", [2204] = "" },
	[2809] = { [2810] = "", [2813] = "", [2812] = "", [2238] = "", [872] = "", [2245] = "" },
	[2810] = { [2811] = "", [2817] = "", [2813] = "", [871] = "", [870] = "", [2812] = "", [872] = "", [2809] = "" },
	[2811] = { [2810] = "", [2813] = "", [871] = "", [870] = "", [869] = "", [2817] = "" },
	[2812] = { [2815] = "", [2810] = "", [2813] = "", [2231] = "", [2814] = "", [2238] = "", [2224] = "", [2809] = "" },
	[2813] = { [2811] = "", [2810] = "", [2815] = "", [2812] = "", [2814] = "", [2809] = "" },
	[2814] = { [2815] = "", [2812] = "", [2813] = "", [2231] = "" },
	[2815] = { [2816] = "", [2814] = "", [2813] = "", [2812] = "" },
	[2816] = { [2815] = "", [2817] = "" },
	[2817] = { [2811] = "", [2810] = "", [2816] = "" },
	[2818] = { [2183] = "", [2821] = "", [2822] = "", [2191] = "", [2819] = "", [2361] = "", [2187] = "" },
	[2819] = { [2822] = "", [2183] = "", [2818] = "", [2823] = "", [2821] = "", [2820] = "", [2179] = "", [2187] = "" },
	[2820] = { [2822] = "", [2179] = "", [2823] = "", [1318] = "", [2819] = "", [1319] = "" },
	[2821] = { [2362] = "", [283] = "", [2818] = "", [2825] = "", [2824] = "", [2819] = "", [2822] = "" },
	[2822] = { [2824] = "", [2826] = "", [2821] = "", [2823] = "", [2825] = "", [2818] = "", [2819] = "", [2820] = "" },
	[2823] = { [1307] = "", [2822] = "", [2826] = "", [2825] = "", [1305] = "", [2819] = "", [2820] = "" },
	[2824] = { [2362] = "", [283] = "", [2821] = "", [2828] = "", [2825] = "", [2827] = "", [282] = "", [2822] = "" },
	[2825] = { [2824] = "", [2822] = "", [2821] = "", [2823] = "", [2829] = "", [2827] = "", [2828] = "", [2826] = "" },
	[2826] = { [1306] = "", [2822] = "", [2823] = "", [2829] = "", [2828] = "", [1305] = "", [2825] = "" },
	[2827] = { [2824] = "", [283] = "", [2831] = "", [2830] = "", [282] = "", [2828] = "", [2361] = "", [2825] = "" },
	[2828] = { [2825] = "", [2829] = "", [2830] = "", [2826] = "", [2832] = "", [2827] = "", [2831] = "", [2824] = "" },
	[2829] = { [2825] = "", [2826] = "", [2831] = "", [2832] = "", [2828] = "", [1305] = "", [1304] = "" },
	[2830] = { [283] = "", [281] = "", [2833] = "", [2834] = "", [2828] = "", [2831] = "", [2827] = "" },
	[2831] = { [2834] = "", [2829] = "", [2835] = "", [2833] = "", [2832] = "", [2828] = "", [2827] = "", [2830] = "" },
	[2832] = { [2829] = "", [2835] = "", [1303] = "", [2834] = "", [2828] = "", [2831] = "", [1304] = "" },
	[2833] = { [2837] = "", [281] = "", [2836] = "", [2834] = "", [2830] = "", [2831] = "", [280] = "" },
	[2834] = { [2837] = "", [2839] = "", [2835] = "", [2836] = "", [2832] = "", [2830] = "", [2831] = "", [2833] = "" },
	[2835] = { [2837] = "", [2838] = "", [2834] = "", [2831] = "", [2832] = "" },
	[2836] = { [2468] = "", [2459] = "", [2834] = "", [2833] = "", [2837] = "" },
	[2837] = { [2468] = "", [2839] = "", [2835] = "", [2836] = "", [2834] = "", [2833] = "", [2450] = "", [2459] = "" },
	[2838] = { [2839] = "", [1302] = "", [2835] = "" },
	[2839] = { [2837] = "", [2838] = "", [2834] = "", [2450] = "", [2459] = "" },
	[2840] = { [2841] = "", [2842] = "", [2844] = "", [2843] = "", [2725] = "" },
	[2841] = { [2840] = "", [2842] = "", [3466] = "" },
	[2842] = {
		[2804] = "",
		[1997] = "",
		[2844] = "",
		[1995] = "",
		[2840] = "",
		[2841] = "",
		[3466] = "",
		[2843] = "",
		[2845] = "",
	},
	[2843] = { [2840] = "", [2845] = "", [2842] = "", [2844] = "", [2802] = "", [2801] = "", [2725] = "" },
	[2844] = { [2840] = "", [2800] = "", [2842] = "", [2804] = "", [2853] = "", [2798] = "", [2843] = "", [2801] = "" },
	[2845] = { [2798] = "", [2842] = "", [3619] = "", [2797] = "", [2802] = "", [2843] = "", [2801] = "" },
	[2846] = { [2857] = "Jump", [2796] = "Jump", [2208] = "", [2215] = "" },
	[2847] = { [2849] = "", [2289] = "", [2282] = "", [2848] = "" },
	[2848] = { [2849] = "", [2280] = "", [2847] = "", [2273] = "", [2287] = "", [2274] = "" },
	[2849] = { [2280] = "", [2847] = "", [2848] = "", [2295] = "", [2287] = "", [2294] = "" },
	[2850] = { [2858] = "", [2796] = "", [2797] = "", [2360] = "" },
	[2851] = { [2858] = "", [2357] = "", [2354] = "" },
	[2852] = { [2804] = "", [2853] = "" },
	[2853] = { [2804] = "", [2844] = "", [2852] = "" },
	[2854] = { [288] = "", [2364] = "", [298] = "", [2363] = "", [293] = "", [2366] = "" },
	[2855] = { [2207] = "", [2796] = "", [2360] = "" },
	[2856] = { [2207] = "", [2208] = "", [2796] = "Jump" },
	[2857] = { [2798] = "", [2846] = "" },
	[2858] = { [2850] = "", [2360] = "", [2354] = "", [2851] = "", [2357] = "" },
	[2859] = { [922] = "", [921] = "", [2371] = "" },
	[2860] = { [654] = "", [653] = "", [2382] = "", [643] = "", [644] = "" },
	[2861] = { [2367] = "", [2374] = "", [2381] = "" },
	[2862] = { [751] = "", [761] = "", [760] = "", [752] = "" },
	[2863] = { [761] = "", [753] = "", [2873] = "", [754] = "", [2864] = "", [2872] = "", [2869] = "" },
	[2864] = { [761] = "", [2873] = "", [2872] = "", [2863] = "", [2869] = "", [763] = "" },
	[2865] = { [2866] = "", [2870] = "", [758] = "", [2871] = "" },
	[2866] = { [2867] = "", [2872] = "", [758] = "", [2871] = "", [757] = "", [2870] = "", [2865] = "" },
	[2867] = { [2866] = "", [2872] = "", [758] = "", [2871] = "", [2873] = "", [756] = "", [2868] = "", [757] = "" },
	[2868] = { [2867] = "", [2869] = "", [755] = "", [2873] = "", [756] = "", [2872] = "", [757] = "" },
	[2869] = { [2873] = "", [2868] = "", [755] = "", [754] = "", [2863] = "", [756] = "", [2864] = "" },
	[2870] = { [2866] = "", [2871] = "", [2865] = "" },
	[2871] = { [2866] = "", [2872] = "", [2867] = "", [2870] = "", [2865] = "" },
	[2872] = {
		[2866] = "",
		[2874] = "Jump1",
		[2868] = "",
		[2871] = "",
		[2873] = "",
		[2863] = "",
		[2864] = "",
		[2867] = "",
	},
	[2873] = { [2867] = "", [2869] = "", [2868] = "", [2878] = "Jump1", [2864] = "", [2863] = "", [2872] = "" },
	[2874] = { [2872] = "", [777] = "", [2873] = "", [2871] = "" },
	[2875] = { [2381] = "" },
	[2876] = { [2383] = "" },
	[2877] = { [2859] = "Reset" },
	[2878] = { [779] = "", [777] = "", [2873] = "" },
	[2879] = { [2880] = "", [361] = "", [2881] = "", [362] = "", [363] = "" },
	[2880] = { [360] = "", [361] = "", [2881] = "", [362] = "", [2879] = "" },
	[2881] = { [2880] = "", [365] = "", [366] = "", [364] = "", [2882] = "", [2879] = "" },
	[2882] = { [366] = "", [365] = "", [2881] = "" },
	[2883] = { [371] = "", [367] = "", [2884] = "" },
	[2884] = { [371] = "", [2885] = "", [375] = "", [2883] = "" },
	[2885] = { [379] = "", [375] = "", [373] = "", [2884] = "" },
	[2886] = { [384] = "", [2888] = "", [2887] = "" },
	[2887] = { [384] = "", [380] = "", [2886] = "" },
	[2888] = { [2889] = "", [382] = "", [381] = "", [2886] = "" },
	[2889] = { [2888] = "", [2890] = "" },
	[2890] = { [2889] = "", [2891] = "" },
	[2891] = { [2892] = "", [2890] = "", [2894] = "" },
	[2892] = { [2894] = "", [2896] = "", [2891] = "", [390] = "" },
	[2893] = { [2890] = "" },
	[2894] = { [2892] = "", [2896] = "", [2891] = "", [2890] = "", [2895] = "Jump1", [390] = "" },
	[2895] = { [390] = "", [393] = "", [396] = "", [2890] = "", [2894] = "" },
	[2896] = { [2892] = "", [390] = "", [2894] = "" },
	[2897] = { [360] = "", [356] = "", [355] = "" },
	[2898] = { [357] = "", [356] = "", [355] = "" },
	[2899] = { [357] = "", [356] = "", [358] = "" },
	[2900] = { [751] = "", [741] = "", [750] = "", [363] = "", [362] = "" },
	[2901] = { [357] = "", [356] = "", [355] = "" },
	[2902] = {
		[2405] = "",
		[2423] = "",
		[2432] = "",
		[1257] = "",
		[2396] = "",
		[2903] = "",
		[2414] = "",
		[1268] = "",
		[1279] = "",
	},
	[2903] = { [1246] = "", [162] = "", [2396] = "", [2902] = "", [161] = "", [1268] = "", [1257] = "", [2405] = "" },
	[2904] = { [165] = "", [166] = "", [169] = "", [197] = "" },
	[2905] = { [96] = "", [2906] = "", [95] = "", [171] = "", [100] = "" },
	[2906] = { [90] = "", [2905] = "", [169] = "", [2907] = "" },
	[2907] = {
		[360] = "",
		[345] = "",
		[350] = "",
		[340] = "",
		[2904] = "",
		[2906] = "",
		[2908] = "",
		[2909] = "",
		[167] = "",
		[355] = "",
	},
	[2908] = { [2916] = "", [2909] = "", [2911] = "", [2907] = "" },
	[2909] = { [360] = "", [345] = "", [2908] = "", [350] = "", [2910] = "", [355] = "", [2907] = "" },
	[2910] = { [360] = "", [355] = "", [2909] = "", [2916] = "", [350] = "" },
	[2911] = { [2912] = "", [2916] = "", [2917] = "", [2908] = "" },
	[2912] = { [2918] = "", [2913] = "", [2917] = "", [2911] = "" },
	[2913] = { [2912] = "", [2919] = "", [2917] = "", [2914] = "", [2918] = "" },
	[2914] = { [2919] = "", [2915] = "", [2918] = "", [2920] = "", [2913] = "" },
	[2915] = { [2919] = "", [2922] = "", [2920] = "", [1810] = "", [2921] = "", [2914] = "", [1815] = "" },
	[2916] = { [2908] = "", [2910] = "", [2917] = "", [2911] = "" },
	[2917] = { [2912] = "", [2911] = "", [2916] = "", [2918] = "", [2913] = "" },
	[2918] = { [2912] = "", [2919] = "", [2922] = "", [2917] = "", [2914] = "", [2913] = "" },
	[2919] = { [2922] = "", [2920] = "", [2913] = "", [2915] = "", [2914] = "", [2918] = "" },
	[2920] = { [1805] = "", [2919] = "", [2922] = "", [1815] = "", [1810] = "", [2921] = "", [2914] = "", [2915] = "" },
	[2921] = { [1805] = "", [1800] = "", [1810] = "", [2922] = "", [2920] = "", [2915] = "" },
	[2922] = { [2919] = "", [2923] = "", [2915] = "", [2921] = "", [2920] = "", [2918] = "" },
	[2923] = { [2919] = "", [2924] = "", [2917] = "", [2922] = "", [2918] = "" },
	[2924] = { [2918] = "", [2925] = "Jump", [2917] = "", [2923] = "" },
	[2925] = { [2912] = "", [2926] = "", [2908] = "", [2924] = "", [2911] = "", [2910] = "", [2917] = "", [2918] = "" },
	[2926] = { [2912] = "", [2927] = "", [2928] = "", [2911] = "", [2910] = "", [2908] = "", [2925] = "" },
	[2927] = { [2929] = "", [2926] = "", [2928] = "" },
	[2928] = { [360] = "", [2926] = "", [354] = "", [2916] = "", [2910] = "", [2927] = "" },
	[2929] = { [2938] = "", [2927] = "", [2930] = "", [2937] = "" },
	[2930] = { [2936] = "", [2929] = "", [2937] = "", [2938] = "", [2931] = "" },
	[2931] = { [2936] = "", [2932] = "", [2930] = "", [2937] = "", [2935] = "" },
	[2932] = { [2931] = "", [2933] = "", [2936] = "", [2934] = "", [2935] = "" },
	[2933] = { [2932] = "", [2934] = "", [2935] = "" },
	[2934] = { [2932] = "", [2933] = "", [2941] = "", [2942] = "", [2935] = "" },
	[2935] = { [2931] = "", [2932] = "", [2933] = "", [2942] = "", [2941] = "", [2940] = "", [2934] = "", [2936] = "" },
	[2936] = { [2931] = "", [2932] = "", [2930] = "", [2940] = "", [2941] = "", [2937] = "", [2939] = "", [2935] = "" },
	[2937] = { [2936] = "", [2930] = "", [2931] = "", [2929] = "", [2940] = "", [2938] = "", [2939] = "" },
	[2938] = { [2929] = "", [2937] = "", [2930] = "", [2939] = "" },
	[2939] = { [2936] = "", [2946] = "", [2945] = "", [2940] = "", [2938] = "", [2937] = "" },
	[2940] = { [2936] = "", [2944] = "", [2945] = "", [2946] = "", [2941] = "", [2937] = "", [2935] = "", [2939] = "" },
	[2941] = { [2936] = "", [2945] = "", [2942] = "", [2943] = "", [2944] = "", [2940] = "", [2934] = "", [2935] = "" },
	[2942] = { [2943] = "", [2941] = "", [2944] = "", [2934] = "", [2935] = "" },
	[2943] = { [2950] = "", [2942] = "", [2944] = "", [2945] = "", [2941] = "", [2951] = "" },
	[2944] = { [2950] = "", [2942] = "", [2949] = "", [2943] = "", [2941] = "", [2940] = "", [2945] = "", [2951] = "" },
	[2945] = {
		[2950] = "",
		[2943] = "",
		[2941] = "",
		[2949] = "",
		[2946] = "",
		[2944] = "",
		[2940] = "",
		[2948] = "",
		[2939] = "",
	},
	[2946] = { [2947] = "", [2948] = "", [2949] = "", [2945] = "", [2940] = "", [2939] = "" },
	[2947] = { [2955] = "", [2949] = "", [2948] = "", [2946] = "" },
	[2948] = { [2955] = "", [2947] = "", [2946] = "", [2954] = "", [2945] = "", [2949] = "" },
	[2949] = {
		[2950] = "",
		[2952] = "",
		[2945] = "",
		[2955] = "",
		[2953] = "",
		[2947] = "",
		[2946] = "",
		[2944] = "",
		[2954] = "",
		[2948] = "",
	},
	[2950] = { [2954] = "", [2953] = "", [2952] = "", [2949] = "", [2944] = "", [2945] = "", [2943] = "", [2951] = "" },
	[2951] = { [2950] = "", [2953] = "", [2943] = "", [2944] = "", [2952] = "" },
	[2952] = { [2950] = "", [2953] = "", [2949] = "", [2951] = "" },
	[2953] = { [2950] = "", [2952] = "", [2954] = "", [2949] = "", [2951] = "" },
	[2954] = { [2950] = "", [2953] = "", [2949] = "", [2955] = "", [2948] = "" },
	[2955] = { [2954] = "", [2948] = "", [2947] = "", [2949] = "" },
	[2956] = { [359] = "", [2957] = "", [360] = "" },
	[2957] = { [2958] = "", [2956] = "" },
	[2958] = { [2957] = "", [2959] = "Jump" },
	[2959] = { [2960] = "", [2958] = "", [2957] = "", [2961] = "" },
	[2960] = { [2963] = "", [2962] = "", [2959] = "", [2961] = "" },
	[2961] = { [2963] = "", [2960] = "", [2959] = "", [2962] = "" },
	[2962] = { [2963] = "", [2960] = "", [2961] = "" },
	[2963] = { [2961] = "", [2960] = "", [2962] = "" },
	[2964] = { [2963] = "", [2962] = "", [2965] = "", [2967] = "", [2966] = "" },
	[2965] = { [2963] = "", [2964] = "", [2967] = "", [2962] = "", [2966] = "" },
	[2966] = { [2965] = "", [2967] = "", [2964] = "" },
	[2967] = { [2965] = "", [2964] = "", [2966] = "" },
	[2968] = { [155] = "", [149] = "", [154] = "" },
	[2969] = { [2391] = "", [2970] = "", [2392] = "", [2976] = "", [2390] = "", [2975] = "" },
	[2970] = { [2976] = "", [2971] = "", [2969] = "", [2979] = "", [2978] = "", [2974] = "", [2975] = "" },
	[2971] = { [2970] = "", [2978] = "", [2974] = "", [2972] = "", [2977] = "", [2975] = "", [2973] = "" },
	[2972] = { [2551] = "", [2971] = "", [2550] = "", [2549] = "", [2977] = "", [2974] = "", [2973] = "" },
	[2973] = { [2971] = "", [2550] = "", [2549] = "", [2972] = "", [2974] = "" },
	[2974] = { [2976] = "", [2970] = "", [2972] = "", [2971] = "", [2973] = "" },
	[2975] = { [2976] = "", [2971] = "", [2970] = "", [2969] = "" },
	[2976] = { [2391] = "", [2970] = "", [2974] = "", [2390] = "", [2969] = "", [2975] = "" },
	[2977] = { [2551] = "", [2971] = "Jump", [148] = "", [2972] = "Jump", [153] = "", [2552] = "", [2978] = "" },
	[2978] = { [2971] = "Jump", [2980] = "", [2979] = "", [2977] = "", [2970] = "Jump" },
	[2979] = { [2980] = "", [2978] = "" },
	[2980] = { [158] = "", [2393] = "", [148] = "", [2392] = "", [153] = "", [2979] = "Jump", [2978] = "Jump" },
	[2981] = { [2904] = "Reset" },
	[2982] = { [49] = "" },
	[2983] = { [147] = "", [2987] = "", [146] = "" },
	[2984] = { [2986] = "", [2985] = "" },
	[2985] = { [2986] = "", [295] = "", [2984] = "", [300] = "" },
	[2986] = { [2984] = "", [2985] = "" },
	[2987] = { [147] = "", [2983] = "", [295] = "", [146] = "", [305] = "", [290] = "", [300] = "" },
	[2988] = { [2989] = "" },
	[2989] = { [2988] = "", [110] = "" },
	[2990] = { [3017] = "", [2991] = "", [1830] = "", [3016] = "" },
	[2991] = { [2990] = "", [2992] = "TunnelBearDrop" },
	[2992] = { [2993] = "DropWait" },
	[2993] = { [2994] = "" },
	[2994] = { [2993] = "" },
	[2995] = { [1781] = "" },
	[2996] = {
		[81] = "",
		[1785] = "",
		[75] = "",
		[80] = "",
		[1780] = "",
		[86] = "",
		[93] = "",
		[2997] = "",
		[69] = "",
		[1775] = "",
		[87] = "",
		[1790] = "",
		[1795] = "",
		[74] = "",
	},
	[2997] = {
		[81] = "",
		[1785] = "",
		[75] = "",
		[80] = "",
		[1770] = "",
		[1780] = "",
		[1775] = "",
		[74] = "",
		[69] = "",
		[68] = "",
		[87] = "",
		[2996] = "",
		[1790] = "",
		[63] = "",
	},
	[2998] = { [2999] = "", [1806] = "", [1723] = "", [1716] = "", [1801] = "", [1709] = "" },
	[2999] = { [1730] = "", [1806] = "", [3000] = "", [2998] = "", [1723] = "", [1716] = "", [1801] = "", [1811] = "" },
	[3000] = { [2999] = "", [1806] = "", [1816] = "", [1730] = "", [1723] = "", [1737] = "", [3001] = "", [1811] = "" },
	[3001] = { [3000] = "", [1816] = "", [1821] = "", [1737] = "", [1730] = "", [3002] = "", [1744] = "", [1811] = "" },
	[3002] = { [3003] = "", [1826] = "", [1821] = "", [1737] = "", [1816] = "", [1751] = "", [3001] = "", [1744] = "" },
	[3003] = { [1826] = "", [1821] = "", [1744] = "", [3004] = "", [3002] = "", [1751] = "", [1758] = "" },
	[3004] = { [1765] = "", [1826] = "", [3008] = "", [3005] = "", [3003] = "", [1751] = "", [1758] = "" },
	[3005] = { [1765] = "", [3009] = "", [3004] = "", [3006] = "", [3008] = "", [1758] = "" },
	[3006] = { [3009] = "", [3005] = "", [3007] = "", [3008] = "", [3010] = "" },
	[3007] = { [3009] = "", [2560] = "MultiJump", [3010] = "", [2559] = "MultiJump", [3006] = "" },
	[3008] = { [3009] = "", [3005] = "", [3036] = "", [3004] = "", [3011] = "", [1826] = "", [3006] = "" },
	[3009] = { [3010] = "", [3005] = "", [3037] = "", [3007] = "", [3008] = "", [3006] = "" },
	[3010] = { [3009] = "", [3029] = "", [3007] = "", [3027] = "", [3006] = "" },
	[3011] = { [3012] = "", [1826] = "", [1827] = "", [3008] = "" },
	[3012] = { [3011] = "", [3013] = "", [1827] = "", [1828] = "" },
	[3013] = { [3012] = "", [1829] = "", [3014] = "", [1828] = "" },
	[3014] = { [3013] = "", [1829] = "", [1830] = "", [3015] = "" },
	[3015] = { [3016] = "", [1830] = "", [3014] = "" },
	[3016] = { [3015] = "", [2990] = "", [3024] = "" },
	[3017] = { [2990] = "", [1830] = "", [3018] = "", [1825] = "", [1820] = "", [3023] = "" },
	[3018] = { [3017] = "", [3019] = "", [3023] = "" },
	[3019] = { [3018] = "" },
	[3020] = { [3021] = "", [3024] = "" },
	[3021] = { [3022] = "", [3020] = "" },
	[3022] = { [3021] = "", [3023] = "" },
	[3023] = { [3017] = "", [3018] = "", [3022] = "", [1825] = "", [1820] = "" },
	[3024] = { [3016] = "", [3020] = "" },
	[3025] = { [3024] = "" },
	[3026] = { [3018] = "", [1820] = "" },
	[3027] = { [3010] = "", [3028] = "", [3030] = "", [3029] = "" },
	[3028] = { [3029] = "", [3027] = "", [3030] = "" },
	[3029] = { [3010] = "", [3031] = "", [3030] = "", [3027] = "", [3028] = "" },
	[3030] = { [3028] = "", [3029] = "", [3027] = "", [3031] = "" },
	[3031] = { [3029] = "", [3035] = "", [3033] = "", [3030] = "", [3032] = "", [3034] = "" },
	[3032] = { [3033] = "", [3031] = "" },
	[3033] = { [3034] = "", [3032] = "", [3031] = "" },
	[3034] = { [3031] = "", [3035] = "", [3033] = "" },
	[3035] = { [3034] = "", [3031] = "" },
	[3036] = { [3012] = "", [3037] = "", [3038] = "", [3013] = "", [3039] = "", [3008] = "", [3011] = "" },
	[3037] = { [3036] = "", [3038] = "", [3007] = "", [3039] = "", [3009] = "", [3010] = "" },
	[3038] = { [3010] = "", [3041] = "", [3037] = "", [3007] = "", [3040] = "", [3039] = "", [3036] = "" },
	[3039] = { [3036] = "", [3041] = "", [3037] = "", [3038] = "", [3013] = "", [3040] = "", [3014] = "", [3012] = "" },
	[3040] = { [3041] = "", [3043] = "", [3038] = "", [3013] = "", [3042] = "", [3014] = "", [3039] = "" },
	[3041] = { [3040] = "", [3042] = "", [3038] = "", [3039] = "", [3051] = "Jump", [3043] = "" },
	[3042] = { [3040] = "", [3043] = "", [3050] = "Jump", [3041] = "", [3045] = "", [3044] = "" },
	[3043] = { [3040] = "", [3041] = "", [3045] = "", [3044] = "", [3042] = "", [3014] = "", [3015] = "" },
	[3044] = { [3046] = "", [3042] = "", [3016] = "", [3015] = "", [3047] = "", [3045] = "", [3043] = "" },
	[3045] = { [3046] = "", [3043] = "", [3047] = "", [3044] = "", [3042] = "" },
	[3046] = { [3044] = "", [3049] = "", [3048] = "", [3047] = "", [3045] = "" },
	[3047] = { [3046] = "", [3044] = "", [3049] = "", [3048] = "", [3045] = "" },
	[3048] = { [3046] = "", [3062] = "", [3049] = "", [3061] = "", [3056] = "", [3047] = "", [3057] = "", [3060] = "" },
	[3049] = { [3046] = "", [3048] = "", [3056] = "", [3047] = "", [3057] = "" },
	[3050] = { [3051] = "", [3042] = "", [3052] = "" },
	[3051] = { [3052] = "", [3041] = "", [3055] = "", [3050] = "" },
	[3052] = { [3050] = "", [3053] = "", [3055] = "", [3051] = "", [3054] = "" },
	[3053] = { [3052] = "", [3054] = "" },
	[3054] = { [3052] = "", [3055] = "", [3053] = "", [3028] = "", [3030] = "" },
	[3055] = { [3052] = "", [3028] = "", [3054] = "", [3030] = "", [3027] = "", [3051] = "" },
	[3056] = { [3049] = "", [3048] = "", [3057] = "", [3059] = "", [3058] = "" },
	[3057] = { [3062] = "", [3061] = "", [3049] = "", [3048] = "", [3056] = "", [3058] = "", [3059] = "", [3060] = "" },
	[3058] = { [3062] = "", [3059] = "", [3057] = "", [3056] = "", [3061] = "" },
	[3059] = { [3057] = "", [3056] = "", [3058] = "" },
	[3060] = { [3057] = "", [3072] = "Jump1", [3061] = "", [3048] = "" },
	[3061] = { [3062] = "", [3072] = "Jump", [3058] = "", [3057] = "", [3071] = "Jump", [3048] = "", [3060] = "" },
	[3062] = {
		[3071] = "Jump",
		[3065] = "",
		[3061] = "",
		[3058] = "",
		[3057] = "",
		[3063] = "",
		[3066] = "",
		[3048] = "",
	},
	[3063] = { [3062] = "", [3065] = "", [3066] = "", [3074] = "Jump", [3071] = "Jump", [3067] = "", [3064] = "" },
	[3064] = { [3067] = "", [3074] = "Jump", [3066] = "", [3063] = "", [2917] = "Jump" },
	[3065] = { [3062] = "", [3063] = "", [3066] = "", [3068] = "" },
	[3066] = { [3062] = "", [3065] = "", [3070] = "", [3069] = "", [3068] = "", [3063] = "", [3067] = "", [3064] = "" },
	[3067] = { [3064] = "", [3066] = "", [3070] = "", [3069] = "", [3063] = "", [2917] = "Jump", [2916] = "Jump" },
	[3068] = { [3065] = "", [3066] = "", [3069] = "" },
	[3069] = { [3067] = "", [3070] = "", [3066] = "", [3068] = "" },
	[3070] = {
		[3067] = "",
		[2927] = "Jump",
		[3066] = "",
		[2910] = "Jump",
		[3069] = "",
		[2917] = "Jump",
		[2916] = "Jump",
	},
	[3071] = { [3062] = "", [3072] = "", [3061] = "", [3073] = "", [3063] = "", [3075] = "", [3074] = "" },
	[3072] = { [3071] = "", [3074] = "", [3061] = "", [3073] = "", [3075] = "", [3026] = "", [3060] = "" },
	[3073] = { [3071] = "", [3072] = "", [3026] = "", [3075] = "" },
	[3074] = { [3064] = "", [3072] = "", [3075] = "", [3063] = "", [3071] = "" },
	[3075] = { [3071] = "", [3072] = "", [3073] = "", [3074] = "" },
	[3076] = { [3062] = "", [2726] = "", [3061] = "", [3057] = "" },
	[3077] = { [2931] = "Jump", [2932] = "Jump", [2933] = "Jump", [2726] = "", [3079] = "" },
	[3078] = { [3062] = "", [3076] = "", [3061] = "", [3048] = "", [3079] = "", [3066] = "" },
	[3079] = { [2931] = "Jump", [2932] = "Jump", [3078] = "", [2930] = "Jump" },
	[3080] = {
		[3081] = "",
		[2558] = "MultiJump",
		[1763] = "",
		[2560] = "MultiJump",
		[1764] = "",
		[2559] = "MultiJump",
		[2557] = "MultiJump",
	},
	[3081] = { [3080] = "", [1763] = "", [3082] = "", [2558] = "MultiJump", [1762] = "", [2559] = "MultiJump" },
	[3082] = { [2556] = "", [2557] = "", [3081] = "MultiJump", [3083] = "", [2558] = "" },
	[3083] = { [3082] = "", [3084] = "Jump" },
	[3084] = { [3083] = "", [3090] = "", [3085] = "" },
	[3085] = { [3086] = "", [3090] = "", [3084] = "" },
	[3086] = { [3087] = "", [3091] = "", [3090] = "", [3085] = "" },
	[3087] = { [3091] = "", [3090] = "", [3088] = "", [3086] = "", [3092] = "" },
	[3088] = { [3089] = "", [3091] = "", [3092] = "", [3087] = "" },
	[3089] = { [3092] = "", [3095] = "MultiJump", [3093] = "", [3088] = "" },
	[3090] = {
		[2564] = "Jump",
		[3082] = "",
		[3084] = "",
		[3083] = "",
		[3086] = "",
		[2556] = "Jump",
		[2572] = "Jump",
		[3085] = "",
		[3091] = "",
		[3087] = "",
	},
	[3091] = {
		[3087] = "",
		[3092] = "",
		[2580] = "Jump",
		[3090] = "",
		[3088] = "",
		[3086] = "",
		[2572] = "Jump",
		[2588] = "Jump",
	},
	[3092] = {
		[3087] = "",
		[3091] = "",
		[2580] = "Jump",
		[2588] = "Jump",
		[3088] = "",
		[2596] = "Jump",
		[3093] = "",
		[3089] = "",
	},
	[3093] = { [2604] = "Jump", [3092] = "", [3094] = "", [2612] = "Jump", [3089] = "" },
	[3094] = { [3093] = "", [2612] = "Jump" },
	[3095] = { [3089] = "", [3096] = "", [3099] = "" },
	[3096] = { [3087] = "", [3088] = "", [3095] = "", [3099] = "", [3097] = "" },
	[3097] = { [3098] = "", [3096] = "", [3087] = "", [3086] = "", [3099] = "", [3100] = "" },
	[3098] = { [3097] = "", [3085] = "", [3099] = "", [3086] = "", [3100] = "" },
	[3099] = { [3098] = "", [3096] = "", [3095] = "", [3097] = "", [3100] = "" },
	[3100] = { [3098] = "", [3099] = "", [3097] = "", [3103] = "MultiJump" },
	[3101] = { [3102] = "", [3099] = "" },
	[3102] = { [3101] = "", [3103] = "" },
	[3103] = { [3102] = "", [3104] = "", [3100] = "" },
	[3104] = { [3105] = "", [3103] = "" },
	[3105] = { [3104] = "", [3106] = "" },
	[3106] = { [3107] = "", [3105] = "" },
	[3107] = { [3106] = "", [3108] = "Jump" },
	[3108] = { [3107] = "", [3109] = "Jump" },
	[3109] = { [3110] = "", [3118] = "", [3108] = "", [3114] = "" },
	[3110] = { [3118] = "", [3119] = "", [3109] = "", [3114] = "" },
	[3111] = { [3097] = "", [3101] = "", [3112] = "", [3116] = "", [3115] = "", [3098] = "" },
	[3112] = { [3113] = "", [3103] = "", [3111] = "", [3116] = "", [3104] = "", [3105] = "" },
	[3113] = { [3112] = "", [3106] = "", [3114] = "", [3104] = "", [3105] = "" },
	[3114] = { [3113] = "", [3109] = "", [3106] = "", [3107] = "", [3110] = "", [3105] = "" },
	[3115] = { [3097] = "", [3096] = "", [3122] = "", [3121] = "", [3111] = "", [3116] = "", [3117] = "", [3098] = "" },
	[3116] = { [3115] = "", [3117] = "", [3112] = "", [3111] = "", [3121] = "" },
	[3117] = { [3097] = "", [3096] = "", [3115] = "", [3124] = "", [3121] = "", [3116] = "", [3120] = "", [3123] = "" },
	[3118] = { [3110] = "", [3109] = "" },
	[3119] = { [3110] = "", [3121] = "" },
	[3120] = { [3131] = "", [3096] = "", [3129] = "", [3124] = "", [3092] = "", [3091] = "", [3117] = "", [3123] = "" },
	[3121] = { [3115] = "", [3117] = "", [3122] = "", [3119] = "", [3116] = "" },
	[3122] = { [3115] = "", [3121] = "", [3123] = "Jump" },
	[3123] = { [3116] = "", [3117] = "", [3122] = "", [3124] = "", [3126] = "", [3120] = "", [3125] = "", [3129] = "" },
	[3124] = { [3117] = "", [3126] = "", [3131] = "", [3116] = "", [3120] = "", [3125] = "", [3123] = "" },
	[3125] = { [3127] = "", [3124] = "", [3129] = "", [3130] = "", [3126] = "", [3123] = "" },
	[3126] = { [3124] = "", [3129] = "", [3128] = "", [3125] = "", [3123] = "" },
	[3127] = { [3129] = "", [3130] = "", [3125] = "", [3128] = "" },
	[3128] = { [3126] = "", [3127] = "", [3129] = "" },
	[3129] = { [3125] = "", [3128] = "", [3127] = "", [3120] = "", [3126] = "", [3123] = "" },
	[3130] = { [3127] = "", [3125] = "" },
	[3131] = { [3091] = "", [3132] = "", [3124] = "Jump", [3092] = "", [3120] = "Jump" },
	[3132] = { [3092] = "", [3091] = "", [3133] = "", [3131] = "" },
	[3133] = { [3132] = "", [3134] = "" },
	[3134] = { [3135] = "", [3133] = "" },
	[3135] = { [3136] = "", [3134] = "" },
	[3136] = { [3135] = "Jump", [3137] = "" },
	[3137] = { [3136] = "Jump", [3138] = "" },
	[3138] = { [3137] = "Jump", [3139] = "" },
	[3139] = { [3141] = "", [3140] = "", [3138] = "" },
	[3140] = { [3141] = "", [3139] = "" },
	[3141] = { [3139] = "", [3140] = "" },
	[3142] = { [483] = "", [3289] = "", [471] = "", [3286] = "", [3203] = "", [495] = "" },
	[3143] = { [3147] = "Jump", [1587] = "", [3144] = "", [1585] = "" },
	[3144] = { [3147] = "Jump", [3151] = "Jump", [1583] = "", [1585] = "", [3143] = "" },
	[3145] = { [1576] = "", [3150] = "Jump", [1573] = "", [1569] = "" },
	[3146] = { [1583] = "", [3151] = "Jump", [1576] = "", [1580] = "" },
	[3147] = { [3144] = "", [3151] = "", [3148] = "", [1602] = "Jump", [3143] = "" },
	[3148] = { [3147] = "", [3149] = "", [3151] = "", [1601] = "Jump" },
	[3149] = { [3148] = "", [3151] = "", [1599] = "Jump", [3150] = "", [1576] = "" },
	[3150] = { [3145] = "", [3149] = "", [1597] = "Jump", [3151] = "" },
	[3151] = { [3147] = "", [3146] = "", [3148] = "", [1583] = "", [3149] = "", [3144] = "", [3150] = "" },
	[3152] = { [3153] = "", [3155] = "", [1608] = "", [3154] = "", [1609] = "" },
	[3153] = { [3155] = "", [3152] = "", [3154] = "", [3156] = "" },
	[3154] = { [3156] = "", [3152] = "", [1608] = "", [3157] = "", [3155] = "", [3153] = "", [3158] = "", [1609] = "" },
	[3155] = { [3156] = "", [3152] = "", [3157] = "", [3153] = "", [3154] = "", [1609] = "" },
	[3156] = { [3160] = "Jump", [3155] = "", [3153] = "", [3154] = "", [3161] = "Jump" },
	[3157] = { [1606] = "", [3158] = "", [3160] = "Jump", [3155] = "", [1607] = "", [3154] = "", [1608] = "" },
	[3158] = { [3157] = "", [3159] = "Jump", [1606] = "", [1607] = "", [1608] = "", [3154] = "", [1609] = "" },
	[3159] = { [3161] = "", [3162] = "", [3158] = "", [3160] = "" },
	[3160] = { [3156] = "", [3157] = "", [3161] = "", [3162] = "", [3159] = "" },
	[3161] = { [3156] = "", [3160] = "", [3163] = "Jump", [3162] = "", [3159] = "" },
	[3162] = { [3161] = "", [3163] = "Jump", [3159] = "", [3160] = "" },
	[3163] = { [1633] = "", [3164] = "", [3161] = "", [3162] = "", [1632] = "", [1634] = "" },
	[3164] = { [3165] = "Jump", [1634] = "", [3155] = "", [3153] = "", [1635] = "", [3163] = "" },
	[3165] = { [1651] = "", [1646] = "", [3166] = "", [1656] = "", [3164] = "" },
	[3166] = { [1651] = "", [1609] = "", [3165] = "", [1656] = "", [1661] = "", [1610] = "" },
	[3167] = { [1514] = "", [1515] = "", [3168] = "" },
	[3168] = { [3169] = "", [3167] = "" },
	[3169] = { [3170] = "", [3172] = "", [3168] = "" },
	[3170] = { [3171] = "", [3172] = "", [3169] = "" },
	[3171] = { [3170] = "", [3172] = "" },
	[3172] = { [3170] = "", [3173] = "", [3169] = "", [3171] = "" },
	[3173] = { [3175] = "", [3172] = "", [3185] = "" },
	[3174] = { [3192] = "", [3176] = "", [3186] = "Jump1", [3175] = "", [3185] = "" },
	[3175] = { [3192] = "", [3176] = "", [3182] = "", [3177] = "", [3173] = "", [3174] = "", [3185] = "" },
	[3176] = { [3192] = "", [3175] = "", [3182] = "", [3190] = "", [3191] = "", [3174] = "" },
	[3177] = { [3175] = "", [3182] = "", [3181] = "", [3180] = "", [3178] = "" },
	[3178] = { [990] = "", [3179] = "", [3177] = "", [3180] = "", [1012] = "", [1001] = "" },
	[3179] = {
		[58] = "",
		[1001] = "",
		[52] = "",
		[990] = "",
		[141] = "",
		[3178] = "",
		[46] = "",
		[1012] = "",
		[3180] = "",
	},
	[3180] = { [105] = "", [3178] = "", [3179] = "", [3177] = "", [123] = "", [114] = "", [132] = "", [3181] = "" },
	[3181] = { [3183] = "", [3182] = "", [3180] = "", [3177] = "" },
	[3182] = {
		[3192] = "",
		[3177] = "",
		[2417] = "",
		[3176] = "",
		[2444] = "",
		[3181] = "",
		[2435] = "",
		[2426] = "",
		[3175] = "",
	},
	[3183] = { [3184] = "DropWait", [3181] = "" },
	[3184] = {},
	[3185] = { [3187] = "Jump1", [3175] = "", [3173] = "", [3174] = "" },
	[3186] = { [3187] = "", [3174] = "", [3188] = "" },
	[3187] = { [3185] = "", [3188] = "", [3186] = "" },
	[3188] = { [3187] = "", [3189] = "", [3186] = "" },
	[3189] = { [611] = "", [624] = "", [623] = "", [3188] = "", [612] = "" },
	[3190] = { [3192] = "", [3176] = "", [3191] = "", [614] = "Jump", [613] = "Jump", [612] = "Jump", [615] = "Jump" },
	[3191] = {
		[2552] = "Jump",
		[2400] = "Jump",
		[3190] = "",
		[148] = "Jump",
		[2551] = "Jump",
		[3176] = "",
		[2392] = "Jump",
		[2540] = "Jump",
		[3192] = "",
		[2401] = "Jump",
	},
	[3192] = {
		[3174] = "",
		[2400] = "Jump",
		[3191] = "",
		[3175] = "",
		[3182] = "",
		[2392] = "Jump",
		[3190] = "",
		[3176] = "",
		[2401] = "Jump",
	},
	[3193] = { [1691] = "", [1520] = "", [1692] = "", [1693] = "", [3194] = "", [1521] = "" },
	[3194] = { [1520] = "", [3193] = "", [1692] = "", [1521] = "", [1694] = "", [1693] = "", [1695] = "" },
	[3195] = { [1556] = "", [3196] = "", [411] = "", [423] = "", [1557] = "" },
	[3196] = { [3195] = "", [423] = "", [3197] = "" },
	[3197] = { [3198] = "", [3199] = "", [1866] = "", [3196] = "", [1859] = "" },
	[3198] = {
		[3200] = "",
		[3199] = "",
		[3197] = "",
		[1839] = "",
		[1861] = "",
		[1838] = "",
		[1866] = "",
		[1867] = "",
		[1853] = "",
	},
	[3199] = { [3198] = "", [3197] = "", [3200] = "" },
	[3200] = { [3210] = "Jump" },
	[3201] = { [3202] = "", [3207] = "", [3204] = "", [459] = "", [447] = "", [3203] = "" },
	[3202] = { [3201] = "", [435] = "", [423] = "", [3204] = "", [3207] = "" },
	[3203] = { [3142] = "", [3201] = "", [459] = "", [471] = "", [3289] = "", [3286] = "" },
	[3204] = { [3205] = "", [3201] = "", [3202] = "" },
	[3205] = { [3209] = "", [3204] = "", [3206] = "" },
	[3206] = { [3208] = "", [3209] = "", [3205] = "", [1852] = "", [1866] = "", [1859] = "" },
	[3207] = { [3201] = "", [3202] = "", [3208] = "" },
	[3208] = { [3209] = "", [3207] = "", [3206] = "" },
	[3209] = { [1845] = "", [3206] = "", [3205] = "", [1852] = "", [1859] = "", [3208] = "" },
	[3210] = { [3213] = "", [3237] = "", [3216] = "", [3231] = "", [3232] = "", [3233] = "", [3230] = "", [3218] = "" },
	[3211] = { [3213] = "Jump1", [1840] = "", [1839] = "", [1833] = "", [1832] = "", [3237] = "Jump1", [3212] = "" },
	[3212] = { [3213] = "Jump1", [1831] = "", [3211] = "", [1838] = "", [1832] = "", [3236] = "Jump1", [1839] = "" },
	[3213] = { [3237] = "", [3236] = "", [3212] = "", [3210] = "MultiJump", [3230] = "Jump", [3211] = "" },
	[3214] = { [3215] = "Jump1", [3217] = "MultiJump" },
	[3215] = { [3214] = "", [3237] = "", [3216] = "MultiJump", [3293] = "" },
	[3216] = { [3237] = "", [3221] = "", [3211] = "", [3212] = "", [3210] = "", [3217] = "", [3215] = "", [3218] = "" },
	[3217] = { [3214] = "", [3216] = "Jump1", [3221] = "Jump1", [3215] = "", [3223] = "" },
	[3218] = { [3216] = "", [3221] = "", [3219] = "Jump1", [3224] = "", [3210] = "" },
	[3219] = { [3311] = "", [3222] = "", [3310] = "", [3220] = "", [3218] = "" },
	[3220] = { [3213] = "", [3216] = "", [3219] = "", [3310] = "", [3210] = "" },
	[3221] = { [3216] = "", [3217] = "", [3223] = "", [3224] = "", [3218] = "" },
	[3222] = { [3309] = "", [3221] = "", [3219] = "", [3310] = "", [3225] = "" },
	[3223] = { [3221] = "Jump1", [3224] = "", [3229] = "", [3217] = "", [3226] = "" },
	[3224] = { [3229] = "", [3221] = "Jump1", [3225] = "", [3223] = "", [3227] = "", [3218] = "Jump1" },
	[3225] = { [3222] = "Jump1", [3228] = "", [3227] = "", [3224] = "" },
	[3226] = { [3223] = "Jump1", [3227] = "", [3229] = "" },
	[3227] = { [3224] = "Jump1", [3229] = "", [3226] = "" },
	[3228] = { [3225] = "Jump1" },
	[3229] = { [3226] = "", [3223] = "Jump1", [3227] = "", [3224] = "Jump1" },
	[3230] = { [3213] = "", [3231] = "Jump1", [3210] = "MultiJump", [3235] = "", [3236] = "" },
	[3231] = { [3238] = "", [3210] = "Jump1", [3235] = "", [3232] = "", [3230] = "" },
	[3232] = { [3231] = "", [3210] = "Jump1", [3233] = "", [3238] = "", [3239] = "" },
	[3233] = { [3210] = "Jump1", [3240] = "", [3232] = "", [3234] = "" },
	[3234] = { [3233] = "" },
	[3235] = { [3238] = "", [3236] = "", [3231] = "Jump1", [3230] = "" },
	[3236] = { [3213] = "", [1831] = "", [3212] = "", [3237] = "", [3235] = "Jump1", [3230] = "Jump1" },
	[3237] = { [3213] = "", [3236] = "", [3211] = "", [3215] = "", [3293] = "", [1833] = "" },
	[3238] = { [3231] = "Jump1", [3232] = "Jump1", [3235] = "" },
	[3239] = { [3232] = "Jump1", [3240] = "" },
	[3240] = { [3233] = "Jump1", [3239] = "" },
	[3241] = { [1899] = "", [1900] = "", [2642] = "", [3242] = "", [2628] = "", [3243] = "", [3261] = "", [2641] = "" },
	[3242] = {
		[3244] = "",
		[2629] = "",
		[2644] = "",
		[2643] = "",
		[3241] = "",
		[1900] = "",
		[3245] = "",
		[2628] = "",
		[3243] = "",
	},
	[3243] = { [3244] = "", [1900] = "", [3252] = "", [3245] = "", [1893] = "", [3242] = "" },
	[3244] = {
		[2645] = "",
		[2629] = "",
		[2644] = "",
		[2643] = "",
		[3247] = "",
		[3246] = "",
		[2630] = "",
		[3245] = "",
		[2628] = "",
		[3242] = "",
		[3243] = "",
	},
	[3245] = { [3244] = "", [3242] = "", [3246] = "", [3253] = "", [3243] = "", [3252] = "", [3247] = "" },
	[3246] = {
		[3244] = "",
		[2645] = "",
		[2629] = "",
		[3249] = "",
		[2644] = "",
		[2631] = "",
		[3247] = "",
		[2630] = "",
		[3245] = "",
		[3248] = "",
		[2646] = "",
	},
	[3247] = { [3244] = "", [3254] = "", [3246] = "", [3249] = "", [3245] = "", [3253] = "", [3252] = "", [3248] = "" },
	[3248] = {
		[2645] = "",
		[3249] = "",
		[3250] = "",
		[2632] = "",
		[2631] = "",
		[3247] = "",
		[3246] = "",
		[2647] = "",
		[2630] = "",
		[3251] = "",
		[2646] = "",
	},
	[3249] = { [3253] = "", [3247] = "", [3246] = "", [3248] = "", [3250] = "", [3254] = "", [3251] = "" },
	[3250] = {
		[3251] = "",
		[3256] = "",
		[2648] = "",
		[2632] = "",
		[2649] = "",
		[2647] = "",
		[3248] = "",
		[3255] = "",
		[2633] = "",
		[3249] = "",
	},
	[3251] = { [3254] = "", [3249] = "", [3248] = "", [3250] = "", [3260] = "", [3255] = "" },
	[3252] = { [3253] = "", [3247] = "", [1893] = "", [3243] = "", [3245] = "" },
	[3253] = { [1932] = "", [3247] = "", [3252] = "", [3249] = "", [3245] = "", [3254] = "", [1934] = "", [1933] = "" },
	[3254] = { [3253] = "", [3247] = "", [3249] = "", [1934] = "", [1932] = "", [3251] = "", [1933] = "" },
	[3255] = { [3251] = "", [3256] = "", [3250] = "", [3260] = "", [3257] = "Jump1" },
	[3256] = { [3250] = "", [3255] = "", [3257] = "Jump1", [3259] = "Jump1" },
	[3257] = { [3256] = "", [3258] = "", [3255] = "", [3260] = "", [3259] = "" },
	[3258] = { [2352] = "", [3257] = "", [2806] = "", [2349] = "", [2805] = "", [2649] = "", [3259] = "" },
	[3259] = { [3257] = "", [2648] = "", [3258] = "", [3256] = "", [2649] = "", [2806] = "" },
	[3260] = { [3255] = "", [3257] = "Jump1", [3251] = "" },
	[3261] = { [3241] = "", [3262] = "" },
	[3262] = { [3263] = "", [2638] = "", [1888] = "", [3281] = "", [3261] = "", [3266] = "" },
	[3263] = { [3298] = "", [2638] = "", [3275] = "", [2623] = "", [3297] = "", [2653] = "", [3264] = "", [3280] = "" },
	[3264] = { [3263] = "", [2668] = "", [3280] = "", [2683] = "", [2653] = "", [3298] = "", [3265] = "" },
	[3265] = { [3297] = "", [3264] = "Jump", [2528] = "" },
	[3266] = { [3282] = "", [3281] = "", [3262] = "", [3267] = "" },
	[3267] = { [3282] = "", [3266] = "", [3268] = "" },
	[3268] = { [3284] = "", [3269] = "", [3302] = "", [3283] = "", [3285] = "", [3267] = "" },
	[3269] = { [3270] = "", [3283] = "", [3302] = "", [3284] = "", [3285] = "", [3268] = "" },
	[3270] = { [3271] = "", [3288] = "Jump", [3272] = "", [3269] = "" },
	[3271] = { [3270] = "", [3286] = "", [3209] = "", [3289] = "", [3206] = "", [3204] = "", [3272] = "" },
	[3272] = { [3270] = "", [3286] = "", [3287] = "Jump", [3271] = "", [3289] = "", [3288] = "Jump" },
	[3273] = { [3288] = "", [3287] = "", [3274] = "" },
	[3274] = { [3275] = "Jump", [3273] = "" },
	[3275] = { [3263] = "", [519] = "", [3280] = "", [3298] = "", [3279] = "", [3276] = "", [543] = "", [531] = "" },
	[3276] = { [3298] = "", [3275] = "", [3299] = "", [2506] = "", [2507] = "", [2505] = "", [2508] = "" },
	[3277] = { [3278] = "" },
	[3278] = { [3279] = "", [3277] = "" },
	[3279] = { [3278] = "", [3275] = "Jump", [3280] = "" },
	[3280] = { [3263] = "", [3264] = "", [3275] = "Jump", [3279] = "" },
	[3281] = { [3263] = "", [3266] = "", [3284] = "", [3283] = "", [3262] = "", [3282] = "" },
	[3282] = { [3281] = "", [3266] = "", [3283] = "", [3284] = "", [3267] = "" },
	[3283] = { [3281] = "", [3282] = "", [3284] = "", [3268] = "", [3269] = "" },
	[3284] = {
		[3281] = "",
		[3282] = "",
		[3269] = "",
		[1874] = "",
		[1888] = "",
		[3285] = "",
		[3283] = "",
		[1881] = "",
		[3268] = "",
	},
	[3285] = { [1874] = "", [3268] = "", [1867] = "", [3284] = "", [1881] = "", [3269] = "" },
	[3286] = { [3142] = "", [3287] = "Jump", [3271] = "", [3272] = "", [3203] = "" },
	[3287] = { [3288] = "", [3273] = "", [3286] = "", [3272] = "" },
	[3288] = { [3270] = "", [3287] = "", [3273] = "", [3272] = "" },
	[3289] = { [3142] = "", [3271] = "", [3205] = "", [3272] = "", [3203] = "", [3208] = "" },
	[3290] = { [3291] = "", [1965] = "", [1961] = "", [3292] = "", [1956] = "" },
	[3291] = { [1965] = "", [3290] = "", [3304] = "", [1973] = "", [1969] = "" },
	[3292] = { [2024] = "", [2031] = "", [3290] = "", [2038] = "", [2018] = "", [2017] = "", [2039] = "" },
	[3293] = { [3215] = "", [1833] = "", [3237] = "" },
	[3294] = { [3295] = "", [2023] = "" },
	[3295] = { [3294] = "", [2022] = "", [3296] = "" },
	[3296] = { [3295] = "", [2021] = "" },
	[3297] = { [3263] = "", [3298] = "", [152] = "", [2537] = "", [2528] = "", [3265] = "" },
	[3298] = { [3276] = "", [3275] = "", [3297] = "", [3264] = "", [3263] = "" },
	[3299] = { [3276] = "", [543] = "", [2504] = "", [531] = "" },
	[3300] = { [3301] = "" },
	[3301] = { [3300] = "", [3302] = "" },
	[3302] = { [3268] = "", [3269] = "", [3301] = "" },
	[3303] = { [3304] = "", [3305] = "" },
	[3304] = { [3303] = "", [1965] = "", [3291] = "" },
	[3305] = { [3303] = "", [1956] = "", [1961] = "" },
	[3306] = { [3311] = "", [3218] = "" },
	[3307] = { [3306] = "Reset" },
	[3308] = { [3307] = "Reset", [3309] = "" },
	[3309] = { [3222] = "", [3308] = "", [3310] = "" },
	[3310] = { [3222] = "", [3220] = "", [3309] = "", [3219] = "" },
	[3311] = { [3306] = "", [3219] = "" },
	[3312] = { [3321] = "", [3145] = "", [3313] = "", [3320] = "" },
	[3313] = { [3146] = "", [3312] = "", [1576] = "", [3320] = "", [3321] = "", [3145] = "", [3314] = "", [3322] = "" },
	[3314] = {
		[3146] = "",
		[3322] = "",
		[3323] = "",
		[1583] = "",
		[3313] = "",
		[1576] = "",
		[3321] = "",
		[3145] = "",
		[3315] = "",
	},
	[3315] = {
		[3146] = "",
		[3322] = "",
		[3323] = "",
		[1583] = "",
		[1586] = "",
		[3324] = "",
		[1576] = "",
		[3316] = "",
		[3314] = "",
		[1585] = "",
	},
	[3316] = {
		[3146] = "",
		[3144] = "",
		[3324] = "",
		[3323] = "",
		[3325] = "",
		[1586] = "",
		[1585] = "",
		[3317] = "",
		[3315] = "",
	},
	[3317] = {
		[3144] = "",
		[3316] = "",
		[408] = "",
		[422] = "",
		[421] = "",
		[3325] = "",
		[423] = "",
		[3326] = "",
		[3324] = "",
	},
	[3320] = { [3312] = "", [3313] = "", [3321] = "", [3328] = "", [3329] = "" },
	[3321] = { [3322] = "", [3312] = "", [3313] = "", [3320] = "", [3328] = "", [3330] = "", [3314] = "", [3329] = "" },
	[3322] = { [3329] = "", [3331] = "", [3313] = "", [3323] = "", [3321] = "", [3330] = "", [3314] = "", [3315] = "" },
	[3323] = { [3316] = "", [3331] = "", [3324] = "", [3322] = "", [3332] = "", [3330] = "", [3314] = "", [3315] = "" },
	[3324] = { [3316] = "", [3331] = "", [3332] = "", [3325] = "", [3323] = "", [3317] = "", [3333] = "", [3315] = "" },
	[3325] = { [3334] = "", [3317] = "", [3333] = "", [3324] = "", [3332] = "", [3316] = "", [3326] = "" },
	[3326] = {
		[409] = "",
		[3317] = "",
		[3335] = "",
		[434] = "",
		[3334] = "",
		[422] = "",
		[421] = "",
		[3325] = "",
		[423] = "",
		[3333] = "",
	},
	[3328] = { [3336] = "", [3320] = "", [3321] = "", [3337] = "", [3329] = "" },
	[3329] = { [3322] = "", [3337] = "", [3336] = "", [3320] = "", [3321] = "", [3330] = "", [3328] = "", [3338] = "" },
	[3330] = { [3339] = "", [3331] = "", [3338] = "", [3322] = "", [3321] = "", [3337] = "", [3323] = "", [3329] = "" },
	[3331] = { [3332] = "", [3340] = "", [3339] = "", [3322] = "", [3323] = "", [3330] = "", [3324] = "", [3338] = "" },
	[3332] = { [3341] = "", [3331] = "", [3340] = "", [3324] = "", [3323] = "", [3339] = "", [3333] = "", [3325] = "" },
	[3333] = { [3324] = "", [3340] = "", [3341] = "", [3325] = "", [3332] = "", [3326] = "", [3334] = "", [3342] = "" },
	[3334] = { [3343] = "", [3341] = "", [3326] = "", [3325] = "", [3335] = "", [3333] = "", [3342] = "" },
	[3335] = { [422] = "", [3343] = "", [459] = "", [447] = "", [3326] = "", [434] = "", [3334] = "", [3342] = "" },
	[3336] = { [3345] = "", [3344] = "", [3337] = "", [3328] = "", [3329] = "" },
	[3337] = { [3346] = "", [3344] = "", [3336] = "", [3345] = "", [3329] = "", [3330] = "", [3328] = "", [3338] = "" },
	[3338] = { [3347] = "", [3331] = "", [3337] = "", [3345] = "", [3339] = "", [3330] = "", [3346] = "", [3329] = "" },
	[3339] = { [3347] = "", [3331] = "", [3348] = "", [3340] = "", [3332] = "", [3330] = "", [3346] = "", [3338] = "" },
	[3340] = { [3348] = "", [3331] = "", [3349] = "", [3347] = "", [3332] = "", [3339] = "", [3341] = "", [3333] = "" },
	[3341] = { [3348] = "", [3340] = "", [3334] = "", [3350] = "", [3332] = "", [3349] = "", [3333] = "", [3342] = "" },
	[3342] = { [3351] = "", [3334] = "", [3333] = "", [3350] = "", [3335] = "", [3349] = "", [3341] = "", [3343] = "" },
	[3343] = {
		[435] = "",
		[3335] = "",
		[3334] = "",
		[3208] = "",
		[447] = "",
		[459] = "",
		[3350] = "",
		[3205] = "",
		[3351] = "",
		[3207] = "",
		[3342] = "",
	},
	[3344] = { [3336] = "", [3345] = "", [3353] = "", [3337] = "", [3352] = "" },
	[3345] = { [3352] = "", [3354] = "", [3336] = "", [3346] = "", [3353] = "", [3337] = "", [3344] = "", [3338] = "" },
	[3346] = { [3347] = "", [3354] = "", [3355] = "", [3345] = "", [3353] = "", [3337] = "", [3339] = "", [3338] = "" },
	[3347] = { [3348] = "", [3340] = "", [3356] = "", [3354] = "", [3355] = "", [3339] = "", [3346] = "", [3338] = "" },
	[3348] = { [3347] = "", [3340] = "", [3357] = "", [3356] = "", [3355] = "", [3339] = "", [3341] = "", [3349] = "" },
	[3349] = { [3348] = "", [3340] = "", [3357] = "", [3350] = "", [3358] = "", [3356] = "", [3341] = "", [3342] = "" },
	[3350] = { [3359] = "", [3357] = "", [3351] = "", [3343] = "", [3358] = "", [3349] = "", [3341] = "", [3342] = "" },
	[3351] = {
		[435] = "",
		[3205] = "",
		[3343] = "",
		[3208] = "",
		[3206] = "",
		[459] = "",
		[3350] = "",
		[3358] = "",
		[447] = "",
		[3359] = "",
		[3342] = "",
	},
	[3352] = { [3345] = "", [3353] = "", [3361] = "", [3344] = "", [3360] = "" },
	[3353] = { [3360] = "", [3354] = "", [3362] = "", [3345] = "", [3361] = "", [3346] = "", [3344] = "", [3352] = "" },
	[3354] = { [3347] = "", [3361] = "", [3362] = "", [3345] = "", [3353] = "", [3363] = "", [3346] = "", [3355] = "" },
	[3355] = { [3347] = "", [3354] = "", [3362] = "", [3364] = "", [3363] = "", [3356] = "", [3346] = "", [3348] = "" },
	[3356] = { [3348] = "", [3357] = "", [3365] = "", [3363] = "", [3355] = "", [3349] = "", [3364] = "", [3347] = "" },
	[3357] = { [3348] = "", [3366] = "", [3365] = "", [3350] = "", [3358] = "", [3349] = "", [3364] = "", [3356] = "" },
	[3358] = { [3367] = "", [3357] = "", [3365] = "", [3350] = "", [3366] = "", [3349] = "", [3351] = "", [3359] = "" },
	[3359] = { [3206] = "", [3366] = "", [459] = "", [3350] = "", [3358] = "", [3351] = "", [447] = "", [3367] = "" },
	[3360] = { [3392] = "", [3368] = "", [3353] = "", [3361] = "", [3352] = "" },
	[3361] = {
		[3392] = "",
		[3352] = "",
		[3354] = "",
		[3362] = "",
		[3360] = "",
		[3353] = "",
		[3393] = "",
		[3368] = "",
		[3370] = "",
	},
	[3362] = { [3393] = "", [3354] = "", [3370] = "", [3371] = "", [3361] = "", [3363] = "", [3355] = "", [3353] = "" },
	[3363] = { [3370] = "", [3354] = "", [3362] = "", [3371] = "", [3355] = "", [3356] = "", [3364] = "", [3372] = "" },
	[3364] = { [3373] = "", [3357] = "", [3356] = "", [3371] = "", [3355] = "", [3365] = "", [3363] = "", [3372] = "" },
	[3365] = { [3373] = "", [3357] = "", [3374] = "", [3366] = "", [3358] = "", [3356] = "", [3364] = "", [3372] = "" },
	[3366] = { [3373] = "", [3357] = "", [3374] = "", [3367] = "", [3358] = "", [3365] = "", [3375] = "", [3359] = "" },
	[3367] = { [3374] = "", [3366] = "", [3358] = "", [3206] = "", [3375] = "", [3359] = "" },
	[3368] = { [3376] = "", [3393] = "", [3360] = "", [3361] = "", [3392] = "", [3377] = "" },
	[3370] = { [3379] = "", [3378] = "", [3362] = "", [3377] = "", [3361] = "", [3363] = "", [3393] = "", [3371] = "" },
	[3371] = { [3379] = "", [3378] = "", [3370] = "", [3380] = "", [3362] = "", [3363] = "", [3364] = "", [3372] = "" },
	[3372] = { [3373] = "", [3381] = "", [3380] = "", [3371] = "", [3379] = "", [3363] = "", [3364] = "", [3365] = "" },
	[3373] = { [3382] = "", [3374] = "", [3380] = "", [3366] = "", [3381] = "", [3365] = "", [3364] = "", [3372] = "" },
	[3374] = { [3373] = "", [3381] = "", [3383] = "", [3366] = "", [3367] = "", [3365] = "", [3375] = "", [3382] = "" },
	[3375] = { [3198] = "", [3374] = "", [3366] = "", [3367] = "", [3206] = "", [1866] = "", [3383] = "", [3382] = "" },
	[3376] = { [3392] = "", [3368] = "", [3377] = "", [3385] = "", [3384] = "" },
	[3377] = { [3392] = "", [3376] = "", [3370] = "", [3386] = "", [3378] = "", [3385] = "", [3384] = "", [3368] = "" },
	[3378] = { [3379] = "", [3387] = "", [3370] = "", [3377] = "", [3386] = "", [3385] = "", [3371] = "" },
	[3379] = { [3387] = "", [3378] = "", [3380] = "", [3371] = "", [3388] = "", [3386] = "", [3370] = "", [3372] = "" },
	[3380] = { [3379] = "", [3381] = "", [3388] = "", [3371] = "", [3389] = "", [3387] = "", [3373] = "", [3372] = "" },
	[3381] = { [3373] = "", [3374] = "", [3380] = "", [3390] = "", [3388] = "", [3389] = "", [3372] = "", [3382] = "" },
	[3382] = { [3373] = "", [3383] = "", [3390] = "", [3389] = "", [3381] = "", [3375] = "", [3374] = "" },
	[3383] = { [3198] = "", [3374] = "", [3211] = "", [3390] = "", [1866] = "", [3375] = "", [3382] = "" },
	[3384] = { [3385] = "", [3376] = "", [3377] = "" },
	[3385] = { [3376] = "", [3386] = "", [3377] = "", [3384] = "", [3378] = "" },
	[3386] = { [3387] = "", [3378] = "", [3377] = "", [3385] = "", [3379] = "" },
	[3387] = { [3379] = "", [3378] = "", [3386] = "", [3380] = "", [3388] = "" },
	[3388] = { [3379] = "", [3381] = "", [3380] = "", [1846] = "", [3389] = "", [3387] = "", [1853] = "" },
	[3389] = {
		[3388] = "",
		[3200] = "",
		[3381] = "",
		[3380] = "",
		[1846] = "",
		[1853] = "",
		[1852] = "",
		[3390] = "",
		[3382] = "",
	},
	[3390] = { [3198] = "", [3383] = "", [3389] = "", [3200] = "", [3381] = "", [1866] = "", [1853] = "", [3382] = "" },
	[3392] = { [3376] = "", [3368] = "", [3377] = "", [3361] = "", [3394] = "", [3360] = "" },
	[3393] = { [3370] = "", [3361] = "", [3394] = "", [3368] = "", [3362] = "" },
	[3394] = { [3393] = "", [3392] = "" },
	[3395] = { [3177] = "DropWait" },
	[3396] = { [3415] = "", [929] = "", [1036] = "", [3398] = "", [930] = "", [3397] = "" },
	[3397] = { [3415] = "", [3396] = "", [3416] = "" },
	[3398] = { [3415] = "", [3396] = "", [929] = "" },
	[3399] = { [3170] = "", [3400] = "", [3169] = "", [3173] = "", [3171] = "", [3403] = "" },
	[3400] = { [3416] = "", [3401] = "", [3403] = "", [3402] = "", [3404] = "", [3399] = "" },
	[3401] = { [3418] = "", [3402] = "", [3403] = "", [3400] = "" },
	[3402] = { [3417] = "", [939] = "", [937] = "", [3400] = "", [938] = "", [3401] = "", [3404] = "", [3403] = "" },
	[3403] = { [3402] = "", [3400] = "", [3405] = "Jump", [3401] = "", [3404] = "", [3399] = "" },
	[3404] = { [3417] = "", [3402] = "", [3400] = "", [3403] = "" },
	[3405] = { [3406] = "Jump", [3400] = "", [3401] = "", [3399] = "", [3403] = "" },
	[3406] = { [3405] = "", [3407] = "" },
	[3407] = { [3406] = "", [3408] = "DiamondGlider" },
	[3408] = { [460] = "", [3409] = "", [472] = "", [1506] = "", [424] = "", [1503] = "", [436] = "", [448] = "" },
	[3409] = { [3408] = "", [3410] = "Diamond1" },
	[3410] = { [3409] = "Diamond3", [3411] = "" },
	[3411] = { [3412] = "Diamond1", [3410] = "" },
	[3412] = { [3411] = "Diamond3", [3413] = "" },
	[3413] = { [3412] = "", [3414] = "Diamond1" },
	[3414] = { [3413] = "Diamond2" },
	[3415] = { [3416] = "", [3398] = "", [3397] = "", [3396] = "" },
	[3416] = { [3415] = "", [3397] = "", [3400] = "Jump" },
	[3417] = { [925] = "", [3402] = "Jump", [3418] = "" },
	[3418] = { [3401] = "Jump", [939] = "", [938] = "", [3417] = "" },
	[3419] = { [1015] = "", [3421] = "", [3423] = "", [3427] = "", [3426] = "", [3420] = "" },
	[3420] = { [1003] = "", [1004] = "", [3419] = "" },
	[3421] = { [3429] = "", [3425] = "", [3427] = "", [3428] = "", [3426] = "" },
	[3422] = { [3424] = "", [3423] = "", [1018] = "Jump" },
	[3423] = { [3422] = "", [1017] = "Jump" },
	[3424] = { [3422] = "", [3425] = "" },
	[3425] = { [3421] = "", [3427] = "", [3426] = "", [3428] = "", [3424] = "Jump" },
	[3426] = { [3429] = "", [3421] = "", [3425] = "", [3427] = "", [1782] = "", [1787] = "", [1777] = "" },
	[3427] = { [3429] = "", [3421] = "", [3425] = "", [3428] = "", [1806] = "", [2999] = "", [3426] = "" },
	[3428] = { [3429] = "", [3421] = "", [3425] = "", [3427] = "", [1736] = "", [1734] = "", [1737] = "", [3000] = "" },
	[3429] = { [3428] = "", [3421] = "", [3426] = "", [3427] = "" },
	[3430] = { [3458] = "", [3457] = "", [3432] = "", [3431] = "Jump", [3434] = "", [947] = "" },
	[3431] = { [3433] = "", [1113] = "", [1157] = "", [3430] = "", [3432] = "", [1124] = "", [1135] = "", [1146] = "" },
	[3432] = { [3433] = "Jump", [3457] = "", [3458] = "", [3430] = "" },
	[3433] = { [1113] = "", [1135] = "", [3430] = "", [3432] = "", [3431] = "", [1102] = "", [1124] = "" },
	[3434] = { [3435] = "", [3430] = "" },
	[3435] = { [1201] = "Jump", [3434] = "", [3436] = "Night" },
	[3436] = { [3435] = "Night", [3437] = "" },
	[3437] = { [3436] = "", [3438] = "Night" },
	[3438] = { [3437] = "Night", [3439] = "" },
	[3439] = { [3438] = "", [3440] = "Night" },
	[3440] = { [3439] = "Night", [3441] = "" },
	[3441] = { [3440] = "", [3442] = "Night" },
	[3442] = { [3441] = "Night", [3443] = "" },
	[3443] = { [3442] = "", [3444] = "Night" },
	[3444] = { [3445] = "", [3443] = "Night" },
	[3445] = { [3446] = "Night", [3444] = "" },
	[3446] = { [3445] = "Night", [3447] = "" },
	[3447] = { [3448] = "Night", [3446] = "" },
	[3448] = { [3449] = "", [3447] = "Night" },
	[3449] = { [3450] = "Night", [3448] = "" },
	[3450] = { [3451] = "", [3449] = "Night" },
	[3451] = { [3452] = "Night", [3450] = "" },
	[3452] = { [3453] = "", [3451] = "Night" },
	[3453] = { [3452] = "", [3456] = "", [3454] = "" },
	[3454] = { [3453] = "", [3455] = "" },
	[3455] = { [3453] = "", [3454] = "" },
	[3456] = { [3457] = "" },
	[3457] = { [3458] = "", [936] = "", [3430] = "", [3432] = "", [947] = "", [925] = "" },
	[3458] = { [3457] = "", [936] = "", [3430] = "", [925] = "", [3459] = "Jump1", [947] = "", [3432] = "" },
	[3459] = { [3458] = "", [3460] = "" },
	[3460] = { [3463] = "", [3459] = "", [3462] = "", [3461] = "" },
	[3461] = { [3463] = "", [3462] = "" },
	[3462] = { [3463] = "", [3461] = "" },
	[3463] = { [3460] = "Jump", [3461] = "", [3462] = "" },
	[3464] = { [1153] = "", [1143] = "", [1110] = "", [1152] = "", [1097] = "", [1121] = "", [1098] = "", [1132] = "" },
	[3465] = { [2120] = "", [2085] = "", [2088] = "", [2080] = "", [2079] = "", [2082] = "" },
	[3466] = { [2841] = "", [2842] = "", [1993] = "", [1995] = "", [3467] = "Jump1" },
	[3467] = { [3466] = "", [2059] = "Jump1" },
	[3468] = { [2107] = "", [2103] = "", [2100] = "", [2148] = "CoconutJump", [2106] = "", [2059] = "" },
	[3469] = { [2148] = "CoconutJump", [2097] = "", [2094] = "", [2100] = "" },
	[3470] = { [2158] = "", [3471] = "", [3604] = "Jump1", [2148] = "", [3605] = "Jump1", [2159] = "", [2157] = "" },
	[3471] = { [3470] = "", [2148] = "", [3604] = "Jump1", [2157] = "", [3605] = "Jump1", [2159] = "", [2158] = "" },
	[3472] = { [2106] = "", [2103] = "", [2105] = "", [2100] = "", [2099] = "" },
	[3473] = {
		[814] = "",
		[2176] = "",
		[815] = "",
		[3478] = "",
		[3474] = "",
		[2173] = "",
		[816] = "",
		[3479] = "",
		[817] = "",
	},
	[3474] = { [3480] = "", [816] = "", [817] = "", [818] = "", [3479] = "", [3473] = "", [3478] = "", [3475] = "" },
	[3475] = { [3480] = "", [817] = "", [818] = "", [3481] = "", [3476] = "", [3479] = "", [3474] = "" },
	[3476] = { [3481] = "", [819] = "", [817] = "", [3480] = "", [3477] = "", [3482] = "", [818] = "", [3475] = "" },
	[3477] = { [3481] = "", [819] = "", [3476] = "", [3483] = "", [818] = "", [3482] = "" },
	[3478] = {
		[3485] = "",
		[2176] = "",
		[2177] = "",
		[3474] = "",
		[2174] = "",
		[3484] = "",
		[2173] = "",
		[3473] = "",
		[3479] = "",
		[2171] = "",
	},
	[3479] = { [3480] = "", [3486] = "", [3485] = "", [3484] = "", [3475] = "", [3473] = "", [3478] = "", [3474] = "" },
	[3480] = { [3481] = "", [3485] = "", [3487] = "", [3486] = "", [3476] = "", [3475] = "", [3479] = "", [3474] = "" },
	[3481] = { [3480] = "", [3488] = "", [3487] = "", [3486] = "", [3477] = "", [3482] = "", [3476] = "", [3475] = "" },
	[3482] = { [3481] = "", [3489] = "", [3488] = "", [3477] = "", [3483] = "", [3487] = "", [3476] = "" },
	[3483] = { [3489] = "", [3488] = "", [3540] = "", [3477] = "", [3482] = "" },
	[3484] = { [3490] = "", [3491] = "", [3485] = "", [2174] = "", [2171] = "", [2177] = "", [3479] = "", [3478] = "" },
	[3485] = { [3486] = "", [3491] = "", [3492] = "", [3490] = "", [3480] = "", [3484] = "", [3479] = "", [3478] = "" },
	[3486] = { [3480] = "", [3491] = "", [3487] = "", [3493] = "", [3492] = "", [3481] = "", [3479] = "", [3485] = "" },
	[3487] = { [3486] = "", [3494] = "", [3488] = "", [3493] = "", [3492] = "", [3482] = "", [3481] = "", [3480] = "" },
	[3488] = { [3481] = "", [3489] = "", [3487] = "", [3493] = "", [3495] = "", [3482] = "", [3494] = "", [3483] = "" },
	[3489] = { [3494] = "", [3488] = "", [3540] = "", [3495] = "", [3482] = "", [3483] = "" },
	[3490] = {
		[3484] = "",
		[3491] = "",
		[2168] = "",
		[2173] = "",
		[3496] = "",
		[3497] = "",
		[2174] = "",
		[2171] = "",
		[3485] = "",
	},
	[3491] = { [3490] = "", [3485] = "", [3492] = "", [3497] = "", [3496] = "", [3486] = "", [3484] = "", [3498] = "" },
	[3492] = { [3486] = "", [3491] = "", [3487] = "", [3493] = "", [3485] = "", [3497] = "", [3499] = "", [3498] = "" },
	[3493] = { [3486] = "", [3494] = "", [3492] = "", [3500] = "", [3487] = "", [3488] = "", [3499] = "", [3498] = "" },
	[3494] = { [3501] = "", [3489] = "", [3488] = "", [3493] = "", [3495] = "", [3500] = "", [3499] = "", [3487] = "" },
	[3495] = { [3494] = "", [3488] = "", [3501] = "", [3540] = "", [3500] = "", [3489] = "" },
	[3496] = { [3490] = "", [3491] = "", [3502] = "", [3497] = "", [3503] = "", [3604] = "", [2171] = "", [2173] = "" },
	[3497] = { [3496] = "", [3491] = "", [3492] = "", [3504] = "", [3503] = "", [3502] = "", [3490] = "", [3498] = "" },
	[3498] = { [3503] = "", [3491] = "", [3492] = "", [3497] = "", [3504] = "", [3505] = "", [3499] = "", [3493] = "" },
	[3499] = { [3506] = "", [3494] = "", [3492] = "", [3493] = "", [3504] = "", [3505] = "", [3500] = "", [3498] = "" },
	[3500] = { [3507] = "", [3494] = "", [3501] = "", [3493] = "", [3495] = "", [3505] = "", [3499] = "", [3506] = "" },
	[3501] = { [3494] = "", [3500] = "", [3495] = "", [3540] = "", [3507] = "", [3506] = "" },
	[3502] = { [3503] = "", [3508] = "", [3497] = "", [2168] = "", [3496] = "", [2171] = "", [3509] = "" },
	[3503] = { [3496] = "", [3508] = "", [3502] = "", [3497] = "", [3509] = "", [3510] = "", [3504] = "", [3498] = "" },
	[3504] = { [3503] = "", [3510] = "", [3509] = "", [3497] = "", [3511] = "", [3505] = "", [3499] = "", [3498] = "" },
	[3505] = { [3506] = "", [3512] = "", [3504] = "", [3500] = "", [3511] = "", [3510] = "", [3499] = "", [3498] = "" },
	[3506] = { [3512] = "", [3501] = "", [3500] = "", [3511] = "", [3505] = "", [3499] = "", [3507] = "" },
	[3507] = { [3595] = "Jump1", [3517] = "", [3501] = "", [3540] = "", [3512] = "", [3500] = "", [3506] = "" },
	[3508] = { [3513] = "", [3502] = "", [3604] = "", [2168] = "", [3514] = "", [3503] = "", [3509] = "" },
	[3509] = { [3503] = "", [3508] = "", [3502] = "", [3515] = "", [3514] = "", [3510] = "", [3513] = "", [3504] = "" },
	[3510] = { [3503] = "", [3516] = "", [3504] = "", [3514] = "", [3511] = "", [3505] = "", [3515] = "", [3509] = "" },
	[3511] = { [3517] = "", [3512] = "", [3504] = "", [3515] = "", [3516] = "", [3505] = "", [3510] = "", [3506] = "" },
	[3512] = { [3517] = "", [3507] = "", [3511] = "", [3505] = "", [3516] = "", [3506] = "" },
	[3513] = { [3514] = "", [3518] = "", [3604] = "", [3508] = "", [3519] = "", [2157] = "", [3509] = "" },
	[3514] = { [3513] = "", [3508] = "", [3519] = "", [3520] = "", [3518] = "", [3515] = "", [3510] = "", [3509] = "" },
	[3515] = { [3514] = "", [3521] = "", [3519] = "", [3520] = "", [3511] = "", [3516] = "", [3510] = "", [3509] = "" },
	[3516] = { [3517] = "", [3521] = "", [3520] = "", [3511] = "", [3510] = "", [3512] = "", [3515] = "" },
	[3517] = {
		[3525] = "",
		[3516] = "",
		[3512] = "",
		[3511] = "",
		[3507] = "",
		[3521] = "",
		[3586] = "Jump1",
		[3592] = "Jump1",
		[3529] = "",
	},
	[3518] = { [3514] = "", [3523] = "", [3522] = "", [3519] = "", [2158] = "", [3513] = "" },
	[3519] = {
		[3518] = "",
		[3515] = "",
		[3524] = "",
		[3513] = "",
		[3523] = "",
		[3522] = "",
		[3604] = "",
		[3514] = "",
		[3520] = "",
	},
	[3520] = { [3514] = "", [3525] = "", [3523] = "", [3519] = "", [3521] = "", [3515] = "", [3516] = "", [3524] = "" },
	[3521] = { [3517] = "", [3525] = "", [3520] = "", [3516] = "", [3515] = "", [3524] = "" },
	[3522] = { [2158] = "", [3518] = "", [3523] = "", [2154] = "", [3519] = "", [3527] = "", [3526] = "" },
	[3523] = { [3527] = "", [3518] = "", [3526] = "", [3522] = "", [3528] = "", [3519] = "", [3520] = "", [3524] = "" },
	[3524] = { [3525] = "", [3527] = "", [3523] = "", [3520] = "", [3521] = "", [3519] = "", [3528] = "", [3529] = "" },
	[3525] = { [3517] = "", [3520] = "", [3521] = "", [3528] = "", [3529] = "", [3524] = "" },
	[3526] = { [2158] = "", [3527] = "", [3522] = "", [3530] = "", [2154] = "", [3531] = "", [3523] = "" },
	[3527] = { [3532] = "", [3523] = "", [3526] = "", [3522] = "", [3528] = "", [3530] = "", [3531] = "", [3524] = "" },
	[3528] = { [3527] = "", [3523] = "", [3532] = "", [3525] = "", [3529] = "", [3531] = "", [3524] = "" },
	[3529] = { [3517] = "", [3525] = "", [3535] = "", [3528] = "", [3532] = "", [3572] = "Jump1", [3524] = "" },
	[3530] = { [3533] = "", [2150] = "", [3526] = "", [2158] = "", [3534] = "", [2154] = "", [3531] = "", [3527] = "" },
	[3531] = { [3533] = "", [3534] = "", [3530] = "", [3535] = "", [3528] = "", [3532] = "", [3527] = "", [3526] = "" },
	[3532] = { [3527] = "", [3535] = "", [3528] = "", [3534] = "", [3531] = "", [3529] = "" },
	[3533] = { [3537] = "", [2146] = "", [3530] = "", [2150] = "", [3534] = "", [3536] = "", [3531] = "", [2154] = "" },
	[3534] = { [3533] = "", [3530] = "", [3535] = "", [3537] = "", [3536] = "", [3531] = "", [3532] = "" },
	[3535] = { [3537] = "", [3532] = "", [3563] = "Jump1", [3534] = "", [3539] = "", [3531] = "", [3529] = "" },
	[3536] = { [3537] = "", [2146] = "", [3539] = "", [2154] = "", [3534] = "", [3538] = "", [2150] = "", [3533] = "" },
	[3537] = { [3533] = "", [3535] = "", [3534] = "", [3538] = "", [3539] = "", [3536] = "" },
	[3538] = { [3537] = "", [2146] = "", [3536] = "", [2150] = "", [3539] = "" },
	[3539] = { [3537] = "", [3538] = "", [3536] = "", [3535] = "" },
	[3540] = { [3489] = "", [3507] = "", [3495] = "", [3483] = "", [3501] = "" },
	[3541] = { [3542] = "", [1398] = "Jump1", [3554] = "", [3553] = "" },
	[3542] = { [1397] = "Jump1", [1398] = "Jump1", [3555] = "", [3554] = "", [3541] = "", [3543] = "", [3553] = "" },
	[3543] = { [3542] = "", [1397] = "Jump1", [3544] = "", [3556] = "", [3554] = "", [3555] = "" },
	[3544] = { [3557] = "", [3545] = "", [1397] = "Jump1", [1396] = "Jump1", [3556] = "", [3543] = "", [3555] = "" },
	[3545] = { [3557] = "", [1395] = "Jump1", [1396] = "Jump1", [3544] = "", [3556] = "", [3558] = "", [3546] = "" },
	[3546] = {
		[3557] = "",
		[3547] = "",
		[3545] = "",
		[1394] = "Jump1",
		[3558] = "",
		[1395] = "Jump1",
		[1396] = "Jump1",
		[3559] = "",
	},
	[3547] = {
		[1395] = "Jump1",
		[3546] = "",
		[3559] = "",
		[1393] = "Jump1",
		[3560] = "",
		[3558] = "",
		[1394] = "Jump1",
		[1396] = "Jump1",
		[3548] = "",
	},
	[3548] = {
		[1393] = "Jump1",
		[3547] = "",
		[1395] = "Jump1",
		[3560] = "",
		[3561] = "",
		[1394] = "Jump1",
		[3549] = "",
		[3559] = "",
	},
	[3549] = {
		[1394] = "Jump1",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3560] = "",
		[3561] = "",
		[3562] = "",
		[3550] = "",
		[3548] = "",
	},
	[3550] = {
		[3563] = "",
		[1392] = "Jump1",
		[1393] = "Jump1",
		[3551] = "",
		[3561] = "",
		[3562] = "",
		[3549] = "",
		[1391] = "Jump1",
	},
	[3551] = {
		[3563] = "",
		[3552] = "",
		[1393] = "Jump1",
		[1392] = "Jump1",
		[1391] = "Jump1",
		[3562] = "",
		[1390] = "Jump1",
		[3550] = "",
	},
	[3552] = { [3537] = "", [3551] = "", [3539] = "", [3534] = "", [3563] = "" },
	[3553] = { [3542] = "", [3541] = "", [3554] = "", [3564] = "" },
	[3554] = { [3542] = "", [3565] = "", [3564] = "", [3555] = "", [3541] = "", [3543] = "", [3553] = "" },
	[3555] = { [3542] = "", [3566] = "", [3564] = "", [3565] = "", [3544] = "", [3556] = "", [3543] = "", [3554] = "" },
	[3556] = { [3557] = "", [3545] = "", [3565] = "", [3544] = "", [3566] = "", [3543] = "", [3555] = "" },
	[3557] = { [3568] = "", [3566] = "", [3545] = "", [3544] = "", [3556] = "", [3558] = "", [3546] = "" },
	[3558] = { [3557] = "", [3547] = "", [3545] = "", [3569] = "", [3546] = "", [3568] = "", [3559] = "" },
	[3559] = { [3569] = "", [3547] = "", [3568] = "", [3560] = "", [3558] = "", [3546] = "", [3570] = "", [3548] = "" },
	[3560] = { [3571] = "", [3547] = "", [3569] = "", [3570] = "", [3561] = "", [3548] = "", [3549] = "", [3559] = "" },
	[3561] = { [3572] = "", [3570] = "", [3548] = "", [3560] = "", [3571] = "", [3562] = "", [3549] = "", [3550] = "" },
	[3562] = { [3563] = "", [3600] = "", [3571] = "", [3572] = "", [3551] = "", [3561] = "", [3549] = "", [3550] = "" },
	[3563] = { [3552] = "", [3535] = "", [3551] = "", [3562] = "", [3600] = "", [3550] = "" },
	[3564] = { [3565] = "", [3573] = "", [3555] = "", [3554] = "", [3553] = "" },
	[3565] = { [3574] = "", [3573] = "", [3564] = "", [3556] = "", [3566] = "", [3554] = "", [3555] = "" },
	[3566] = { [3557] = "", [3565] = "", [3574] = "", [3556] = "", [3573] = "", [3555] = "" },
	[3568] = { [3557] = "", [3577] = "", [3559] = "", [3576] = "", [3558] = "", [3569] = "" },
	[3569] = { [3578] = "", [3577] = "", [3568] = "", [3560] = "", [3558] = "", [3576] = "", [3570] = "", [3559] = "" },
	[3570] = { [3579] = "", [3577] = "", [3569] = "", [3560] = "", [3571] = "", [3561] = "", [3578] = "", [3559] = "" },
	[3571] = { [3579] = "", [3580] = "", [3578] = "", [3560] = "", [3561] = "", [3562] = "", [3570] = "", [3572] = "" },
	[3572] = { [3579] = "", [3562] = "", [3561] = "", [3571] = "", [3580] = "", [3600] = "", [3529] = "" },
	[3573] = { [3574] = "", [3565] = "", [3566] = "", [3581] = "", [3564] = "" },
	[3574] = { [3581] = "", [3565] = "", [3566] = "", [3573] = "" },
	[3576] = { [3583] = "", [3584] = "", [3568] = "", [3577] = "", [3569] = "" },
	[3577] = { [3583] = "", [3584] = "", [3568] = "", [3585] = "", [3570] = "", [3576] = "", [3578] = "", [3569] = "" },
	[3578] = { [3579] = "", [3584] = "", [3586] = "", [3585] = "", [3571] = "", [3577] = "", [3570] = "", [3569] = "" },
	[3579] = { [3572] = "", [3587] = "", [3586] = "", [3585] = "", [3571] = "", [3580] = "", [3578] = "", [3570] = "" },
	[3580] = { [3579] = "", [3587] = "", [3571] = "", [3600] = "", [3572] = "", [3586] = "" },
	[3581] = { [3574] = "", [3588] = "", [3573] = "" },
	[3583] = { [3590] = "", [3584] = "", [3589] = "", [3588] = "", [3576] = "", [3577] = "" },
	[3584] = { [3583] = "", [3590] = "", [3589] = "", [3585] = "", [3591] = "", [3576] = "", [3577] = "", [3578] = "" },
	[3585] = { [3579] = "", [3584] = "", [3592] = "", [3590] = "", [3586] = "", [3591] = "", [3578] = "", [3577] = "" },
	[3586] = { [3579] = "", [3587] = "", [3517] = "", [3585] = "", [3591] = "", [3580] = "", [3578] = "", [3592] = "" },
	[3587] = { [3579] = "", [3516] = "", [3520] = "", [3586] = "", [3580] = "", [3521] = "", [3524] = "" },
	[3588] = { [3583] = "", [3593] = "", [3581] = "", [3589] = "" },
	[3589] = { [3583] = "", [3590] = "", [3588] = "", [3594] = "", [3593] = "", [3584] = "" },
	[3590] = { [3583] = "", [3584] = "", [3595] = "", [3589] = "", [3591] = "", [3593] = "", [3594] = "", [3585] = "" },
	[3591] = { [3595] = "", [3584] = "", [3596] = "", [3585] = "", [3586] = "", [3594] = "", [3592] = "", [3590] = "" },
	[3592] = { [3595] = "", [3596] = "", [3585] = "", [3591] = "", [3517] = "", [3586] = "" },
	[3593] = { [3590] = "", [3589] = "", [3594] = "", [3597] = "", [3588] = "" },
	[3594] = { [3595] = "", [3593] = "", [3589] = "", [3591] = "", [3598] = "", [3597] = "", [3590] = "" },
	[3595] = { [3596] = "", [3507] = "", [3598] = "", [3594] = "", [3591] = "", [3592] = "", [3590] = "" },
	[3596] = { [3595] = "", [3501] = "", [3511] = "", [3500] = "", [3591] = "", [3516] = "", [3592] = "", [3506] = "" },
	[3597] = { [3594] = "", [3593] = "", [3599] = "", [3598] = "" },
	[3598] = { [3594] = "", [3599] = "", [3595] = "", [3597] = "" },
	[3599] = { [3597] = "", [3489] = "", [3488] = "", [3598] = "", [3500] = "", [3483] = "", [3494] = "", [3506] = "" },
	[3600] = {
		[3527] = "",
		[3535] = "",
		[3528] = "",
		[3572] = "",
		[3524] = "",
		[3563] = "",
		[3523] = "",
		[3532] = "",
		[3537] = "",
		[3534] = "",
		[3562] = "",
		[3531] = "",
		[3580] = "",
	},
	[3601] = { [868] = "", [865] = "", [867] = "", [3603] = "", [3602] = "", [866] = "" },
	[3602] = { [868] = "", [3601] = "", [867] = "", [3603] = "", [866] = "" },
	[3603] = { [3602] = "", [3601] = "" },
	[3604] = {
		[3470] = "",
		[3508] = "Jump1",
		[3471] = "",
		[3605] = "",
		[2168] = "",
		[3519] = "Jump1",
		[3513] = "Jump1",
		[2169] = "",
	},
	[3605] = { [3470] = "", [3471] = "", [3604] = "", [2168] = "", [3622] = "Jump1", [2169] = "" },
	[3606] = {
		[1439] = "",
		[1453] = "",
		[1445] = "",
		[1462] = "",
		[1438] = "",
		[1461] = "",
		[1437] = "",
		[1464] = "",
		[1463] = "",
		[1456] = "",
		[1448] = "",
	},
	[3607] = { [3608] = "", [1323] = "" },
	[3608] = { [1323] = "", [3609] = "", [3607] = "", [1334] = "" },
	[3609] = { [3608] = "", [1334] = "", [3610] = "", [1323] = "" },
	[3610] = { [1345] = "", [3609] = "", [1334] = "", [3611] = "" },
	[3611] = { [3612] = "", [1345] = "", [1334] = "", [3610] = "", [1356] = "" },
	[3612] = { [3613] = "", [1345] = "", [1356] = "", [1367] = "", [3611] = "" },
	[3613] = { [3612] = "", [1367] = "", [1356] = "", [3614] = "" },
	[3614] = { [3613] = "", [1356] = "", [1378] = "", [3615] = "", [1367] = "" },
	[3615] = { [1367] = "", [1389] = "", [1378] = "", [3614] = "", [3616] = "" },
	[3616] = { [3615] = "", [1389] = "", [1378] = "", [3617] = "" },
	[3617] = { [3616] = "", [1389] = "", [1378] = "", [3618] = "", [1400] = "" },
	[3618] = { [1400] = "", [1389] = "", [3617] = "" },
	[3619] = { [2845] = "", [2802] = "", [2796] = "", [2797] = "", [2798] = "" },
	[3620] = {
		[3621] = "",
		[2176] = "",
		[2061] = "",
		[2173] = "",
		[2073] = "",
		[2065] = "",
		[806] = "",
		[2069] = "",
		[2843] = "",
		[813] = "",
	},
	[3621] = { [2840] = "", [820] = "", [813] = "", [2070] = "", [806] = "", [3620] = "", [2843] = "", [2066] = "" },
	[3622] = { [3626] = "", [3627] = "", [2168] = "", [3623] = "", [3605] = "", [3625] = "" },
	[3623] = {
		[3624] = "",
		[2168] = "",
		[3622] = "",
		[2170] = "",
		[3627] = "",
		[3626] = "",
		[3625] = "",
		[2171] = "",
		[2173] = "",
	},
	[3624] = { [3625] = "", [2176] = "", [3627] = "", [2173] = "", [3623] = "", [3620] = "", [2170] = "" },
	[3625] = { [3626] = "", [2069] = "", [3624] = "", [2065] = "", [2061] = "", [3623] = "", [3622] = "", [2057] = "" },
	[3626] = { [2061] = "", [2065] = "", [3627] = "", [2062] = "", [3622] = "", [3623] = "", [3625] = "" },
	[3627] = { [3628] = "", [3624] = "", [3626] = "", [3622] = "", [3623] = "" },
	[3628] = { [2100] = "", [2056] = "", [3629] = "", [3627] = "Jump1" },
	[3629] = { [3630] = "", [3628] = "" },
	[3630] = { [2052] = "", [3629] = "", [3631] = "Jump1", [2051] = "", [2055] = "" },
	[3631] = {
		[2097] = "",
		[2052] = "",
		[2096] = "",
		[3632] = "Jump1",
		[3468] = "",
		[3630] = "",
		[2051] = "",
		[3633] = "",
	},
	[3632] = { [3634] = "", [1987] = "", [2096] = "", [2100] = "", [2047] = "", [2097] = "", [2103] = "", [3631] = "" },
	[3633] = { [3631] = "", [1987] = "", [3634] = "" },
	[3634] = { [1950] = "", [1946] = "", [1955] = "", [1954] = "", [3633] = "" },
	[3635] = { [2052] = "Jump1" },
	[3636] = { [3631] = "", [3632] = "" },
	[3637] = {
		[2489] = "",
		[3663] = "",
		[3641] = "",
		[3639] = "",
		[3642] = "",
		[2488] = "",
		[3643] = "",
		[3638] = "",
		[2487] = "",
	},
	[3638] = { [3641] = "", [3640] = "", [3637] = "" },
	[3639] = { [2489] = "", [3663] = "", [3637] = "", [2490] = "", [2488] = "", [3643] = "", [3642] = "", [2491] = "" },
	[3640] = {
		[678] = "",
		[698] = "",
		[3641] = "",
		[2489] = "",
		[668] = "",
		[2488] = "",
		[688] = "",
		[3638] = "",
		[708] = "",
	},
	[3641] = {
		[678] = "",
		[3640] = "",
		[688] = "",
		[648] = "",
		[2386] = "",
		[2489] = "",
		[658] = "",
		[668] = "",
		[3638] = "",
		[3637] = "",
		[2488] = "",
		[2487] = "",
	},
	[3642] = { [3663] = "", [3644] = "", [3637] = "", [3645] = "", [3639] = "", [3643] = "", [3647] = "", [3646] = "" },
	[3643] = { [3663] = "", [3644] = "", [3637] = "", [3645] = "", [3639] = "", [3647] = "", [3646] = "", [3642] = "" },
	[3644] = { [3646] = "", [3645] = "", [3647] = "", [3643] = "", [3642] = "" },
	[3645] = { [3644] = "", [3646] = "", [3647] = "", [3643] = "", [3642] = "" },
	[3646] = { [3644] = "", [3645] = "", [3647] = "", [3643] = "", [3649] = "Jump1", [3642] = "" },
	[3647] = { [3644] = "", [3646] = "", [3645] = "", [3648] = "Jump1", [3643] = "", [3642] = "" },
	[3648] = { [3647] = "", [3649] = "", [3651] = "", [3650] = "" },
	[3649] = { [3648] = "", [3651] = "", [3646] = "", [3650] = "" },
	[3650] = { [3648] = "", [3649] = "", [3652] = "Jump1", [3651] = "" },
	[3651] = { [3648] = "", [3649] = "", [3653] = "Jump1", [3650] = "" },
	[3652] = { [3654] = "", [3653] = "", [3655] = "", [3650] = "" },
	[3653] = { [3651] = "", [3652] = "", [3655] = "", [3654] = "" },
	[3654] = { [3652] = "", [3653] = "", [3655] = "", [3657] = "Jump1" },
	[3655] = { [3656] = "Jump1", [3653] = "", [3652] = "", [3654] = "" },
	[3656] = { [3659] = "", [3658] = "", [3655] = "", [3657] = "" },
	[3657] = { [3656] = "", [3658] = "", [3659] = "", [3654] = "" },
	[3658] = { [3656] = "", [3660] = "Jump1", [3659] = "", [3657] = "" },
	[3659] = { [3656] = "", [3658] = "", [3661] = "Jump1", [3657] = "" },
	[3660] = { [3658] = "", [3661] = "", [3662] = "" },
	[3661] = { [3659] = "", [3662] = "", [3660] = "" },
	[3662] = { [3663] = "", [3661] = "", [3660] = "" },
	[3663] = { [3637] = "", [3639] = "", [3643] = "", [2488] = "", [3642] = "" },
	[3664] = { [3665] = "" },
	[3665] = { [3664] = "", [3666] = "", [3671] = "" },
	[3666] = { [3668] = "", [3665] = "", [3671] = "", [3667] = "" },
	[3667] = { [3668] = "", [3666] = "", [3671] = "" },
	[3668] = { [3671] = "", [3666] = "", [3669] = "", [3667] = "" },
	[3669] = { [3668] = "", [3670] = "", [3671] = "" },
	[3670] = { [3669] = "" },
	[3671] = {
		[3668] = "",
		[3666] = "",
		[3673] = "",
		[3675] = "",
		[3672] = "Jump1",
		[3665] = "",
		[3669] = "",
		[3667] = "",
	},
	[3672] = { [3671] = "", [3674] = "", [3679] = "", [3676] = "" },
	[3673] = { [3671] = "", [3674] = "Jump1", [3678] = "" },
	[3674] = { [3673] = "", [3672] = "", [3679] = "" },
	[3675] = { [3671] = "", [3676] = "Jump1", [3677] = "" },
	[3676] = { [3679] = "", [3672] = "", [3675] = "" },
	[3677] = { [3679] = "", [3675] = "" },
	[3678] = { [3679] = "", [3673] = "" },
	[3679] = { [3678] = "", [3677] = "", [3676] = "", [3672] = "", [3674] = "" },
}
end a.bv=function()local ab=a.cache.bv if not ab then ab={c=aa()}a.cache.bv=ab end return ab.c end end do local function aa()
return {
	Requires35Bees = {
		{ From = 2048, To = 2105 },
		{ From = 2054, To = 2050 },
		{ From = 2053, To = 2050 },
		{ From = 2049, To = 2106 },
		{ From = 2049, To = 2050 },
		{ From = 2049, To = 2105 },
		{ From = 2059, To = 3468 },
	},
}
end a.bw=function()local ab=a.cache.bw if not ab then ab={c=aa()}a.cache.bw=ab end return ab.c end end do local function aa()
return {
	DecorationsDestroyed = { 3263, 3264, 3265 },
}
end a.bx=function()local ab=a.cache.bx if not ab then ab={c=aa()}a.cache.bx=ab end return ab.c end end do local function aa()
return {
	[2799] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2800] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2726] = { [1916] = "RedPortal" },
	[2801] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[2798] = {
		[1792] = "Treat Dispenser",
		[2743] = "20BeeGate",
		[3367] = "Mythic Meteor Shower",
		[577] = "Cactus Field",
		[685] = "Clover Field",
		[973] = "Mountain Top Field",
		[1737] = "Pineapple Patch",
		[1876] = "Rose Field",
		[570] = "Pumpkin Patch",
		[70] = "Bamboo Field",
		[777] = "Brown Bear",
		[2489] = "Star Hall",
		[361] = "Blue HQ",
		[2524] = "Strawberry Field",
		[411] = "Badge Guild",
		[326] = "Blue Flower Field",
		[1617] = "Honey Bee",
		[438] = "Pine Tree Forest",
		[3176] = "Polar Bear",
		[2426] = "Spider Field",
		[2584] = "Stump Field",
	},
	[3075] = { [2252] = "YellowCannon" },
	[2861] = { [1782] = "Slingshot" },
	[3288] = { [714] = "BlueCannon" },
	[2725] = { [382] = "BluePortal" },
}
end a.by=function()local ab=a.cache.by if not ab then ab={c=aa()}a.cache.by=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.h().State

const ae = a.bj()
const af = a.bk()
const ag = a.bn()
const ah = a.bu()

const ai = a.N()
const aj = ai.HorizontalDistanceSquared
const ak = ai.Stopped
const al = ai.InAir
const am = ai.Jump
const b = ai.WalkTo

const c = a.a()
const d = c.WaitWhile
const e = c.LocalPlayer

const f= a.bm()
const g = (a.bv() )
const i = (a.bw() )
const j = (a.bx() )
const k = (a.by() )

local l = false

const function m(n, o)
	for p, q in n do
		const r = g[p]

for s, t in q do
			r[s] = if o then t else nil
		end
	end
end

const function n(
	o,
	p,
	q,
	r,
	s
)
if not s then
		const t = q == true
		if l ~= t then
			l = t
			m(k, t)
		end
	end

const t = r or f
	const u = s or g
	const v = if not s then af(i, j) else nil

const w, x = ag(o, p, t, v and v.Nodes)
	if not w or not x then return nil end

const y = if q and not s then k else nil
	return ae(t, u, w, x, o, p, y, v)
end

const function o(p, q, r)
const s = ac.Character
	const t = ac.Humanoid
	const u = ac.Root

ai.WaitUntilLanded(s, t)
	if ak(t) then return false end

const v = r or n(u.Position, p, ad.cannon)
	if not v then
		const w = ac.Notify
w("No path found", q or "<no name>", { Type = "error" })

if aj(u.Position, e.SpawnPos.Value.Position) > 81 then
			t.Health = 0
			e.CharacterAdded:Wait()
		end

task.wait(1)
		return false
	end

const w = nil

const x = if w then w.Draw(u.Position, v) else nil
	local y = true

for z, A in v do
		if ak(t) then
			y = false
			break
		end

const B = A.Label
		const C = B == "Jump" or B == "Jump1"

if B ~= "" and not C then
			if ah(B, A.Position) == false then
				y = false
				break
			end
		else
			const D = A.Position
			const E = u.Position.Y

if C then
				if B == "Jump1" and t.WalkSpeed > 55 then
					task.wait(0.1)
				end

local F

d(function()
					F = aj(u.Position, D)
					return F > 16 and not ak(t) and al(s, t)
				end, 4)

if ak(t) then
					y = false
					break
				end

if F > 16 or math.abs(E - D.Y) > 2 then
					am()
				end
			end

const F = v[z + 1]
			if not b(t, u, D, 4, false, F and F.Position, E) then
				y = false
				break
			end
		end
	end

if w then
		w.Clear(x)
	end
	return y
end

return {
	GetPath = n,
	Pathfind = o,
}
end a.bz=function()local ab=a.cache.bz if not ab then ab={c=aa()}a.cache.bz=ab end return ab.c end end do local function aa()a.b()

const ac = a.y().Items

const ad = a.f()
const ae = ad.Context

const af = a.a()
const ag = af.RunService
const ah = af.LocalPlayer
const ai = af.WaitWhile

const aj = a.d()
const ak = a.bi()

const al = a.bz().Pathfind
const am = a.N()
const b = a.M()
const c = am.Stopped

const d = a.B()
const e = d.DoDialog
const f = d.Dialog

const g = 500
const i = Vector3.new(-2, 0, 8)

const j = RaycastParams.new()
j.FilterDescendantsInstances = { workspace.Cave }
j.FilterType = Enum.RaycastFilterType.Include

local k
local l

const function m(n, o, p, q)
if o == "Glue Dispenser" or o == "Gummy Mask" or o == "Gummyballer" then
		return l(n)
	end

if not q and (ad.Root.Position - n).Magnitude > 9 and not k() then
		return false
	end

const r = ad.Root
	if (r.Position - n).Magnitude > 9 then
		if not al(n, o, p) then
			return false
		end

ai(function()
			return r.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

if (r.Position - n).Magnitude > 9 then
			return false
		end
	end
	return true
end

l = function(n)
const o = ad.Character
	const p = ad.Humanoid
	const q = ad.Root

if (q.Position - n).Magnitude > g then
		const r = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const s = if r then r:FindFirstChild"Platform"else nil

if
			not s
			or not s:IsA"BasePart"
or not m(s.Position + i, "Gummy Bee Claimer", nil, true)
		then
			return false
		end

const t = workspace:GetServerTimeNow()
		const u = aj.Cache().PlayerActiveTimes.Gumdrops
		local v = if type(u) == "number" then math.clamp(2 - (t - u), 0, 2) else 0

while v > 0 and not c(p) do
			v -= ag.Heartbeat:Wait()
		end

if not am.WaitUntilLanded(o, p) then
			return false
		end

am.Jump()
		const w = os.clock() + 4

while not ac.GummyBee and os.clock() < w and ag.Heartbeat:Wait() do
			if c(p) then
				return false
			end
		end

aj.Event.PlayerActivesCommand{
			Name = "Gumdrops",
		}

if
			not ai(function()
				return not c(p) and (q.Position - n).Magnitude > g
			end, 4) or c(p)
		then
			return false
		end

if not am.WaitUntilLanded(o, p) then
			return false
		end
	end

return am.WalkTo(p, q, n, 8, true)
end

k = function()
if (ad.Root.Position - ak.GummyBearShop).Magnitude >= g then
		return true
	end

if table.find(aj.Cache().Accessories, "Gummy Mask") then
		const n = workspace.NPCs["Gummy Bear"]
		if not m(n.Platform.Position, "Gummy Bear", nil, true) then
			return false
		end

aj.Button("NPCs", nil, ah, n)
		const o = ai(function() return not f.Visible end, 4)

if not o then
			return false
		end

const p = ad.Root
		const q = e()

if not q then
			return false
		end

if
			not ai(function()
				return (p.Position - n.Platform.Position).Magnitude < g
			end, 4)
		then
			return false
		end
	else
		ad.Humanoid.Health = 0
		ah.CharacterAdded:Wait()
		task.wait(1)
	end

return not ae.Cancelled
end

const n = {
	"Cloud Boost",
	"Cloud Boost+",
}

const function o(
	p,
	q,
	r,
	s,
	t,
	u,
	v,
	w
)
const x = ad.Root
	const y = ad.Humanoid

const z = q * q
	const A = os.clock()

local B, C = x.Position
local D = 0

while true do
		if ae.Cancelled or ae.Cancelled2 or r and s and not r[s] then
			return false
		end

const E = x.Position
		const F = if v then p.Position else p

const G = F.X - E.X
		const H = F.Z - E.Z
		const I = G * G + H * H

if I < z then
			if w then
				const J = os.time()
				for K, L in n do
					const M = aj.GetBuffInfo(L)
					if M and J - M < 1 then
						w = nil
						break
					end
				end

if not (C and I > 9) then
					C = nil
					ag.Heartbeat:Wait()
					continue
				end
			else
				if u and s then
					ac.PreciseCollected[s] = true
				elseif t and r and s then
					r[s] = nil
				end

return true
			end
		end

C = true
		b.Move(y, Vector3.new(G, 0, H).Unit)
		const J = ag.PreRender:Wait()

if os.clock() - A > 0.2 and (x.Position - B).Magnitude < 0.1 then
			D += J
			if D > 0.1 then
				return false
			end
		else
			B = x.Position
			D = 0
		end
	end
end

return {
	Move = m,
	GummyLeave = k,
	FarmParticle = o,
}
end a.bA=function()local ab=a.cache.bA if not ab then ab={c=aa()}a.cache.bA=ab end return ab.c end end do local function aa()

const ab = a.h()
const ac = ab.State
const ad = a.f()

const ae= {}
const af= {}

const function ag(ah)
const ai = ae[ah]
	if ai then
		return ai.Was
	end

const aj = ac.autofarm == true
	ae[ah] = { Was = aj }

if aj then
		pcall(function()
			ab.Set("autofarm", false)
		end)
		ad.Context.Cancelled = true
	end

return aj
end

const function ah(ai)
	const aj = ae[ai]
	if not aj then
		return
	end
	ae[ai] = nil

if not aj.Was then
		return
	end

for ak, al in ae do
		if al.Was then
			return
		end
	end

if ad.Active then
		pcall(function()
			ab.Set("autofarm", true)
		end)
	end
end

const function ai(aj)
return ae[aj] ~= nil
end

const function aj()
return next(ae) ~= nil
end

const function ak(al)
for am in af do
		if am ~= al then
			return false
		end
	end
	af[al] = true
	return true
end

const function al(am)
	af[am] = nil
end

const function am()
return next(af) ~= nil
end

return {
	Pause = ag,
	Resume = ah,
	IsHeld = ai,
	AnyHeld = aj,

Acquire = ak,
	Release = al,
	IsBusy = am,
}
end a.bB=function()local ab=a.cache.bB if not ab then ab={c=aa()}a.cache.bB=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.a()
const af = a.L()

const ag = a.y().Items
const ah = a.bA()
const ai = a.bf()
const aj = a.bB()

const ak = ae.RunService

const al= {}

const function am(b)
if not b then
		return nil
	end

const c, d = pcall(function()
		if typeof(b) ~= "Instance" then
			return nil
		end

const c, d = pcall(function()
			return b:GetPivot().Position
		end)
		if c and typeof(d) == "Vector3" then
			return d
		end

const e, f = pcall(function()
			return b.Position
		end)
		if e and typeof(f) == "Vector3" then
			return f
		end

const g, i = pcall(function()
			return b:FindFirstChild"HumanoidRootPart"or b.PrimaryPart
		end)
		if g and i and i:IsA"BasePart"then
			return i.Position
		end

return nil
	end)

if c and typeof(d) == "Vector3" then
		return d
	end
	return nil
end

const function b(c)
if type(c) ~= "table" then
		return nil
	end
	const d, e = pcall(function()
		for d, e in c do
			if e then
				const f = am(d)
				if f then
					return f
				end
			end
		end
		return nil
	end)
	if d and typeof(e) == "Vector3" then
		return e
	end
	return nil
end

const function c(d)
if d == "Mondo Chick" then
		return am(ag.Mondo)
	elseif d == "Coconut Crab" then
		return am(ag.CocoCrab)
	elseif d == "King Beetle" then
		return am(ag.KingBeetle)
	elseif d == "Stump Snail" then
		return am(ag.StumpSnail)
	elseif d == "Tunnel Bear" then
		return am(ag.TunnelBear)
	elseif d == "Vicious Bee" then
		const e = ag.Vicious
		if type(e) == "table" then
			return am(e.Root) or am(e.Instance)
		end
		return nil
	elseif d == "Commando Chick" then
		return b(ag.Commando)
	elseif d == "Stick Bug" then
		return b(ag.StickBug)
	elseif d == "Snowbear" then
		return b(ag.Snowbear)
	elseif d == "Windy Bee" then
		return b((ag ).WindyMob)
	end
	return nil
end

const function d()
const e = ac.extras_rare_mobs
	const f = ad.Root
	if not f then
		return nil
	end

if type(e) == "table" then
		for g, i in e do
			if i == true then
				const j, k = pcall(c, g)
				if j and k then
					return { Name = tostring(g), Position = k }
				end
			end
		end
	end

if ac.extras_rare_sprouts == true then
		const g, i = pcall(function()
			for g, i in ag.Sprout do
				if type(i) == "table" and i.Pos and i.RarityName ~= "Basic" then
					const j = i.Pos
					return { Name = `Росток ({i.RarityName})`, Position = j }
				end
			end
			return nil
		end)
		if g and i then
			return i
		end
	end

return nil
end

const function e(f)
	local g = 0
	while (ad.Task1 ~= nil or ad.Task2 ~= nil) and g < f do
		ad.Context.Cancelled = true
		const i = ak.Heartbeat:Wait()
		g += if type(i) == "number" then i else 0.02
	end
	ad.Context.Cancelled = nil
end

const function f(g)
if not g then
		return nil
	end
	const i, j = pcall(function()
		const i = workspace:FindFirstChild"FlowerZones"
const j = i and i:FindFirstChild(g)
		if j and j:IsA"BasePart"then
			return j.Position
		end
		return nil
	end)
	if i and typeof(j) == "Vector3" then
		return j
	end
	return nil
end

const function g(i)
	const j = ad.Root
	if not j then
		return
	end

const k = ad.FarmingFieldName or ad.FieldName
	const l = j.Position

if (l - i.Position).Magnitude <= 10 then
		return
	end

if not aj.Acquire"rare_hunter"then
		return
	end

const m = aj.Pause"rare_hunter"
if m then
		e(3)
	end

const n, o = pcall(function()
		ah.Move(i.Position, i.Name)
		task.wait(1.5)

const n = ad.Notify
		if n then
			pcall(n, "Охотник на редких", `Цель: {i.Name}`, { Type = "info" })
		end
		pcall(ai.Event, "Охотник на редких", `Найдена цель: {i.Name}`)

if ac.extras_rare_return == true then
			ad.Context.Cancelled = nil
			const o = f(k)
			if o then
				const p = ad.Root and ad.Root.Position or l
				if (p - o).Magnitude > 12 then
					pcall(ah.Move, o, k)
				end
			end
		end
	end)

aj.Resume"rare_hunter"
aj.Release"rare_hunter"

if not n then
		warn(`[Atlas 1.3 RU] rare_hunter move: {o}`)
	end
end

const function i()
	af.Add("extras_rare_hunter", function()
		local j = 0

while ad.Active do
			const k, l = pcall(function()
				if ac.extras_rare_hunter ~= true then
					return
				end

const k = os.clock()
				if k < j then
					return
				end

const l = tonumber(ac.extras_rare_interval) or 15
				const m = math.clamp(l, 5, 120)
				j = k + m

const n = d()
				if not n then
					return
				end

const o = al[n.Name]
				if o and k < o then
					return
				end
				al[n.Name] = k + 45

g(n)
			end)
			if not k then
				warn(`[Atlas 1.3 RU] rare_hunter: {l}`)
			end
			task.wait(0.5)
		end
	end)
end

return {
	Start = i,
}
end a.bC=function()local ab=a.cache.bC if not ab then ab={c=aa()}a.cache.bC=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.a()
const af = a.L()
const ag = a.bf()

const ah = ae.LocalPlayer
const ai = ae.TeleportService

const function aj(ak, al, am)
	const b = ad.Notify
	if b then
		pcall(b, ak, al, { Type = am or "info" })
	end
end

const function ak()
	const al = ad.Humanoid
	if al and al.Health > 0 then
		pcall(function()
			al.Jump = true
		end)
	end
end

const function al(am)
	const b = ad.Humanoid
	if not b then
		return false
	end

aj("Анти-залипание", am, "warning")
	pcall(ag.Event, "Анти-залипание", am)

const c = pcall(function()
		b.Health = 0
	end)
	return c
end

const function am()
	local b
local c = os.clock()
	local d = 0
	local e
local f = 0
	local g
local i = 0

af.Add("extras_antistuck", function()
		while ad.Active do
			const j, k = pcall(function()
				const j = os.clock()
				const k = ad.Root
				const l = ad.Humanoid

if ac.extras_antistuck == true and k and l and l.Health > 0 then
					const m = ac.autofarm == true
					const n = ad.Task1 or ad.Task2

if m and n then
						const o = k.Position
						if b and (o - b).Magnitude > 1.5 then
							b = o
							c = j
							d = 0
						elseif not b then
							b = o
							c = j
						end

const p = tonumber(ac.extras_antistuck_timeout) or 45
						const q = math.clamp(p, 15, 120)
						if j - c >= q then
							c = j
							if d >= 2 then
								d = 0
								if j - f >= 15 then
									f = j
									al(string.format("Персонаж застрял %d с — выполняется перезапуск", math.floor(q)))
								end
							else
								d += 1
								ad.Context.Cancelled = true
								ak()
								aj(
									"Анти-залипание",
									string.format("Персонаж застрял %d с — попытка выйти", math.floor(q)),
									"warning"
								)
							end
						end

const r = tonumber(ac.extras_antistuck_y) or -50
const s = math.clamp(r, -120, 0)
						if o.Y < s then
							if not e then
								e = j
							end
							if j - e >= 2 and j - f >= 15 then
								e = nil
								f = j
								al(
									string.format("Персонаж упал ниже %d по Y — выполняется перезапуск", math.floor(s))
								)
							end
						else
							e = nil
						end
					else
						b = if k then k.Position else nil
						c = j
						d = 0
						e = nil
					end
				else
					b = if k then k.Position else nil
					c = j
					d = 0
					e = nil
				end

if ac.extras_autoreconnect == true or ac.auto_rejoin == true then
					const m = ah.Character
					if m == nil or ah.Parent == nil then
						if not g then
							g = j
						elseif j - g >= 10 and j - i >= 30 then
							i = j
							g = j
							aj("Авто-реконнект", "Персонаж не загружен — переподключение к серверу", "warning")
							pcall(function()
								ai:Teleport(game.PlaceId, ah)
							end)
						end
					else
						g = nil
					end
				else
					g = nil
				end
			end)
			if not j then
				warn(`[Atlas 1.3 RU] antistuck: {k}`)
			end
			task.wait(0.5)
		end
	end)
end

return {
	Start = am,
}
end a.bD=function()local ab=a.cache.bD if not ab then ab={c=aa()}a.cache.bD=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.a()
const af = a.L()
const ag = a.bB()
const ah = a.bf()
const ai = a.aZ()

const aj = ae.LocalPlayer
const ak = ae.Players
const al = ae.Lighting
const am = ae.HttpService
const b = ae.TeleportService

const function c(d, e, f)
	const g = ad.Notify
	if g then
		pcall(g, d, e, { Type = f or "info" })
	end
end

const function d(e, f)
	const g = ab.GetUpdateEvent(e)
	if g then
		pcall(g, f)
	end
end

const function e()
return { Active = false, Saved = {}, Conn = nil }
end

const f = e()
const g = e()
const i = e()
const j = e()

local k
local l = false

const function m(n)
local o = 0
	for p in n.Saved do
		o += 1
	end
	return o
end

const function n(o)
	if not o:IsA"ParticleEmitter"then
		return
	end
	if f.Saved[o] == nil then
		f.Saved[o] = o.Enabled
	end
	if o.Enabled then
		pcall(function()
			o.Enabled = false
		end)
	end
end

const function o(p)
	if not p:IsA"Trail"then
		return
	end
	if g.Saved[p] == nil then
		g.Saved[p] = p.Enabled
	end
	if p.Enabled then
		pcall(function()
			p.Enabled = false
		end)
	end
end

const function p(q)
	if not (q:IsA"Decal"or q:IsA"Texture") then
		return
	end
	if i.Saved[q] == nil then
		i.Saved[q] = q.Transparency
	end
	pcall(function()
		q.Transparency = 1
	end)
end

const function q(r)
	if not r:IsA"PostEffect"then
		return
	end
	if j.Saved[r] == nil then
		j.Saved[r] = r.Enabled
	end
	if r.Enabled then
		pcall(function()
			r.Enabled = false
		end)
	end
end

const function t(
	u,
	v,
	w,
	x
)
	if v == u.Active then
		return
	end

if v then
		u.Active = true
		u.Saved = {}
		pcall(function()
			for y, z in w:GetDescendants() do
				pcall(x, z)
			end
		end)
		u.Conn = w.DescendantAdded:Connect(function(y)
			pcall(x, y)
		end)
	else
		u.Active = false
		if u.Conn then
			pcall(function()
				u.Conn:Disconnect()
			end)
			u.Conn = nil
		end
		for y, z in u.Saved do
			pcall(function()
				if not y.Parent then
					return
				end
				if y:IsA"ParticleEmitter"or y:IsA"Trail"or y:IsA"PostEffect"then
					y.Enabled = z
				else
					y.Transparency = z
				end
			end)
		end
		table.clear(u.Saved)
	end
end

const function u(v)
	if v == l then
		return
	end

if v then
		l = true
		pcall(function()
			k = al.GlobalShadows
			al.GlobalShadows = false
		end)
	else
		l = false
		pcall(function()
			if type(k) == "boolean" then
				al.GlobalShadows = k
			end
		end)
		k = nil
	end
end

const function v()
	const w = ac.safety_fps_boost == true
	if not w then
		d("safety_fps_status", "Статус: выкл")
		return
	end

const x= {}
	if f.Active then
		table.insert(x, "частицы")
	end
	if g.Active then
		table.insert(x, "трейлы")
	end
	if i.Active then
		table.insert(x, "декали")
	end
	if l then
		table.insert(x, "тени")
	end
	if j.Active then
		table.insert(x, "эффекты")
	end

const y = m(f) + m(g) + m(i) + m(j)
	if #x == 0 then
		d("safety_fps_status", "Статус: включён (нет выбранных категорий)")
	else
		d("safety_fps_status", `Статус: активен — {table.concat(x, ", ")} ({y})`)
	end
end

const function w()
	const x = ac.safety_fps_boost == true
	t(f, x and ac.safety_fps_particles == true, workspace, n)
	t(g, x and ac.safety_fps_trails == true, workspace, o)
	t(i, x and ac.safety_fps_decals == true, workspace, p)
	t(j, x and ac.safety_fps_glints == true, al, q)
	u(x and ac.safety_fps_shadows == true)
	v()
end

local x = false
const function y()
	if x then
		return
	end
	x = true
	task.defer(function()
		x = false
		const z, A = pcall(w)
		if not z then
			warn(`[Atlas 1.3 RU] fps: {A}`)
		end
	end)
end

const function z()
	if f.Active then
		for A in f.Saved do
			if not A.Parent then
				f.Saved[A] = nil
			end
		end
	end
	if g.Active then
		for A in g.Saved do
			if not A.Parent then
				g.Saved[A] = nil
			end
		end
	end
	if i.Active then
		for A in i.Saved do
			if not A.Parent then
				i.Saved[A] = nil
			end
		end
	end
	if j.Active then
		for A in j.Saved do
			if not A.Parent then
				j.Saved[A] = nil
			end
		end
	end
	v()
end

const function A()
	t(f, false, workspace, n)
	t(g, false, workspace, o)
	t(i, false, workspace, p)
	t(j, false, al, q)
	u(false)
	v()
end

local B = false
local C
local D = false
local E
local F
local G = os.clock()
local H = 0

const function I(J)
	const K = ac.safety_safe_tween == true
	const L = ad.Humanoid
	const M = ad.Root

if not K then
		if B then
			B = false
			if D and L and type(C) == "number" then
				const N = math.clamp(tonumber(ac.safety_safe_tween_speed) or 80, 30, 200)
				pcall(function()
					if L.WalkSpeed >= N - 0.5 then
						L.WalkSpeed = C
					end
				end)
			end
			D = false
			C = nil
			E = nil
			F = nil
		end
		return
	end

const N = math.clamp(tonumber(ac.safety_safe_tween_speed) or 80, 30, 200)

if not B then
		B = true
		if L then
			C = L.WalkSpeed
		end
		E = M
		F = if M then M.Position else nil
		G = J
	end

if L and L.Health > 0 then
		if L.WalkSpeed > N then
			pcall(function()
				L.WalkSpeed = N
			end)
			D = true
		end
	end

if M ~= E then
		E = M
		F = if M then M.Position else nil
		G = J
		return
	end

if M then
		if F then
			const O = math.max(J - G, 0.05)
			const P = (M.Position - F).Magnitude
			if P > N * O * 3 + 35 and J - H > 5 then
				H = J
				ad.Context.Cancelled = true
				c("Безопасное движение", "Обнаружен резкий скачок позиции — движение ограничено", "warning")
			end
		end
		F = M.Position
		G = J
	end
end

local J = 0
local K = 0
local L = false
local M = ""

const function N(O, P)
const Q = math.min(O, P)
	const R = math.max(O, P)
	if R <= Q then
		return Q
	end
	return Q + math.random() * (R - Q)
end

const function O(P)
	const Q = math.clamp(tonumber(ac.safety_break_every_min) or 100, 90, 120)
	const R = math.clamp(tonumber(ac.safety_break_every_max) or 120, 90, 120)
	J = P + N(Q, R) * 60
end

const function P(Q)
	if Q ~= M then
		M = Q
		d("safety_break_status", Q)
	end
end

const function Q(R)
	if ac.safety_autobreak ~= true then
		if L then
			L = false
			J = 0
			ag.Resume"autobreak"
end
		P"Статус: выкл"
return
	end

if not L then
		if J == 0 then
			O(R)
		end

if R >= J then
			if ad.Active and ac.autofarm == true then
				const S = N(
					math.clamp(tonumber(ac.safety_break_min) or 5, 5, 10),
					math.clamp(tonumber(ac.safety_break_max) or 10, 5, 10)
				)
				L = true
				K = R + S * 60
				ag.Pause"autobreak"
c("Авто-перерыв", "Автофарм приостановлен на перерыв", "info")
				pcall(ah.Event, "Авто-перерыв", "Начался плановый перерыв автофарма")
			else
				J = R + 60
			end
		end

if L then
			P(`Перерыв: {ai.FormatTime(math.max(0, K - R))}`)
		else
			P(`До перерыва: {ai.FormatTime(math.max(0, J - R))}`)
		end
	else
		if R >= K then
			L = false
			ag.Resume"autobreak"
O(R)
			c("Авто-перерыв", "Перерыв завершён — автофарм возобновлён", "success")
			pcall(ah.Event, "Авто-перерыв", "Плановый перерыв завершён")
			P(`До перерыва: {ai.FormatTime(math.max(0, J - R))}`)
		else
			P(`Перерыв: {ai.FormatTime(math.max(0, K - R))}`)
		end
	end
end

const function R(S, T)
if S == aj then
		return false
	end

local U = false
	pcall(function()
		if
			S:GetAttribute"Admin"== true
			or S:GetAttribute"Moderator"== true
			or S:GetAttribute"Mod"== true
			or S:GetAttribute"IsAdmin"== true
		then
			U = true
		end
	end)
	if U then
		return true
	end

if T > 0 then
		local V = 0
		pcall(function()
			V = S:GetRankInGroup(T)
		end)
		if type(V) == "number" and V >= 100 then
			return true
		end

local W
pcall(function()
			W = S:GetRoleInGroup(T)
		end)
		if type(W) == "string" then
			const X = string.lower(W)
			for Y, Z in { "admin", "mod", "owner", "developer", "staff", "manager", "creator" } do
				if string.find(X, Z, 1, true) then
					return true
				end
			end
		end
	end

return false
end

const function S()
local T = false
	pcall(function()
		const U= game
		if type(U.HttpGet) ~= "function" then
			return
		end
		const V = `https://games.roblox.com/v1/games/{game.PlaceId}/servers/Public?sortOrder=Asc&limit=100`
		const W = U:HttpGet(V)
		const X = am:JSONDecode(W)
		const Y = if type(X) == "table" then X.data else nil
		if type(Y) == "table" then
			for Z, _ in Y do
				if
					type(_) == "table"
					and type(_.id) == "string"
					and _.id ~= game.JobId
				then
					const an = tonumber(_.playing) or 0
					const ao = tonumber(_.maxPlayers) or 0
					if ao == 0 or an < ao then
						b:TeleportToPlaceInstance(game.PlaceId, _.id, aj)
						T = true
						return
					end
				end
			end
		end
	end)

if not T then
		pcall(function()
			b:Teleport(game.PlaceId, aj)
			T = true
		end)
	end
	return T
end

local an = false
local ao
local T = 0
local U = 0

const function V()
	if an then
		an = false
		ao = nil
		ag.Resume"admin"
end
end

const function W(X)
	if ac.safety_admin_watch ~= true then
		V()
		ao = nil
		return
	end

const Y = math.floor(tonumber(ac.safety_admin_group) or 0)
	local Z
pcall(function()
		for _, ap in ak:GetPlayers() do
			if R(ap, Y) then
				Z = ap.Name
				return
			end
		end
	end)

if not Z then
		if an then
			if not ao then
				ao = X
			end
			if X - ao >= 15 then
				an = false
				ao = nil
				ag.Resume"admin"
c("Наблюдатель за админами", "Администратор покинул сервер — фарм возобновлён", "success")
				pcall(ah.Event, "Наблюдатель за админами", "Администратор покинул сервер, автофарм возобновлён")
			end
		else
			ao = nil
		end
		return
	end

ao = nil
	const ap = if ac.safety_admin_action == "Server Hop" then "Server Hop" else "Pause"

if ap == "Server Hop" then
		if X >= U then
			U = X + 60
			c(
				"Наблюдатель за админами",
				string.format("Обнаружен администратор/модератор: %s — смена сервера", Z),
				"warning"
			)
			pcall(ah.Event, "Наблюдатель за админами", string.format("Обнаружен %s. Выполняется смена сервера.", Z))
			S()
		end
	else
		if not an then
			an = true
			ag.Pause"admin"
if X >= T then
				T = X + 10
				c(
					"Наблюдатель за админами",
					string.format("Обнаружен администратор/модератор: %s — автофарм приостановлен", Z),
					"warning"
				)
				pcall(ah.Event, "Наблюдатель за админами", string.format("Обнаружен %s. Автофарм приостановлен.", Z))
			end
		end
	end
end

local ap = false
local X= {}

const function Y()
	if ap then
		return
	end
	ap = true

const Z = {
		"safety_fps_boost",
		"safety_fps_particles",
		"safety_fps_trails",
		"safety_fps_decals",
		"safety_fps_shadows",
		"safety_fps_glints",
	}
	for _, aq in Z do
		table.insert(
			X,
			ab.Subscribe(aq, function()
				y()
			end)
		)
	end

y()

af.Add("safety_safetween", function()
		while ad.Active do
			const aq, _ = pcall(function()
				I(os.clock())
			end)
			if not aq then
				warn(`[Atlas 1.3 RU] safe_tween: {_}`)
			end
			task.wait(0.25)
		end
	end)

af.Add("safety_autobreak", function()
		while ad.Active do
			const aq, _ = pcall(function()
				Q(os.clock())
			end)
			if not aq then
				warn(`[Atlas 1.3 RU] autobreak: {_}`)
			end
			task.wait(1)
		end
	end)

af.Add("safety_adminwatch", function()
		while ad.Active do
			const aq, _ = pcall(function()
				W(os.clock())
			end)
			if not aq then
				warn(`[Atlas 1.3 RU] admin_watch: {_}`)
			end
			task.wait(1)
		end
	end)

af.Add("safety_fps", function()
		while ad.Active do
			const aq, _ = pcall(function()
				z()
			end)
			if not aq then
				warn(`[Atlas 1.3 RU] fps_prune: {_}`)
			end
			task.wait(10)
		end
	end)
end

const function aq()
	if L then
		L = false
		ag.Resume"autobreak"
end
	V()
	A()
	if B then
		B = false
		const Z = ad.Humanoid
		if D and Z and type(C) == "number" then
			pcall(function()
				Z.WalkSpeed = C
			end)
		end
	end
end

return {
	Start = Y,
	Cleanup = aq,
}
end a.bE=function()local ab=a.cache.bE if not ab then ab={c=aa()}a.cache.bE=ab end return ab.c end end do local function aa()
const ab = a.h()
const ac = ab.State
const ad = a.f()
const ae = a.a()
const af = a.L()
const ag = a.y().Items
const ah = a.bA()
const ai = a.d()
const aj = a.bB()
const ak = a.bf()

const al = ae.ReplicatedStorage
const am = ae.RunService
const an = ae.LocalPlayer

const ao= {
	BambooMinigame = { Id = "beesmas_anomaly_bamboo", Label = "Бамбук" },
	BrambleAnomaly = { Id = "beesmas_anomaly_bramble", Label = "Ежевика" },
	SunflowerBeamsAnomaly = { Id = "beesmas_anomaly_beams", Label = "Лучи" },
}

const ap= {
	{
		Id = "beesmas_obj_feast",
		Label = "Пир",
		Matches = function(ap)
return string.find(ap, "feast", 1, true) ~= nil or string.find(ap, "пир", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_candles",
		Label = "Свечи",
		Matches = function(ap)
return string.find(ap, "candle", 1, true) ~= nil or string.find(ap, "свеч", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_gingerbread",
		Label = "Пряничный домик",
		Matches = function(ap)
return string.find(ap, "gingerbread", 1, true) ~= nil or string.find(ap, "пряничн", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_samovar",
		Label = "Самовар",
		Matches = function(ap)
return string.find(ap, "samovar", 1, true) ~= nil or string.find(ap, "самовар", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_wreath",
		Label = "Венок",
		Matches = function(ap)
return string.find(ap, "wreath", 1, true) ~= nil or string.find(ap, "венок", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_stockings",
		Label = "Чулки",
		Matches = function(ap)
return string.find(ap, "stocking", 1, true) ~= nil or string.find(ap, "чул", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_snow_machine",
		Label = "Снежная машина",
		Matches = function(ap)
return string.find(ap, "snow machine", 1, true) ~= nil
				or string.find(ap, "snowmachine", 1, true) ~= nil
				or string.find(ap, "снежная машин", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_lights",
		Label = "Гирлянда",
		Matches = function(ap)
return string.find(ap, "lights", 1, true) ~= nil or string.find(ap, "гирлянд", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_lid_art",
		Label = "Рисунок на крышке",
		Matches = function(ap)
return string.find(ap, "lid art", 1, true) ~= nil
				or string.find(ap, "lid_art", 1, true) ~= nil
				or string.find(ap, "onett", 1, true) ~= nil
				or string.find(ap, "крышк", 1, true) ~= nil
		end,
	},
	{
		Id = "beesmas_obj_snowbear",
		Label = "Снежный медведь",
		Matches = function(ap)
return string.find(ap, "snowbear", 1, true) ~= nil
				or string.find(ap, "snow bear", 1, true) ~= nil
				or string.find(ap, "снежный медвед", 1, true) ~= nil
		end,
	},
}

const aq= {}
const b= {}
const c= {}
const d= {}

local e
local f
local g = 0
local i = 0

local k = 0

const function l(m, n, o)
	const p = ad.Notify
	if p then
		pcall(p, m, n, { Type = o or "info" })
	end
end

const function m(n, o)
	if aq[n] == o then
		return
	end
	aq[n] = o
	const p = ab.GetUpdateEvent(n)
	if p then
		pcall(p, o)
	end
end

const function n(o, ...)
local p = false
	const q = table.pack(...)
	pcall(function()
		const r = al:FindFirstChild"Events"
if not r then
			return
		end
		const s = require(r)
		if type(s) == "table" and type(s.ClientCall) == "function" then
			s.ClientCall(o, table.unpack(q, 1, q.n))
			p = true
		end
	end)
	if p then
		return true
	end
	pcall(function()
		const r = al:FindFirstChild"Events"
const s = if r then r:FindFirstChild(o) else nil
		if s and s:IsA"RemoteEvent"then
			s:FireServer(table.unpack(q, 1, q.n))
			p = true
		elseif s and s:IsA"RemoteFunction"then
			s:InvokeServer(table.unpack(q, 1, q.n))
			p = true
		end
	end)
	return p
end

const function o(p)
if not p then
		return nil
	end
	const q, r = pcall(function()
		if typeof(p) ~= "Instance" then
			return nil
		end
		if p:IsA"BasePart"then
			return p.Position
		end
		if p:IsA"Model"then
			return p:GetPivot().Position
		end
		if p:IsA"Folder"then
			for q, r in p:GetChildren() do
				if r:IsA"BasePart"then
					return r.Position
				elseif r:IsA"Model"then
					return r:GetPivot().Position
				end
			end
		end
		const q = p:FindFirstChild"HumanoidRootPart"or p:FindFirstChild"Platform"or p.PrimaryPart
		if q and q:IsA"BasePart"then
			return q.Position
		end
		return nil
	end)
	if q and typeof(r) == "Vector3" then
		return r
	end
	return nil
end

const function p(q)
const r, s = pcall(function()
		return q.Parent ~= nil and q:IsDescendantOf(game)
	end)
	return r and s == true
end

const function q(r)
	local s = 0
	while (ad.Task1 ~= nil or ad.Task2 ~= nil) and s < r do
		ad.Context.Cancelled = true
		const t = am.Heartbeat:Wait()
		s += if type(t) == "number" then t else 0.02
	end
	ad.Context.Cancelled = nil
end

const function r()
if not aj.Acquire"beesmas"then
		return false
	end
	aj.Pause"beesmas"
if ad.Task1 ~= nil or ad.Task2 ~= nil then
		ad.Context.Cancelled = true
		q(3)
	end
	ad.Context.Cancelled = nil
	return true
end

const function s()
	if aj.IsHeld"beesmas"then
		ad.Context.Cancelled = nil
		aj.Resume"beesmas"
end
	aj.Release"beesmas"
end

const function t(u, v)
ad.Context.Cancelled = nil
	local w = false
	pcall(function()
		w = ah.Move(u, v) == true
	end)
	return w
end

const function u(v)
if type(v) ~= "string" then
		return false
	end
	const w = string.lower(v)
	if string.find(w, "snowflake", 1, true) or string.find(w, "снежинк", 1, true) then
		return true
	end
	return string.find(w, "snow", 1, true) ~= nil and string.find(w, "flake", 1, true) ~= nil
end

const function v()
const w= {}
	const x= {}

pcall(function()
		for y, z in ag.Seasonal do
			if type(z) == "table" and z.Active ~= false and not x[y] then
				const A = if type(z.Name) == "string" then z.Name else y.Name
				if u(A) and p(y) then
					const B = o(y) or (if typeof(z.Position) == "Vector3" then z.Position else nil)
					if B then
						x[y] = true
						table.insert(w, { Instance = y, Position = B, Name = A })
					end
				end
			end
		end
	end)

pcall(function()
		const y = workspace:FindFirstChild"Particles"
if not y then
			return
		end
		for z, A in y:GetChildren() do
			if not x[A] and u(A.Name) then
				const B = o(A)
				if B then
					x[A] = true
					table.insert(w, { Instance = A, Position = B, Name = A.Name })
				end
			end
		end
	end)

return w
end

const function w(
	x,
	y,
	z,
	A
)
local B
local C = z * z
	local D = false
	const E = os.clock()

for F, G in x do
		const H = b[G.Instance]
		const I = (G.Position - y).Magnitude ^ 2
		if I <= C then
			D = true
			if (not H or E >= H) and I < C + 0.001 then
				if not B or I < (B.Position - y).Magnitude ^ 2 then
					B = G
				end
			end
		end
	end

return B, D
end

const function x(y)
if ac.beesmas_snowflakes ~= true then
		m("beesmas_snowflakes_status", "Статус: выкл")
		return false
	end

const z = ad.Root
	if not z then
		return false
	end

const A = math.clamp(tonumber(ac.beesmas_snowflakes_distance) or 120, 20, 250)
	const B = ac.beesmas_snowflakes_priority == true
	const C = ac.autofarm == true
	const D = if not B and C then math.min(A, 15) else A

const E = v()
	if #E == 0 then
		m("beesmas_snowflakes_status", "Статус: снежинок не найдено")
		return false
	end

const F, G = w(E, z.Position, D, y)
	if not F then
		if G then
			m("beesmas_snowflakes_status", "Статус: снежинки на перезарядке")
		elseif D < A then
			m("beesmas_snowflakes_status", `Статус: рядом нет снежинок (радиус {math.floor(D)})`)
		else
			m("beesmas_snowflakes_status", `Статус: в радиусе {math.floor(A)} нет снежинок`)
		end
		return false
	end

if not r() then
		m("beesmas_snowflakes_status", "Статус: ожидание")
		return false
	end

m("beesmas_snowflakes_status", "Статус: движение к снежинке")
	local H = false
	pcall(function()
		const I = t(F.Position, "Снежинка")
		if I then
			task.wait(0.25)
		end
		const J = p(F.Instance)
		H = not J
		if not H then
			const K = ad.Root
			if K and (K.Position - F.Position).Magnitude <= 8 then
				task.wait(0.35)
				H = not p(F.Instance)
			end
		end
		if not H then
			b[F.Instance] = os.clock() + 10
		end
	end)

s()

m(
		"beesmas_snowflakes_status",
		if H then "Статус: снежинка собрана" else "Статус: не удалось собрать снежинку"
	)
	return true
end

const function y(z, A)
if type(z) ~= "table" then
		return false
	end
	if z.State == "Ended" then
		return false
	end
	if type(z.EndsAt) == "number" and A >= z.EndsAt then
		return false
	end
	return true
end

const function z()
const A = workspace:GetServerTimeNow()
	local B = false
	pcall(function()
		for C, D in ag.FieldAnomaly do
			if y(D, A) and p(C) then
				B = true
				return
			end
		end
	end)
	return B
end

const function A()
const B= {}
	const C= {}
	const D = workspace:GetServerTimeNow()
	const E = workspace:FindFirstChild"Happenings"

const function F(G, H)
		if not y(H, D) or not p(G) then
			return
		end
		const I = H.Kind
		if type(I) ~= "string" then
			return
		end
		const J = ao[I]
		if not J or ac[J.Id] ~= true then
			return
		end
		const K = if typeof(H.Position) == "Vector3"
			then H.Position
			else (o(G) or o(H.Target))
		if not K then
			return
		end
		const L = `{I}:{math.floor(K.X / 8)}:{math.floor(K.Y / 8)}:{math.floor(K.Z / 8)}`
		if C[L] then
			return
		end
		C[L] = true
		table.insert(B, {
			Instance = G,
			Kind = I,
			Position = K,
			Label = J.Label,
		})
	end

pcall(function()
		for G, H in ag.FieldAnomaly do
			const I, J = pcall(function()
				return G.Parent
			end)
			if I and (J == E or J == workspace) then
				F(G, H)
			end
		end
		for G, H in ag.FieldAnomaly do
			const I, J = pcall(function()
				return G.Parent
			end)
			if not (I and (J == E or J == workspace)) then
				F(G, H)
			end
		end
	end)

return B
end

const function B(C)
local D
pcall(function()
		for E, F in C:GetDescendants() do
			const G = F:GetAttribute"ShootID"
if type(G) == "number" then
				const H = F:GetAttribute"Locked"
if H ~= true then
					D = G
					return
				end
			end
		end
	end)
	if D == nil then
		pcall(function()
			const E = C:GetAttribute"ShootID"
if type(E) == "number" and C:GetAttribute"Locked"~= true then
				D = E
			end
		end)
	end
	return D
end

const function C(D)
	e = nil
	f = nil
	s()
	if D then
		m("beesmas_anomaly_status", D)
	end
end

const function D(E)
const F = e
	if not F then
		return false
	end

const G = ao[F.Kind]
	const H = E - F.Since >= 240
	const I = ag.FieldAnomaly[F.Instance]
	const J = workspace:GetServerTimeNow()

if
		ac.beesmas_anomalies ~= true
		or not G
		or ac[G.Id] ~= true
		or H
		or not y(I, J)
		or not p(F.Instance)
	then
		C(if ac.beesmas_anomalies ~= true then "Статус: выкл" else "Статус: аномалия завершена")
		if H then
			l("Аномалии", `Аномалия «{F.Label}» — превышен лимит ожидания`, "warning")
		end
		return true
	end

if type(I.Position) == "Vector3" then
		F.Position = I.Position
	end
	const K = F.Position or o(F.Instance)
	const L = ad.Root

if K and L and E >= F.NextMove then
		const M = (L.Position - K).Magnitude
		if M > 9 then
			F.NextMove = E + 3
			m("beesmas_anomaly_status", `Статус: движение к аномалии «{F.Label}»`)
			t(K, `Аномалия {F.Label}`)
			F.NextMove = os.clock() + 3
		end
	end

if ac.beesmas_anomalies ~= true or ac[G.Id] ~= true then
		C"Статус: выкл"
return true
	end

if F.Kind == "BambooMinigame" and E >= F.NextCast then
		F.NextCast = E + 0.6
		const M = B(F.Instance)
		if M ~= nil then
			n("BambooMinigameEvent", "Land", M)
		else
			n("BambooMinigameEvent", "Ground")
		end
	end

const M = `Статус: удержание аномалии «{F.Label}»`
	if f ~= M then
		f = M
		m("beesmas_anomaly_status", M)
	end
	return true
end

const function E(F)
if e then
		return D(F)
	end

if ac.beesmas_anomalies ~= true then
		m("beesmas_anomaly_status", "Статус: выкл")
		return false
	end

local G = false
	for H, I in ao do
		if ac[I.Id] == true then
			G = true
			break
		end
	end
	if not G then
		m("beesmas_anomaly_status", "Статус: все типы аномалий выключены")
		return false
	end

const H = A()
	if #H == 0 then
		m("beesmas_anomaly_status", "Статус: активных аномалий нет")
		return false
	end

const I = ad.Root
	local J
local K = math.huge
	for L, M in H do
		const N = if I then (M.Position - I.Position).Magnitude else 0
		if N < K then
			K = N
			J = M
		end
	end
	if not J then
		return false
	end

if not r() then
		m("beesmas_anomaly_status", `Статус: ожидание (аномалия «{J.Label}»)`)
		return false
	end

e = {
		Instance = J.Instance,
		Kind = J.Kind,
		Label = J.Label,
		Position = J.Position,
		Since = F,
		NextCast = 0,
		NextMove = 0,
	}
	f = nil
	l("Аномалии", `Обнаружена аномалия «{J.Label}»`, "info")
	pcall(ak.Event, "Аномалии", `Обнаружена аномалия «{J.Label}»`)

return D(F)
end

const function F(G)
const H = workspace:GetServerTimeNow()
	const I= {}

pcall(function()
		for J, K in ag.RuneEntry do
			if type(J) == "number" and type(K) == "table" then
				local L = true
				if K.Closed == true or K.Busy == true then
					L = false
				end
				if L and type(K.LastUsed) == "number" and type(K.Cooldown) == "number" then
					if H < K.LastUsed + K.Cooldown then
						L = false
					end
				end
				const M = d[J]
				if L and M and G < M then
					L = false
				end
				if L then
					I[J] = true
				end
			end
		end

for J, K in ag.Rune do
			if type(K) == "table" and type(K.ID) == "number" and not I[K.ID] then
				local L = true
				if K.Sealed == true or K.Busy == true or K.Closed == true then
					L = false
				end
				if L and type(K.ReadyAt) == "number" and H < K.ReadyAt then
					L = false
				end
				const M = d[K.ID]
				if L and M and G < M then
					L = false
				end
				if L then
					I[K.ID] = true
				end
			end
		end
	end)

const J= {}
	for K in I do
		table.insert(J, K)
	end
	table.sort(J)
	return J
end

const function G(H)
	if ac.beesmas_runes ~= true then
		m("beesmas_runes_status", "Статус: выкл")
		return
	end

const I = next(ag.RuneEntry) ~= nil
	if not I and H - i >= 15 then
		i = H
		n("RuneEvent", "List")
	end

if ac.beesmas_runes_idle_only == true and z() then
		m("beesmas_runes_status", "Статус: ожидание (активна аномалия)")
		return
	end

const J = F(H)
	if #J == 0 then
		m("beesmas_runes_status", "Статус: готовых рун нет")
		return
	end

if H < g then
		const K = math.max(0, math.ceil(g - H))
		m("beesmas_runes_status", `Статус: готово рун: {#J}, следующее нажатие через {K} с`)
		return
	end

const K = J[1]
	const L = math.clamp(tonumber(ac.beesmas_runes_timer) or 10, 1, 60)
	const M = n("RuneEvent", "Press", K)
	if M then
		g = H + L
		d[K] = H + math.max(L, 5)
		m("beesmas_runes_status", `Статус: нажата руна #{K}`)
		const N = ad.Console
		if N then
			pcall(N.Log, "Руны", `Нажата руна #{K}`)
		end
	else
		m("beesmas_runes_status", "Статус: не удалось нажать руну")
	end
end

const function H(I)
if type(I) ~= "string" then
		return nil
	end
	const J = string.lower(I)
	if string.find(J, "switch", 1, true) then
		return nil
	end
	if u(J) then
		return nil
	end
	for K, L in ap do
		if L.Matches(J) then
			return L
		end
	end
	return nil
end

const function I(J)
local K = J:FindFirstChild"Platform"
if not K then
		pcall(function()
			K = J:FindFirstChild("Platform", true)
		end)
	end
	if K and K:IsA"BasePart"then
		return K
	end
	return nil
end

const function J()
const K= {}
	const L= {}
	const M = workspace:FindFirstChild"Toys"

const function N(O, P)
		if L[O] then
			return
		end
		const Q = I(O)
		if not Q then
			return
		end
		L[O] = true
		table.insert(K, {
			Toy = O,
			Platform = Q,
			Position = Q.Position,
			Label = P.Label,
		})
	end

pcall(function()
		if M then
			for O, P in M:GetChildren() do
				const Q = H(P.Name)
				if Q and ac[Q.Id] == true then
					N(P, Q)
				end
			end
		end
	end)

pcall(function()
		for O, P in ag.Seasonal do
			if type(P) ~= "table" or P.Active == false then
				continue
			end
			const Q = if type(P.Name) == "string" then P.Name else O.Name
			const R = H(Q)
			if not R or ac[R.Id] ~= true then
				continue
			end

if M then
				if O.Parent == M then
					N(O, R)
				else
					const S = M:FindFirstChild(Q)
					if S then
						N(S, R)
					end
				end
			end
		end
	end)

return K
end

const function K(L)
if ac.beesmas_objects ~= true then
		m("beesmas_objects_status", "Статус: выкл")
		return false
	end

local M = false
	for N, O in ap do
		if ac[O.Id] == true then
			M = true
			break
		end
	end
	if not M then
		m("beesmas_objects_status", "Статус: все объекты выключены")
		return false
	end

const N = J()
	if #N == 0 then
		if k > 0 then
			m("beesmas_objects_status", `Статус: обработано объектов: {k}`)
		else
			m("beesmas_objects_status", "Статус: праздничных объектов рядом нет")
		end
		return false
	end

const O = ad.Root
	if not O then
		return false
	end

local P
local Q = math.huge
	const R = os.clock()
	for S, T in N do
		const U = c[T.Toy]
		const V = (T.Position - O.Position).Magnitude
		if V < Q and (not U or R >= U) then
			Q = V
			P = T
		end
	end

if not P then
		m("beesmas_objects_status", "Статус: объекты на перезарядке")
		return false
	end

if not r() then
		m("beesmas_objects_status", `Статус: ожидание («{P.Label}»)`)
		return false
	end

m("beesmas_objects_status", `Статус: движение к объекту «{P.Label}»`)
	local S = false
	pcall(function()
		const T = I(P.Toy) or P.Platform
		if not T then
			return
		end
		const U = ad.Root
		const V = T.Position
		if not U or (U.Position - V).Magnitude > 10 then
			t(V, P.Toy.Name)
		end

const W = ad.Root
		if not W or (W.Position - T.Position).Magnitude > 16 then
			return
		end
local
X, Y, Z =pcall(ai.Button, "Toys", true, an, P.Toy)
		if X and Z == "Red" then
			m("beesmas_objects_status", `Статус: объект «{P.Label}» на перезарядке`)
			return
		end

pcall(ai.Button, "Toys", nil, an, P.Toy)
		S = true
		k += 1
		m("beesmas_objects_status", `Статус: взаимодействие с «{P.Label}»`)
		task.wait(0.5)

const _ = ad.Console
		if _ then
			pcall(_.Log, "Праздничные объекты", `Взаимодействие: {P.Label}`)
		end
	end)

const T = math.random(8, 12)
	c[P.Toy] = os.clock() + T
	if S then
		pcall(ak.Event, "Праздничные объекты", `Взаимодействие: {P.Label}`)
	end

s()
	return true
end

const function L()
	if ac.beesmas_snowflakes ~= true then
		m("beesmas_snowflakes_status", "Статус: выкл")
	end
	if ac.beesmas_anomalies ~= true and not e then
		m("beesmas_anomaly_status", "Статус: выкл")
	end
	if ac.beesmas_runes ~= true then
		m("beesmas_runes_status", "Статус: выкл")
	end
	if ac.beesmas_objects ~= true then
		m("beesmas_objects_status", "Статус: выкл")
	end
end

const function M()
	const N = os.clock()

if e then
		D(N)
		L()
		return
	end

const O = ac.beesmas_snowflakes == true
		or ac.beesmas_anomalies == true
		or ac.beesmas_runes == true
		or ac.beesmas_objects == true

if not O then
		if aj.IsHeld"beesmas"then
			s()
		end
		L()
		return
	end

if ac.beesmas_snowflakes == true and ac.beesmas_snowflakes_priority == true then
		if x(N) then
			return
		end
	end

if E(N) then
		return
	end

G(N)

if K(N) then
		return
	end

if ac.beesmas_snowflakes == true and ac.beesmas_snowflakes_priority ~= true then
		x(N)
	end

L()
end

const function N()
	if e then
		e = nil
		f = nil
	end
	aj.Resume"beesmas"
aj.Release"beesmas"
end

const function O()
	af.Add("beesmas_auto", function()
		while ad.Active do
			const P, Q = pcall(M)
			if not P then
				warn(`[Atlas 1.3 RU] beesmas_auto: {Q}`)
				if e then
					e = nil
					f = nil
				end
				aj.Resume"beesmas"
aj.Release"beesmas"
end
			task.wait(0.25)
		end
	end)
end

return {
	Start = O,
	Cleanup = N,
}
end a.bF=function()local ab=a.cache.bF if not ab then ab={c=aa()}a.cache.bF=ab end return ab.c end end do local function aa()
const ab = a.J()
const ac = a.be()
const ad = a.bf()
a.bg()
const af = a.bh()
const ag = a.bC()
const ah = a.bD()
const ai = a.bE()
const aj = a.bF()

const function ak(al, am)
	const an, ao = pcall(am)
	if not an then
		warn(`[Atlas 1.3 RU] {al}: {ao}`)
	end
end

const al= {
	{ "black_screen", ab },
	{ "stats", ac },
	{ "webhook", ad },
	{ "consumables", af },
	{ "rare_hunter", ag },
	{ "antistuck", ah },
	{ "safety", ai },
	{ "beesmas_auto", aj },
}

local am = false

const function an()
	if am then
		return
	end
	am = true

for ap, aq in al do
		const b = aq[1]
		const c = aq[2]
		ak(`start:{b}`, function()
			if type(c) == "table" and type(c.Start) == "function" then
				c.Start()
			end
		end)
	end
end

const function ao()
	ak("black_screen cleanup", function()
		ab.Cleanup()
	end)
	ak("safety cleanup", function()
		ai.Cleanup()
	end)
	ak("beesmas cleanup", function()
		aj.Cleanup()
	end)
end

return {
	Start = an,
	Cleanup = ao,
}
end a.bG=function()local ab=a.cache.bG if not ab then ab={c=aa()}a.cache.bG=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.h()
const ae = ad.State

const af = a.a()
const ag = af.CoreGui
const ah = af.TweenService
const ai = af.UserInputService
const aj = af.WaitWhile
const ak = af.LocalPlayer

const al = a.e()
const am = a.L()
const an = a.y()
const ao = an.List
const ap = an.Items

const aq = a.E()
const b = a.aZ()
const c = a.I()
const d = c.AddCorner
const e = c.AddPadding
const f = c.AddListLayout

const g = a.ai()
const i = a.a0()
const j = a.a4()
const k = a.a7()

const l = a.ah()
const m = a.bd()

const function n()
const o = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789"
	local p = "UI_"
	for q = 1, 8 do
		const r = math.random(1, #o)
		p ..= string.sub(o, r, r)
	end
	return p
end

const function o(p)
if type(p) ~= "string" then
		return nil
	end

const q = string.match(p, "^%s*(.-)%s*$") or ""
	if q == "" then
		return nil
	end

if string.sub(q, 1, 1) == "#" then
		const r, s = pcall(Color3.fromHex, q)
		if r then
			return s
		end
		return nil
	end

local r, s, t = string.match(q, "^(%d+),%s*(%d+),%s*(%d+)$")
	if not r then
		r, s, t = string.match(q, "^(%d+)%s+(%d+)%s+(%d+)$")
	end

if r and s and t then
		const u, v, w = tonumber(r), tonumber(s), tonumber(t)
		if u and v and w and u <= 255 and v <= 255 and w <= 255 then
			return Color3.fromRGB(u, v, w)
		end
	end

return nil
end

return function(p)
if _G.atlas then
		_G.atlas:Destroy()

aj(function()
			return _G.atlas ~= nil
		end, 3)
	end

const q = Instance.new"ScreenGui"
q.Name = n()
	q.DisplayOrder = -1
q.ResetOnSpawn = false
	q.ScreenInsets = Enum.ScreenInsets.None
	q.Parent = if gethui then gethui() else ag
	_G.atlas = q

const r = q.AbsoluteSize.X >= 850 and q.AbsoluteSize.Y >= 500
	ac.Desktop = r

const s = if r then Vector2.new(780, 440) else Vector2.new(470, 300)
	const t = Vector2.new(450, 280)
	const u= {}

const v = (Instance.new"Frame")
v.Active = true
	v.AnchorPoint = Vector2.new(0.5, 0.5)
	v.Position = UDim2.fromScale(0.5, 0.5)
	v.BackgroundColor3 = c.BackgroundColor
	v.BorderSizePixel = 0
	v.ClipsDescendants = true
	d(v, 6)
	c.AddStroke(v, Color3.fromRGB(36, 42, 58), 1)
	v.Parent = q

const w = Instance.new"Frame"
w.Name = "Tabs"
	w.BackgroundColor3 = c.TabsBackColor
	w.BorderSizePixel = 0
	w.Position = UDim2.fromOffset(0, 34)
	w.Size = UDim2.new(0, 104, 1, -34)
	d(w, 5)
	w.Parent = v

const x = Instance.new"ScrollingFrame"
x.AutomaticCanvasSize = Enum.AutomaticSize.Y
	x.BackgroundTransparency = 1
	x.BorderSizePixel = 0
	x.CanvasSize = UDim2.new()
	x.ScrollBarThickness = 0
	x.ScrollingDirection = Enum.ScrollingDirection.Y
	x.Position = UDim2.fromOffset(6, 6)
	x.Size = UDim2.new(1, -6, 1, -12)
	e(x, { Right = 10, Bottom = 10 })
	f(x, 5)
	x.Parent = w

const function y(z)
		const A = z.X >= 700 and z.Y >= 350

if A ~= ac.Desktop then
			ac.Desktop = A

const B = ac.SelectedTab
			const C = if B then u[B.Index] else nil

if C then
				C.SetLayout(A)
			end
		end
	end

const z = l(v, p, q, s, t, {
		OnSizeChanged = y,
		PreviewDrag = true,
	})

const A = z.Bar
	const B = A.TextLabel

const function C(D)

const E = if D and D:match"%S"then D else nil
		B.Text = aq.t(E or p)
	end

do
		const D = Instance.new"UIScale"
D.Scale = 1
		D.Parent = v

const function E()
			const F = tonumber(ae.ui_scale) or 100
			const G = q.AbsoluteSize
			const H = math.clamp(math.min(G.X / 560, G.Y / 420), 0.7, 1)
			const I = if ac.Desktop then 1 else H
			const J = math.clamp((F / 100) * I, 0.5, 1.6)

ah:Create(D, c.Tween16, { Scale = J }):Play()
		end

E()
		ad.Subscribe("ui_scale", E)
		q:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
			task.defer(E)
		end)
	end

do
		const function D(E)
			const F = o(E)
			if F then
				v.BackgroundColor3 = F
			end
		end

D(ae.window_background)
		ad.Subscribe("window_background", D)
	end

ac.Notify = i(q)
	local D

do
		const E = Instance.new"Frame"
E.Name = "Dashboard"
		E.BackgroundColor3 = c.FolderColor
		E.BorderSizePixel = 0
		E.Position = UDim2.fromOffset(110, 38)
		E.Size = UDim2.new(1, -118, 0, 26)
		d(E, 5)
		c.AddStroke(E, Color3.fromRGB(38, 44, 60), 1)
		E.Parent = v

const F = Instance.new"TextLabel"
F.BackgroundTransparency = 1
		F.Font = Enum.Font.GothamMedium
		F.TextColor3 = Color3.fromRGB(214, 224, 240)
		F.TextSize = 12
		F.TextXAlignment = Enum.TextXAlignment.Left
		F.TextTruncate = Enum.TextTruncate.AtEnd
		F.Text = ""
		F.Position = UDim2.fromOffset(10, 0)
		F.Size = UDim2.new(1, -94, 1, 0)
		F.Parent = E

const G = Instance.new"TextButton"
G.AutoButtonColor = false
		G.BackgroundColor3 = c.MainColor()
		G.BorderSizePixel = 0
		G.Font = Enum.Font.GothamBold
		G.TextColor3 = Color3.new(1, 1, 1)
		G.TextSize = 12
		G.Text = "Пауза"
		G.Position = UDim2.new(1, -74, 0, 3)
		G.Size = UDim2.fromOffset(68, 20)
		d(G, 5)
		c.AddStroke(G, Color3.fromRGB(90, 105, 135), 1)
		G.Parent = E

G.Activated:Connect(function()
			ad.Set("autofarm", ae.autofarm ~= true)
		end)

const function H()
			const I = ae.autofarm == true
			G.Text = if I then "Пауза" else "Старт"
			G.BackgroundColor3 = if I then c.MainColor() else c.ObjectColor
		end

H()

const function I()
const J, K = pcall(function()
				for J, K in ap.FieldAnomaly do
					if type(K) == "table" and K.Name then
						return tostring(K.Name)
					end
				end
				return nil
			end)
			return if J and K then aq.t(K) else "нет"
		end

const function J()
const K, L = pcall(function()
				const K = ak.CoreStats
				const L = K.Capacity.Value
				if L <= 0 then
					return "—"
				end
				const M = math.clamp(math.floor(K.Pollen.Value / L * 100), 0, 100)
				return `{M}%`
			end)
			return if K and L then L else "—"
		end

const function K()
const L, M = pcall(function()
				const L = (ac ).Stats
				if type(L) == "table" and type(L.HoneyPerHour) == "number" then
					return b.FormatNum(L.HoneyPerHour)
				end
				return "0"
			end)
			return if L and M then M else "0"
		end

const function L()
const M = ac.Task1 or ac.Task2
			if M and M.Name then
				return aq.t(tostring(M.Name))
			end
			return if ae.autofarm == true then "Ожидание" else "Пауза"
		end

const function M()
			const N = ac.FarmingFieldName or ac.FieldName
			F.Text = table.concat({
				`Задача: {L()}`,
				`Поле: {if N then aq.t(N) else "—"}`,
				`Рюкзак: {J()}`,
				`Мёд/ч: {K()}`,
				`Аномалия: {I()}`,
			}, "  |  ")
			H()
		end

M()
		ad.Subscribe("autofarm", H)

am.Add("dashboard", function()
			while q.Parent do
				const N, O = pcall(M)
				if not N then
					warn(`[Atlas 1.3 RU] dashboard: {O}`)
				end
				task.wait(0.25)
			end
		end)
	end

do
		const E = Instance.new"TextButton"
E.Name = "MiniButton"
		E.AutoButtonColor = false
		E.BackgroundColor3 = c.FolderColor
		E.BorderSizePixel = 0
		E.Text = ""
		E.Size = UDim2.fromOffset(124, 34)
		E.Position = UDim2.fromOffset(16, 96)
		E.Visible = false
		E.Parent = q
		d(E, 8)
		c.AddStroke(E, c.MainColor(), 1)

const F = Instance.new"Frame"
F.Name = "Status"
		F.BackgroundColor3 = Color3.fromRGB(245, 200, 80)
		F.BorderSizePixel = 0
		F.Position = UDim2.fromOffset(10, 12)
		F.Size = UDim2.fromOffset(10, 10)
		d(F, 999)
		F.Parent = E

const G = Instance.new"TextLabel"
G.BackgroundTransparency = 1
		G.Font = Enum.Font.GothamBold
		G.TextColor3 = Color3.fromRGB(235, 242, 255)
		G.TextSize = 13
		G.TextXAlignment = Enum.TextXAlignment.Left
		G.Text = "Atlas 1.3"
		G.Position = UDim2.fromOffset(27, 0)
		G.Size = UDim2.new(1, -35, 1, 0)
		G.Parent = E

const H = Instance.new"UIDragDetector"
H.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		H.Parent = E

local I, J
		H.DragStart:Connect(function(K)
			I = K
			J = E.Position
		end)
		H.DragContinue:Connect(function(K)
			if I and J then
				const L = K - I
				E.Position = J + UDim2.fromOffset(L.X, L.Y)
			end
		end)
		H.DragEnd:Connect(function()
			I = nil
			J = nil
		end)

const function K()
			E.Visible = (not v.Visible) or ae.mobile_toggle == true
			const L = ac.Active and ae.autofarm == true
			F.BackgroundColor3 = if L then Color3.fromRGB(70, 220, 140) else Color3.fromRGB(245, 200, 80)
			F.Visible = true
		end

E.Activated:Connect(function()
			v.Visible = not v.Visible
			K()
		end)

v:GetPropertyChangedSignal"Visible":Connect(K)
		ad.Subscribe("mobile_toggle", K)
		ad.Subscribe("autofarm", K)
		ad.Subscribe("start_minimized", function(L)
			if L == true and ae.mobile_toggle == true then
				v.Visible = false
			end
			K()
		end)

if ae.start_minimized == true and ae.mobile_toggle == true then
			v.Visible = false
		end

K()

am.Add("mini_status", function()
			while q.Parent do
				const L, M = pcall(K)
				if not L then
					warn(`[Atlas 1.3 RU] mini: {M}`)
				end
				task.wait(0.5)
			end
		end)
	end

const E = j(q, v)
	const F = g(A, "Console", UDim2.new(1, -170, 0, 5))
	F.Activated:Connect(E.Toggle)
	ac.Console = E

al.Add("keybinds", ai.InputBegan:Connect(function(G)
		if G.KeyCode == Enum.KeyCode.Semicolon then
			if ai:GetFocusedTextBox() then
				return
			end

v.Visible = not v.Visible
			return
		end

if D then
			if G.KeyCode == Enum.KeyCode.Escape and D.IsOpen() then
				D.Close()
				return
			end

if G.KeyCode == Enum.KeyCode.F and (
				ai:IsKeyDown(Enum.KeyCode.LeftControl)
				or ai:IsKeyDown(Enum.KeyCode.RightControl)
			) then
				const H = ai:GetFocusedTextBox()
				if not H or H == D.TextBox then
					v.Visible = true
					z.SetCollapsed(false)
					D.Toggle()
				end
			end
		end
	end))

q.Destroying:Connect(function()
		ac.Active = false
		al.DisconnectAll()
		am.CancelAll()

pcall(function()
a.bG().Cleanup()
		end)

const G = ac.Gyro
		const H = ac.Root

if G then
			G:Destroy()
			ac.Gyro = nil
		end

aj(function()
			return H.AssemblyLinearVelocity.Magnitude > 0.1
		end, 2)

for I in ao do
			restorefunction(I)
		end

if _G.atlas == q then
			_G.atlas = nil
		end
	end)

const G= function(G, H)
		D = k(G)
		const I = g(A, "Search", UDim2.new(1, -102, 0, 5))
		I.Activated:Connect(D.Toggle)

const J = m(G, H)
		D.SetItems(J)
	end

return {
		Screen = q,
		Main = v,
		TabButtons = x,
		Tabs = u,

SetTitle = C,
		Load = G,
	}
end
end a.bH=function()local ab=a.cache.bH if not ab then ab={c=aa()}a.cache.bH=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.a()

const ad = ac.RunService
const ae = ac.LocalPlayer

const af = ac.WaitWhile
const ag = a.d()
.Button
const ah = a.bA()
.Move

const function ai(aj)
const ak = (workspace.Honeycombs:FindFirstChild(`Hive{aj}`) )

if ak and not ak.Owner.Value then
		for al = 1, 4 do
			if ae:FindFirstChild"Honeycomb"then
				return true
			end
			if ak.Owner.Value then
				break
			end

if ab.Humanoid.Health == 0 then
				ae.CharacterAdded:Wait()
				task.wait(1)
			end

table.clear(ab.Context)
			const am = ak.Platform.Value

if am and ah(ak.patharrow.Base.Position, `Hive{aj}`) then
				const an, ao = ag("Hives", true, ae, am)

if an == "Claim Hive" and ao ~= "Red" then
					ag("Hives", nil, ae, am)

af(function()
						return not ae:FindFirstChild"Honeycomb"
end, 4)

if ae:FindFirstChild"Honeycomb"then
						return true
					end
				end
			end
		end
	end
	return false
end

return function()
	if _G.disable_hive then
		return
	end

const aj = _G.hive
	local ak, al, am = 6, 1, -1

if aj then
		ak, al, am = 1, 6, 1
	end

while not ae:FindFirstChild"Honeycomb"and ad.Heartbeat:Wait() do
		if aj and ai(aj) then
			break
		end

for an = ak, al, am do
			if ae:FindFirstChild"Honeycomb"or ai(an) then
				break
			end
		end

if ae:FindFirstChild"Honeycomb"then
			break
		end
	end

af(function()
		return ae.SpawnPos.Value.Position.Y < 0
	end, 4)
end
end a.bI=function()local ab=a.cache.bI if not ab then ab={c=aa()}a.cache.bI=ab end return ab.c end end do local function aa()
const ab = a.a()
const ac = a.i().Find

const ad = ab.ReplicatedStorage

const function ae(af)
return function(...)
		pcall(af, ...)
	end
end

const function af()
const ag, ah = pcall(function()
		return workspace:GetServerTimeNow()
	end)
	if ag and type(ah) == "number" and ah == ah then
		return ah
	end

const ai, aj = pcall(function()
		const ai = workspace:FindFirstChild"OsTime"
if ai and ai:IsA"ValueBase"then
			return ai.Value
		end
		return nil
	end)
	if ai and type(aj) == "number" and aj == aj then
		return aj
	end

return os.time()
end

const function ag(ah)
const ai, aj = pcall(function()
		if ah:IsA"BasePart"then
			return ah.Position
		elseif ah:IsA"Model"then
			return ah:GetPivot().Position
		elseif ah:IsA"Folder"then
			for ai, aj in ah:GetChildren() do
				if aj:IsA"BasePart"then
					return aj.Position
				elseif aj:IsA"Model"then
					return aj:GetPivot().Position
				end
			end
		end
		return nil
	end)

if ai and typeof(aj) == "Vector3" then
		return aj
	end
	return nil
end

const function ah(ai)
if not ai then
		return nil
	end

const aj, ak = pcall(ac, ai)
	if aj and type(ak) == "string" then
		return ak
	end
	return nil
end

const function ai(aj, ak)
	const al = ae(ak)

const am = pcall(function()
		const am = ad:FindFirstChild"Events"
if not am then
			error"Events missing"
end
		const an = require(am)
		an.ClientListen(aj, al)
	end)

if am then
		return
	end

task.spawn(function()
		local an
const ao, ap = pcall(function()
			const ao = ad:FindFirstChild"Events"
if not ao then
				return nil
			end
			return ao:FindFirstChild(aj) or ao:WaitForChild(aj, 15)
		end)
		if ao and ap then
			an = ap
		end
		if an and an:IsA"RemoteEvent"then
			pcall(function()
				an.OnClientEvent:Connect(al)
			end)
		end
	end)
end

return {
	Safe = ae,
	Now = af,
	GetPosition = ag,
	FindFieldAt = ah,
	AttachEvent = ai,
}
end a.bJ=function()local ab=a.cache.bJ if not ab then ab={c=aa()}a.cache.bJ=ab end return ab.c end end do local function aa()
const ab = a.y().Items
const ac = a.e()
const ad = a.bJ()

const ae = ad.Safe
const af = ad.Now
const ag = ad.GetPosition

const ah= {
	BambooMinigame = { Kind = "BambooMinigame", Field = "Bamboo Field" },
	BrambleAnomaly = { Kind = "BrambleAnomaly", Field = "Rose Field" },
	SunflowerBeamsAnomaly = { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" },
}

const ai= {
	BambooMinigameEvent = { Kind = "BambooMinigame", Field = "Bamboo Field" },
	BrambleAnomalyEvent = { Kind = "BrambleAnomaly", Field = "Rose Field" },
	SunflowerBeamsAnomalyEvent = { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" },
}

const aj= {}
const ak= {}
const al= {}
const am= {}
const an= {}
const ao= {}
local ap = 0

const function aq(b)
local c = an[b]
	if not c then
		ap += 1
		c = ap
		an[b] = c
	end
	return c
end

const function b(c)
return "anomalies_" .. tostring(aq(c)) .. "_"
end

const function c(d)
	const e = an[d]
	if not e then
		return
	end
	const f = "anomalies_" .. tostring(e) .. "_"
	for g, i in { "attr", "dadd", "drem", "cadd", "crem", "centre" } do
		ac.Disconnect(f .. i)
	end
	an[d] = nil
end

const function d(e, f)
const g, i = pcall(function()
		return e:GetAttribute(f)
	end)
	if g then
		return i
	end
	return nil
end

const function e(f, g)
const i = d(f, g)
	if type(i) == "number" and i == i then
		return i
	end
	return nil
end

const function f(g, i)
const j = d(g, i)
	if type(j) == "boolean" then
		return j
	end
	return nil
end

const function g(i, j)
const k = d(i, j)
	if type(k) == "string" and k ~= "" then
		return k
	end
	return nil
end

const function i(j, k)
const l = d(j, k)
	if typeof(l) == "Vector3" then
		return l
	end
	return nil
end

const function j(k, l)
const m, n = pcall(function()
		return k[l]
	end)
	if m and type(n) == "number" and n == n then
		return n
	end
	return nil
end

const function k(l, m)
const n, o = pcall(function()
		return l[m]
	end)
	if n and type(o) == "string" and o ~= "" then
		return o
	end
	return nil
end

const function l(m)
if type(m) ~= "table" then
		return nil
	end
	for n, o in { "Centre", "Position", "Pos" } do
		const p, q = pcall(function()
			return m[o]
		end)
		if p then
			if typeof(q) == "Vector3" then
				return q
			elseif typeof(q) == "CFrame" then
				return q.Position
			end
		end
	end
	return nil
end

const m = {
	"anomaly",
	"bramble",
	"bamboo",
	"beam",
	"rose",
	"sunflower",
	"minigame",
	"shoot",
}

const function n(o)
const p, q = pcall(function()
		if type(o) ~= "string" then
			return false
		end
		const p = string.lower(o)
		for q, r in m do
			if string.find(p, r, 1, true) then
				return true
			end
		end
		return false
	end)
	return p and q == true
end

const function o(p)
const q, r = pcall(function()
		if type(p) ~= "string" or not n(p) then
			return nil
		end
		const q = string.lower(p)
		if string.find(q, "bamboo", 1, true) or string.find(q, "minigame", 1, true) or string.find(q, "shoot", 1, true) then
			return { Kind = "BambooMinigame", Field = "Bamboo Field" }
		end
		if string.find(q, "bramble", 1, true) or string.find(q, "rose", 1, true) then
			return { Kind = "BrambleAnomaly", Field = "Rose Field" }
		end
		if string.find(q, "sunflower", 1, true) or string.find(q, "beam", 1, true) then
			return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
		end
		return nil
	end)
	if q and type(r) == "table" then
		return r
	end
	return nil
end

const function p(q)
const r, s = pcall(function()
		if type(q) ~= "string" or not n(q) then
			return nil
		end
		const r = string.lower(q)
		if string.find(r, "sunflower", 1, true) or string.find(r, "beam", 1, true) then
			return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
		end
		if string.find(r, "rose", 1, true) or string.find(r, "bramble", 1, true) then
			return { Kind = "BrambleAnomaly", Field = "Rose Field" }
		end
		if string.find(r, "bamboo", 1, true) or string.find(r, "shoot", 1, true) or string.find(r, "minigame", 1, true) then
			return { Kind = "BambooMinigame", Field = "Bamboo Field" }
		end
		return nil
	end)
	if r and type(s) == "table" then
		return s
	end
	return nil
end

const function q(r, s)
const t, u = pcall(function()
		return r:FindFirstChild(s) ~= nil
	end)
	return t and u == true
end

const function r(s)
const t, u = pcall(function()
		return s.Name
	end)
	if t and type(u) == "string" then
		const v = o(u)
		if v then
			return v
		end
	end

const v = p(d(s, "Field")) or p(d(s, "Anomaly"))
	if v then
		return v
	end

if q(s, "Platform") or q(s, "Stalk") then
		return { Kind = "BambooMinigame", Field = "Bamboo Field" }
	end
	if q(s, "Centre") then
		return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
	end

local w
pcall(function()
		if s:FindFirstChild("Platform", true) or s:FindFirstChild("Stalk", true) then
			w = "bamboo"
		elseif s:FindFirstChild("Centre", true) then
			w = "beam"
		end
	end)
	if w == "bamboo" then
		return { Kind = "BambooMinigame", Field = "Bamboo Field" }
	elseif w == "beam" then
		return { Kind = "SunflowerBeamsAnomaly", Field = "Sunflower Field" }
	end

if t and type(u) == "string" then
		const x = string.lower(u)
		if string.find(x, "anomaly", 1, true) then
			return {
				Kind = u,
				Field = g(s, "Field") or g(s, "Anomaly"),
			}
		end
	end

return nil
end

const function s(t)
const u = ah[t]
	if u then
		return u.Field
	end
	return nil
end

const function t(u, v)
if type(u) ~= "number" or type(v) ~= "number" or v <= 0 then
		return nil
	end
	return math.clamp(u / v, 0, 1)
end

const function u(v)
	const w = e(v, "Level")
	const x = e(v, "Need")
	const y = e(v, "Meter")
	const z = e(v, "Score")
	const A = e(v, "ScoreNeed")

local B = t(y, x)
	if B == nil then
		B = t(z, A)
	end

return {
		Level = w,
		Need = x,
		Meter = y,
		Score = z,
		ScoreNeed = A,
		Progress = B,
		Good = e(v, "Good"),
		PulseAt = e(v, "PulseAt"),
		PulseSpan = e(v, "PulseSpan"),
		Tenacious = f(v, "Tenacious"),
		Writhing = f(v, "Writhing"),
	}
end

const function v(w, x)
	const y = x.Kind
	const z = u(w)
	local A = z.Level
	if A == nil and y == "BrambleAnomaly" then
		A = e(w, "RosebudLevel")
	end
	local B = z.Good
	if B == nil then
		B = x.Good
	end
	const C = i(w, "Centre") or x.Position or ag(w)
	const D = g(w, "State") or x.State or "Active"
	const E = w.Name
	return {
		Name = E,
		Kind = y,
		Field = x.Field or s(y),
		Position = C,
		StartedAt = x.StartedAt,
		EndsAt = x.EndsAt,
		State = D,
		Level = A,
		Need = z.Need,
		Meter = z.Meter,
		Progress = z.Progress,
		Score = z.Score,
		ScoreNeed = z.ScoreNeed,
		Good = B,
		PulseAt = z.PulseAt,
		PulseSpan = z.PulseSpan,
		Tenacious = z.Tenacious,
		Writhing = z.Writhing,
		Target = nil,
	}
end

const function w(x, y, z)
	const A = z.Kind
	const B = u(x)
	local C = B.Level
	if C == nil and A == "BrambleAnomaly" then
		C = e(x, "RosebudLevel")
	end
	local D = B.Good
	if D == nil then
		D = z.Good
	end

local E
pcall(function()
		const F = x:FindFirstChild"Centre"
if F and F:IsA"ObjectValue"then
			E = F.Value
		end
	end)

local F
if E then
		const G, H = pcall(function()
			if E:IsA"BasePart"then
				return E.Position
			elseif E:IsA"Model"then
				return E:GetPivot().Position
			end
			return nil
		end)
		if G and typeof(H) == "Vector3" then
			F = H
		end
	end
	if F == nil then
		F = i(x, "Pos") or ag(x)
	end

local G = g(x, "State")
	if G == nil and f(x, "Locked") == true then
		G = "Locked"
	end
	if G == nil then
		G = z.State or "Active"
	end

return {
		Name = x.Name,
		Kind = A,
		Field = z.Field or s(A),
		Position = F,
		StartedAt = z.StartedAt,
		EndsAt = z.EndsAt,
		State = G,
		Level = C,
		Need = B.Need,
		Meter = B.Meter,
		Progress = B.Progress,
		Score = B.Score,
		ScoreNeed = B.ScoreNeed,
		Good = D,
		PulseAt = B.PulseAt or e(y, "PulseAt"),
		PulseSpan = B.PulseSpan or e(y, "PulseSpan"),
		Tenacious = B.Tenacious,
		Writhing = B.Writhing,
		Target = E,
	}
end

const function x(y)
	const z = ak[y]
	if not z then
		return
	end
	const A = aj[z.Root]
	if not A then
		return
	end
	const B, C = pcall(w, y, z.Root, A)
	if B and type(C) == "table" then
		ab.FieldAnomaly[y] = C
	end
end

const function y(z)
	const A = aj[z]
	if not A then
		return
	end
	const B, C = pcall(v, z, A)
	if B and type(C) == "table" then
		ab.FieldAnomaly[z] = C
	end
	const D = al[z]
	if D then
		for E in D do
			x(E)
		end
	end
end

const function z(A)
	const B = ak[A]
	ak[A] = nil
	if B then
		const C = al[B.Root]
		if C then
			C[A] = nil
		end
	end
	c(A)
	ab.FieldAnomaly[A] = nil
end

const function A(B)
	aj[B] = nil
	const C = al[B]
	al[B] = nil
	if C then
		local D = {}
		for E in C do
			table.insert(D, E)
		end
		for E, F in D do
			z(F)
		end
	end
	c(B)
	ab.FieldAnomaly[B] = nil
end

const function B(C)
const D= {}
	const E= {}

const function F(G)
		if D[G] then
			return
		end
		const H, I = pcall(function()
			return G == C or G:IsDescendantOf(C)
		end)
		const J, K = pcall(function()
			return G:IsDescendantOf(game)
		end)
		if (H and I == true) or (J and K == false) then
			D[G] = true
			table.insert(E, G)
		end
	end

for G in ab.FieldAnomaly do
		F(G)
	end
	for G in aj do
		F(G)
	end
	for G in ak do
		F(G)
	end
	return E
end

const function C(D)
	const E = B(D)
	for F, G in E do
		if aj[G] then
			A(G)
		elseif ak[G] then
			z(G)
		else
			c(G)
			ab.FieldAnomaly[G] = nil
		end
	end
end

const function D(E, F)
const G = aj[E]
	if not G then
		return false
	end
	const H, I = pcall(function()
		if not F:IsA"Model"and not F:IsA"Folder"and not F:IsA"BasePart"then
			return false
		end
		const H = string.lower(F.Name)
		if G.Kind == "BrambleAnomaly" then
			if string.find(H, "bramble", 1, true) then
				return true
			end
			if d(F, "BrambleID") ~= nil then
				return true
			end
			if string.find(H, "beam", 1, true) or F:FindFirstChild"Centre"then
				return false
			end
			return F:FindFirstChild"Top"~= nil
		elseif G.Kind == "SunflowerBeamsAnomaly" then
			if string.find(H, "beam", 1, true) then
				return true
			end
			if F:FindFirstChild"Centre"~= nil then
				return true
			end
			return d(F, "Pos") ~= nil or d(F, "On") ~= nil or d(F, "Rage") ~= nil
		elseif G.Kind == "BambooMinigame" then
			if d(F, "ShootID") ~= nil or d(F, "Solid") ~= nil or d(F, "Locked") ~= nil then
				return true
			end
			if string.find(H, "shoot", 1, true) then
				return true
			end
			return F:FindFirstChild"Platform"~= nil or F:FindFirstChild"Stalk"~= nil
		end
		return F:IsA"Model"
end)
	return H and I == true
end

const function E(F)
	const G, H = pcall(function()
		return F:FindFirstChild"Centre"
end)
	if not G or not H or not H:IsA"ObjectValue"then
		return
	end
	const I = b(F) .. "centre"
	ac.Add(I, H.Changed:Connect(ae(function()
		x(F)
	end)))
end

const function F(G, H)
	if ak[H] then
		return
	end
	if not D(G, H) then
		return
	end
	ak[H] = { Root = G }
	local I = al[G]
	if not I then
		I = {}
		al[G] = I
	end
	I[H] = true

const J = b(H)
	ac.Add(J .. "attr", H.AttributeChanged:Connect(ae(function()
		x(H)
	end)))
	ac.Add(J .. "cadd", H.ChildAdded:Connect(ae(function()
		x(H)
		E(H)
	end)))
	ac.Add(J .. "crem", H.ChildRemoved:Connect(ae(function()
		x(H)
	end)))

x(H)
	E(H)
end

const function G(H, I)
const J, K = pcall(function()
		local J= I
		local K = 0
		while J and J ~= H and K < 64 do
			if J.Parent == H then
				return J
			end
			J = J.Parent
			K += 1
		end
		return nil
	end)
	if J then
		return K
	end
	return nil
end

const function H(I, J)
	if not aj[I] or ak[J] then
		return
	end
	const K, L = pcall(function()
		return J.Parent
	end)
	if K and L == I then
		if D(I, J) then
			F(I, J)
		end
		return
	end
	const M = G(I, J)
	if M and ak[M] then
		x(M)
		E(M)
	end
end

const function I(J)
	if aj[J] then
		return
	end
	const K = r(J)
	if not K then
		return
	end

local L= {
		Kind = K.Kind,
		Field = K.Field,
		StartedAt = af(),
		State = "Active",
	}
	const M = am[K.Kind]
	if M and M.State ~= "Ended" then
		if M.StartedAt then
			L.StartedAt = M.StartedAt
		end
		L.EndsAt = M.EndsAt
		L.Duration = M.Duration
		L.Position = M.Position
		L.Level = M.Level
		L.Good = M.Good
		if M.State then
			L.State = M.State
		end
	end

aj[J] = L

const N = b(J)
	ac.Add(N .. "attr", J.AttributeChanged:Connect(ae(function()
		y(J)
	end)))
	ac.Add(N .. "dadd", J.DescendantAdded:Connect(ae(function(O)
		H(J, O)
	end)))
	ac.Add(N .. "drem", J.DescendantRemoved:Connect(ae(function(O)
		C(O)
		pcall(y, J)
	end)))

y(J)
	for O, P in J:GetChildren() do
		pcall(H, J, P)
	end
end

const function J(K)
	const L = r(K)
	if L then
		I(K)
	end
end

const function K(L)
	if ao[L] then
		return
	end
	ao[L] = true

ac.Add("anomalies_happenings_add", L.ChildAdded:Connect(ae(function(M)
		J(M)
	end)))
	ac.Add("anomalies_happenings_remove", L.ChildRemoved:Connect(ae(function(M)
		C(M)
	end)))

for M, N in L:GetChildren() do
		pcall(J, N)
	end
end

const function L()
	const M = workspace:FindFirstChild"Happenings"
if M then
		K(M)
	end

ac.Add("anomalies_workspace_add", workspace.ChildAdded:Connect(ae(function(N)
		if N.Name == "Happenings" then
			K(N)
		end
	end)))
	ac.Add("anomalies_workspace_remove", workspace.ChildRemoved:Connect(ae(function(N)
		if ao[N] then
			ao[N] = nil
			ac.Disconnect"anomalies_happenings_add"
ac.Disconnect"anomalies_happenings_remove"
C(N)
		end
	end)))
end

const function M(N)
const O, P = pcall(function()
		return workspace:FindFirstChild"Happenings"
end)
	if not O or not P then
		return nil
	end

const Q, R = pcall(function()
		local Q = P:FindFirstChild(N)
		if Q then
			return Q
		end
		for R, S in P:GetChildren() do
			const T = aj[S]
			if T and T.Kind == N then
				return S
			end
		end
		return nil
	end)
	if Q and R then
		return R
	end

const S, T = pcall(function()
		for S, T in P:GetChildren() do
			const U = r(T)
			if U and U.Kind == N then
				return T
			end
		end
		return nil
	end)
	if S then
		return T
	end
	return nil
end

const function N(
	O,
	P,
	Q,
	R,
	S,
	T,
	U,
	V,
	W,
	X,
	Y,
	Z,
	_
)
	ab.AnomalyEvent = {
		Name = O,
		Action = P,
		Kind = Q,
		Field = R,
		Position = S,
		StartedAt = T,
		EndsAt = U,
		Duration = V,
		TimeLeft = W,
		Level = X,
		Good = Y,
		Status = Z,
		Data = _,
	}
end

const function O(P, Q)
	if type(Q) ~= "table" then
		Q = {}
	end
	const R = ai[P]
	if not R then
		return
	end
	const S = R.Kind
	const T = R.Field
	const U = k(Q, "Action")
	const V = af()
	const W = l(Q)
	const X = j(Q, "TimeLeft")
	const Y = j(Q, "Duration")
	const Z = j(Q, "Level")
	const _ = j(Q, "Good")
	const ar = k(Q, "Status")

local as = j(Q, "EndTime")
	if as == nil and X ~= nil then
		as = V + X
	end

const at = M(S)
	const au = if at then aj[at] else nil
	const av = am[S]

if as == nil and U ~= "Start" then
		if au and au.EndsAt then
			as = au.EndsAt
		elseif av and av.EndsAt then
			as = av.EndsAt
		end
	end
	if U == "End" then
		as = V
	end

local aw = V
	if U ~= "Start" then
		if au then
			aw = au.StartedAt
		elseif av and av.StartedAt then
			aw = av.StartedAt
		elseif as and Y then
			aw = as - Y
		end
	end

local ax = Y
	if ax == nil and U ~= "Start" then
		if au and au.Duration then
			ax = au.Duration
		elseif av and av.Duration then
			ax = av.Duration
		end
	end

local ay = Z
	if ay == nil then
		if au and au.Level then
			ay = au.Level
		elseif av and av.Level then
			ay = av.Level
		end
	end

local az = _
	if az == nil then
		if au and au.Good then
			az = au.Good
		elseif av and av.Good then
			az = av.Good
		end
	end

local aA= if U == "End" then "Ended" else if U == "Start" then (ar or "Active") else if au then au.State else if av then av.State else "Active"

if at and au then
		if U == "Start" then
			au.StartedAt = V
			au.State = ar or "Active"
		end
		if W then
			au.Position = W
		end
		if as then
			au.EndsAt = as
		end
		if ax then
			au.Duration = ax
		end
		if Z then
			au.Level = Z
		end
		if _ then
			au.Good = _
		end
		if ar and S == "BambooMinigame" then
			au.State = ar
			aA = ar
		end
		if P == "SunflowerBeamsAnomalyEvent" and U == "Level" and _ then
			au.Good = _
		end
		if U == "End" then
			au.State = "Ended"
			au.EndsAt = V
		end
		pcall(y, at)
	end

am[S] = {
		Kind = S,
		Field = T,
		StartedAt = aw,
		EndsAt = as,
		Duration = ax,
		State = aA,
		Position = W or (if au then au.Position else if av then av.Position else nil),
		Level = ay,
		Good = az,
	}

N(
		P,
		U,
		S,
		T,
		W or (if au then au.Position else if av then av.Position else nil),
		aw,
		as,
		ax,
		X,
		ay,
		az,
		ar,
		Q
	)
end

const function ar(as, at, au)
	const av= {}
	if type(as) == "string" then
		av.Title = as
	end
	if type(at) == "string" then
		av.Subtitle = at
	end
	if type(au) == "table" then
		av.Rewards = au
	end
	N(
		"AnomalyRankRewardEvent",
		"Reward",
		"AnomalyRankReward",
		"Anomaly Rank",
		nil,
		af(),
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		av
	)
end

const function as()
	for at in ai do
		ad.AttachEvent(at, function(au)
			O(at, au)
		end)
	end
	ad.AttachEvent("AnomalyRankRewardEvent", ar)
end

const function at()
	L()
	as()
end

pcall(at)

return true
end a.bK=function()local ab=a.cache.bK if not ab then ab={c=aa()}a.cache.bK=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State
const ad = a.y().Items

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks

const ai = a.a()
.LocalPlayer
const aj = a.e()
const ak = a.i().Find

const al = ad.Mob
const am= {}

const an= {
	["Coconut Crab (Lvl 12)"] = "CocoCrab",
	["King Beetle (Lvl 7)"] = "KingBeetle",
	["Stump Snail (Lvl 6)"] = "StumpSnail",
	["Tunnel Bear (Lvl 9)"] = "TunnelBear",
}
const ao= {
	Stick = ad.StickBug,
	Snowbear = ad.Snowbear,
	["Windy Bee"] = ad.WindyMob,
	["Commando Chick"] = ad.Commando,
}

const function ap(aq)
for ar, as in ao do
		if string.find(aq, ar, 1, true) then
			return as
		end
	end

return nil
end

const function aq(ar, as)
	ad[ar] = as

if ar == "StumpSnail" then
		ah.avoidsnail = if as then true else nil
	end
end

const function ar(as)
	if not as:IsA"Model"then
		warn(as.ClassName, as:GetFullName())
		return
	end

const at = as.Name
	if at == "Mondo Chick (Lvl 8)" then
		ad.Mondo = as
		ah.avoidmondo = true

if ae.Task1 and ah.mondo then
			af.Cancelled = true
		elseif ae.Task2 then
			af.Cancelled2 = true
		end

return
	end

const au = an[at]
	if au then
		const av = as:WaitForChild("Target", 2)
		if not av or not av:IsA"ObjectValue"or not as.Parent or not ae.Active then
			return
		end

if av.Value == ai then
			am[as] = au
			aq(au, as)
		end

return
	end

const av = ap(at)
	if av then
		av[as] = true
		return
	end

const aw = string.find(at, "Vicious", 1, true) ~= nil
	const ax = not aw and string.find(at, "Aphid", 1, true) ~= nil

if aw or ax then
		if ax and not ac.aphid then
			return
		end

const ay = as:WaitForChild("HumanoidRootPart", 2)
		if not ay or not ay:IsA"BasePart"or not as.Parent or not ae.Active then
			return
		end

const az = ak(ay.Position)
		if not az then
			return
		end

if aw then
			ad.Vicious = {
				Instance = as,
				Gifted = string.find(at, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(at, "%d+")) or 1,
				Field = az,
				Root = ay,
			}

ah.vicious = ac.vicious
			ah.avoidvicious = true
		else
			ad.Aphid[as] = { Field = az, Root = ay }
			ah.avoidaphid = true
		end
	else
		al[as] = true
		const ay = ae.Task1

if ay and ay.Name == "antchallenge" then
			af.Cancelled = true
		end

if
			ac.avoid_mobs
			and (
				string.find(at, "Ladybug", 1, true)
				or string.find(at, "Rhino", 1, true)
				or at == "Spider (Lvl 4)"
				or string.find(at, "Mantis", 1, true)
				or string.find(at, "Scorpion", 1, true)
				or at == "Werewolf (Lvl 7)"
			)
		then
			const az = as:WaitForChild("Target", 2)
			if az and az:IsA"ObjectValue"and as.Parent and ae.Active then
				const aA = az.Value

if aA and aA.Name == ai.Name then
					ag.Cancel("avoidmobs", true, ae.Task2, "Cancelled2", true)
				end
			end
		end
	end
end

const function as(at)
	const au = am[at]
	const av = ad.Vicious

if au then
		am[at] = nil
		aq(au, nil)
	elseif ad.Mondo == at then
		ad.Mondo = nil
		ah.avoidmondo = nil
	elseif av and av.Instance == at then
		ad.Vicious = nil
		ah.avoidvicious = nil
		ah.vicious = nil
	elseif ad.Aphid[at] then
		ad.Aphid[at] = nil
		if not next(ad.Aphid) then
			ah.avoidaphid = nil
		end
	elseif al[at] then
		al[at] = nil
	elseif at:IsA"Model"then
		const aw = ap(at.Name)

if aw then
			aw[at] = nil
		end
	end
end

const at = workspace.Monsters
aj.Add("monsters1", at.ChildAdded:Connect(ar))
aj.Add("monsters2", at.ChildRemoved:Connect(as))

for au, av in at:GetChildren() do
	task.spawn(ar, av)
end

return true
end a.bL=function()local ab=a.cache.bL if not ab then ab={c=aa()}a.cache.bL=ab end return ab.c end end do local function aa()
const ab = a.h().State
const ac = a.y().Items
const ad = a.e()

const ae = a.f()
const af = ae.Context

const ag = a.g()
const ah = ag.EnabledTasks
const ai = ag.Cancel
const aj = ag.CancelTask2

const ak = ac.Avoid
const al = ac.Guiding
const am = ac.Fuzzbomb

const an = os.clock
const ao = task.delay
local ap = an() - 10

const function aq(ar)
	if not ar:IsA"BasePart"and not ar:IsA"Folder"then
		warn(ar.ClassName, ar:GetFullName())
		return
	end

const as = ar.Name
	if as == "WarningDisk" then
		if ar.Size.X == 10 then
			ak[ar.Position] = 8

if ae.Status == "farm" then
				const at = an()
				if at - ap > 1 then
					ap = at
					af.Cancelled2 = true
				end
			end
		end
	elseif as == "Guiding Star" then
		al[ar] = {}
		ai("guiding", ab.guiding, ae.Task1, "Cancelled", true)
	elseif as == "DustBunnyInstance" and ab.fuzzbombs then
		const at = ar:WaitForChild("Plane", 2)

if at and at:IsA"BasePart"and ar.Parent and ae.Active then
			am[ar] = {
				Plane = at,
			}

ah.fuzzbombs = true
			aj"fuzzbombs"
end
	end
end

const function ar(as)
	if not as:IsA"BasePart"and not as:IsA"Folder"then
		warn(as.ClassName, as:GetFullName())
		return
	end

const at = as.Name
	if at == "WarningDisk" then
		if as.Size.X == 10 then
			const au = as.Position
			ao(2, function()
				ak[au] = nil
			end)
		end
	elseif at == "Guiding Star" then
		al[as] = nil
	elseif at == "DustBunnyInstance" then
		am[as] = nil
	end
end

const as = workspace.Particles
ad.Add("particles1", as.ChildAdded:Connect(aq))
ad.Add("particles2", as.ChildRemoved:Connect(ar))
return true
end a.bM=function()local ab=a.cache.bM if not ab then ab={c=aa()}a.cache.bM=ab end return ab.c end end do local function aa()
const ab = a.a()
const ac = a.y().Items
const ad = a.e()
const ae = a.bJ()

const af = ab.ReplicatedStorage

const ag = ae.Safe
const ah = ae.Now
const ai = ae.GetPosition
const aj = ae.FindFieldAt

const ak = 43200
const al = 1

const am = { "rune", "shard" }

const an= {}
const ao= {}
const ap= {}
const aq= {}
const ar= {}
const as= {}
const at= {}

local au = 0
local av = 0

const function aw(ax)
local ay = as[ax]
	if not ay then
		au += 1
		ay = au
		as[ax] = ay
	end
	return ay
end

const function ax(ay)
return (string.gsub(ay, "^%s*(.-)%s*$", "%1"))
end

const function ay(az, aA)
if type(az) ~= "table" then
		return nil
	end
	const b, c = pcall(function()
		return az[aA]
	end)
	if b then
		return c
	end
	return nil
end

const function az(aA, b)
const c = ay(aA, b)
	if type(c) == "number" and c == c and c ~= math.huge and c ~= -math.huge then
		return c
	end
	return nil
end

const function aA(b, c)
const d = ay(b, c)
	if type(d) == "boolean" then
		return d
	end
	return nil
end

const function b(c, d)
const e = ay(c, d)
	if type(e) == "string" and e ~= "" then
		return e
	end
	return nil
end

const function c(d)
if type(d) == "number" then
		if d == d and d ~= math.huge and d ~= -math.huge and d >= 1 then
			return math.floor(d + 0.5)
		end
		return nil
	end
	if type(d) == "string" then
		const e = ax(d)
		const f = tonumber(e)
		if f and f == f and f >= 1 then
			return math.floor(f + 0.5)
		end
		const g = string.match(e, "%d+")
		if g then
			const i = tonumber(g)
			if i and i >= 1 then
				return math.floor(i + 0.5)
			end
		end
	end
	return nil
end

const function d(e)
const f, g = pcall(function()
		if type(e) ~= "string" then
			return false
		end
		const f = string.lower(e)
		for g, i in am do
			if string.find(f, i, 1, true) then
				return true
			end
		end
		return false
	end)
	return f and g == true
end

const function e(f)
if type(f) ~= "string" then
		return nil
	end
	const g = ax(f)
	if g == "" then
		return nil
	end
	const i, j = pcall(function()
		const i = string.lower(g)
		return string.gsub(i, "[^%a%d]", "")
	end)
	if i and type(j) == "string" then
		if string.find(j, "sunflower", 1, true) or string.find(j, "beam", 1, true) then
			return "Sunflower Field"
		end
		if string.find(j, "rose", 1, true) or string.find(j, "bramble", 1, true) then
			return "Rose Field"
		end
		if string.find(j, "bamboo", 1, true) or string.find(j, "shoot", 1, true) or string.find(j, "minigame", 1, true) then
			return "Bamboo Field"
		end
	end
	return g
end

const function f(g)
if type(g) == "number" then
		if g == g and g ~= math.huge and g ~= -math.huge and g >= 0 then
			return g
		end
		return nil
	end
	if type(g) ~= "string" then
		return nil
	end
	const i, j = pcall(function()
		const i = string.gsub(string.lower(g), "%s", "")
		if i == "" then
			return nil
		end
		const j, k, l = string.match(i, "^(%d+):(%d+):(%d+)$")
		if j then
			return tonumber(j) * 3600 + tonumber(k) * 60 + tonumber(l)
		end
		const m, n = string.match(i, "^(%d+):(%d+)$")
		if m then
			return tonumber(m) * 60 + tonumber(n)
		end
		const o, p = string.match(i, "^([%d%.]+)(%a*)$")
		const q = tonumber(o)
		if not q then
			return nil
		end
		if p == "" or string.sub(p, 1, 1) == "s" then
			return q
		end
		if string.sub(p, 1, 1) == "m" then
			return q * 60
		end
		if string.sub(p, 1, 1) == "h" then
			return q * 3600
		end
		if string.sub(p, 1, 1) == "d" then
			return q * 86400
		end
		return nil
	end)
	if i and type(j) == "number" and j == j and j >= 0 then
		return j
	end
	return nil
end

const function g(i)
const j = string.gsub(i, "%s", "")
	if j == "" then
		return nil
	end
	const k= {}
	for l in string.gmatch(j, "[^,]+") do
		const m, n = string.match(l, "^(%d+):(%d+)$")
		if not m or not n then
			return nil
		end
		table.insert(k, { (tonumber(m) ), (tonumber(n) )})
	end
	if #k == 0 then
		return nil
	end
	local l = math.huge
	local m = math.huge
	for n, o in k do
		l = math.min(l, o[1])
		m = math.min(m, o[2])
	end
	const n= {}
	for o, p in k do
		n[o] = { p[1] - l, p[2] - m }
	end
	table.sort(n, function(o, p)
		if o[1] == p[1] then
			return o[2] < p[2]
		end
		return o[1] < p[1]
	end)
	const o= {}
	for p, q in n do
		o[p] = tostring(q[1]) .. ":" .. tostring(q[2])
	end
	return table.concat(o, ",")
end

const function i(j, k, l)
	if type(l) ~= "string" then
		return
	end
	const m = pcall(function()
		for m in string.gmatch(l, "[^;|/\n]+") do
			const n = ax(m)
			if n ~= "" then
				const o = g(n) or n
				if not k[o] then
					k[o] = true
					table.insert(j, o)
				end
			end
		end
	end)
	return m
end

const function j(k, l, m)
	if type(m) == "string" then
		pcall(i, k, l, m)
		return
	end
	if typeof(m) ~= "Instance" then
		return
	end
	pcall(function()
		const n = m:GetChildren()
		if #n > 0 then
			local o = true
			for p, q in n do
				if not tonumber(q.Name) then
					o = false
					break
				end
			end
			if o then
				table.sort(n, function(p, q)
					return tonumber(p.Name) < tonumber(q.Name)
				end)
			end
			for p, q in n do
				if q:IsA"StringValue"and string.find(q.Value, "%S") then
					i(k, l, q.Value)
				else
					i(k, l, q.Name)
				end
			end
		elseif m:IsA"StringValue"then
			i(k, l, m.Value)
		end
	end)
end

const function k(l)
if type(l) ~= "string" then
		return nil
	end
	const m, n = pcall(function()
		return string.gsub(string.lower(l), "[^%a%d]", "")
	end)
	if not m or n == "" then
		return nil
	end
	if n == "id" or n == "runeid" or n == "rune" or n == "shardid" then
		return "ID"
	end
	if n == "scale" then
		return "Scale"
	end
	if n == "anomaly" or n == "field" or n == "fieldanomaly" or n == "event" or string.find(n, "anomaly", 1, true) then
		return "Anomaly"
	end
	if string.find(n, "minute", 1, true) and (string.find(n, "cooldown", 1, true) or string.find(n, "cd", 1, true)) then
		return "CooldownMinutes"
	end
	if string.find(n, "hour", 1, true) and (string.find(n, "cooldown", 1, true) or string.find(n, "cd", 1, true)) then
		return "CooldownHours"
	end
	if n == "cooldown" or n == "cooldownseconds" or n == "cd" or string.find(n, "cooldown", 1, true) then
		return "Cooldown"
	end
	if string.sub(n, 1, 5) == "shape" or n == "shapepool" or n == "potentialshapes" then
		return "Shapes"
	end
	return nil
end

const function l(m)
if not m or not m:IsA"BasePart"then
		return nil
	end
	const n= {}
	const o= {}
	const p = function(p, q, r)
		const s = k(p)
		if not s then
			return
		end
		if s == "Shapes" then
			table.insert(o, r)
			return
		end
		if n[s] == nil then
			n[s] = q
		end
	end

pcall(function()
		for q, r in m:GetChildren() do
			local s
if r:IsA"ValueBase"then
				s = r.Value
			end
			p(r.Name, s, r)
		end
	end)
	pcall(function()
		for q, r in m:GetAttributes() do
			p(q, r, if type(r) == "string" then r else nil)
		end
	end)

local q = c(n.ID)
	if not q then
		pcall(function()
			q = c(m.Name)
		end)
	end
	if not q then
		return nil
	end

const r = e(n.Anomaly)
	const s= {}
	const t= {}
	for u, v in o do
		j(s, t, v)
	end

local u = f(n.Cooldown)
	if u == nil and n.CooldownHours ~= nil then
		const v = tonumber(n.CooldownHours)
		if v and v == v and v >= 0 then
			u = v * 3600
		end
	end
	if u == nil and n.CooldownMinutes ~= nil then
		const v = tonumber(n.CooldownMinutes)
		if v and v == v and v >= 0 then
			u = v * 60
		end
	end
	if u == nil then
		u = ak
	end

local v= al
	const w = tonumber(n.Scale)
	if w and w == w and w > 0 then
		v = w
	end

const x = ai(m)
	return {
		Instance = m,
		ID = q,
		Position = x,
		Field = r,
		Shapes = if #s > 0 then s else nil,
		Cooldown = u,
		Scale = v,
	}
end

const function m(n, o)
local p
pcall(function()
		for q, r in n:GetAttributes() do
			if type(q) == "string" and string.lower(q) == o then
				p = r
				return
			end
		end
	end)
	return p
end

const function n(o, p)
local q
pcall(function()
		for r, s in o:GetChildren() do
			if s:IsA"ValueBase"then
				const t = string.gsub(string.lower(s.Name), "[^%a%d]", "")
				for u, v in p do
					if t == v then
						q = s.Value
						return
					end
				end
			end
		end
	end)
	return q
end

const function o(p)
if not p or not (p:IsA"Model"or p:IsA"BasePart") then
		return nil
	end
	local q = c(m(p, "id"))
	if not q then
		q = c(m(p, "runeid"))
	end
	if not q then
		q = c(n(p, { "id", "runeid" }))
	end
	if not q then
		pcall(function()
			q = c(p.Name)
		end)
	end
	if not q then
		return nil
	end

local r
const s = m(p, "shape")
	if type(s) == "string" and s ~= "" then
		r = s
	else
		const t = n(p, { "shape" })
		if type(t) == "string" and t ~= "" then
			r = t
		end
	end

local t
const u = tonumber(m(p, "scale") or n(p, { "scale" }))
	if u and u == u and u > 0 then
		t = u
	end

local v = e(m(p, "field")) or e(m(p, "anomaly"))
	if not v then
		v = e(n(p, { "field", "anomaly" }))
	end

local w
local x = m(p, "cooldown")
	if x == nil then
		x = n(p, { "cooldown" })
	end
	if x ~= nil then
		w = f(x)
	end

return {
		Instance = p,
		ID = q,
		Position = ai(p),
		Field = v,
		Shape = r,
		Scale = t,
		Cooldown = w,
	}
end

const function p(q)
return ac.RuneEntry[q]
end

const function q(r, s)
if type(r) ~= "table" then
		return nil
	end
	const t = c(ay(r, "ID")) or s
	if not t then
		return nil
	end
	const u = an[t]
	const v= { ID = t }

const w = ay(r, "CFrame")
	if typeof(w) == "CFrame" then
		v.CFrame = w
	else
		const x = ay(r, "Position")
		if typeof(x) == "Vector3" then
			v.CFrame = CFrame.new(x)
		end
	end

const x = b(r, "Shape")
	if x then
		v.Shape = x
	end

const y = az(r, "Scale")
	if y and y > 0 then
		v.Scale = y
	elseif u then
		v.Scale = u.Scale
	end

const z = aA(r, "Closed")
	v.Closed = z == true
	const A = aA(r, "Busy")
	v.Busy = A == true

const B = az(r, "LastUsed")
	if B then
		v.LastUsed = B
	end

local C = az(r, "Cooldown")
	if C == nil or C < 0 then
		C = if u then u.Cooldown else ak
	end
	v.Cooldown = C

const D = az(r, "SilentSince")
	if D then
		v.SilentSince = D
	end

const E = ay(r, "GlowOwed")
	if E ~= nil then
		v.GlowOwed = E
	end

local F = e(b(r, "Field"))
	if not F and u then
		F = u.Field
	end
	if not F and v.CFrame then
		const G, H = pcall(function()
			return v.CFrame.Position
		end)
		if G then
			F = aj(H)
		end
	end
	if F then
		v.Field = F
	end

return v
end

const function r(s, t)
if t and t.CFrame then
		const u, v = pcall(function()
			return t.CFrame.Position
		end)
		if u and typeof(v) == "Vector3" then
			return v
		end
	end
	if s then
		const u = an[s]
		if u and u.Position then
			return u.Position
		end
		const v = ap[s]
		if v and v.Position then
			return v.Position
		end
		const w = ao[s]
		if w then
			const x = ai(w)
			if x then
				return x
			end
		end
	end
	return nil
end

const function s(t, u, v)
if v and type(v.Field) == "string" and v.Field ~= "" then
		return v.Field
	end
	if t then
		const w = an[t]
		if w and w.Field then
			return w.Field
		end
		const x = ap[t]
		if x and x.Field then
			return x.Field
		end
	end
	return aj(u)
end

const function t(u, v)
if v and type(v.Shape) == "string" and v.Shape ~= "" then
		return v.Shape
	end
	if u then
		const w = ap[u]
		if w and w.Shape then
			return w.Shape
		end
	end
	return nil
end

const function u(v, w, x)
const y = x.ID
const z = an[y]
	const A = if w == "Model" then x else ap[y]
	const B = p(y)

local C
if B and B.CFrame then
		const D, E = pcall(function()
			return B.CFrame.Position
		end)
		if D and typeof(E) == "Vector3" then
			C = E
		end
	end
	if not C and w == "Model" and A then
		C = A.Position
	end
	if not C and z then
		C = z.Position
	end
	if not C and A then
		C = A.Position
	end
	if not C then
		C = ai(v)
	end

local D = if B then B.Field else nil
	if not D and z then
		D = z.Field
	end
	if not D and A then
		D = A.Field
	end
	if not D then
		D = aj(C)
	end

local E
if B and type(B.Shape) == "string" then
		E = B.Shape
	elseif A and type(A.Shape) == "string" then
		E = A.Shape
	end

local F= al
	if B and type(B.Scale) == "number" and B.Scale > 0 then
		F = B.Scale
	elseif A and type(A.Scale) == "number" and A.Scale > 0 then
		F = A.Scale
	elseif z and type(z.Scale) == "number" and z.Scale > 0 then
		F = z.Scale
	end

local G= ak
	if B and type(B.Cooldown) == "number" then
		G = B.Cooldown
	elseif z and type(z.Cooldown) == "number" then
		G = z.Cooldown
	elseif A and type(A.Cooldown) == "number" then
		G = A.Cooldown
	end

local H
local I = false
	local J
local K
if B then
		K = B.LastUsed
		if type(K) == "number" then
			H = K + G
		end
		I = B.Closed == true or (H ~= nil and H > ah())
		J = B.Busy == true
	end

local L = "Rune " .. tostring(y)
	pcall(function()
		if type(v.Name) == "string" and v.Name ~= "" then
			L = v.Name
		end
	end)

return {
		Name = L,
		ID = y,
		Position = C,
		Field = D,
		Shapes = if z then z.Shapes else nil,
		Cooldown = G,
		Scale = F,
		Shape = E,
		Sealed = I,
		ReadyAt = H,
		Busy = J,
		LastUsed = K,
		Entry = B,
	}
end

const function v(w, x, y)
	const z, A = pcall(u, w, x, y)
	if z and A then
		pcall(function()
			ac.Rune[w] = A
		end)
	end
end

const function w(x)
	if type(x) ~= "number" then
		return
	end
	const y = an[x]
	if y then
		v(y.Instance, "Declaration", y)
	end
	const z = ao[x]
	if z then
		const A = ap[x]
		if A then
			v(z, "Model", A)
		end
	end
end

const function x(y)
	const z = at[y]
	if z then
		for A, B in z do
			ad.Disconnect(B)
		end
		at[y] = nil
	end
end

const function y(z)
	const A = as[z]
	if A then
		const B = "runes_" .. tostring(A) .. "_"
		for C, D in { "attr", "cadd", "crem", "dadd", "drem" } do
			ad.Disconnect(B .. D)
		end
		x(z)
		as[z] = nil
	end
end

const function z(A, B)
	const C = aq[A]
	aq[A] = nil
	pcall(function()
		ac.Rune[A] = nil
	end)
	if C then
		if C.Kind == "Declaration" then
			const D = an[C.ID]
			if D and D.Instance == A then
				an[C.ID] = nil
			end
		elseif C.Kind == "Model" then
			if ao[C.ID] == A then
				ao[C.ID] = nil
				ap[C.ID] = nil
			end
		end
		y(A)
		if B ~= false then
			w(C.ID)
		end
	else
		y(A)
	end
end

const function A(B)
	const C = aq[B]
	if not C or C.Kind ~= "Declaration" then
		return
	end
	const D, E = pcall(l, B)
	if not D or not E then
		return
	end
	const F = C.ID
	if E.ID ~= F then
		const G = an[F]
		if G and G.Instance == B then
			an[F] = nil
		end
		const H = an[E.ID]
		if H and H.Instance ~= B then
			z(H.Instance, false)
		end
		C.ID = E.ID
	end
	an[E.ID] = E
	if E.ID ~= F then
		w(F)
	end
	w(E.ID)
end

const function B(C)
	const D = aq[C]
	if not D or D.Kind ~= "Model" then
		return
	end
	const E, F = pcall(o, C)
	if not E or not F then
		return
	end
	const G = D.ID
	if F.ID ~= G then
		if ao[G] == C then
			ao[G] = nil
			ap[G] = nil
		end
		const H = ao[F.ID]
		if H and H ~= C then
			z(H, false)
		end
		D.ID = F.ID
	end
	ao[F.ID] = C
	ap[F.ID] = F
	if F.ID ~= G then
		w(G)
	end
	w(F.ID)
end

const function C(D)
	x(D)
	const E= {}
	at[D] = E
	pcall(function()
		for F, G in D:GetDescendants() do
			if G:IsA"ValueBase"then
				av += 1
				const H = "runes_val_" .. tostring(av)
				ad.Add(H, G.Changed:Connect(ag(function()
					pcall(function()
						const I = aq[D]
						if not I then
							return
						end
						if I.Kind == "Declaration" then
							A(D)
						else
							B(D)
						end
					end)
				end)))
				table.insert(E, H)
			end
		end
	end)
end

const function D(E)
	const F = "runes_" .. tostring(aw(E)) .. "_"
	pcall(function()
		ad.Add(F .. "attr", E.AttributeChanged:Connect(ag(function()
			A(E)
		end)))
		ad.Add(F .. "cadd", E.ChildAdded:Connect(ag(function()
			pcall(C, E)
			A(E)
		end)))
		ad.Add(F .. "crem", E.ChildRemoved:Connect(ag(function()
			pcall(C, E)
			A(E)
		end)))
		ad.Add(F .. "dadd", E.DescendantAdded:Connect(ag(function()
			pcall(C, E)
			A(E)
		end)))
		ad.Add(F .. "drem", E.DescendantRemoved:Connect(ag(function()
			pcall(C, E)
			A(E)
		end)))
		C(E)
	end)
end

const function E(F, G)
	pcall(function()
		if G and G:IsA"ValueBase"then
			C(F)
			B(F)
		end
	end)
end

const function F(G)
	const H = "runes_" .. tostring(aw(G)) .. "_"
	pcall(function()
		ad.Add(H .. "attr", G.AttributeChanged:Connect(ag(function()
			B(G)
		end)))
		ad.Add(H .. "cadd", G.ChildAdded:Connect(ag(function(I)
			E(G, I)
		end)))
		ad.Add(H .. "crem", G.ChildRemoved:Connect(ag(function(I)
			E(G, I)
		end)))
		C(G)
	end)
end

const function G(H)
	if aq[H] then
		A(H)
		return
	end
	const I, J = pcall(l, H)
	if not I or not J then
		return
	end
	const K = an[J.ID]
	if K and K.Instance ~= H then
		z(K.Instance, false)
	end
	an[J.ID] = J
	aq[H] = { Kind = "Declaration", ID = J.ID }
	D(H)
	w(J.ID)
end

const function H(I)
	if aq[I] then
		B(I)
		return
	end
	const J, K = pcall(o, I)
	if not J or not K then
		return
	end
	const L = ao[K.ID]
	if L and L ~= I then
		z(L, false)
	end
	ao[K.ID] = I
	ap[K.ID] = K
	aq[I] = { Kind = "Model", ID = K.ID }
	F(I)
	w(K.ID)
end

const function I(J, K)
const L, M = pcall(function()
		return J == K or J:IsDescendantOf(K)
	end)
	if L and M then
		return true
	end
	const N, O = pcall(function()
		return J:IsDescendantOf(game)
	end)
	return N and O == false
end

const function J(K)
	if not ar[K] then
		return
	end
	ar[K] = nil
	const L = as[K]
	if L then
		const M = "runes_" .. tostring(L) .. "_"
		ad.Disconnect(M .. "cadd")
		ad.Disconnect(M .. "crem")
		as[K] = nil
	end
end

const function K(L)
	const M= {}
	const N= {}
	const O= {}
	pcall(function()
		for P in aq do
			if I(P, L) then
				table.insert(M, P)
			end
		end
		for P in ar do
			if P ~= L and I(P, L) then
				table.insert(O, P)
			end
		end
		for P in ac.Rune do
			if not aq[P] and I(P, L) then
				table.insert(N, P)
			end
		end
	end)

for P, Q in O do
		J(Q)
	end
	const P= {}
	for Q, R in M do
		const S = aq[R]
		if S then
			P[S.ID] = true
		end
		z(R, false)
	end
	for Q, R in N do
		pcall(function()
			ac.Rune[R] = nil
		end)
		y(R)
	end
	pcall(function()
		for Q in P do
			w(Q)
		end
	end)
end

local L

const function M(N, O, P)
	const Q = pcall(function()
		if not P or ar[P] then
			return
		end
		if O == "Models" then
			if P:IsA"Model"or P:IsA"BasePart"then
				H(P)
			elseif P:IsA"Folder"and d(P.Name) then
				L(P, "Models")
			end
		else
			if P:IsA"BasePart"then
				G(P)
			elseif (P:IsA"Folder"or P:IsA"Model") and d(P.Name) then
				L(P, "Declarations")
			end
		end
	end)
	return Q
end

L = function(N, O)
	if ar[N] then
		return
	end
	ar[N] = O
	const P = "runes_" .. tostring(aw(N)) .. "_"
	pcall(function()
		ad.Add(P .. "cadd", N.ChildAdded:Connect(ag(function(Q)
			M(N, O, Q)
		end)))
		ad.Add(P .. "crem", N.ChildRemoved:Connect(ag(function(Q)
			pcall(function()
				if ar[Q] then
					J(Q)
				end
				K(Q)
			end)
		end)))
	end)
	pcall(function()
		for Q, R in N:GetChildren() do
			pcall(M, N, O, R)
		end
	end)
end

const function N(O)
	if not ar[O] then
		return
	end
	J(O)
	K(O)
end

const function O(P)
return P == "playerrunes"
		or string.find(P, "player", 1, true) ~= nil
		or string.find(P, "local", 1, true) ~= nil
		or string.find(P, "model", 1, true) ~= nil
end

const function P(Q)
	const R = pcall(function()
		if not Q or not d(Q.Name) then
			return
		end
		const R = string.lower(Q.Name)
		const S = Q:IsA"Folder"
const T = Q:IsA"Model"
const U = Q:IsA"BasePart"
if U then
			G(Q)
		elseif S then
			L(Q, if O(R) then "Models" else "Declarations")
		elseif T then
			local V = c(m(Q, "id"))
			if not V then
				V = c(Q.Name)
			end
			if V and not O(R) then
				H(Q)
			else
				L(Q, if O(R) then "Models" else "Declarations")
			end
		end
	end)
	return R
end

const function Q(R)
	pcall(function()
		if ar[R] then
			N(R)
		else
			K(R)
		end
	end)
end

const function R(S)
if type(S) ~= "table" then
		if typeof(S) == "Vector3" then
			return S
		elseif typeof(S) == "CFrame" then
			return S.Position
		elseif typeof(S) == "Instance" then
			return ai(S)
		end
		return nil
	end
	const T, U = pcall(function()
		for T, U in { "Position", "Pos", "To", "From", "Target", "Base", "CFrame" } do
			const V = S[U]
			if typeof(V) == "Vector3" then
				return V
			elseif typeof(V) == "CFrame" then
				return V.Position
			elseif typeof(V) == "Instance" then
				const W = ai(V)
				if W then
					return W
				end
			end
		end
		return nil
	end)
	if T and typeof(U) == "Vector3" then
		return U
	end
	return nil
end

const function S(T)
if type(T) ~= "table" then
		return nil
	end
	const U= {}
	const V = pcall(function()
		for V, W in pairs(T) do
			U[V] = W
		end
	end)
	if V then
		return U
	end
	return nil
end

const function T(
	U,
	V,
	W,
	X,
	Y,
	Z,
	_,
	aB,
	aC
)
	const aD = ah()
	pcall(function()
		ac.RuneEvent = {
			Name = U,
			Action = V,
			ID = W,
			Position = X,
			StartedAt = aD,
			EndsAt = aB,
			Shape = Y,
			Field = Z,
			UserId = _,
			Data = aC,
		}
	end)
end

const function aB(aC)
	if type(aC) ~= "table" then
		return
	end
	const aD= {}
	const U= {}
	pcall(function()
		for V, W in ipairs(aC) do
			const X, Y = pcall(q, W, nil)
			if X and Y then
				ac.RuneEntry[Y.ID] = Y
				aD[Y.ID] = true
				U[Y.ID] = true
			end
		end
	end)
	const V= {}
	pcall(function()
		for W in ac.RuneEntry do
			if not aD[W] then
				table.insert(V, W)
			end
		end
	end)
	for W, X in V do
		ac.RuneEntry[X] = nil
		U[X] = true
	end
	for W in U do
		w(W)
	end
end

const function aC(aD, U)
	if type(aD) ~= "table" then
		return
	end
	const V, W = pcall(q, aD, nil)
	if not V or not W then
		return
	end
	ac.RuneEntry[W.ID] = W
	w(W.ID)
	const X = r(W.ID, W)
	const Y = s(W.ID, X, W)
	T(
		"RuneOwnEvent",
		"Reveal",
		W.ID,
		X,
		W.Shape,
		Y,
		nil,
		nil,
		{ Entry = aD, Options = U }
	)
end

const function aD(U, V)
	const W = c(U)
	if not W then
		return
	end
	local X
if type(V) == "string" and V ~= "" then
		X = V
	end
	const Y = ac.RuneEntry[W]
	local Z
if Y then
		Z = Y.Shape
		const _= {}
		pcall(function()
			for aE, aF in pairs(Y) do
				_[aE] = aF
			end
		end)
		_.ID = W
		if X then
			_.Shape = X
		end
		ac.RuneEntry[W] = _
	end
	w(W)
	const aE = ac.RuneEntry[W]
	const aF = r(W, aE)
	T(
		"RuneOwnEvent",
		"Transform",
		W,
		aF,
		X or t(W, aE),
		s(W, aF, aE),
		nil,
		nil,
		{ PreviousShape = Z, Shape = X }
	)
end

const function aE(aF)
	const U = c(aF)
	if not U then
		return
	end
	const V = ac.RuneEntry[U]
	const W = r(U, V)
	T(
		"RuneOwnEvent",
		"Wake",
		U,
		W,
		t(U, V),
		s(U, W, V),
		nil,
		nil,
		nil
	)
end

const function aF(U)
	if type(U) ~= "table" then
		return
	end
	const V = c(ay(U, "ID"))
	const W = az(U, "UserId")
	const X = b(U, "Shape")
	const Y = az(U, "Scale")

if V then
		const Z = ac.RuneEntry[V]
		if Z then
			const _= {}
			pcall(function()
				for aG, aH in pairs(Z) do
					_[aG] = aH
				end
			end)
			if X then
				_.Shape = X
			end
			if Y and Y > 0 then
				_.Scale = Y
			end
			ac.RuneEntry[V] = _
			w(V)
		end
	end

const aG = if V then ac.RuneEntry[V] else nil
	local aH = r(V, aG)
	if not aH then
		aH = R(U)
	end

local Z = s(V, aH, aG)
	if not Z then
		Z = e(b(U, "Field"))
	end
	if not Z then
		const _ = ay(U, "Target")
		if typeof(_) == "Vector3" then
			Z = aj(_)
		else
			const aI = ay(U, "To")
			if typeof(aI) == "Vector3" then
				Z = aj(aI)
			end
		end
	end

const aI = az(U, "EndTime") or az(U, "EndsAt")
	T(
		"RuneActivatedEvent",
		"Activated",
		V,
		aH,
		X or t(V, aG),
		Z,
		W,
		aI,
		S(U)
	)
end

const function aG(...)
	const aH = table.pack(...)
	const aI = pcall(function()
		const aI = aH[1]
		local U
local V
local W
local X
if type(aI) == "string" then
			U = aI
			if U == "Reveal" then
				V = aH[2]
				aC(aH[2], aH[3])
				W = c(ay(V, "ID"))
				X = b(V, "Shape")
			elseif U == "Transform" then
				W = c(aH[2])
				if type(aH[3]) == "string" and aH[3] ~= "" then
					X = aH[3]
				end
				aD(aH[2], aH[3])
			elseif U == "Wake" then
				W = c(aH[2])
				aE(aH[2])
			elseif U == "List" then
				V = aH[2]
				if type(V) == "table" then
					aB(V)
				end
			else
				V = aH[2]
			end
		elseif type(aI) == "table" then
			V = aI
			U = b(aI, "Action")
			W = c(ay(aI, "ID"))
			X = b(aI, "Shape")
		else
			V = aI
		end

if not W and type(V) == "table" then
			W = c(ay(V, "ID"))
		end
		if not X and type(V) == "table" then
			X = b(V, "Shape")
		end
		const Y = if W then ac.RuneEntry[W] else nil
		const Z = r(W, Y)
		const _ = if type(V) == "table" then az(V, "UserId") else nil
		T(
			"RuneEvent",
			U or "Event",
			W,
			Z,
			X or t(W, Y),
			s(W, Z, Y),
			_,
			nil,
			S(V)
		)
	end)
	return aI
end

const function aH(aI, U, V)
	if aI == "List" then
		aB(U)
	elseif aI == "Reveal" then
		aC(U, V)
	elseif aI == "Transform" then
		aD(U, V)
	elseif aI == "Wake" then
		aE(U)
	end
end

const function aI()
	local U = false
	pcall(function()
		const V = af:FindFirstChild"Events"
if not V then
			return
		end
		const W = require(V)
		if type(W) == "table" and type(W.ClientCall) == "function" then
			W.ClientCall("RuneEvent", "List")
			U = true
		end
	end)
	if not U then
		pcall(function()
			const V = af:FindFirstChild"Events"
const W = if V then V:FindFirstChild"RuneEvent"else nil
			if W and W:IsA"RemoteEvent"then
				W:FireServer"List"
elseif W and W:IsA"RemoteFunction"then
				W:InvokeServer"List"
end
		end)
	end
end

const function U()
	pcall(function()
		for V, W in workspace:GetChildren() do
			pcall(P, W)
		end
		ad.Add("runes_ws_add", workspace.ChildAdded:Connect(ag(P)))
		ad.Add("runes_ws_remove", workspace.ChildRemoved:Connect(ag(Q)))
	end)
	pcall(function()
		ae.AttachEvent("RuneOwnEvent", aH)
		ae.AttachEvent("RuneActivatedEvent", aF)
		ae.AttachEvent("RuneEvent", aG)
	end)
	task.delay(1, ag(aI))
end

pcall(U)

return true
end a.bN=function()local ab=a.cache.bN if not ab then ab={c=aa()}a.cache.bN=ab end return ab.c end end do local function aa()
const ab = a.a()
const ac = a.y().Items
const ad = a.e()
const ae = a.bJ()

const af = ab.ReplicatedStorage
const ag = ab.ReplicatedFirst

const ah = ae.Safe
const ai = ae.Now
const aj = ae.GetPosition
const ak = ae.FindFieldAt

const al = {
	"snow",
	"beesmas",
	"xmas",
	"christmas",
	"festive",
	"winter",
	"gift",
	"wreath",
	"stocking",
	"gingerbread",
	"ornament",
	"flake",
	"present",
	"feast",
	"samovar",
	"candles",
}

const am= {
	["Beesmas Decoration"] = true,
	["Beesmas Decorations"] = true,
	["Beesmas Lights"] = true,
	["Beesmas Lights Switch"] = true,
	["Beesmas Feast"] = true,
	["Beesmas Tree"] = true,
	["Xmas Tree"] = true,
	["Honeyday Candles"] = true,
	["Honey Wreath"] = true,
	["Honey Bee Wreath"] = true,
	["Onett's Lid Art"] = true,
	["Gummy Beacon"] = true,
	["Galentines Shrine"] = true,
	["Naughty List"] = true,
Samovar=true,
	["Robo Party Cake"] = true,
	["Gift Boxes 2025"] = true,
	["Gift Boxes 2026"] = true,
	["Snow Machine"] = true,
Snowbear=true,
	["Gingerbread House"] = true,
Stockings=true,
	["Festive Nymphs"] = true,
Snowflakes=true,
	["Falling Snowflakes"] = true,
}

const an= {
	Toys = true,
	Decorations = true,
	Particles = true,
}

const ao= {
	FallingSnowflake = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	IceCube = true,
	BeesmasLightsFallingStar = true,
}

const ap = {
	"snow",
	"beesmas",
	"xmas",
	"christmas",
	"festive",
	"winter",
	"gift",
	"wreath",
	"ornament",
	"flake",
	"present",
	"stocking",
	"gingerbread",
	"feast",
	"samovar",
	"candles",
}

const aq= {}
const ar= {}
const as= {}
const at= {}
local au = 0

const function av(aw)
local ax = as[aw]
	if not ax then
		au += 1
		ax = au
		as[aw] = ax
	end
	return ax
end

const function aw(ax, ay)
return "seasonal_" .. tostring(av(ax)) .. "_" .. ay
end

const function ax(ay)
	const az = as[ay]
	if not az then
		return
	end
	const aA = "seasonal_" .. tostring(az) .. "_"
	for aB, aC in { "base_add", "base_remove", "t_add", "t_remove", "deadline" } do
		ad.Disconnect(aA .. aC)
	end
	as[ay] = nil
end

const function ay(az)
const aA, aB = pcall(function()
		if type(az) ~= "string" then
			return false
		end
		if am[az] then
			return true
		end
		const aA = string.lower(az)
		for aB, aC in al do
			if string.find(aA, aC, 1, true) then
				return true
			end
		end
		return false
	end)
	return aA and aB == true
end

const function az(aA)
const aB, aC = pcall(function()
		if type(aA) ~= "string" then
			return false
		end
		if ao[aA] then
			return true
		end
		const aB = string.lower(aA)
		for aC, aD in ap do
			if string.find(aB, aD, 1, true) then
				return true
			end
		end
		return false
	end)
	return aB and aC == true
end

const function aA(aB)
const aC, aD = pcall(aj, aB)
	if aC and typeof(aD) == "Vector3" then
		return aD
	end
	return nil
end

const function aB(aC, aD)
const aE, aF = pcall(function()
		return aC:GetAttribute(aD)
	end)
	if aE and type(aF) == "string" and aF ~= "" then
		return aF
	end
	return nil
end

const function aC(aD, aE)
const aF = ak(aE)
	if aF then
		return aF
	end
	return aB(aD, "Field") or aB(aD, "Anomaly")
end

const function aD()
const aE, aF = pcall(function()
		const aE = ag:FindFirstChild"IsBeesmas"
if aE and aE:IsA"ValueBase"then
			return aE.Value == true
		end
		return nil
	end)
	if aE and type(aF) == "boolean" then
		return aF
	end
	return nil
end

const function aE()
	const aF = aD()
	if aF ~= nil then
		ac.IsBeesmas = aF
	else
		ac.IsBeesmas = next(ac.Seasonal) ~= nil
	end
end

const function aF(aG)
const aH, aI = pcall(function()
		if not aG:IsA"NumberValue"then
			return false
		end
		const aH = string.lower(aG.Name)
		if not string.find(aH, "deadline", 1, true) then
			return false
		end
		return string.find(aH, "xmas", 1, true) ~= nil
			or string.find(aH, "beesmas", 1, true) ~= nil
			or string.find(aH, "christmas", 1, true) ~= nil
	end)
	return aH and aI == true
end

const function aG()
local aH
pcall(function()
		for aI, b in af:GetChildren() do
			if aF(b) and b:IsA"NumberValue"then
				const c = b.Value
				if type(c) == "number" and c == c and c > 0 then
					if not aH or c > aH then
						aH = c
					end
				end
			end
		end
	end)
	return aH
end

const function aH()
	const aI = aG()
	ac.BeesmasDeadline = aI
	for b, c in ac.Seasonal do
		if type(c) == "table" then
			pcall(function()
				c.ExpiresAt = aI
			end)
		end
	end
	aE()
end

const function aI(b)
	if not aF(b) then
		return
	end
	at[b] = true
	ad.Add(aw(b, "deadline"), b.Changed:Connect(ah(function()
		aH()
	end)))
end

const function b(c)
	const d, e = pcall(function()
		const d = ac.Seasonal[c] ~= nil
		const e = aA(c)
		const f = c.Name
		const g = c.ClassName
		ac.Seasonal[c] = {
			Name = f,
			ClassName = g,
			Position = e,
			Field = aC(c, e),
			ExpiresAt = ac.BeesmasDeadline,
			Active = true,
		}
		if not d then
			aE()
		end
	end)
	return d and e
end

const function c(d)
	if not ar[d] then
		return
	end
	ar[d] = nil
	ax(d)
end

const function d(e)
	local f = {}
	local g = {}
	pcall(function()
		for i in ac.Seasonal do
			const j, k = pcall(function()
				return i == e or i:IsDescendantOf(e)
			end)
			local l = j and k == true
			if not l then
				const m, n = pcall(function()
					return i:IsDescendantOf(game)
				end)
				if m and n == false then
					l = true
				end
			end
			if l then
				table.insert(f, i)
			end
		end

for i in ar do
			const j, k = pcall(function()
				return i == e or i:IsDescendantOf(e)
			end)
			if j and k == true and i ~= e then
				table.insert(g, i)
			end
		end
	end)

for i, j in f do
		ac.Seasonal[j] = nil
		pcall(function()
			const k, l = pcall(function()
				return ar[j] == true
			end)
			if k and l then
				g[#g + 1] = j
			end
		end)
	end

if ar[e] then
		g[#g + 1] = e
	end

local i = {}
	for j, k in g do
		if not i[k] and ar[k] then
			i[k] = true
			c(k)
		end
	end

aE()
end

const function e(f)
	if ar[f] then
		return
	end
	ar[f] = true
	b(f)

const g = aw(f, "t")
	ad.Add(g .. "_add", f.DescendantAdded:Connect(ah(function(i)
		b(i)
	end)))
	ad.Add(g .. "_remove", f.DescendantRemoved:Connect(ah(function(i)
		d(i)
	end)))

for i, j in f:GetDescendants() do
		pcall(b, j)
	end
end

const function f(g)
	const i, j = pcall(ay, g.Name)
	if not i or not j then
		return
	end
	b(g)
	pcall(function()
		if g:IsA"Folder"or g:IsA"Model"then
			e(g)
		end
	end)
end

const function g(i)
	d(i)
end

const function i(j)
	if aq[j] then
		return
	end
	aq[j] = true

const k = aw(j, "base")
	ad.Add(k .. "_add", j.ChildAdded:Connect(ah(f)))
	ad.Add(k .. "_remove", j.ChildRemoved:Connect(ah(g)))

for l, m in j:GetChildren() do
		pcall(f, m)
	end
end

const function j(k)
	if not aq[k] then
		return
	end
	aq[k] = nil
	d(k)
	ax(k)
end

const function k(l)
	if an[l.Name] and (l:IsA"Folder"or l:IsA"Model") then
		i(l)
		return
	end
	if ay(l.Name) then
		b(l)
		if l:IsA"Folder"or l:IsA"Model"then
			e(l)
		end
	end
end

const function l(m)
	if aq[m] then
		j(m)
		return
	end
	d(m)
end

const function m(n, o, p)
	ac.SeasonalEvent = {
		Name = n,
		Position = o,
		StartedAt = ai(),
		EndsAt = nil,
		Data = p,
	}
end

const function n(o)
if typeof(o) == "Vector3" then
		return o
	end
	if typeof(o) == "CFrame" then
		return o.Position
	end
	if typeof(o) == "Instance" then
		return aA(o)
	end
	if type(o) == "table" then
		for p, q in { "Pos", "Position", "From", "PosStart", "To", "Target" } do
			const r, s = pcall(function()
				return o[q]
			end)
			if r and s ~= nil then
				if typeof(s) == "Vector3" then
					return s
				elseif typeof(s) == "CFrame" then
					return s.Position
				elseif typeof(s) == "Instance" then
					const t = aA(s)
					if t then
						return t
					end
				end
			end
		end
		const p, q = pcall(function()
			return o.CFrame
		end)
		if p and typeof(q) == "CFrame" then
			return q.Position
		end
	end
	return nil
end

const function o(p)
local q
pcall(function()
		for r, s in { "Toys", "Decorations", "Particles" } do
			const t = workspace:FindFirstChild(s)
			if t then
				const u = t:FindFirstChild(p)
				if u then
					q = u
					return
				end
			end
		end
	end)
	return q
end

const function p(q, r)
	const s = pcall(function()
		if type(q) ~= "string" or not az(q) then
			return
		end
		const s = n(r)
		const t= { Name = q }
		if type(r) == "table" then
			t.Payload = r
		elseif r ~= nil then
			t.Value = r
		end
		m(q, s, t)
	end)
	return s
end

const function q(r, s, t, u, v)
	pcall(function()
		const w= {
			From = r,
			DisplayName = s,
			ItemID = t,
			Rewards = u,
			Icon = v,
		}
		m("GiftReceived", nil, w)
	end)
end

const function r(s)
	return function(...)
		const t = table.pack(...)
		pcall(function()
			const u = n(t[1])
			const v= { Count = t.n }
			for w = 1, t.n do
				v["Arg" .. tostring(w)] = t[w]
			end
			if s == "UpdateXmasTree" then
				v.Ornaments = t[1]
			elseif s == "ToyEvent" and type(t[1]) == "string" then
				const w = o(t[1])
				if w then
					const x = aA(w)
					if x then
						v.ToyPosition = x
					end
					m(s, x or u, v)
					return
				end
			end
			m(s, u, v)
		end)
	end
end

const function s()
	ae.AttachEvent("LocalFX", p)
	ae.AttachEvent("GiftReceived", q)
	ae.AttachEvent("UpdateXmasTree", r"UpdateXmasTree")
	ae.AttachEvent("XmasOrnamentComplete", r"XmasOrnamentComplete")
	ae.AttachEvent("ToyEvent", r"ToyEvent")
end

const function t()
	const u = pcall(function()
		for u, v in ag:GetChildren() do
			if v.Name == "IsBeesmas" and v:IsA"ValueBase"then
				ad.Add("seasonal_flag_changed", v.Changed:Connect(ah(function()
					aE()
				end)))
			end
		end
	end)
	if not u then

end
	ad.Add("seasonal_flag_added", ag.ChildAdded:Connect(ah(function(v)
		if v.Name == "IsBeesmas" and v:IsA"ValueBase"then
			ad.Add("seasonal_flag_changed", v.Changed:Connect(ah(function()
				aE()
			end)))
			aE()
		end
	end)))
end

const function u()
	t()
	aE()

pcall(function()
		for v, w in af:GetChildren() do
			aI(w)
		end
	end)
	ad.Add("seasonal_deadlines_added", af.ChildAdded:Connect(ah(function(v)
		if aF(v) then
			aI(v)
			aH()
		end
	end)))
	ad.Add("seasonal_deadlines_removed", af.ChildRemoved:Connect(ah(function(v)
		if at[v] then
			at[v] = nil
			ax(v)
			aH()
		end
	end)))
	aH()

for v, w in workspace:GetChildren() do
		pcall(function()
			if an[w.Name] and (w:IsA"Folder"or w:IsA"Model") then
				i(w)
			elseif ay(w.Name) then
				b(w)
				if w:IsA"Folder"or w:IsA"Model"then
					e(w)
				end
			end
		end)
	end

ad.Add("seasonal_workspace_added", workspace.ChildAdded:Connect(ah(k)))
	ad.Add("seasonal_workspace_removed", workspace.ChildRemoved:Connect(ah(l)))

task.defer(function()
		pcall(s)
	end)
	aE()
end

pcall(u)

return true
end a.bO=function()local ab=a.cache.bO if not ab then ab={c=aa()}a.cache.bO=ab end return ab.c end end do local function aa()
const ab = a.f()
const ac = a.d()
.Events

const ad = a.y()const ae = ad.List
const af = ad.Items

const ag = getconnections(ac.ReceiveAlert.OnClientEvent)[1].Function
local ah

const function ai(aj, ...)
if aj == "The Gummy Bee wants Gumdrops" then
		af.GummyBee = os.clock()

task.spawn(function()
			const ak = ab.Root
			const al = workspace.Toys:FindFirstChild"Gummy Bee Claimer"
const am = if al then al:FindFirstChild"Platform"else nil

if am and am:IsA"BasePart"then
				while (ak.Position - am.Position).Magnitude < 50 do
					task.wait(1)
				end
			end

af.GummyBee = nil
		end)
	end

return ah(aj, ...)
end

if ag then
	ah = hookfunction(ag, newcclosure(ai))
	ae[ag] = true
end
return true
end a.bP=function()local ab=a.cache.bP if not ab then ab={c=aa()}a.cache.bP=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.y()
const ae = ad.List
const af = ad.Items.KillTime

const ag = a.d()
.Events
const ah = getconnections(ag.ServerMonsterEvent.OnClientEvent)[1].Function
local ai
const function aj(ak, ...)
const al = ak.Action

if al == "Kill" then

const am = ak.Spawner
		const an = ak.KillTime

if am and an then
			af[am] = an
		end
	elseif al == "Damage" and ac.hide_main then
		return
	end

return ai(ak, ...)
end

if ah then
	ai = hookfunction(ah, newcclosure(aj))
	ae[ah] = true
end

return true
end a.bQ=function()local ab=a.cache.bQ if not ab then ab={c=aa()}a.cache.bQ=ab end return ab.c end end do local function aa()
const ab = a.f()
.Context
const ac = a.y().List

const ad = a.d()
.CameraTools.DisablePlayerMovement
local ae
const function af()
	ab.Cancelled = true
	return ae()
end

if ad then
	ae = hookfunction(ad, newcclosure(af))
	ac[ad] = true
end
return true
end a.bR=function()local ab=a.cache.bR if not ab then ab={c=aa()}a.cache.bR=ab end return ab.c end end do local function aa()a.b()
const ac = a.g()
const ad = a.h().State
const ae = a.a()
.LocalPlayer

const af = a.f()
const ag = af.Context

const ah = a.i()const ai = ah.FieldNames
const aj = ah.Find

const ak = a.y()
const al = ak.List
const am = ak.Items

const an = ac.EnabledTasks
const ao = ac.CancelTask1
const ap = ac.CancelTask2

const aq = am.Shower
const ar = am.Bubble
const as = am.CogSaw
const at = am.Flame

const au = am.CrabCoconut
const av = am.ComboCoconut
const aw = am.Coconut

const ax = am.Precise
const ay = am.PreciseGroup

const az = am.Field
const aA = workspace.ServerTime
const aB = os.clock

const aC = a.d()
.Events
const aD = getconnections(aC.LocalFX.OnClientEvent)[1].Function
local aE
const aF = {
	AquaWave = true,
	BeamShot = true,
	BubbleBloatCollect = true,
	CCRocket = true,
	CCRocketCrosshairs = true,
	CCRocketCrosshairsOld = true,
	DiamondDrain = true,
	EggShield = true,
	FallingCoal = true,
	FallingSnowflake = true,
	FieldRectPulses = true,
	GoldenRake = true,
	GummyStar = true,
	Gummyball = true,
	HoneyHammer = true,
	InspireStar = true,
	JellyBeanToss = true,
	KickableCoconut = true,
	KickedComboCoconut = true,
	LocalFlames = true,
	MechsquitoShot = true,
	OrbExplode = true,
	PartyPopper = true,
	PetalShuriken = true,
	PluckedPetal = true,
	PopStar = true,
	PorcelainDipperAbility = true,
	PuffshroomSporeThrow = true,
	RectPulse = true,
	RingPulse = true,
	ScorchingStar = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	SpotlightBeam = true,
	StarSaw = true,
	StarShowerGuide = true,
	StickerTokenBeam = true,
	SweepArch = true,
	WaterRipple = true,
}

const function aG(aH)
return ad.hide_particles and not ad.hide_particles_bl[aH]
end

const function aH(aI, b)
if aI == "FallingStar" or aI == "BeesmasLightsFallingStar" then
		const c = b

if c.Target == ae and ad.showers then
			const d = aB()
			aq[c.Pos] = {
				Start = d,
				End = d + 2,
			}

an.showers = true
			ap"showers"
end

if aG"Showers"then
			return
		end
	elseif aI == "PluckedPetal" then
		const c = b

if (ad.petals or ad.blooms or ad.quest_petals) and ai[c.ZoneName] then
			local d = az[c.ZoneName]
d.Petal[c.GoalPos] = aB() + c.Duration

an.petals = true
			ap"petals"
end

if aG"Petals"then
			return
		end
	elseif aI == "Bubble" then
		const c = b
const d = c.Action

if d == "Pop" then
			ar[c.ID] = nil
		elseif
			d == "Spawn"
			and (ad.bubbles or ad.pop_star or ad.face_bubbles or ad.face_gbubbles)
		then
			ar[c.ID] = {
				Position = c.Pos,
				Gold = c.Gold,
			}

an.bubbles = true
			ap"bubbles"
end

if aG"Bubbles"then
			return
		end
	elseif aI == "CogSawProjectile" then
		const c = b

const d = {
			Start = c.Pos1,
			EndPos = c.Pos2,
			End = aB() + (c.EndTime - aA.Value),
		}

as[d] = true
		const e = af.Task1

if af.Status == "farm" and e and e.Name == "rbc" then
			ag.Cancelled2 = true
		end
	elseif aI == "FallingCoconut" then
		const c = b
const d = c.Radius

if c.Target == ae or c.Combo then
			if d == 20 then
				au[c.Pos] = {
					Start = aB(),
					End = aB() + c.FallDuration,
				}

if af.Status == "farm" then
					ag.Cancelled2 = true
				end
			elseif d == 13 and c.Friendly then
				if c.Points and ad.combo then
					av[c.Pos] = {
						End = aB() + c.Dur,
						Points = c.Points,
					}

an.combo = true
					if ad.combo_field then
						an.combococonutfield = true
						ao"combococonutfield"
else
						ap"combo"
end
				elseif ad.coconuts or ad.convert_coconut_stand then
					aw[c.Pos] = {
						Start = aB(),
						End = aB() + c.Dur,
					}

an.coconuts = true
					ap"coconuts"
end
			end
		end

if d ~= 20 and aG(c.Combo and "Combo Coconuts" or "Coconuts") then
			return
		end
	elseif aI == "PrecisionPopUp" then
		const c = b

if c.Player ~= ae or aG"Precise Targets"then
			return
		end
	elseif aI == "LocalTargetPracticeBeam" then
		const c = b
const d = c.Action

if d == "Make" then
			if
				c.Player == ae
				and (
					ad.precise
					or ad.precise_mark
					or ad.convert_precise_stand
					or ad.xflame
				)
			then
				local e = c.Pos
				local f = aj(e)

if f then
					local g = c.ID
					ay[g] = c.FEID

ax[g] = {
						Field = f,
						Position = e,
						End = aB() + 2.5,
						Mark = c.Mark,
					}

an.precise = true
					an.preciseavoid = true
					ap"preciseavoid"
end
			end

if c.Player ~= ae or aG"Precise Targets"then
				return
			end
		elseif d == "Touch" then
			const e = ax[c.ID]
			if e then
				e.Touched = true
			end

if aG"Precise Targets"then
				return
			end
		elseif d == "TurnPurple" and aG"Precise Targets"then
			return
		end
	elseif aI == "LocalFlames" then
		const c = b

if c.PID == ae.UserId and (ad.flames or ad.scorching or ad.face_fires) then
			const d = c.P
			const e = at[d]
			const f = aB() + math.min(c.T, 12)

if not e then
				at[d] = {
					Active = true,
					Position = d,

Dark = c.D,
					End = f,
				}

an.flames = true
				if ad.scorching then
					ap"xflame"
end
				ap"flames"
else
				e.Active = true
				e.Dark = c.D
				e.End = f
			end
		end

if aG"Flames"then
			return
		end
	elseif aI == "PuffshroomSporeThrow" and ad.puffs_enabled then

elseif aI == "MythicMeteor" then

elseif aI == "Triangulate" then

elseif aF[aI] then
		return
	end

return aE(aI, b)
end

if aD then
	aE = hookfunction(aD, newcclosure(aH))
	al[aD] = true
end
return true
end a.bS=function()local ab=a.cache.bS if not ab then ab={c=aa()}a.cache.bS=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.i().Find

const ae = a.y()
const af = ae.List
const ag = ae.Items

const ah = ag.Field
const ai = ag.TokensIdMap

const aj = os.clock
const ak = string.match

const al

= {}

const am= {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const an = a.d()
.Events
const ao = getconnections(an.CollectibleEvent.OnClientEvent)[1].Function
local ap
const function aq(ar, as)
if ar == "Spawn" then
		const at = as
const au, av, aw, ax = at.Dur, at.Pos, at.ID, at.Icon
		const ay = at.Rainbow

if not au or not av or not aw or not ax then
			return ap(ar, at)
		end

const az = ad(av) or "None"
		const aA = ah[az]

if aA then
			local aB
local aC

if ax == "rbxassetid://1472135114" or ax == "rbxassetid://2028574353" then
				const aD = aA.TreatToken
				aD[aw] = av
				aB = aD
			elseif ax == "rbxassetid://1629547638" then
				const aD = aA.TokenLink
				aD[aw] = av
				aB = aD
			else
				const aD = am[ax]
				if aD then
					const aE = aA.BuffToken
					aE[aw] = { Pos = av, Name = aD }
					aB = aE
				else
					local aE = al[ax]
					if aE == nil then
						const aF = ak(ax, "%d+")
						aE = if aF then tonumber(aF) else nil
						al[ax] = aE
					end

if ay then
						const aF = aA.PriorityToken
						const aG = aA.PriorityTokenLoot
						aF[aw] = av
						aG[aw] = av
						aB = aF
						aC = aG

else
						const aF = aA.Token
						aF[aw] = av
						aB = aF
					end
				end
			end

ai[aw] = {
				End = aj() + au,
				Bucket1 = aB,
				Bucket2 = aC,
			}
		end

if not ac.hide_tokens or ac.hide_honey_tokens and ax ~= "rbxassetid://1472135114" then
			return ap(ar, at)
		end
	elseif ar == "Collect" then
		const at = as
const au = at.ID
		const av = ai[au]

if av then
			ai[au] = nil
			av.Bucket1[au] = nil

const aw = av.Bucket2
			if aw then
				aw[au] = nil
			end
		end
	end

if ar ~= "Spawn" then
		return ap(ar, as)
	end
end

if ao then
	ap = hookfunction(ao, newcclosure(aq))
	af[ao] = true
end
return true
end a.bT=function()local ab=a.cache.bT if not ab then ab={c=aa()}a.cache.bT=ab end return ab.c end end do local function aa()
const ab = a.y().Items
const ac = a.e()
const ad = a.L()

const ae = a.a()
const af = ae.LocalPlayer

const ag = {
	ab.Shower,
	ab.CrabCoconut,
	ab.ComboCoconut,
	ab.Coconut,

}

ac.Add("antiafk", af.Idled:Connect(function()
	ae.VirtualUser:ClickButton2(Vector2.new())
end))

ad.Add("items", function()
	const ah = os.clock
	const ai = task.wait
	const aj = math.min
	const ak = math.clamp

const al = ab.DupedIdMap
	const am = ab.TokensIdMap
	const an = ab.Field

const ao = ab.Precise
	const ap = ab.PreciseGroup
	const aq = ab.PreciseCollected

const ar = ab.Flame
	const as = ab.CogSaw

while true do
		const at = ah()
		local au = 1

for av, aw in ar do
			const ax = aw.End - at

if ax <= 0 then
				ar[av] = nil
			elseif ax <= 1 then
				aw.Active = false
				au = aj(au, ax)
			else
				au = aj(au, ax - 1)
			end
		end

for av, aw in am do
			const ax = aw.End - at

if ax <= 0 then
				am[av] = nil
				aw.Bucket1[av] = nil

const ay = aw.Bucket2
				if ay then
					ay[av] = nil
				end
			else
				au = aj(au, ax)
			end
		end

for av, aw in ao do
			const ax = aw.End - at

if ax <= 0 then
				ao[av] = nil
				ap[av] = nil
				aq[av] = nil
			else
				au = aj(au, ax)
			end
		end

for av, aw in al do
			const ax = aw.End - at

if ax <= 0 then
				al[av] = nil
				aw.Bucket[av] = nil
			else
				au = aj(au, ax)
			end
		end

for av, aw in ag do
			for ax, ay in aw do
				const az = ay.End - at

if az <= 0 then
					aw[ax] = nil
				else
					au = aj(au, az)
				end
			end
		end

for av in as do
			const aw = av.End - at

if aw <= 0 then
				as[av] = nil
			else
				au = aj(au, aw)
			end
		end

for av, aw in an do
			const ax = aw.Petal
			for ay, az in ax do
				const aA = az - at

if aA <= 0 then
					ax[ay] = nil
				else
					au = aj(au, aA)
				end
			end
		end

ai(ak(au, 0.05, 1))
	end
end)
a.bK()
a.bL()
a.bM()
a.bN()
a.bO()
a.bP()
a.bQ()
a.bR()
a.bS()
a.bT()

return true
end a.bU=function()local ab=a.cache.bU if not ab then ab={c=aa()}a.cache.bU=ab end return ab.c end end do local function aa()a.b()

const ac = a.L()
const ad = a.g()

const ae = a.h()
const af = ae.State

const ag = a.f()
const ah = ag.Context

const ai = a.d()
const aj = ai.SecureCall

const ak = ai.LocalCollect
const al = ai.ClickManager

const function am(an)
	ah.Cancelled = true

if type(an) == "boolean" then
		ad.Cancel("sprinklers", an, ag.Task2, "Cancelled2", true)
	end

if an and not ac.Get"autodig"then
		ac.Add("autodig", function()
			while true do
				if ag.StopDig then
					task.wait(0.1)
					continue
				end

aj(ak.Run, al)
				const ao = aj(ak.GetCollectorCooldown, al)
				task.wait(ao)
			end
		end)
	elseif not an then
		ac.Cancel"autodig"
end
end

ae.OnChange("autofarm", am)
am(af.autofarm)

return true
end a.bV=function()local ab=a.cache.bV if not ab then ab={c=aa()}a.cache.bV=ab end return ab.c end end do local function aa()
const ab = a.af()
ab()
return true
end a.bW=function()local ab=a.cache.bW if not ab then ab={c=aa()}a.cache.bW=ab end return ab.c end end do local function aa()a.b()

const ac = a.h().State

const ad = a.f()
const ae = ad.Context

const af = a.g()
const ag = af.EnabledTasks
const ah = af.Queue
const ai = af.Fallback

const aj = a.d()
.IsPlayerFrozen
const ak = a.L()

const al = a.a()
const am = al.LocalPlayer
const an = al.RunService

const ao = 1
const ap= {}

const function aq(ar)	for as, at in ar do
		if ae[at] then
			return true
		end
	end

return false
end

const function ar()
return ad.Active and ac.autofarm and ad.Humanoid.Health > 0
end

const function as(at, au)
ae.Cancelled = nil
	ae.Cancelled2 = nil

if au then
		ad.Task2 = at
		const av = af.Priorities.movetofield

if av and at.Priority > av then
			ad.Status = "farm"
		end
	else
		ad.Task1 = at
		ad.Task2 = nil
	end

const av, aw = pcall(at.FN, ae)
	ad.Status = nil

if au then
		ad.Task2 = nil
		ae.Priority = nil
	end

if av then
		return aw
	end

const ax = os.clock()
	const ay = ap[at.Name]

if not ay or ax - ay >= ao then
		ap[at.Name] = ax

const az = ad.Notify
az(`Task Error: {at.Name}`, tostring(aw), { Type = "error" })
	end

return nil
end

const function at()
for au, av in ai do
		if not ar() or ae.Cancelled then
			return false
		end

if
			ag[av.Name]
			and not (av.SkipConditions and aq(av.SkipConditions))
			and not as(av, true)
		then
			return false
		end
	end
	return true
end

const function au(av)
table.clear(ae)

if av then
		for aw, ax in av do
			ae[aw] = ax
		end
	end

return at()
end

const function av()
	ak.Add("farm", function()
		while an.Heartbeat:Wait() do
			if ad.Humanoid.Health == 0 then
				am.CharacterAdded:Wait()
				task.wait(1)
				continue
			end

if ar() then
				table.clear(ae)

for aw, ax in ah do
					if not ar() then
						break
					end

if
						ag[ax.Name]
						and (ax.Name == "menus" or not aj())
						and not (ax.SkipConditions and aq(ax.SkipConditions))
					then

const ay = as(ax, false)
						if ay == "farm" then at() end
						ad.Task1 = nil

if not ay or ae.Cancelled then
							break
						end
					end
				end
			else
				task.wait(0.05)
			end
		end
	end)
end

return {
	Farm = au,
	Start = av,
}
end a.bX=function()local ab=a.cache.bX if not ab then ab={c=aa()}a.cache.bX=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()

const ad = a.h().State

const ae = a.f()
const af = ae.Context

const ag = a.y().Items
const ah = ag.Sprout

const ai = a.a()
const aj = ai.Lighting
const ak = ai.RunService
const al = ai.LocalPlayer
const am = ai.WaitWhile

const an = a.d()
const ao = an.IsMobReady
const ap = an.Cache

const aq = a.i()
const ar = aq.Find
const as = aq.Set

const at = a.bA()
const au = a.bz().Pathfind

const av = a.bX().Farm
const aw = a.h()

local ax = 0
local ay
local az

const function aA()
	const aB = aw.GetUpdateEvent"sprouts_left"
if aB then
		aB(`Amount Left: {ax}`)
	end
end

aw.OnChange("sprouts_amount", function(aB)
	if type(aB) == "number" and aB >= 0 and aB % 1 == 0 then
		ax = aB
		aA()
	end
end)

const function aB()
	local aC = 0
	for aD in ah do
		aC += 1
	end
	return aC
end

const function aC(aD)
for aE, aF in ah do
		if aF.Field == aD then
			return true
		end
	end
	return false
end

const function aD(aE, aF, aG)
as(aF.Field, true)

while not af.Cancelled and aE.Parent and ak.Heartbeat:Wait() do
		av()
	end

if af.Cancelled then
		return false
	end

ag.SproutLooting = true
	af.Priority = 0

local aH = os.clock()
	local aI, b

const c= {
		Loot = true,
	}

while not af.Cancelled and os.clock() - aH < 20 and ak.Heartbeat:Wait() do
		if ae.Humanoid.Health == 0 then
			af.Cancelled = nil
			al.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

if not aG or ad.sprouts_collect then
			if av(c) then
				aI = os.clock()
			end

if aI and os.clock() - aI > 1.5 then
				break
			end
		end

if b then
			for d, e in ah do
				if e.Field == aF.Field then
					ag.SproutLooting = nil
					ay = d
					az = e

const f = ae.Console
f.Status(nil, "Farming", e.RarityName, "Sprout in", e.Field)
					return aD(d, e, true)
				end
			end
		end

if
			ad.sprouts_plant
			and ad.field == aF.Field
			and ax > 0
			and (aF.Field ~= "Stump Field" or not ao"StumpSnail")
			and (aF.Field ~= "Coconut Field" or not ao"CoconutCrab")
			and (aF.Field ~= "Mountain Top Field" or not ag.Mondo)
			and (not ad.sprouts_plant_day and not ad.sprouts_plant_night or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5) or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5)
			and not aC(aF.Field)
		then
			const d = ap()
			const e = d.PlayerActiveTimes["Magic Bean"]
			const f = d.Eggs.MagicBean

if f and f > 0 and (not e or os.time() - e > 5) then
				ax -= 1
				aA()

an.Event.PlayerActivesCommand{
					Name = "Magic Bean",
				}

const g = ae.Console
g.Log("Planting sprout in", aF.Field)

aH = os.clock()
				aI = nil
				b = true
			end
		end
	end

ag.SproutLooting = nil
	return true
end

const function aE()
const aF = ap()
	const aG = aF.Eggs.MagicBean
	local aH = aB()

if aG and aG > 0 then
		const aI = ae.Console
aI.Status(nil, "Planting sprout in", ad.field)
		as(ad.field)

if ar(ae.Root.Position) ~= ad.field then
			if not at.GummyLeave() then
				return false
			end

if not au(ae.FieldPosition, ad.field) then
				return false
			end
		end

const b = aF.PlayerActiveTimes["Magic Bean"]
		if b and os.time() - b < 5 then
			am(function()
				return not af.Cancelled and aB() <= aH
			end, 5)

if af.Cancelled then
				return false
			end

if aB() > aH then
				return true
			end
		end

ax -= 1
		aA()

an.Event.PlayerActivesCommand{
			Name = "Magic Bean",
		}

am(function()
			return not af.Cancelled and aB() <= aH
		end, 5)

if af.Cancelled then
			return false
		end

if aB() > aH then
			return true
		end
	end

return true
end

ac.Add("sprouts", function(aF)
	if not next(ah) then
		ac.EnabledTasks.sprouts = nil
		return true
	end

if ay and not ay.Parent then
		ay = nil
		az = nil
		ag.SproutCurrentRarity = nil
	end

const aG = ay ~= nil
	if not aG then
		local aH
		local aI, b
		const c = ae.Root.Position

for d, e in ah do
			const f = e.Field
			const g = e.Rarity

if
				(f == ad.field or not ad.sprouts_rarity_bl[e.RarityName])
				and not (
					f ~= ad.field and ad.sprouts_fields_bl[f]
					or f == "Stump Field" and ao"StumpSnail"
or f == "Coconut Field" and ao"CoconutCrab"
or f == "Mountain Top Field" and ag.Mondo
				)
			then
				const i = e.Pos
				const j = i.X - c.X
				const k = i.Z - c.Z
				const l = j * j + k * k

if not aI or not b or g > aI.Rarity or l < b then
					aH = d
					aI = e
					b = l
				end
			end
		end

if aH and aI then
			ay = aH
			az = aI
			ag.SproutCurrentRarity = aI.Rarity
		end
	end

const aH = ay
	const aI = az

if not aH or not aI then
		if
			ad.sprouts_plant
			and ax > 0
			and (ad.field ~= "Stump Field" or not ao"StumpSnail")
			and (ad.field ~= "Coconut Field" or not ao"CoconutCrab")
			and (ad.field ~= "Mountain Top Field" or not ag.Mondo)
			and (
				not ad.sprouts_plant_day and not ad.sprouts_plant_night
				or ad.sprouts_plant_night and (aj.ClockTime >= 19 or aj.ClockTime <= 5)
				or ad.sprouts_plant_day and aj.ClockTime < 19 and aj.ClockTime > 5
			)
		then
			return aE()
		end

return true
	end

if aG then

const b = ae.Console
b.Status(nil, "Farming", aI.RarityName, "Sprout in", aI.Field)
	end

return aD(aH, aI)
end)
return nil
end a.bY=function()local ab=a.cache.bY if not ab then ab={c=aa()}a.cache.bY=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.y().Items
const af = a.d()
.GetBuffInfo

ab.Add("interrupt", function(ag)
	const ah = ac.FarmingField
	const ai = ac.Root

if not ah or (ai.Position - ah.Position).Magnitude > 200 then
		return true
	end

if
		ad.scorching and (ae.Scorching and ae.Scorching >= 26 or af"Scorching Star Aura")
		or ad.pop_star and af"Pop Star Aura"		or ad.gummy_star and af"Gummy Star Aura"
then
		ag.Passive = true
		return true
	end

return true
end)
return nil
end a.bZ=function()local ab=a.cache.bZ if not ab then ab={c=aa()}a.cache.bZ=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.i()
const ae = a.f()

ab.Add("setfield", function()
	const af = ac.field

if af ~= ae.FieldName then
		ad.Set(af, true, true)
	end

const ag = ae.Console
ag.Status(true, `Farming {af}`)
	return "farm"
end)

ab.EnabledTasks.setfield = true
return true
end a.b_=function()local ab=a.cache.b_ if not ab then ab={c=aa()}a.cache.b_=ab end return ab.c end end do local function aa()a.b()
local _=a.h()
.State

const ad = a.f()
const ae = ad.Context

const af = a.d()
const ag = a.bi()
const ah = a.bA()
.Move

const ai = {
	["Gummy Mask"] = ag.GummyBearShop,
Gummyballer=ag.GummyBearShop,
	["Bubble Mask"] = ag.BlueHQ,
	["Tide Popper"] = ag.BlueHQ,
	["Fire Mask"] = ag.RedHQ,
	["Dark Scythe"] = ag.RedHQ,
	["Diamond Mask"] = ag.DiamondMaskShop,
	["Demon Mask"] = ag.LavaShop,
	["Honey Mask"] = ag.MasterRoomShop,
	["Petal Wand"] = ag["Petal Shop"],
}

local aj
const function ak(al, am)
if aj then
		if os.clock() < aj then
			return true
		end

aj = nil
	end

const an = ai[al]
	local ao

if not an then
		return true
	end

const ap = af.Cache()
	const aq = string.find(al, "Mask") ~= nil
	const ar = if aq then ap.Accessories else ap.Collectors

for as, at in ar do
		if at == al then
			ao = true
			break
		end
	end

if not ao then
		return true
	end

if not am then
		const as = ad.Console
as.Status(nil, "Equiping", al)
	end

for as = 1, 4 do
		if ah(ai[al], al) then
			task.wait(0.25)
			break
		end

if ae.Cancelled or ae.Cancelled2 then
			return false
		end

if as == 4 then
			aj = os.clock() + 60
			return true
		end
	end

const as= {
		Type = al,
		Category = if aq then "Accessory" else "Collector",
	}

if af.Event.ItemPackageEvent("Equip", as) then
		task.wait(0.25)
		return true
	else
		const at = ad.Console
at.Error("Failed to equip", al)

aj = os.clock() + 60
		return true
	end
end

return {
	Equip = ak,

}
end a.b0=function()local ab=a.cache.b0 if not ab then ab={c=aa()}a.cache.b0=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.h().State

const ae = a.d()
const af = ae.Cache

const ag = a.bi()
const ah = a.at()
.Run
const ai = a.i().Find
const aj = a.b0().Equip
const ak = a.bA()
.Move

const al = a.f()
const am = al.Context

const an = a.a()
const ao = an.WaitWhile
const ap = an.RunService
const aq = an.LocalPlayer

local ar const function as()	const at = aq.CoreStats.Pollen.Value
	const au = aq.CoreStats.Capacity.Value
	const av = at / au * 100

if ad.convert_wait then
		const aw = ad.convert_honey_at

if not ar and av >= math.min(aw, 95) then
			ar = os.clock()
		elseif av < aw then
			ar = nil
		end
	end

return av
end

const function at()
	al.Humanoid.Health = 0
	aq.CharacterAdded:Wait()
	task.wait(1)
end

const function au(av)
const aw = aq.SpawnPos.Value.Position
	const ax = al.Root

const ay = workspace:GetServerTimeNow()
	const az = av.Whirligig

if (not az or ay - az > 180) and (aw - ax.Position).Magnitude > 9 then
		ae.Event.PlayerActivesCommand{
			Name = "Whirligig",
		}

const function aA()
			if am.Cancelled or am.Cancelled2 then
				return false
			end

const aB = aw.X - ax.Position.X
			const aC = aw.Z - ax.Position.Z
			const aD = aB * aB + aC * aC
			return aD >= 81
		end

if not ao(aA, 4) or am.Cancelled or am.Cancelled2 then
			return false
		end
	end

return true
end

const function av()
if ad.convert_balloon_bag then
		return true
	elseif not ad.convert_balloon_bloat then
		return false
	end

const aw = ae.GetBuffTile"Bubble Bloat"
const ax = if aw then aw.Obj:FindFirstChild"BG"else nil
	const ay = if ax then ax:FindFirstChild"Bar"else nil
	return ay ~= nil and ay:IsA"Frame"and ay.Size.Y.Scale > 0.8
end

const function aw(
	ax,
	ay,
	az,
	aA
)
if
		not (ad.convert_honey and ay >= ad.convert_honey_at)
		or ae.GetBuffInfo"Festive Blessing"
then
		return false
	end

const aB = ad.convert_snowflake
		and ay >= ad.convert_snowflake_at
		and (not ax.Snowflake or az - ax.Snowflake> 3)

const aC = ad.convert_coconut_stand
		and ay >= ad.convert_coconut_stand_at
		and (not ax.Coconut or az - ax.Coconut> 10)

const aD = al.FieldName
	if not (aB or aC) or not aD or ai(aA.Position) ~= aD then
		return false
	end

if aB and not ae.GetBuffInfo"Cool Breeze"then
		ae.Event.PlayerActivesCommand{ Name = "Snowflake" }
return true
	end

if aC then
		ae.Event.PlayerActivesCommand{ Name = "Coconut" }
return true
	end

return false
end

const function ax(ay, az, aA)
if
		ay
		and ad.convert_honey_mask
		and not az:FindFirstChild"Honey Mask"
and not aj"Honey Mask"
then
		return "restart"
	end

if ad.convert_reset then
		at()
	elseif ay and ad.convert_instant and ad.convert_allowed_instants.Whirligig then
		au(aA or af().PlayerActiveTimes)
	end

return "balloon"
end

const function ay(az, aA)
if am.Cancelled or am.Cancelled2 then
		return nil
	end

const aB = as()
	const aC = if az then af().PlayerActiveTimes else nil
	const aD = workspace:GetServerTimeNow()

if aC then
		const aE = aC["Micro-Converter"]
		const aF = aC.Coconut

if aE and aD - aE < 5 or aF and aD - aF < 10 then
			return nil
		end
	end

const aE = al.Character
	const aF = al.Root

if aC and aw(aC, aB, aD, aF) then
		return nil
	end

if
		az
		and (
			ad.pop_star and (ae.GetBuffInfo"Pop Star Aura"or ae.GetBuffInfo"Tidal Surge")
			or ad.scorching and ae.GetBuffInfo"Scorching Star Aura"
or ad.gummy_star and ae.GetBuffInfo"Gummy Star Aura"
or ae.GetBuffInfo"Festive Blessing"
)
	then
		return nil
	end

if aA and aB > 0 then
		return "honey"
	end

const aG = if ad.balloons then af"HiveBalloon"else nil

if aA and aG and av() then
		return "balloon"
	end

if aG then
		const aH = ae.GetBuffInfo"Balloon Blessing"
if not aH or 3600 - (aD - aH) <= ad.convert_balloon_at * 60 then
			return ax(az, aE, aC)
		end
	end

if ad.convert_wait and (not ar or os.clock() - ar < ad.convert_wait_time) then
		return nil
	end

if
		(aG or ad.convert_honey)
		and aB >= ad.convert_honey_at
		and (
			not ad.convert_field
			or ar == 0
			or al.FieldName and ai(aF.Position) == al.FieldName
			or (aF.Position - ag.MasterRoomShop).Magnitude < 20
		)
	then
		if aG and av() then
			return ax(az, aE, aC)
		end

if ad.convert_honey and not ae.GetBuffInfo"Festive Blessing"then
			if ad.convert_reset then
				at()
			end

return "honey"
		end
	end

return nil
end

local az

ac.Add("convert", function(aA, aB)
	if not az then
		az = aq.Honeycomb.Value
	end

if not az or (not aB and not ad.convert_honey and not ad.convert_balloon) then
		return true
	end

const aC = az.Phase
	const aD = az.Platform.Value
	const aE = ay(true, aC.Value ~= "Idle")

if not aE and not aB then
		return true
	elseif aE == "restart" then
		return false
	end

const aF = al.Console
aF.Status(true, "Converting", if aB then "honey for rbc" else aE)

while ay(nil, true) and ap.Heartbeat:Wait() do
		if not ak(aq.SpawnPos.Value.Position, "Hive") then
			return false
		end

if ad.convert_balloon and ad.convert_enzymes and af"HiveBalloon"then
			ah(aA, { Skip = true, Enzymes = true })
		end

if ad.convert_cool_breeze and not ae.GetBuffInfo"Cool Breeze"then
			const aG = af().PlayerActiveTimes
			const aH = workspace:GetServerTimeNow()

if not aG.Snowflake or aH - aG.Snowflake> 3 then
				ae.Event.PlayerActivesCommand{
					Name = "Snowflake",
				}
end
		end

if aD and aC.Value == "Idle" then
			ae.Button("Hives", nil, aq, aD)

ao(function()
				return aC.Value == "Idle"
			end, 2)

if aC.Value == "Idle" then
				aF.Error"Failed to press convert button"
end
		end

if ad.convert_festive_gift then

end

ao(function()
			return not am.Cancelled
		end, 1)
	end

ao(function()
		return not am.Cancelled
	end, 5)

return not am.Cancelled
end, true, { "ComboField", "IgnoreField", "IgnoreConvert" })

ac.EnabledTasks.convert = true
return nil
end a.b1=function()local ab=a.cache.b1 if not ab then ab={c=aa()}a.cache.b1=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.b0().Equip

const ad = a.f()
const ae = a.h().State

ab.Add("mask", function(af)
	const ag = ae.convert_default_mask
	const ah = ad.Character

const ai = not ah:FindFirstChild(ag) and not ac(ag)
	return not ai
end, true, { "ComboField", "IgnoreMask" })
return nil
end a.b2=function()local ab=a.cache.b2 if not ab then ab={c=aa()}a.cache.b2=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.bA()
const ae = a.bz().Pathfind
const af = a.i()

ab.Add("movetofield", function(ag)
	const ah = ac.Root
	const ai = ah.Position

const aj = ac.FieldName
	local ak = ac.FieldPosition

if not aj or not ak then
		return false
	end

if af.Find(ai) == aj then
		return true
	end

if not ad.GummyLeave() then
		return false
	end

if aj == "Coconut Field" then
		ak += Vector3.new(0, 0, -10)
	end

if not ae(ak, aj) then
		return false
	end

return af.Find(ah.Position) == aj
end, true, { "IgnoreField" })

ab.EnabledTasks.movetofield = true
return nil
end a.b3=function()local ab=a.cache.b3 if not ab then ab={c=aa()}a.cache.b3=ab end return ab.c end end do local function aa()a.b()

return function(ac)
const ad = ac.Avoid or {}
	ac.Avoid = ad

ac.IgnoreMask = true
	ac.IgnoreMats = true
	ac.IgnoreConvert = true
	ac.IgnoreSprinklers = true
	ac.IgnoreAvoidMobs = true
	ac.IgnoreStatus = true

return ad
end
end a.b4=function()local ab=a.cache.b4 if not ab then ab={c=aa()}a.cache.b4=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.y().Items

const af = a.at()
.Run
const ag = a.b4()

local ah
ab.Add("avoidmondo", function(ai)
	if ac.FieldName ~= "Mountain Top Field" then
		ah = nil
		return true
	end

const aj = ae.Mondo
	if not aj then
		ab.EnabledTasks.avoidmondo = nil
		ah = nil
		return true
	end

if not ah or not ah.Parent then
		const ak = aj:FindFirstChild"HumanoidRootPart"
ah = if ak and ak:IsA"BasePart"then ak else nil
	end

if not ah then
		return true
	end

const ak = if ad.stingers then ad.stingers_wl["Mondo Chick"] else nil
	const al = if ad.starsaw then ad.starsaw_wl["Mondo Chick"] else nil

if ak or al then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = al,
		})
	end

const am = ag(ai)
	am[ah] = 40

ai.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
end a.b5=function()local ab=a.cache.b5 if not ab then ab={c=aa()}a.cache.b5=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.h().State
const ad = a.y().Items
const ae = a.a()
.LocalPlayer

const af = a.at()
.Run
const ag = a.b4()

local ah
ab.Add("avoidsnail", function(ai)
	const aj = ad.StumpSnail

if not aj then
		ab.EnabledTasks.avoidsnail = nil
		ah = nil
		return true
	end

if ah and not ah.Parent then
		ah = nil
	end

if not ah then
		const ak = aj:FindFirstChild"Target"		const al = aj:FindFirstChild"HumanoidRootPart"

if al and al:IsA"BasePart"and ak and ak:IsA"ObjectValue"then
			const am = ak.Value

if am and am.Name == ae.Name then
				ah = al
			end
		end
	end

if not ah then
		return true
	end

local ak = if ac.stingers then ac.stingers_wl["Stump Snail"] else nil
	local al = if ac.starsaw then ac.starsaw_wl["Stump Snail"] else nil

if ak or al then
		af(ai, {
			Skip = true,
			Stingers = ak,
			StarSaw = al,
		})
	end

const am = ag(ai)
	am[ah] = 25

ai.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
end a.b6=function()local ab=a.cache.b6 if not ab then ab={c=aa()}a.cache.b6=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items
const ae = a.b4()

ab.Add("avoidvicious", function(af)
	const ag = ad.Vicious

if not ag then
		ab.EnabledTasks.avoidvicious = nil
		return true
	end

if ag.Field ~= ac.FieldName then
		return true
	end

const ah = ae(af)
	for ai, aj in ad.Avoid do
		ah[ai] = aj
	end

af.Origin = ag.Root.Position
	af.Range = 30

local ai = workspace.Particles.WTs:FindFirstChild"WaitingThorn"
if ai and ai:IsA"BasePart"then
		af.Loot = true
		af.Origin = ai.Position + Vector3.new(0, 0, 5)
		af.Range = 6
	end

return true
end, true, { "IgnoreField" })
return nil
end a.b7=function()local ab=a.cache.b7 if not ab then ab={c=aa()}a.cache.b7=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.b4()
const af = a.y().Items.Aphid

local ag
local ah

ac.Add("avoidaphid", function(ai)
	if ag and not ag.Parent then
		ag = nil
		ah = nil
	end

if not ag then
		for aj, ak in af do
			if ak.Field == ad.FieldName then
				ag = aj
				ah = ak
				break
			end
		end
	end

const aj = ag
	const ak = ah

if not aj or not ak then
		return true
	end

const al = ae(ai)
	al[ak.Root] = 20

ai.Origin = ak.Root.Position
	ai.Range = 60

return true
end, true, { "IgnoreField" })
return nil
end a.b8=function()local ab=a.cache.b8 if not ab then ab={c=aa()}a.cache.b8=ab end return ab.c end end do local function aa()

return nil
end a.b9=function()local ab=a.cache.b9 if not ab then ab={c=aa()}a.cache.b9=ab end return ab.c end end do local function aa()a.b()

return function(ac, ad, ae)
const af, ag, ah = ad.X, ad.Y, ad.Z
	const ai = ae.X - af
	const aj = ae.Y - ag
	const ak = ae.Z - ah

const al = ai * ai + aj * aj + ak * ak

for am, an in ac do
		const ao = if typeof(am) == "Vector3" then am else am.Position
		const ap = an * an

const aq, ar, as = ao.X - af, ao.Y - ag, ao.Z - ah

const at, au, av = aq - ai, ar - aj, as - ak
		if at * at + au * au + av * av < ap then return true end

const aw = aq * aq + ar * ar + as * as
		if aw <= ap then continue end

const ax = aq * ai + ar * aj + as * ak

if ax > 0 and ax < al then
			const ay = ax / al

const az = aq - ai * ay
			const aA = ar - aj * ay
			const aB = as - ak * ay

if az * az + aA * aA + aB * aB < ap then
				return true
			end
		end
	end

return false
end
end a.ca=function()local ab=a.cache.ca if not ab then ab={c=aa()}a.cache.ca=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.a()
.RunService

return function(
	ae,
	af,
	ag,
	ah,
	ai)
const aj, ak = ac.Root, ac.Humanoid
	local al = aj.Position

const am = os.clock()
	local an = 0

while true do
		if ae.Cancelled or ae.Cancelled2 or not af[ag] then
			return false
		end

const ao = aj.Position
		const ap = ag.X - ao.X
		const aq = ag.Z - ao.Z
		const ar = ap * ap + aq * aq

if ar < ah then
			break
		end

ak:Move(Vector3.new(ap, 0, aq).Unit, false)
		const as = ad.PreRender:Wait()

const at = aj.Position
		const au = at - al

if os.clock() - am > 0.2 and au:Dot(au) < 0.01 then
			an += as
			if an > 0.1 then
				return true
			end
		else
			al = at
			an = 0
		end
	end

while not ae.Cancelled and not ae.Cancelled2 and af[ag] do
		if ai then
			ak:Move(Vector3.zero, false)
			ad.PreRender:Wait()
		else
			ad.Heartbeat:Wait()
		end
	end

return true
end
end a.cb=function()local ab=a.cache.cb if not ab then ab={c=aa()}a.cache.cb=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.y().Items.ComboCoconut

const af = a.P()
const ag = a.ca()

const ah = a.d()
.GetBuffInfo
const ai = a.cb()

ab.Add("combo", function(aj, ak)
	if not next(ae) then
		ab.EnabledTasks.combo = nil
		return true
	end

const al = ac.FieldName
	if not al then return false end

if ad.combo_amount < 100 then
		const am, an = ah"Coconut Combo"
		if am and an and os.time() - am < 10 and an >= ad.combo_amount then
			return true
		end
	end

const am = ac.Humanoid.WalkSpeed
	const an = ac.Root.Position

const ao = os.clock()
	local ap

for aq, ar in ae do
		if af(aq, ar, ae, aq) ~= al then
			continue
		end

if ak then
			print("background combo", aq, ar.End - ao)
			const as = aq.X - an.X
			const at = aq.Z - an.Z
			const au = as * as + at * at

const av = math.sqrt(au) / am
			const aw = ao + av

if ar.End - aw > 1 then
				continue
			end
		end

if aj.Avoid and ag(aj.Avoid, an, aq) then
			continue
		end

ap = aq
		break
	end

if not ap then
		return true
	end

return ai(aj, ae, ap, 64, ak)
end, true, { "Loot", "NoWait" })
return nil
end a.cc=function()local ab=a.cache.cc if not ab then ab={c=aa()}a.cache.cc=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()
const ad = a.h().State
const ae = a._()

const af = a.N()
const ag = a.bA()
.FarmParticle

const ah = a.d()
const ai = ah.Event
const aj = ah.Cache

const ak= {
	["Silver Soakers"] = {
		Vector3.new(-12, 0, -12),
		Vector3.new(12, 0, 12),
	},
	["Golden Gushers"] = {
		Vector3.new(12, 0, -12),
		Vector3.new(-16, 0, -12),
		Vector3.new(0, 0, 12),
	},
	["Diamond Drenchers"] = {
		Vector3.new(-16, 0, 0),
		Vector3.new(16, 0, 0),
		Vector3.new(0, 0, 16),
		Vector3.new(0, 0, -16),
	},
}

ab.Add("sprinklers", function(al)
	const am = ac.FieldName
	const an = ac.FieldPosition

if not am or not an then
		return true
	end

if ac.SprinklersField == am or ae.Field ~= am and ad.follow_sprinkler_only then
		return true
	end

const ao = aj().EquippedSprinkler
	local ap
	if al.OneSprinkler and al.Origin then
		ap = { al.Origin }
	elseif ao == "The Supreme Saturator" or ao == "Basic Sprinkler" then
		ap = { an }
	else

const aq = if ao then ak[ao] else nil
		if not aq then return true end

ap = {}
		for ar, as in aq do
			ap[ar] = an + as
		end
	end

const aq = #ap
	for ar, as in ap do
		if al.Cancelled or al.Cancelled2 or not ag(as, 4) then
			return false
		end

task.wait(0.1)
		if ar > 1 then
			af.Jump()
			task.wait(0.2)
		end

af.WaitUntilLanded(ac.Character, ac.Humanoid)
		if al.Cancelled or al.Cancelled2 then
			return false
		end

ai.PlayerActivesCommand{
			Name = "Sprinkler Builder",
		}

if ar < aq then
			task.wait(0.8)
		end
	end

ac.SprinklersField = am
	return true
end, true, { "ComboField", "Loot", "IgnoreSprinklers" })
return nil
end a.cd=function()local ab=a.cache.cd if not ab then ab={c=aa()}a.cache.cd=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.at()
.Run

ab.Add("materials", ac, true, { "IgnoreMats" })
return nil
end a.ce=function()local ab=a.cache.ce if not ab then ab={c=aa()}a.cache.ce=ab end return ab.c end end do local function aa()return function(ab, ac, ad)
	if ac and ad then
		const ae = ab.X - ac.X
		const af = ab.Z - ac.Z
		const ag = ae * ae + af * af

if ag > ad * ad then
			return false
		end
	end

return true
end
end a.cf=function()local ab=a.cache.cf if not ab then ab={c=aa()}a.cache.cf=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items
const ae = ad.Flame

const af = a.P()
const ag = a.cf()
const ah = a.ca()

const ai = a.h().State
const aj = a.d()
.GetBuffInfo
const ak = a.bA()
.FarmParticle

const al = 15
const am = al * al

ab.Add("xflame", function(an)
	const ao = ac.FieldName
	const ap = ac.FieldPosition
	const aq = ac.FieldSize

if not ao or not ap or not aq then
		return false
	end
local ar, as =aj"Scorching Star Aura"	if not as or ai.scorching_score ~= 0 and as > ai.scorching_score then
		return true
	end

const at, au = aj"Precision"
const av = at and ai.precise and au == 10 and os.time() - at > 40

if av then

if ab.EnabledTasks.precise then
			const aw = ad.Precise
			const ax = ad.PreciseCollected

if not next(aw) then
				ab.EnabledTasks.preciseavoid = nil
				ab.EnabledTasks.precisemaintain = nil
				ab.EnabledTasks.precise = nil
			else
				const ay = ac.Humanoid.WalkSpeed
				const az = ac.Root.Position

local aA
				local aB, aC

for aD, aE in aw do
					if aE.Touched or aE.Field ~= ao or ax[aD] then
						continue
					end

const aF = aE.Position
					const aG = aF.X - az.X
					const aH = aF.Z - az.Z
					const aI = aG * aG + aH * aH

if aE.End - os.clock() - 0.5 < aI / (ay * ay) then
						continue
					end

if aC and aI >= aC or an.Avoid and ah(an.Avoid, az, aF) then
						continue
					end

aA = aD
					aB = aF
					aC = aI
				end

if aB then
					ak(aB, 6, aw, aA, nil, true)
					return false
				end
			end
		end

const aw = ad.Field[ao]
		if not aw then
			return false
		end

const ax = aw.BuffToken
		const ay = ac.Root.Position

local az
		local aA, aB

for aC, aD in ax do
			const aE = aD.Pos
			if aD.Name ~= "Precision" or not an.IgnoreHeight and math.abs(aE.Y - ay.Y) > 6 then
				continue
			end

const aF = aE.X - ay.X
			const aG = aE.Z - ay.Z
			const aH = aF * aF + aG * aG

if aB and aH >= aB or an.Avoid and ah(an.Avoid, ay, aE) then
				continue
			end

az = aC
			aA = aE
			aB = aH
		end

if aA and not ak(aA, 4, ax, az, true) then
			return true
		end
	end

const aw = {}

for ax, ay in ae do

if af(ax, ay, ae, ax) ~= ao
			or not ag(ax, an.Origin, an.Range)
		then
			continue
		end

aw[ax] = true
	end

const ax = ac.Root.Position
	const ay = ax.Y

const az = aq.X * 0.5
	const aA = aq.Z * 0.5

local aB = 0
	local aC, aD

for aE = ap.X - az, ap.X + az, 3 do
		for aF = ap.Z - aA, ap.Z + aA, 3 do
			local aG = 0
			local aH = 0

for aI in aw do
				const b = aI.X - aE
				const c = aI.Z - aF
				const d = b * b + c * c

if d <= am then
					aG += 1
					aH += d
				end
			end

if
				(aG > aB or aD and aG == aB and aG > 0 and aH < aD)
				and not (an.Avoid and ah(an.Avoid, ax, Vector3.new(aE, ay, aF)))
			then
				aD = aH
				aB = aG
				aC = Vector3.new(aE, 0, aF)
			end
		end
	end

return if aC then ak(aC, 5) else true
end, true, { "Loot" })
return nil
end a.cg=function()local ab=a.cache.cg if not ab then ab={c=aa()}a.cache.cg=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items
const ae = ad.Precise

const af = a.h().State
const ag = a.ca()

const ah = a.bA()
.FarmParticle
const ai = a.a()
.WaitWhile

ab.Add("xflamelineup", function(aj)
	const ak = ac.FieldName
	const al = ac.FieldPosition

if not ak or not al then
		return false
	end

const am = ad.XFlame
	const an = ad.Scorching

if
		not am or am < 18
		or not ad.ScorchingActive and (not an or an < af.xflame_tokens)
	then
		return true
	end

const ao = if am >= 22 then 30 else 40
	aj.Range = ao

aj.Origin = al
	aj.XFlame = true

if not ab.EnabledTasks.precise then
		return true
	end

if not next(ae) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

const ap = ac.Humanoid.WalkSpeed
	const aq = ac.Root.Position

local ar
	local as, at

for au, av in ae do
		if av.Field ~= ak then
			continue
		end

const aw = av.Position
		const ax = aw.X - al.X
		const ay = aw.Z - al.Z
		const az = ax * ax + ay * ay

if av.End - os.clock() - 0.5 < az / (ap * ap) then
			continue
		end

if
			at and az >= at
			or az > ao * ao
			or aj.Avoid and ag(aj.Avoid, aq, aw)
		then
			continue
		end

ar = au
		as = aw
		at = az
	end

if not as or not ah(as, 6, ae, ar, nil, true) then
		return true
	end

ai(function()
		return not aj.Cancelled and not aj.Cancelled2 and ar ~= nil and ae[ar] ~= nil
	end, 4)

return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
end a.ch=function()local ab=a.cache.ch if not ab then ab={c=aa()}a.cache.ch=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.d()
.GetBuffInfo

const af = a.y().Items
const ag = af.PreciseCollected
const ah = af.PreciseGroup
const ai = af.Precise

const aj = a.cf()
const ak = a.ca()

const al = a.a()
const am = al.LocalPlayer.CoreStats
const an = am.Capacity
const ao = am.Pollen

ab.Add("preciseavoid", function(ap)
	if not next(ai) then
		ab.EnabledTasks.preciseavoid = nil
		ab.EnabledTasks.precisemaintain = nil
		ab.EnabledTasks.precise = nil
		return false
	end

const aq = ac.FieldName
	if not aq then return false end

const ar = ad.convert_precise_stand
		and ao.Value / an.Value * 100 >= ad.convert_precise_stand_at

if not ad.precise and not ar then
		return true
	end

const as, at = ae"Precision"

local au = if ad.scorching then ae"Scorching Star Aura"else nil

if au then
		local av = 0
		for aw in af.PreciseMark do
			av += 1
		end

if av < 3 then
			au = false
		end
	end

const av = as
		and not au
		and ad.precise_mark
		and at == 10
		and os.time() - as < 30

const aw = ac.Humanoid.WalkSpeed
	const ax = ac.Root.Position

local ay, az
	local aA, aB

for aC, aD in ai do
		if aD.Touched or aD.Field ~= aq or ag[aC] then
			continue
		end

local aE = "Collect"
		if av then
			aE = nil
			local aF = 0
			const aG = ah[aC]

for aH, aI in ah do
				if aG == aI then
					aF += 1
					const b = ai[aH]

if b and not b.Mark and b.Touched then
						aE = "Collect"
					end
				end
			end

if not aE then
				if aF == 3 and aD.Mark then
					aE = "Purple"
				else
					const aH = ap.Avoid or {}
					ap.Avoid = aH

aH[aD.Position] = 8
				end
			end
		end

if aE then
			const aF = aD.Position
			const aG = aF.X - ax.X
			const aH = aF.Z - ax.Z
			const aI = aG * aG + aH * aH

if aD.End - os.clock() - 0.5 < aI / (aw * aw) then
				continue
			end

if
				aB and aI >= aB
				or ap.XFlame and not aj(aF, ap.Origin, ap.Range)
				or ap.Avoid and ak(ap.Avoid, ax, aF)
			then
				continue
			end

ay = aC
			aA = aF
			aB = aI
			az = aE
		end
	end

if ay and az and aA then
		ap.Precise = {
			ID = ay,
			Action = az,
			Pos = aA,
		}
	end

return true
end, true, { "Loot" })
return nil
end a.ci=function()local ab=a.cache.ci if not ab then ab={c=aa()}a.cache.ci=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()
const ad = a.d()
.GetBuffInfo

ab.Add("precisemaintain", function(ae)
	if not ae.Precise then
		return true
	end

const af, ag = ad"Precision"	if af and ag and ag >= 10 and os.time() - af <= 40 then
		return true
	end

for ah, ai in ab.Fallback do
		if ai.Name == "precise" then
			ac.Task2 = ai
			return ai.FN(ae)
		end
	end

return true
end, true, { "Loot" })
return nil
end a.cj=function()local ab=a.cache.cj if not ab then ab={c=aa()}a.cache.cj=ab end return ab.c end end do local function aa()a.b()

const ac = a.f()
const ad = a.cb()
const ae = a.P()
const af = a.cf()
const ag = a.ca()

const function ah(ai, aj)
const ak, al = aj.X - ai.X, aj.Z - ai.Z
	return math.sqrt(ak * ak + al * al)
end

const function ai(aj, ak, al)
return ak < aj.ArriveTime and (not al or aj.EndTime - ak <= 1)
end

const function aj(ak, al, am, an)
return ak > am or (ak == am and al < an)
end

return function(
	ak,
	al,
	am,
	an,
	ao,
	ap,
	aq,
	ar
)
const as = math.sqrt(ao)

while not ak.Cancelled and not ak.Cancelled2 do
		const at = ac.Root.Position
		const au = ac.Humanoid.WalkSpeed

const av = os.clock()
		const aw = ak.Avoid
		const ax= {}

for ay, az in al do
			const aA = math.min(az.Start + an, az.End)
			if aA <= av or (ap and not af(ay, ak.Origin, ak.Range)) then
				continue
			end

if ae(ay, az, al, ay) == am then
				ax[#ax + 1] = { Pos = ay, ArriveTime = aA, EndTime = az.End }
			end
		end

table.sort(ax, function(ay, az)
			return ay.EndTime < az.EndTime
		end)

const ay = #ax
		local az, aA, aB = 0, math.huge, math.huge

const aC = table.create(ay, 1)
		const aD = table.create(ay, 0)
		local aE

for aF = ay, 1, -1 do
			const aG = ax[aF]
			const aH = aG.Pos

local aI = aG.EndTime
			local b = 1

if au > 0 then
				for c = aF + 1, ay do
					const d = ax[c]
					if d.ArriveTime <= aG.EndTime then
						continue
					end

const e = 1 + aC[c]
					const f = aD[c]

if not aj(e, f, b, aI) then
						continue
					end

const g = ah(aH, d.Pos)
					const i = aG.EndTime + g / au

if
						not ai(d, i, aq)
						or aw and ag(aw, aH, d.Pos)
					then
						continue
					end

b = e
					aI = f
				end
			end

aC[aF] = b
			aD[aF] = aI

if aj(az, aA, b, aI) then
				continue
			end

const c = az == b and aA == aI
			const d = ah(at, aH)

const e = if d < as
				then av
				elseif au > 0 then av + (d - as + 0.1) / au
				else math.huge

if
				not ai(aG, e, aq)
				or (c and e >= aB)
				or aw and ag(aw, at, aH)
			then
				continue
			end

aE = aH
			az = b
			aA = aI
			aB = e
		end

if not aE then
			return true
		end

if ar then
			ak.Priority = ar
		end

if not ad(ak, al, aE, ao, aq) then
			return false
		end
	end

return true
end
end a.ck=function()local ab=a.cache.ck if not ab then ab={c=aa()}a.cache.ck=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Shower
const ae = a.ck()

ab.Add("showers", function(af, ag)
	if not next(ad) then
		ab.EnabledTasks.showers = nil
		return true
	end

const ah = ac.FieldName
	if not ah then return false end

return ae(af, ad, ah, 1.75, 25, true, ag)
end, true, { "Loot", "NoWait" })
return nil
end a.cl=function()local ab=a.cache.cl if not ab then ab={c=aa()}a.cache.cl=ab end return ab.c end end do local function aa()a.b()

const ac = 3
const ad = (ac * 2) ^ 2
const ae = 1

const function af(ag, ah, ai)
	ag[ah][ai] = ""
	ag[ai][ah] = ""
end

const function ag(ah, ai)
const aj = if ai > ac then ai - ac else ai
	const ak = math.floor(aj / ac)
	const al = ah - (ak * ac) * 0.5
	return al, ak + 1
end

const function ah(ai, aj)
const ak, al, am = aj.X, aj.Y, aj.Z

for an, ao in ai do
		const ap = ao.X - ak
		const aq = ao.Y - al
		const ar = ao.Z - am

if ap * ap + aq * aq + ar * ar < ao.RadiusSquared then
			return true
		end
	end

return false
end

return function(ai, aj, ak)
	const al, am = ag(ai.X, aj.X)
	const an, ao = ag(ai.Z, aj.Z)
	const ap = math.floor(ai.Y - aj.Y * 0.5 + ae)

const aq= {}
	const ar= {}

const as= {}
	const at= {}

if ak then
		for au, av in ak do
			const aw = if typeof(au) == "Vector3" then au else au.Position

table.insert(at, {
				X = aw.X,
				Y = aw.Y,
				Z = aw.Z,
				RadiusSquared = av * av,
			})
		end
	end

const au = #at > 0
	local av = 1

for aw = 1, am do
		const ax = math.floor(al + ac * (aw - 1))
		const ay= {}

for az = 1, ao do
			const aA = math.floor(an + ac * (az - 1))
			const aB = Vector3.new(ax, ap, aA)

if not au or not ah(at, aB) then
				const aC = av
				av += 1

aq[aC] = aB
				ar[aC] = {}
				ay[az] = aC
			end
		end

as[aw] = ay
	end

for aw = 1, am do
		const ax = as[aw - 1]
		const ay = as[aw]
		const az = as[aw + 1]

for aA = 1, ao do

const aB = ay[aA]
			if not aB then continue end

const aC = ay[aA + 1]
			if aC then
				af(ar, aB, aC)
			end

if az then
				const aD = az[aA]
				if aD then
					af(ar, aB, aD)
				end

const aE = az[aA + 1]
				if aE then
					af(ar, aB, aE)
				end
			end

if ax then
				const aD = ax[aA + 1]
				if aD then
					af(ar, aB, aD)
				end
			end
		end
	end

const aw= {}
	local ax = 0

for ay = 1, am do
		const az = as[ay]
		const aA = ay == 1 or ay == am

for aB = 1, ao do

const aC = az[aB]
			if not aC then continue end

if not next(ar[aC]) then
				aq[aC] = nil
				ar[aC] = nil
			elseif aA or aB == 1 or aB == ao then
				ax += 1
				aw[ax] = aC
			end
		end
	end

for ay = 1, ax - 1 do
		const az = aw[ay]
		const aA = ar[az]
		const aB = aq[az]
		const aC, aD, aE = aB.X, aB.Y, aB.Z

for aF = ay + 1, ax do
			const aG = aw[aF]

if not aA[aG] then
				const aH = aq[aG]
				const aI = aH.X - aC
				const b = aH.Y - aD
				const c = aH.Z - aE

if aI * aI + b * b + c * c < ad then
					af(ar, az, aG)
				end
			end
		end
	end

return aq, ar
end
end a.cm=function()local ab=a.cache.cm if not ab then ab={c=aa()}a.cache.cm=ab end return ab.c end end do local function aa()a.b()

const ac = a.cm()

local ad

const function ae(af, ag, ah, ai)
if af.FieldPosition ~= ag or af.FieldSize ~= ah then
		return false
	end

local aj = 0

if ai then
		for ak, al in ai do
			aj += 1

if
				af.Avoid[ak] ~= al
				or typeof(ak) ~= "Vector3" and af.Positions[ak] ~= ak.Position
			then
				return false
			end
		end
	end

return aj == af.AvoidCount
end

return function(af, ag, ah)
const ai = ad
	if ai and ae(ai, af, ag, ah) then
		return ai
	end

const aj= {}
	local ak = 0

if ah then
		for al in ah do
			ak += 1
			if typeof(al) ~= "Vector3" then
				aj[al] = al.Position
			end
		end
	end

const al, am = ac(af, ag, ah)
	const an = {}

for ao in al do
		table.insert(an, ao)
	end

const ao= {
		FieldPosition = af,
		FieldSize = ag,
		Avoid = if ah then table.clone(ah) else {},
		Positions = aj,
		AvoidCount = ak,
		Waypoints = al,
		Connections = am,
		PointIds = an,
	}

ad = ao
	return ao
end
end a.cn=function()local ab=a.cache.cn if not ab then ab={c=aa()}a.cache.cn=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.bA()
.FarmParticle
const af = a.ca()

const ag = a.y().Items
const ah = ag.Precise
const ai = ag.PreciseCollected

const aj = a.cn()
const ak = a.bz().GetPath
const al = a.d()
.GetBuffInfo

const am = a.a()
const an = am.RunService
const ao = am.WaitWhile

const ap = am.LocalPlayer.CoreStats
const aq = ap.Capacity
const ar = ap.Pollen

ab.Add("precise", function(as)
	const at = as.Precise
	if not at then
		return true
	end

local au = ad.convert_precise_stand
		and ar.Value / aq.Value * 100 >= ad.convert_precise_stand_at

local av = at.ID
	local aw = at.Pos

if at.Action == "Purple" then
		const ax = ac.FieldPosition
		const ay = ac.FieldSize

if not ax or not ay then
			return true
		end

const az = aj(ax, ay, as.Avoid)
		const aA = ak(ac.Root.Position, aw, nil, az.Waypoints, az.Connections)

if as.Cancelled or as.Cancelled2 then
			return false
		elseif not aA then
			const aB = ac.Console			aB.Warn"No path to precise found"
			ai[av] = true
			return false
		else
			for aB, aC in ipairs(aA) do
				if not ae(aC.Position, 4, ah, av) then
					return false
				end
			end

au = ad.convert_precise_stand
				and ar.Value / aq.Value * 100 >= ad.convert_precise_stand_at

ai[av] = true

if au or ad.convert_precise_stand and not al"Scorching Star Aura"then
				as.Priority = ab.Priorities.preciseavoid
				const aB = os.clock() + 4

while not as.Cancelled and not as.Cancelled2 and ah[av] and os.clock() < aB do
					an.Heartbeat:Wait()
				end
			end

return true
		end
	elseif au then

const ax = ac.FieldName
		if not ax then return false end

const ay = ac.Root
		const az = ac.Humanoid.WalkSpeed
		const aA = os.clock() + 4

while aw and os.clock() < aA and an.Heartbeat:Wait() do
			if not ae(aw, 6, ah, av, nil, true) then
				return false
			end

local aB, aC = 0, 0
			local aD, aE, aF

for aG, aH in ah do
				aC += 1

if
					not aH.Touched
					and aH.Field == ax
					and not ai[aG]
					and not (as.Avoid and af(as.Avoid, ay.Position, aH.Position))
				then
					const aI = aH.Position.X - ay.Position.X
					const b = aH.Position.Z - ay.Position.Z
					const c = aI * aI + b * b

if aH.End - os.clock() - 0.5 < c / (az * az) then
						continue
					end

aB += 1
					if not aF or c < aF then
						aE = aH.Position
						aF = c
						aD = aG
					end
				end
			end

if aC > 2 and aB == 0 then
				as.Priority = ab.Priorities.preciseavoid

ao(function()
					return not as.Cancelled and not as.Cancelled2 and av ~= nil and ah[av] ~= nil
				end, 4)

return true
			else
				aw = aE
				av = aD
			end
		end
	elseif not ae(aw, 6, ah, av, nil, true) then
		return true
	end

return true
end, true, { "Loot" })
return nil
end a.co=function()local ab=a.cache.co if not ab then ab={c=aa()}a.cache.co=ab end return ab.c end end do local function aa()
const ab= {
	["Brown Bear Morph"] = "rbxassetid://1472425802",
	["Panda Bear Morph"] = "rbxassetid://1472580249",
	["Polar Bear Morph"] = "rbxassetid://1472532912",
	["Mother Bear Morph"] = "rbxassetid://2032949183",
	["Black Bear Morph"] = "rbxassetid://1472491940",
	["Science Bear Morph"] = "rbxassetid://1489734171",
	["Gummy Bear Morph"] = "rbxassetid://1837410537",
}

return ab
end a.cp=function()local ab=a.cache.cp if not ab then ab={c=aa()}a.cache.cp=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items
const ae = ad.DupedSmiley

const af = a.h()
const ag = a.aA()
const ah = a.cp()
const ai = a.d()
.GetBuffInfo

const aj = a.P()
const ak = a.cf()
const al = a.ca()

const am = a.a()
const an = am.RunService

const ao = {
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

ab.Add("dupedsmiley", function(ap)
	if not next(ae) then
		ab.EnabledTasks.dupedsmiley = nil
		return false
	end

const aq = ac.FieldName
	if not aq then return false end

local ar = true
	if af.State.smiley then
		for as, at in ag do
			const au = at.value

if au == "morph" then
				for av in ah do
					if ai(av) then
						ar = false
						break
					end
				end

if not ar then
					break
				end
			elseif au == "love" and not ai"Baby Love"then
				ar = false
				break
			elseif au == "inspire" or au == "focus" or au == "red" or au == "blue" then
				const av = af.Values[`{au}_min`]
				if type(av) ~= "number" then
					continue
				end
local aw, ax =ai(ao[au])
				if not ax or ax < av then
					ar = false
					break
				end
			elseif au == "duped" then
				local av = 0

for aw, ax in { ad.DupedBear, ad.DupedSmiley, ad.DupedTokens } do
					for ay in pairs(ax) do
						av += 1
					end
				end

if av < af.State.smiley_duped_min then
					ar = false
					break
				end
			elseif au == "marks" then
				local av = 0

for aw, ax in { ad.Mark, ad.PreciseMark } do
					for ay in ax do
						av += 1
					end
				end

if av < af.State.smiley_marks_min then
					ar = false
					break
				end
			end
		end
	end

const as, at = ac.Root, ac.Humanoid
	const au = as.Position

local av
	local aw, ax

for ay, az in ae do
		if not ar and az.End - os.clock() > 6 then
			continue
		end

const aA = az.Position
		if aj(aA, az, ae, ay) ~= aq then
			continue
		end

const aB = aA.X - au.X
		const aC = aA.Z - au.Z
		const aD = aB * aB + aC * aC

if
			ax and aD >= ax
			or ap.XFlame and not ak(aA, ap.Origin, ap.Range)
			or ap.Avoid and al(ap.Avoid, au, aA)
		then
			continue
		end

av = ay
		aw = az
		ax = aD
	end

if not aw then
		return true
	end

const ay = os.clock()
	local az = as.Position
	local aA = 0

while true do
		if ap.Cancelled or ap.Cancelled2 or av and not ae[av] then
			return true
		end

const aB = aw.Position.X - au.X
		const aC = aw.Position.Z - au.Z
		const aD = aB * aB + aC * aC

if aw.ChargeStart or aD < 16 then
			break
		end

at:Move(Vector3.new(aB, 0, aC).Unit, false)
		local aE = an.PreRender:Wait()

if os.clock() - ay > 0.2 and (as.Position - az).Magnitude < 0.1 then
			aA += aE
			if aA > 0.1 then
				return true
			end
		else
			az = as.Position
			aA = 0
		end
	end

while
		not ap.Cancelled
		and not ap.Cancelled2
		and aw.ChargeStart
		and os.clock() - aw.ChargeStart < 1
	do
		an.Heartbeat:Wait()
	end

return true
end, true, { "Loot" })
return nil
end a.cq=function()local ab=a.cache.cq if not ab then ab={c=aa()}a.cache.cq=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items.DupedBear
const ae = a.cp()
const af = a.d()
.GetBuffInfo

const ag = a.P()
const ah = a.cf()
const ai = a.ca()

const aj = a.a()
const ak = aj.RunService

const al = {}
for am, an in ae do
	al[an] = am
end

ab.Add("dupedbear", function(am)
	if not next(ad) then
		ab.EnabledTasks.dupedbear = nil
		return false
	end

const an = ac.FieldName
	if not an then return false end

const ao, ap = ac.Root, ac.Humanoid
	const aq = ao.Position

local ar
	local as, at

for au, av in ad do
		if not av.IconId or av.End - os.clock() > 6 and af(al[av.IconId]) then
			continue
		end

const aw = av.Position
		if ag(aw, av, ad, au) ~= an then
			continue
		end

const ax = aw.X - aq.X
		const ay = aw.Z - aq.Z
		const az = ax * ax + ay * ay

if
			at and az >= at
			or am.XFlame and not ah(aw, am.Origin, am.Range)
			or am.Avoid and ai(am.Avoid, aq, aw)
		then
			continue
		end

ar = au
		as = av
		at = az
	end

if not as then
		return true
	end

const au = os.clock()
	local av = aq
	local aw = 0

while true do
		if am.Cancelled or am.Cancelled2 or ar and not ad[ar] then
			return true
		end

const ax = as.Position.X - aq.X
		const ay = as.Position.Z - aq.Z
		const az = ax * ax + ay * ay

if as.ChargeStart or az < 16 then
			break
		end

ap:Move(Vector3.new(ax, 0, ay).Unit, false)
		const aA = ak.PreRender:Wait()

if os.clock() - au > 0.2 and (ao.Position - av).Magnitude < 0.1 then
			aw += aA
			if aw > 0.1 then
				return true
			end
		else
			av = ao.Position
			aw = 0
		end
	end

while
		not am.Cancelled
		and not am.Cancelled2
		and as.ChargeStart
		and os.clock() - as.ChargeStart < 1
	do
		ak.Heartbeat:Wait()
	end

return true
end, true, { "Loot" })
return nil
end a.cr=function()local ab=a.cache.cr if not ab then ab={c=aa()}a.cache.cr=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Field
const ae = a.bA()
.FarmParticle

const af = a.cf()
const ag = a.ca()

ab.Add("petals", function(ah)
	const ai = ac.FieldName
	const aj = if ai then ad[ai] else nil
	const ak = if aj then aj.Petal else nil

if not ak then
		return false
	end

const al = ac.Root
	const am = al.Position

local an
	local ao, ap

for aq in pairs(ak) do
		const ar = aq.X - am.X
		const as = aq.Z - am.Z
		const at = ar * ar + as * as

if
			ap and at >= ap
			or not af(aq, ah.Origin, ah.Range)
			or ah.Avoid and ag(ah.Avoid, am, aq)
		then
			continue
		end

an = aq
		ao = aq
		ap = at
	end

return if ao and an then ae(ao, 5, ak, an, true) else true
end, true, { "Loot" })
return nil
end a.cs=function()local ab=a.cache.cs if not ab then ab={c=aa()}a.cache.cs=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.y().Items.DupedTokens
const ae = a.h().State

const af = a.P()
const ag = a.cf()
const ah = a.ca()

const ai = a.a()
const aj = ai.RunService

ab.Add("dupedtokens", function(ak)
	if not next(ad) then
		ab.EnabledTasks.dupedtokens = nil
		return true
	end

const al = ac.FieldName
	if not al then return false end

const am, an = ac.Root, ac.Humanoid
	const ao = am.Position

local ap
	local aq, ar

for as, at in ad do
		if not at.IconId or not ae.duped_tokens_wl[at.IconId] then
			ad[as] = nil
			continue
		end

const au = at.Position
		if af(au, at, ad, as) ~= al then
			continue
		end

const av = au.X - ao.X
		const aw = au.Z - ao.Z
		const ax = av * av + aw * aw

if
			ar and ax >= ar
			or ak.XFlame and not ag(au, ak.Origin, ak.Range)
			or ak.Avoid and ah(ak.Avoid, ao, au)
		then
			continue
		end

ap = as
		aq = at
		ar = ax
	end

if not aq then
		return true
	end

const as = os.clock()
	local at = ao
	local au = 0

while true do
		if ak.Cancelled or ak.Cancelled2 or ap and not ad[ap] then
			return true
		end

const av = aq.Position.X - ao.X
		const aw = aq.Position.Z - ao.Z
		const ax = av * av + aw * aw

if aq.ChargeStart or ax < 16 then
			break
		end

an:Move(Vector3.new(av, 0, aw).Unit, false)
		const ay = aj.PreRender:Wait()

if os.clock() - as > 0.2 and (am.Position - at).Magnitude < 0.1 then
			au += ay
			if au > 0.1 then
				return true
			end
		else
			at = am.Position
			au = 0
		end
	end

while
		not ak.Cancelled
		and not ak.Cancelled2
		and aq.ChargeStart
		and os.clock() - aq.ChargeStart < 1
	do
		aj.Heartbeat:Wait()
	end

return true
end, true, { "Loot" })
return nil
end a.ct=function()local ab=a.cache.ct if not ab then ab={c=aa()}a.cache.ct=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.y().Items.Coconut

const af = a.ck()

const ag = a.a()
const ah = ag.LocalPlayer.CoreStats
const ai = ah.Capacity
const aj = ah.Pollen

ab.Add("coconuts", function(ak)
	if not next(ae) then
		ab.EnabledTasks.coconuts = nil
		return false
	end

const al = ac.FieldName
	if not al then return false end

const am = ad.convert_coconut_stand
		and aj.Value / ai.Value * 100 >= ad.convert_coconut_stand_at

if not am and not ad.coconuts then
		return true
	end

return af(
		ak,
		ae,
		al,
		2.5,
		64,
		ak.XFlame == true,
		nil,
		if am then ab.Priorities.preciseavoid else nil
	)
end, true, { "Loot", "NoWait" })
return nil
end a.cu=function()local ab=a.cache.cu if not ab then ab={c=aa()}a.cache.cu=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Field
const ae = a.bA()
.FarmParticle

const af = a.cf()
const ag = a.ca()

ab.Add("tokenlink", function(ah)
	const ai = ac.FieldName
	const aj = if ai then ad[ai] else nil
	const ak = if aj then aj.TokenLink else nil

if not ak then
		return false
	end

const al = ac.Root
	const am = al.Position

local an, ao
	local ap

for aq, ar in ak do
		if not ah.IgnoreHeight and math.abs(ar.Y - am.Y) > 6 then
			continue
		end

const as = ar.X - am.X
		const at = ar.Z - am.Z
		const au = as * as + at * at

if
			ap and au >= ap
			or ah.XFlame and not af(ar, ah.Origin, ah.Range)
			or ah.Avoid and ag(ah.Avoid, am, ar)
		then
			continue
		end

an = aq
		ao = ar
		ap = au
	end

return if ao and an then ae(ao, 4, ak, an, true) else true
end, true, { "IgnorePrio" })

ab.EnabledTasks.tokenlink = true
return nil
end a.cv=function()local ab=a.cache.cv if not ab then ab={c=aa()}a.cache.cv=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.bA()
.FarmParticle
const ae = a.cf()
const af = a.ca()

const ag = a.y().Items.Field
const ah = a.d()
.GetBuffTile

ab.Add("prioritytoken", function(ai, aj)
	const ak = ac.FieldName
	const al = if ak then ag[ak] else nil

if not al then
		return false
	end

const am = ac.Root
	const an = am.Position

local ao
	local ap, aq, ar

const as = al.PriorityTokenLoot
	for at, au in as do
		if not ai.IgnoreHeight and math.abs(au.Y - an.Y) > 6 then
			continue
		end

const av = au.X - an.X
		const aw = au.Z - an.Z
		const ax = av * av + aw * aw

if
			ar and ax >= ar
			or ai.XFlame and not ae(au, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, an, au)
		then
			continue
		end

ao = as
		ap = at
		aq = au
		ar = ax
	end

if not aj then
		const at = al.PriorityToken
		for au, av in at do
			if not ai.IgnoreHeight and math.abs(av.Y - an.Y) > 6 then
				continue
			end

const aw = av.X - an.X
			const ax = av.Z - an.Z
			const ay = aw * aw + ax * ax

if
				ar and ay >= ar
				or ai.XFlame and not ae(av, ai.Origin, ai.Range)
				or ai.Avoid and af(ai.Avoid, an, av)
			then
				continue
			end

ao = at
			ap = au
			aq = av
			ar = ay
		end

const au = al.BuffToken
		local av

for aw, ax in au do
			const ay = ax.Pos
			if not ai.IgnoreHeight and math.abs(ay.Y - an.Y) > 6 then
				continue
			end

const az = ay.X - an.X
			const aA = ay.Z - an.Z
			const aB = az * az + aA * aA

if ar and aB >= ar then
				continue
			end

const aC = ah(ax.Name)
			local aD = if aC then (aC.TimerDur - (os.time() - aC.TimerStart)) else 0
			local aE = if aC then (aD / aC.TimerDur) else 0

if
				aD > 4
				or av and aE >= av
				or not ae(ay, ai.Origin, ai.Range)
				or ai.Avoid and af(ai.Avoid, an, ay)
			then
				continue
			end

av = aE
			ao = au
			ap = aw
			aq = ay
			ar = aB
		end
	end

return if aq and ap then ad(aq, 4, ao, ap, true) else true
end, true, { "IgnorePrio" })

ab.EnabledTasks.prioritytoken = true
return nil
end a.cw=function()local ab=a.cache.cw if not ab then ab={c=aa()}a.cache.cw=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Cloud
const ae = a.P()
const af = a.cf()
const ag = a.ca()

const ah = a.bA()
.FarmParticle
const ai = a.d()
.GetBuffInfo

const function aj()	const ak = os.time()
	const al = ai"Cloud Boost"
	if al and ak - al < 3 then
		return true
	end

const am = ai"Cloud Boost+"	return am ~= nil and ak - am < 3
end

ab.Add("clouds", function(ak)
	if not next(ad) then
		ab.EnabledTasks.clouds = nil
		return true
	end

const al = ac.FieldName
	if not al or aj() then return true end

const am = ac.Root
	const an = am.Position

local ao
	local ap, aq

for ar, as in ad do
		const at = as.Plane.Position

if ae(at, as, ad, ar) ~= al then
			continue
		end

const au = at.X - an.X
		const av = at.Z - an.Z
		const aw = au * au + av * av

if
			aq and aw >= aq
			or not af(at, ak.Origin, ak.Range)
			or ak.Avoid and ag(ak.Avoid, an, at)
		then
			continue
		end

ao = ar
		ap = as.Plane
		aq = aw
	end

return if ap and ao then ah(ap, 8, ad, ao, nil, nil, true, true) else true
end, true, { "Loot" })
return nil
end a.cx=function()local ab=a.cache.cx if not ab then ab={c=aa()}a.cache.cx=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Bloom
const ae = a.h().State

const af = a.d()
.GetBuffInfo
const ag = a.P()
const ah = a.ca()

ab.Add("blooms", function(ai)
	if not next(ad) then
		ab.EnabledTasks.blooms = nil
		return true
	end

const aj = ac.FieldName
	if not aj then return false end

if
		ae.scorching and af"Scorching Star Aura"		or ae.pop_star and af"Pop Star Aura"
or ae.gummy_star and af"Gummy Star Aura"
then
		return true
	end

const ak = ac.Root
	const al = ak.Position
	local am, an

for ao, ap in ad do
		const aq = ap.Position

if ag(aq, ap, ad, ao) ~= aj then
			continue
		end

const ar = aq.X - al.X
		const as = aq.Z - al.Z
		const at = ar * ar + as * as

if an and at >= an or ai.Avoid and ah(ai.Avoid, al, aq) then
			continue
		end

am = aq
		an = at
	end

if am then
		ai.Origin = am
		ai.Range = 25
	end

return true
end, true, { "Avoid", "Loot", "Range", "Origin" })
return nil
end a.cy=function()local ab=a.cache.cy if not ab then ab={c=aa()}a.cache.cy=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.P()
const ae = a.cf()
const af = a.ca()

const ag = a.y().Items.Fuzzbomb
const ah = a.bA()
.FarmParticle

ab.Add("fuzzbombs", function(ai)
	if not next(ag) then
		ab.EnabledTasks.fuzzbombs = nil
		return true
	end

const aj = ac.Root
	const ak = aj.Position

const al = ac.FieldName
	if not al then return false end

local am
	local an, ao

for ap, aq in ag do
		const ar = aq.Plane.Position

if ad(ar, aq, ag, ap) ~= al then
			continue
		end

const as = ar.X - ak.X
		const at = ar.Z - ak.Z
		const au = as * as + at * at

if
			ao and au >= ao
			or not ae(ar, ai.Origin, ai.Range)
			or ai.Avoid and af(ai.Avoid, ak, ar)
		then
			continue
		end

am = ap
		an = aq.Plane
		ao = au
	end

return if an and am then ah(an, 2, ag, am, true, nil, true) else true
end, true, { "Loot" })
return nil
end a.cz=function()local ab=a.cache.cz if not ab then ab={c=aa()}a.cache.cz=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Bubble
const ae = a.h().State

const af = a.bA()
.FarmParticle
const ag = a.d()
.GetBuffInfo

const ah = a.P()
const ai = a.cf()
const aj = a.ca()

ab.Add("bubbles", function(ak)
	if not next(ad) then
		ab.EnabledTasks.bubbles = nil
		return true
	end

const al = ac.FieldName
	if not al then return false end

if
		not ae.bubbles
		and not (ae.pop_star and (ag"Pop Star Aura"or ag"Tidal Surge"))
	then
		return true
	end

const am = ac.Root
	const an = am.Position

local ao
	local ap, aq

for ar, as in ad do
		const at = as.Position

if ah(at, as, ad, ar) ~= al then
			continue
		end

const au = at.X - an.X
		const av = at.Z - an.Z
		const aw = au * au + av * av

if
			aq and aw >= aq
			or not ai(at, ak.Origin, ak.Range)
			or ak.Avoid and aj(ak.Avoid, an, at)
		then
			continue
		end

ao = ar
		ap = at
		aq = aw
	end

return if ap and ao then af(ap, 8.5, ad, ao, true) else true
end, true, { "Loot" })
return nil
end a.cA=function()local ab=a.cache.cA if not ab then ab={c=aa()}a.cache.cA=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Flame
const ae = a.h().State

const af = a.P()
const ag = a.cf()
const ah = a.ca()

const ai = a.d()
.GetBuffInfo
const aj = a.bA()
.FarmParticle

const ak = 15
const al = ak * ak

ab.Add("flames", function(am)
	if not next(ad) then
		ab.EnabledTasks.flames = nil
		return true
	end

const an = ac.FieldName
	const ao = ac.FieldPosition
	const ap = ac.FieldSize

if not an or not ao or not ap then
		return false
	end

const aq = if ae.flames then ai"Flame Heat"else nil
	local ar, as

if ae.scorching then
		ar, as = ai"Scorching Star Aura"	end

if
		(not aq or os.time() - aq <= 4)
		and (not as or ae.scorching_score ~= 0 and as >= ae.scorching_score)
	then
		return true
	end

const at = {}

for au, av in ad do

if af(au, av, ad, au) ~= an
			or not ag(au, am.Origin, am.Range)
		then
			continue
		end

at[au] = true
	end

const au = ac.Root.Position
	const av = au.Y

const aw = ap.X * 0.5
	const ax = ap.Z * 0.5

local ay = 0
	local az, aA

for aB = ao.X - aw, ao.X + aw, 3 do
		for aC = ao.Z - ax, ao.Z + ax, 3 do
			local aD = 0
			local aE = 0

for aF in at do
				const aG = aF.X - aB
				const aH = aF.Z - aC
				const aI = aG * aG + aH * aH

if aI <= al then
					aD += 1
					aE += aI
				end
			end

if aD > ay or aA and aD == ay and aD > 0 and aE < aA then
				aA = aE
				ay = aD
				az = Vector3.new(aB, 0, aC)
			end

if
				(aD > ay or aA and aD == ay and aD > 0 and aE < aA)
				and not (am.Avoid and ah(am.Avoid, au, Vector3.new(aB, av, aC)))
			then
				aA = aE
				ay = aD
				az = Vector3.new(aB, 0, aC)
			end
		end
	end

return if az then aj(az, 5) else true
end, true, { "Loot" })
return nil
end a.cB=function()local ab=a.cache.cB if not ab then ab={c=aa()}a.cache.cB=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.h().State
const ae = a.P()

const af = a.y().Items
const ag = af.Balloon
const ah = af.Mark

const ai = 10
const aj = 0.25

local ak
local al = 0

const function am(an, ao)
local ap = math.huge
	const aq = an.X
	const ar = an.Z

for as, at in ao do
		const au = at.x - aq
		const av = at.z - ar
		const aw = au * au + av * av

if aw < ap then
			ap = aw
		end
	end

return ap
end

const function an(ao, ap, aq)
	const ar = ao.count + 1
	ao.count = ar
	ao.x[ar] = ap.X
	ao.z[ar] = ap.Z
	ao.r[ar] = aq
	ao.counts[ar] = 1
end

const function ao(ap)
const aq = {
		x = {},
		z = {},
		r = {},
		counts = {},
		count = 0,
	}

if ad.balloons then
		for ar, as in ag do
			const at = as.Body.Position
			if ae(at, as, ag, ar) == ap then
				an(aq, at, ai)
			end
		end
	end

if ad.marks then
		for ar, as in ah do
			const at = as.Position
			if ae(at, as, ah, ar) == ap then
				an(aq, at, as.Radius)
			end
		end
	end

return aq
end

const function ap(aq, ar, as)
const at, au, av = aq.x, aq.z, aq.r
	const aw = at[ar]
	const ax = au[ar]
	const ay = av[ar]

const az = {
		{ x = aw, z = ax, radius_sq = ay * ay },
	}

if as <= 1 then
		return az
	end

local aA = 1
	for aB = 1, aq.count do
		if aB == ar then
			continue
		end

const aC = aw - at[aB]
		const aD = ax - au[aB]
		const aE = aC * aC + aD * aD

const aF = av[aB]
		const aG = ay + aF

if aE < aG * aG then
			aA += 1
			az[aA] = { x = at[aB], z = au[aB], radius_sq = aF * aF }
		end
	end

return az
end

const function aq(ar)
const as = ar.count
	if as == 0 then
		return nil
	end

const at = ar.x
	const au = ar.z
	const av = ar.r
	const aw = ar.counts

if as == 1 then
		const ax = av[1]
		return { { x = at[1], z = au[1], radius_sq = ax * ax } }
	end

local ax = 0
	local ay = 1
	local az = 0

for aA = 1, as do
		const aB = at[aA]
		const aC = au[aA]
		const aD = av[aA]
		local aE = aw[aA]

for aF = aA + 1, as do
			const aG = aB - at[aF]
			const aH = aC - au[aF]
			const aI = aG * aG + aH * aH
			const b = aD + av[aF]

if aI < b * b then
				aE += 1
				aw[aF] += 1
			end
		end

aw[aA] = aE

if aE > ax then
			ax = aE
			ay = aA
			az = 1
		elseif aE == ax then
			az += 1
		end
	end

if az == 1 then
		return ap(ar, ay, ax)
	end

const aA = ac.Root.Position
	local aB = math.huge
	local aC

for aD = 1, as do
		if aw[aD] ~= ax then
			continue
		end

const aE = ap(ar, aD, ax)
		const aF = am(aA, aE)

if not aC or aF < aB then
			aB = aF
			aC = aE
		end
	end

return aC
end

const function ar(as)
if not ak then
		return true
	end

const at = as.X
	const au = as.Z

for av, aw in ak do
		const ax = at - aw.x
		const ay = au - aw.z

if ax * ax + ay * ay < aw.radius_sq then
			return true
		end
	end

return false
end

ab.Add("overlap", function()
const as = os.clock()
	if as < al then
		return true
	end

al = as + aj
	const at = ac.FieldName

if not at then
		return false
	end

ak = aq(ao(at))
	return true
end, true, { "Loot" })

return ar
end a.cC=function()local ab=a.cache.cC if not ab then ab={c=aa()}a.cache.cC=ab end return ab.c end end do local function aa()a.b()

const ac = a.g()
const ad = a.f()

const ae = a.y().Items.Field
const af = a.h().State

const ag = a.cC()
const ah = a.cf()

const ai = a.bA()
.FarmParticle
const aj = a.ca()

const function ak(
	al,
	am,
	an,
	ao)
local ap
local aq, ar

if al.Loot2 or not al.Loot and af.honey_tokens then
		const as = am.TreatToken
		for at, au in as do
			if not al.IgnoreHeight and math.abs(au.Y - ao.Y) > 6 then
				continue
			end

const av = au.X - ao.X
			const aw = au.Z - ao.Z
			const ax = av * av + aw * aw

if
				an and ax >= an
				or not ah(au, al.Origin, al.Range)
				or al.Avoid and aj(al.Avoid, ao, au)
			then
				continue
			end

if
				al.Loot
				or al.Avoid
				or not af.balloons and not af.marks
				or ag(au)
			then
				ap = as
				aq = at
				ar = au
				an = ax
			end
		end
	end

const as = am.BuffToken
	for at, au in as do
		const av = au.Pos
		if not al.IgnoreHeight and math.abs(av.Y - ao.Y) > 6 then
			continue
		end

const aw = av.X - ao.X
		const ax = av.Z - ao.Z
		const ay = aw * aw + ax * ax

if
			an and ay >= an
			or not ah(av, al.Origin, al.Range)
			or al.Avoid and aj(al.Avoid, ao, av)
		then
			continue
		end

if al.Loot or al.Avoid or not af.balloons and not af.marks or ag(av) then
			ap = as
			aq = at
			ar = av
			an = ay
		end
	end

const at = am.Token
	for au, av in at do
		if not al.IgnoreHeight and math.abs(av.Y - ao.Y) > 6 then
			continue
		end

const aw = av.X - ao.X
		const ax = av.Z - ao.Z
		const ay = aw * aw + ax * ax

if
			an and ay >= an
			or not ah(av, al.Origin, al.Range)
			or al.Avoid and aj(al.Avoid, ao, av)
		then
			continue
		end

if al.Loot or al.Avoid or not af.balloons and not af.marks or ag(av) then
			ap = at
			aq = au
			ar = av
			an = ay
		end
	end

if al.IgnorePrio then
		for au, av in { am.PriorityToken, am.PriorityTokenLoot, am.TokenLink } do
			for aw, ax in av do
				if not al.IgnoreHeight and math.abs(ax.Y - ao.Y) > 6 then
					continue
				end

const ay = ax.X - ao.X
				const az = ax.Z - ao.Z
				const aA = ay * ay + az * az

if
					an and aA >= an
					or not ah(ax, al.Origin, al.Range)
					or al.Avoid and aj(al.Avoid, ao, ax)
				then
					continue
				end

ap = av
				aq = aw
				ar = ax
				an = aA
			end
		end
	end

return ap, aq, ar, an
end

ac.Add("token", function(al)
	const am = ad.Root
	const an = am.Position

local ao
	local ap, aq, ar

if al.IgnoreField then
		for as, at in ae do
			const au, av, aw, ax = ak(al, at, ar, an)

if aw then
				ao, ap, aq, ar = au, av, aw, ax
			end
		end
	else
		const as = ad.FieldName
		const at = if as then ae[as] else nil

if not at then
			return false
		end

ao, ap, aq, ar = ak(al, at, ar, an)
	end

return if aq and ap then ai(aq, 4, ao, ap, true) else true
end, true)

ac.EnabledTasks.token = true
return nil
end a.cD=function()local ab=a.cache.cD if not ab then ab={c=aa()}a.cache.cD=ab end return ab.c end end do local function aa()
const ab = a.g()
const ac = a.f()

const ad = a.y().Items.Leaves
const ae = a.h().State

const af = a.bA()
.FarmParticle
const ag = a.a()
.RunService

const ah = a.cC()
const ai = a.cf()

const aj = a.P()
const ak = a.ca()

ab.Add("leaves", function(al)
	if not next(ad) then
		ab.EnabledTasks.leaves = nil
		return true
	end

const am = ac.FieldName
	if not am then return false end

const an = ac.Root
	const ao = an.Position

local ap
	local aq, ar

for as, at in ad do
		const au = as.Position

if aj(au, at, ad, as) ~= am then
			continue
		end

const av = au.X - ao.X
		const aw = au.Z - ao.Z
		const ax = av * av + aw * aw

if
			ar and ax >= ar
			or not ai(au, al.Origin, al.Range)
			or al.Avoid and ak(al.Avoid, ao, au)
		then
			continue
		end

if al.Loot or al.Avoid or not ae.balloons and not ae.marks or ah(au) then
			ap = as
			aq = au
			ar = ax
		end
	end

if not aq then
		return true
	end

if not af(aq, 4, ad, ap) then
		return false
	end

while not al.Cancelled and not al.Cancelled2 and ap and ad[ap] do
		ag.Heartbeat:Wait()
	end

return true
end, true, { "Loot" })
return nil
end a.cE=function()local ab=a.cache.cE if not ab then ab={c=aa()}a.cache.cE=ab end return ab.c end end do local function aa()const ab = a.g()
const ac = a.f()

const ad = a.cC()
const ae = a.cf()
const af = a.a()
.WaitWhile

const ag = a.cn()
const ah = a.bz().GetPath
const ai = a.bA()
.FarmParticle

const aj = a.h().State
const ak = 100

ab.Add("flower", function(al)
	const am = ac.FieldName
	const an = ac.FieldPosition
	const ao = ac.FieldSize

if not am or not an or not ao then
		return false
	end

const ap = ac.Root.Position
	const aq, ar = ao.X, ao.Z

if al.Avoid then
		const as = ag(an, ao, al.Avoid)
		const at = as.PointIds
		const au = #at

if au > 0 then
			for av = 1, ak do
				const aw = as.Waypoints[at[math.random(1, au)] ]
				const ax = aw.X - ap.X
				const ay = aw.Z - ap.Z
				const az = ax * ax + ay * ay

if az < 36 or not ae(aw, al.Origin, al.Range) then
					continue
				end

const aA = ah(ap, aw, nil, as.Waypoints, as.Connections)

if al.Cancelled or al.Cancelled2 then
					return false
				end

if not aA then
					continue
				end

for aB, aC in aA do
					if not ai(aC.Position, 4) then
						return false
					end
				end

return true
			end
		end
	else
		const as = if al.Origin then al.Range else nil
		const at = if as then as * as else math.huge

const au = if as then al.Origin or ap else ap
		const av = not al.Loot and (aj.balloons or aj.marks)
		const aw, ax = aq / 2, ar / 2

for ay = 1, ak do
			const az = an.X + math.random(-aw, aw)
			const aA = an.Z + math.random(-ax, ax)

const aB = az - au.X
			const aC = aA - au.Z
			const aD = aB * aB + aC * aC

if aD > 36 and aD < at then
				const aE = Vector3.new(az, 0, aA)
				if not av or ad(aE) then
					return ai(aE, 4)
				end
			end
		end
	end

al.Priority = ab.Priorities.preciseavoid
	af(function()
		return not al.Cancelled and not al.Cancelled2
	end, 0.25)

return true
end, true, { "IgnoreFlower" })

ab.EnabledTasks.flower = true
return nil
end a.cF=function()local ab=a.cache.cF if not ab then ab={c=aa()}a.cache.cF=ab end return ab.c end end do local function aa()a.bV()
a.bW()
a.B()a.bY()
a.bZ()
a._()
a.b_()
a.b1()
a.b2()
a.b3()
a.b5()
a.b6()
a.b7()
a.b8()
a.b9()
a.cc()
a.cd()
a.ce()
a.cg()
a.ch()
a.ci()
a.cj()
a.cl()
a.co()
a.cq()
a.cr()
a.cs()
a.ct()
a.cu()
a.cv()
a.cw()
a.cx()
a.cy()
a.cz()
a.cA()
a.cB()
a.cC()
a.cD()
a.cE()
a.cF()

return true
end a.cG=function()local ab=a.cache.cG if not ab then ab={c=aa()}a.cache.cG=ab end return ab.c end end end

while not game:IsLoaded() do
	task.wait()
end

const aa = a.a()
const ab = aa.LocalPlayer

aa.WaitWhile(function()
	const ac = ab.PlayerGui:FindFirstChild"LoadingScreenGui"
const ad = if ac then ac:FindFirstChild"LoadingMessage"else nil
	return not ad or ad:IsA"GuiObject"and ad.Visible
end, 10)

if _G.loading then return end
_G.loading = true

const ac = a.C()
if not ac() then
	return
end

const ad = a.D()
ad()

const ae = a.aJ()
a.i().Load()

const af = a.aX()
const ag = a.h()
ag.GenerateDefaults(af)
ag.GenerateDefaults(a.aH()
.Schemas)
a.ad()
.LoadPlayerConfig(a.ae()
.LoadConfig)

const ah = a.aY()
const ai = a.bH()(ah)
ai:Load(af)
ae(ai)
a.bG().Start()
_G.loading = nil

const aj = a.bI()
aj()
a.bU()
a.cG()
a.bX().Start()
