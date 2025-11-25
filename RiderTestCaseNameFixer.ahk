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

#HotIf WinActive(WINDOW_NAME)
$Enter::
{
    ; Attempt to commit the change
    Send "{Enter}"
    windowClosed := WinWaitClose(WINDOW_NAME,, 0.1)

    ; If the window was closed, stop!
    if (windowClosed)
    {
        return
    }

    ; Consider if this is even necessary!
    if (0 !== WinActive(WINDOW_NAME))
    {
        ; If the window does not become active, stop immediately
        if (0 == WinWaitActive(WINDOW_NAME,, 1))
        {
            return
        }
    }

    WinActivateWait()

    ; Fix the name
    Send "^a"

    oldClip := A_Clipboard
    A_Clipboard := ""
    Send "^c"
    if (!ClipWait(1))
    {
        ; If we didn't get anything, stop!
        return
    }
    
    text := A_Clipboard
    A_Clipboard := oldClip

    text := Trim(text, " ") ; Remove leading/trailing spaces
    correct := StrReplace(text, " ", "_") ; Replace spaces with underscores

    WinActivateWait()

    Send correct

    ; Commit the updated change
    Send "{Enter}"
}

WinActivateWait()
{
    WinActivate(WINDOW_NAME)
    WinWaitActive(WINDOW_NAME)
}