; hub.au3
; Mở Chrome với link chat.zalo.me

#include <MsgBoxConstants.au3>

Local $sUrl = "https://chat.zalo.me"
Local $sChrome = ""

; Tìm đường dẫn cài đặt Chrome qua registry
Local $aRegPaths[3] = [ _
        "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe", _
        "HKLM64\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe", _
        "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\chrome.exe"]

For $i = 0 To UBound($aRegPaths) - 1
    Local $sPath = RegRead($aRegPaths[$i], "")
    If $sPath <> "" And FileExists($sPath) Then
        $sChrome = $sPath
        ExitLoop
    EndIf
Next

; Dự phòng: kiểm tra các đường dẫn cài đặt thường gặp
If $sChrome = "" Then
    Local $aFallback[3] = [ _
            @ProgramFilesDir & "\Google\Chrome\Application\chrome.exe", _
            "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe", _
            @LocalAppDataDir & "\Google\Chrome\Application\chrome.exe"]
    For $i = 0 To UBound($aFallback) - 1
        If FileExists($aFallback[$i]) Then
            $sChrome = $aFallback[$i]
            ExitLoop
        EndIf
    Next
EndIf

If $sChrome <> "" Then
    Run('"' & $sChrome & '" ' & $sUrl)
Else
    ; Không tìm thấy Chrome, mở bằng trình duyệt mặc định
    ShellExecute($sUrl)
EndIf
