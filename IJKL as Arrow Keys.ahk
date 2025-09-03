

; Type two brackets and then move to the middle of them.
$^!j::
SendInput {LCtrl down}{Left}
SendInput {LCtrl up}
Return

; Type two brackets and then move to the middle of them.
$^!l::
SendInput {LCtrl down}{Right}
SendInput {LCtrl up}
Return


; Type two brackets and then move to the middle of them.
$+!j::
SendInput {LShift down}{Left}
Return

$+!l::
SendInput {LShift down}{Right}
Return

; Type two brackets and then move to the middle of them.
$+^!j::
SendInput {LCtrl down}{LShift down}{Left}
Return

; Type two brackets and then move to the middle of them.
$+^!l::
SendInput {LCtrl down}{LShift down}{Right}
Return

; Type two brackets and then move to the middle of them.
$!j::
SendInput {Left}
Return

; Type two brackets and then move to the middle of them.
$!l::
SendInput {Right}
Return

#HotkeyModifierTimeout 5000

!i::
	SendInput {Up}
Return



Return

; Type two brackets and then move to the middle of them.
$!k::
SendInput {Down}
Return

; Type two brackets and then move to the middle of them.
$!+i::
SendInput {LShift down}{Up}
Return

; Type two brackets and then move to the middle of them.
$!+k::
SendInput {LShift down}{Down}
Return

$!^i::
SendInput {Up}
Return

; Type two brackets and then move to the middle of them.
$!^k::
SendInput {Down}
Return

; Press the Home key.
$!h::
SendInput {Home}
Return

; Press the Home key while holding Shift.
$+!h::
SendInput {Shift down}{Home}
SendInput {Shift up}
Return

; Press the End key.
$!;::
SendInput {End}
Return

; Press the End key while holding Shift.
$+!;::
SendInput {Shift down}{End}
SendInput {Shift up}
Return


#NoEnv
SendMode Input 


^!+:: ; [ctrl] + [alt] + [+] (Control Alt Plus)

if WinActive("ahk_exe ONENOTE.EXE") ; Checks if OneNote is active
	Send,  {alt down}wb{alt up} {alt down}{+}{alt up}

Return
	;Sends keys to switch background and then sends  [alt]+[+] to go into equation mode

