; [Ctrl + Alt + J] - Left one word
$^!j::
	SendInput {LCtrl down}{Left}
	SendInput {LCtrl up}
Return

; [Ctrl + Alt + L] - Right one word
$^!l::
	SendInput {LCtrl down}{Right}
	SendInput {LCtrl up}
Return

; [Shift + Alt + J] - Select left
$+!j::
	SendInput {LShift down}{Left}
Return

; [Shift + Alt + L] - Select right
$+!l::
	SendInput {LShift down}{Right}
Return

; [Ctrl + Shift + Alt + J] - Select word left
$+^!j::
	SendInput {LCtrl down}{LShift down}{Left}
Return

; [Ctrl + Shift + Alt + L] - Select word right
$+^!l::
	SendInput {LCtrl down}{LShift down}{Right}
Return

#HotkeyModifierTimeout 5000

; [Alt + I] - Up
$!i::
	SendInput {Up}
Return

; [Alt + L] - Right
$!l::
	SendInput {Right}
Return

; [Alt + J] - Left
$!j::
	SendInput {Left}
Return

; [Alt + K] - Down
$!k::
	SendInput {Down}
Return

Return

; [Shift + Alt + I] - Line select up
$!+i::
SendInput {LShift down}{Up}
Return

; [Shift + Alt + K] - Line select down
$!+k::
SendInput {LShift down}{Down}
Return

;$!^i::
;	SendInput {Up}
;Return

;$!^k::
;	SendInput {Down}
;Return

; [Alt + H] - Go to line start
$!h::
	SendInput {Home}
Return

; [Shift + Alt + H] - Select line behind
$+!h::
	SendInput {Shift down}{Home}
	SendInput {Shift up}
Return

; [Shift + Alt + ;] - Go to line end
$!;::
	SendInput {End}
Return

; [Shift + Alt + ;] - Select line ahead
$+!;::
	SendInput {Shift down}{End}
	SendInput {Shift up}
Return