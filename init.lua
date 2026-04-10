hs.hotkey.bind({"cmd", "shift"}, "1", function()
    hs.keycodes.currentSourceID("com.apple.keylayout.Spanish-ISO")
end)

hs.hotkey.bind({"cmd", "shift"}, "2", function()
    local currentMethod = hs.keycodes.currentMethod()
    if currentMethod == "Hiragana" or currentMethod == "Katakana" or currentMethod == "Zhuyin – Traditional" or currentMethod == "2-Set Korean" then
        hs.keycodes.currentSourceID("com.apple.inputmethod.TCIM.Zhuyin")
        hs.keycodes.currentSourceID("com.apple.keylayout.Spanish-ISO")
    end
    hs.keycodes.currentSourceID("com.apple.keylayout.Thai")
end)

hs.hotkey.bind({"cmd", "shift"}, "3", function()
    hs.keycodes.currentSourceID("com.apple.inputmethod.Kotoeri.RomajiTyping.Japanese")
end)

hs.hotkey.bind({"cmd", "shift", "alt"}, "3", function()
    hs.keycodes.currentSourceID("com.apple.inputmethod.Kotoeri.RomajiTyping.Japanese.Katakana")
end)

hs.hotkey.bind({"cmd", "shift"}, "4", function()
    hs.keycodes.currentSourceID("com.apple.inputmethod.TCIM.Zhuyin")
end)

hs.hotkey.bind({"cmd", "shift"}, "5", function()
    hs.keycodes.currentSourceID("com.apple.inputmethod.Korean.2SetKorean")
end)

hs.hotkey.bind({"cmd", "alt", "ctrl"}, "U", function()
    hs.keycodes.currentSourceID("com.apple.keylayout.ABC")
end)

hs.hotkey.bind({"cmd", "alt", "ctrl"}, "V", function()
    hs.keycodes.currentSourceID("com.apple.inputmethod.TCIM.Zhuyin")
    hs.keycodes.currentSourceID("com.apple.keylayout.Spanish-ISO")
    hs.keycodes.currentSourceID("com.apple.inputmethod.VietnameseIM.VietnameseTelex")
end)

hs.hotkey.bind({"cmd"}, "q", function()
  local app = hs.application.frontmostApplication()
  if app == nil then return end

  -- Leave default behaviour when app switcher is active
  if app:name() == "Dock" then return end

  local allWindows = app:allWindows()
  local visibleWindows = app:visibleWindows()

  if #allWindows == 0 or (#allWindows == 1 and #visibleWindows == 1) then
    -- No windows, or exactly one visible window: quit silently
    app:kill()
  else
    -- Hidden windows exist, or multiple windows: warn
    local button = hs.dialog.blockAlert(
      "ออกจาก " .. app:name() .. "?",
      app:name() .. " มี " .. #allWindows .. " หน้าต่างที่เปิดอยู่ ต้องการออกจากโปรแกรมหรือไม่?",
      "ออก",
      "ยกเลิก"
    )
    if button == "ออก" then
      app:kill()
    end
  end
end)

local finderOpenInVSCode = hs.hotkey.new({"cmd", "alt"}, "O", function()
    local finder = hs.application.find("Finder")
    if not finder then return end

    local script = [[
        tell application "Finder"
            set theItems to selection
            if theItems is {} then
                set thePath to (POSIX path of (insertion location as alias))
            else
                set thePath to POSIX path of (item 1 of theItems as alias)
            end if
        end tell
        return thePath
    ]]

    local ok, result = hs.osascript.applescript(script)
    if ok and result then
        hs.task.new("/usr/bin/open", nil, {"-a", "Visual Studio Code", result}):start()
    end
end)

local appWatcher = hs.application.watcher.new(function(name, event, app)
    if event == hs.application.watcher.activated then
        if name == "Finder" then
            finderOpenInVSCode:enable()
        else
            finderOpenInVSCode:disable()
        end
    end
end)

appWatcher:start()

if hs.application.frontmostApplication():name() == "Finder" then
    finderOpenInVSCode:enable()
end
