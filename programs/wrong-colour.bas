10 REM One wrong colour: white text in MODE 1, then each of the four
20 REM palette entries that make white set to red, one at a time
30 REM Press any key for each step
40 MODE 1:VDU 23,1,0;0;0;0;:PROCtext:PROCkey
50 ?&FE21=&A6:PROCkey
60 VDU 20:PROCkey
70 ?&FE21=&B6:PROCkey
80 VDU 20:?&FE21=&E6:PROCkey
90 VDU 20:?&FE21=&F6:PROCkey
100 VDU 20:PROCkey
110 MODE 7:END
170 DEF PROCtext:FOR R%=2 TO 26 STEP 3:PRINT TAB(1,R%);"THE SAME BYTES. ABCDEFGHIJKLMNOPQRSTUVWXYZ";:NEXT:ENDPROC
900 DEF PROCkey
910 *FX15,1
920 K%=GET:ENDPROC
