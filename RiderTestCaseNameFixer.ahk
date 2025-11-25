#Requires AutoHotkey v2.0

DEBUG := !A_IsCompiled

WINDOW_NAME := "Rename ahk_exe rider64.exe"

#HotIf DEBUG
F5::Reload
#HotIf

; DO IT LIVE INSTEAD
#HotIf WinActive(WINDOW_NAME)
Space::
{
    Send "_"
    return
}
#HotIf