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
