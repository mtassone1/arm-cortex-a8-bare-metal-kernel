set pagination off
target remote :1234
define fill
  set $a = $arg0
  while $a < $arg1
    set {unsigned int}$a = 0xA5A5A5A5
    set $a = $a + 4
  end
end
break *0x70010010
continue
delete
fill 0x700FFFFC 0x70100048
set $r0 = 0x70100000
set $r1 = 0x70100040
tbreak *0x70010020
continue
echo \n== clear_bss ==\n
x/1wx 0x700FFFFC
x/16wx 0x70100000
x/1wx 0x70100040
fill 0x70430000 0x70430040
fill 0x7102FFC0 0x71030004
fill 0x70800000 0x70800010
set $pc = 0x70010174
tbreak *0x7001018c
continue
echo \n== clear_tables ==\n
x/4wx 0x70430000
x/4wx 0x7102FFF0
x/1wx 0x71030000
x/2wx 0x70800000
kill
quit