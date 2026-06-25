-- loader.luau – this script loads the GUI and re‑queues itself after teleport
local GUI_URL = "https://raw.githubusercontent.com/catxxsupercool/randomaigeneratedrobloxscripts/main/DoDtimetracker.luau"

local function loadGUI()
    pcall(function()
        loadstring(game:HttpGet(GUI_URL))()
    end)
end

loadGUI()

-- Re‑queue this same loader for the next server hop
local q = queue_on_teleport or (syn and syn.queue_on_teleport)
if q then
    q('loadstring(game:HttpGet("https://raw.githubusercontent.com/catxxsupercool/randomaigeneratedrobloxscripts/main/loader.luau"))()')
end
