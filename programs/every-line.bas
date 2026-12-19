10 REM A new background colour on every line: MODE 2, interlace off, and a loop
20 REM of exactly 128 cycles, one line, writing palette entry 0 on each of the
30 REM picture's 256 lines from a table of colour bands that moves a line every
40 REM frame. Interrupts are off: press BREAK to stop
50 MODE 2:VDU 23,1,0;0;0;0;:COLOUR 7
60 FOR R%=2 TO 30 STEP 4:PRINT TAB(0,R%);"128 CYCLES A LINE";:NEXT
70 DIM C%(7):RESTORE 500:FOR I%=0 TO 7:READ C%(I%):NEXT
80 FOR I%=0 TO 255:?(&0A00+I%)=C%((I% DIV 8) MOD 8) EOR 7:NEXT
90 REM The timer, in microseconds from vertical sync to the first line
100 !&80=1884:?&84=0
110 FOR pass%=0 TO 2 STEP 2:P%=&0900
120 [OPT pass%
130 .go SEI:LDA &FE4B:AND #&DF:STA &FE4B
140 LDA #8:STA &FE00:LDA #0:STA &FE01
150 .frame LDA #2:STA &FE4D
160 .w1 LDA &FE4D:AND #2:BEQ w1
170 LDA &80:STA &FE48:LDA &81:STA &FE49
180 .w2 LDA &FE4D:AND #&20:BEQ w2
190 LDY &84:LDA #0:STA &85
200 .line LDA &0A00,Y
210 STA &FE21:INY:LDX #20
220 .d DEX:BNE d
230 NOP:NOP:NOP:BIT &70:DEC &85:BNE line
240 INC &84:JMP frame
250 ]:NEXT
260 CALL go
490 REM The bands' colours
500 DATA 1,3,2,6,4,5,7,0
