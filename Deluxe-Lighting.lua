-- Cruis'n USA Deluxe | BizHawk 2.11.1 / Mupen64Plus / cxd4
-- Z10 and Z10a, 8 MB. Run once at the version notice, before pressing Start.
-- Only the emulator's temporary ROM domain is written. No disk access,
-- network, recurring callbacks or changes to the installed patcher.
-- To undo, close and reopen the game without the script. Avoid old states.
local function stop(why)
    local msg = "Deluxe lighting: " .. why
    console.log(msg)
    return msg
end
if emu.getsystemid() ~= "N64" or gameinfo.getromhash():upper() ~= "D6FF7879F74955B45A8A063BE76CF44504F16FF5" then
    return stop("Use the original Deluxe Z10 or Z10a output.")
end
local domains = {}
for _, name in pairs(memory.getmemorydomainlist()) do domains[name] = true end
if not domains.ROM or not domains.RDRAM or memory.getmemorydomainsize("ROM") ~= 0x4000000
    or memory.getmemorydomainsize("RDRAM") ~= 0x800000 then
    return stop("Requires Mupen64Plus and 8 MB.")
end
local function read(addr) return memory.read_u32_be(addr, "ROM") end
-- Only the expansion renderer. Pack both colors into aligned existing scratch,
-- reload the pair and write one RGBA word per vertex, including clipped edges.
local changes = {
    {0x365CD64, 0xE96B079B, 0xEAD23800},
    {0x365CD6C, 0xE96B03F5, 0xCAD21800},
    {0x365CE04, 0xE9123A02, 0xE9121204},
    {0x365CE14, 0xEA723802, 0xEA721004}
}
local old, new = 0, 0
for _, v in ipairs(changes) do
    local word = read(v[1])
    if word == v[2] then old = old + 1 elseif word == v[3] then new = new + 1 end
end
if new == #changes then return stop("Already applied to this session.") end
if old ~= #changes then return stop("Unexpected renderer data. No changes made.") end
if memory.read_u32_be(0x147630, "RDRAM") ~= 0x3C0F8004 or memory.read_u32_be(0x776C00, "RDRAM") ~= 0 then
    return stop("Reopen the ROM and run at the version notice before pressing Start.")
end
local function apply(column)
    for _, v in ipairs(changes) do memory.write_u32_be(v[1], v[column], "ROM") end
    for _, v in ipairs(changes) do if read(v[1]) ~= v[column] then return false end end
    return true
end
local ok, result = pcall(apply, 3)
if not ok or not result then
    pcall(apply, 2)
    return stop("Write failed. Close and reopen the ROM.")
end
return stop("Applied. Choose 8 MB and F3DEX3. Keep this session open.")
