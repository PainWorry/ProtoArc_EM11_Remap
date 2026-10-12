#Requires AutoHotkey v2.0
#SingleInstance Force

; ============================================================
; ProtoArc EM11 NL Mouse Remap Script
; Front Action Button (XButton2) -> Copy (Ctrl + C)
; Back Action Button  (XButton1) -> Paste (Ctrl + V)
; ============================================================

A_IconTip := "ProtoArc EM11 NL Remap`nFront: Copy | Back: Paste"

; Front thumb button (Browser Forward) -> Copy
*XButton2::Send "^c"

; Back thumb button (Browser Back) -> Paste
*XButton1::Send "^v"
