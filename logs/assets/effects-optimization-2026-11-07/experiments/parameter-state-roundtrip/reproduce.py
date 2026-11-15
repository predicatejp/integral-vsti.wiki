import math, struct
plain = 733.3
back = lambda hz: math.log(hz / 100.0) / math.log(40.0)
bits = lambda x: "0x{:016x}".format(struct.unpack("<Q", struct.pack("<d", x))[0])
for name, forward in [("pow", lambda n: 100.0 * 40.0 ** n), ("exp2", lambda n: 100.0 * math.exp2(math.log2(40.0) * n))]:
    saved = forward(back(plain))
    resaved = forward(back(saved))
    print(name, repr(saved), bits(saved), repr(resaved), bits(resaved), resaved - saved)
