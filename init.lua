local super = { "ctrl", "alt" }
local hyper = { "ctrl", "alt", "cmd" }


-- APPLICATION HOTKEYS
-- System
hs.hotkey.bind(super, "u", function()
    hs.application.launchOrFocus("Finder.app")
end)

hs.hotkey.bind(super, "t", function()
    hs.application.launchOrFocus("Terminal.app")
end)

hs.hotkey.bind(super, ",", function()
    hs.application.launchOrFocus("System Settings.app")
end)

-- Common
hs.hotkey.bind(super, "i", function()
    hs.application.launchOrFocus("Google Chrome.app")
    hs.timer.doAfter(0.1, function()
        hs.eventtap.keyStroke({"cmd"}, "l")
    end)
end)

hs.hotkey.bind(super, "c", function()
    hs.application.launchOrFocus("Visual Studio Code.app")
end)

-- Work
hs.hotkey.bind(super, "o", function()
    hs.application.launchOrFocus("Microsoft Outlook.app")
end)

hs.hotkey.bind(super, "p", function()
    hs.application.launchOrFocus("Microsoft Teams.app")
end)


-- WINDOWS MANAGER
hs.loadSpoon("MiroWindowsManager")
hs.window.animationDuration = 0.0
spoon.MiroWindowsManager:bindHotkeys({
    up = {super, "k"},
    right = {super, "l"},
    down = {super, "j"},
    left = {super, "h"},
    fullscreen = {super, ";"},
    nextscreen = {super, "n"}
})

hs.hotkey.bind(hyper, "h", function()
    local win = hs.window.focusedWindow()
    if win then win:focusWindowWest() end
end)

hs.hotkey.bind(hyper, "j", function()
    local win = hs.window.focusedWindow()
    if win then win:focusWindowSouth() end
end)

hs.hotkey.bind(hyper, "k", function()
    local win = hs.window.focusedWindow()
    if win then win:focusWindowNorth() end
end)

hs.hotkey.bind(hyper, "l", function()
    local win = hs.window.focusedWindow()
    if win then win:focusWindowEast() end
end)


-- EMOJIS
hs.loadSpoon("Emojis")
spoon.Emojis:bindHotkeys({
    toggle = { super, "e" }
})


-- HELPER FUNCTIONS
function notify(title, text, seconds)
    hs.notify.new({
        title = title,
        informativeText = text or ""
    }):send():withdrawAfter(seconds or 3)
end

function whatsFocused()
    local app = hs.application.frontmostApplication()
    if app then
        notify("Focused App", app:name())
    else
        notify("Focused App", "No app focused")
    end
end


-- HAMMERSPOON
hs.hotkey.bind(hyper, ".", function()
    hs.openConsole()
end)

hs.hotkey.bind(hyper, ",", function()
    hs.execute("open ~/.hammerspoon/init.lua")
end)

hs.loadSpoon("ReloadConfiguration")
spoon.ReloadConfiguration:start()
