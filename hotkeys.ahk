; pause this script
^!s::Suspend 

; reload this script
^!r::
	Send ^s
	Reload
Return

#NoEnv
SendMode Input
SetWorkingDir %A_ScriptDir%

; Horizontal scrolling by simulating wheel tilt events
+WheelUp::
    SendMessage, 0x020E, -700, 0,, A  ; WM_MOUSEHWHEEL, scroll left
    Return

+WheelDown::
    SendMessage, 0x020E, 700, 0,, A  ; WM_MOUSEHWHEEL, scroll right
    Return


; paste password
;^!p::
;Clipboard := "Birdsball06@"
;Send %Clipboard%
;Return

DoScroll = 0

+!u::
	
	DoScroll = 1

	while (DoScroll = 1)
	{
		Send {WheelDown}
		Sleep 500
	}
	


Return


; openstax - paste unformatted openstax text
$^+v::
	Clip0 = %Clipboard%
	;Clipboard := StrReplace(Clipboard, "`r`n`", " ")
	;Clipboard := StrReplace(Clipboard, "  ", " ")
	;Clipboard := StrReplace(Clipboard, "  ", " ")
	;Clipboard := StrReplace(Clipboard, "  ", " ")
	SendRaw %Clip0%
	Clipboard = %Clip0%
Return




; notion - shift block up
^+i::
	Send ^+{Up}
return



; notion - shift block down
^+k::
	Send ^+{Down}
return



; notion - java code block
:?:\c::
	Clip0 = %ClipBoardAll%
	SendInput {Enter}
	SendInput {Up}
	Clipboard := "``````cpp`n``````"
	Send ^v
	sleep 400
	Clipboard = %Clip0%
	sleep 100
	Send {Enter}
return



; notion - java plain text block
:?:\cp::
	Clip0 = %ClipBoardAll%
	SendInput {Enter}
	SendInput {Up}
	Clipboard := "```````n``````"
	Send ^v
	sleep 400
	Clipboard = %Clip0%
	sleep 100
	Send {Enter}
return



; notion - latex cancel term
:?:\can::
	Clip0 = %ClipBoardAll%
	Clipboard := "\cancel{}"
	Send ^v
	Sleep 100
	SendInput {Left}
	Clipboard = %Clip0%
	Send ^v
	SendInput {Right}
return



; latex - aligned equation
:?:\a::
	Clip0 = %ClipBoardAll%
	Clipboard := "\begin{align*}`n`n & \\`n`n & \\`n`n & \\`n`n & \\`n`n\end{align*}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Up 4}{Home}
return

; latex - matrix
:?:\mt::
	Clip0 = %ClipBoardAll%
	Clipboard := "\begin{bmatrix}`n`n & \\`n`n & \\`n`n & \\`n`n & \\`n`n\end{bmatrix}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Up 4}{Home}
return

; latex - determinant
:?:\det::
	Clip0 = %ClipBoardAll%
	Clipboard := "\begin{vmatrix}`n`n & \\`n`n & \\`n`n & \\`n`n & \\`n`n\end{vmatrix}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Up 4}{Home}
return

; notion - latex limit
:?:\l::
	Clip0 = %ClipboardAll%
	Clipboard := "\lim\limits_{x \to }"
	Send ^v
	Sleep 50
	SendInput {Left 1}
	Sleep 50
	Clipboard = %Clip0%
return



; notion - latex limit
:?:\i::
	Clip0 = %ClipboardAll%
	Clipboard := " \infin "
	Send ^v
	Sleep 50
	Clipboard = %Clip0%
return



; notion - latex 5 column table
:?:\table::
	Clip0 = %ClipBoardAll%
	Clipboard := "\begin{array}{|l|l|l|l|l|}`n`n\hline`n`n \phantom{\frac{\frac{x}{x}}{x}}`n`n &  &  &  &  \\[1mm]`n`n\hline`n`n &  &  &  &  \\`n`n\hline`n`n &  &  &  &  \\`n`n\hline`n`n &  &  &  &  \\`n`n\hline`n`n &  &  &  &  \\`n`n\hline`n`n &  &  &  &  \\`n`n\hline`n`n &  &  &  &  \\`n`n\hline`n`n\end{array}"
	Sleep 100
	Send ^v
	Sleep 100
	Clipboard = %Clip0%
	Send {Up 15}
	Sleep 100
	SendInput {Home}
return



; notion - latex text{}
:?:\t::
	Clip0 = %ClipBoardAll%
	Clipboard := "\text{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - latex fraction
:?:\f::
	Clip0 = %ClipBoardAll%
	Clipboard := "\frac{}{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	SendInput {Left 3}
return



; notion - 3 column view
:?:\3::
	Send /3c
	Sleep 200
	SendInput {Enter}
	Sleep 100
	SendInput {Right}
return



; notion - latex piecewise function
:?:\pw::
	Clip0 = %ClipBoardAll%
	Clipboard := "f(x) = \begin{cases}`n`na &\text{if } b \\`n`nc &\text{if } d`n`n\end{cases}"
	Sleep 100
	Send ^v
	Sleep 100
	Clipboard = %Clip0%
	SendInput {Up 2}{Home}
return



; notion - math block
:?:\m::
	SendRaw /math
	Send {Enter}
return



; notion - inline math
^m::
	SendRaw /ma i
	Send {Enter}
Return



; notion - highlighted text to inline math
$^+m::
	Clip0 = %ClipboardAll%
	Send ^c
	SendRaw $$x$$
	Sleep 100
	SendInput {Left}
	Sleep 100
	SendInput {Del}
	Send ^v
	Sleep 100
	SendInput {Enter}
	Clipboard = %Clip0%
return



; notion - highlighted text to inline math
$^+!m::
	Clip0 = %ClipboardAll%
	SendInput {Alt Up}{Ctrl Up}{Shift Up}{M Up}
	
	Send ^c
	Sleep 200
	
	SendRaw $$x$$
	Sleep 200
	
	SendInput {Left}
	Sleep 300
	
	SendInput {Backspace}
	Sleep 200
	
	T := "\textbf{"
	E := "}"
	New = %T%%Clipboard%%E%
	Clipboard = %New%
	Sleep 200
	
	Send ^v
	Sleep 200
	
	SendInput {Enter}
	Sleep 200
	
	Clipboard = %Clip0%
return





; delete line
:?:\dl::
	Send {End}
	Send +{Home}{Delete}
return



; notion - latex monospace text
:?:\tt::
	Clip0 = %ClipBoardAll%
	Clipboard := "\texttt{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return


; notion - latex square root
:?:\s::
	Clip0 = %ClipBoardAll%
	Clipboard := "\sqrt{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - latex cube root
:?:\s3::
	Clip0 = %ClipBoardAll%
	Clipboard := "\sqrt[3]{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - latex n root
:?:\sn::
	Clip0 = %ClipBoardAll%
	Clipboard := "\sqrt[n]{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - underline
:?:\u::
	Clip0 = %ClipBoardAll%
	Clipboard := "\underline{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - latex exponent
:?:\e::
	Clip0 = %ClipBoardAll%
	Clipboard := "^{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - latex subscript
:?:\sub::
	Clip0 = %ClipBoardAll%
	Clipboard := "_{}"
	Send ^v
	sleep 100
	Clipboard = %Clip0%
	Send {Left}
return



; notion - latex degrees symbol
:?:\d::
	Clip0 = %ClipBoardAll%
	Clipboard := "\degree "
	Send ^v
	sleep 100
	Clipboard = %Clip0%
return


; notion - paste input
^+!v::
	Clip0 = %ClipBoard%
	Send %Clip0%
	sleep 100
return


Clip0 = %Clipboard%
	Send %Clip0%
		sleep 100
		
		return




; notion ?
:?:\``::
	SendInput ^{Left}
	Send ``
	SendInput ^{Right}
	Send ``
return



; notion - heading
^h::
	Clipboard := "##"
	Send ^v
	Send {Space}
	
	Clipboard := 
	
	sleep 100
	
	Send {Space}{Enter}
	SendRaw ---
	Send {Up}{Del}
Return



; notion - bullet list
$+^!b::
	Send {/}{b}
	Send {Enter}
Return



; notion - toggle list
^l:: 
	Clipboard := "###"
	Send ^v
	sleep 100
	Send {Space}

	
	sleep 100
	
	Clipboard := ">"
	Send ^v
	sleep 100
	Send {Space}
	
	Clipboard := 
	
	sleep 100
	
	Send {Space}{Enter}
	SendRaw ---
	sleep 100
	Send {Up}{Del}
Return



; eclipse - print line
;:?:\pl:: 
;	SendRaw System.out.println();
;	Send {Left}{Left}
;Return



;^+!c::
;	Clip0 = %Clipboard%
;	Sleep 10
;	Send ^c
;	Sleep 10
;	String1 = %Clipboard%
;	Sleep 10
;	StringLower, String2, String1
;	Sleep 10
;	Clipboard = %String2%
;	Sleep 20
;	Send ^v
;	Sleep 20
;	Clipboard = %Clip0%
;return



; eclipse - quickly reform java Strings
;:?:\":: 
;	SendRaw " + " 
;	Send {Left}{Enter}
;Return	



; eclipse - for loop
;:?:\for::
;	Clip0 = %ClipBoardAll%
;	Clipboard := "for (int i = 0; i < .length; i++) {"
;	Send ^v
;	SendInput {Enter}
;	SendInput {End}{Left 16}
;	Clipboard = %Clip0%
;Return



;; eclipse - variable in comment
;:?:\co::
;	SendRaw {@code }
;	Send ^v
;	SendInput {Left}
;	Clipboard :=
;return



; notion - inline code
:?:\ic:: 
	Send ^{Left}
	Send {``}
	Send ^{Right}
	Send {``}
Return



; notion - inline math with textbf{}
:?:\tb::
	Send {/}
	sleep 50
	Clipboard := "ma i"
	sleep 50
	Send ^v
	sleep 100
	Send {Enter}
	sleep 100
	Clipboard := "\textbf{}"
	sleep 50
	Send ^v
	Send {Left}
Return