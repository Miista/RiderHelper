$ahk2exe = "C:\Users\75224\AppData\Local\Programs\AutoHotkey\Compiler\Ahk2Exe.exe"
$baseFile = "C:\Users\75224\AppData\Local\Programs\AutoHotkey\v2\AutoHotkey32.exe"
Start-Process "$ahk2exe" @("/in RiderTestCaseNameFixer.ahk", "/icon science.ico", "/compress 1", "/base $baseFile")