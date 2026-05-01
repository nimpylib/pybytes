
import std/unittest

import pybytes
import pkg/py_commontypes/list  # for `==`

suite "bytes":
  test "getitem":
    proc t_getitem() =
      var byt = b"asd"
      check byt[1] == ord('s')
    
    t_getitem()

  test "meth":
    proc t_splitlines() =
      var ls = b"asd\r\nfdfg".splitlines()
      check ls == [b"asd", b"fdfg"]
    t_splitlines()

    let btab = PyBytes.maketrans(b"bc", b"23")

    check b"HbOa".translate(btab, b"a") == b"H2O"

    check b"0123456789".isdigit()
    check not b"a".isdigit()

  test "repr":
    check repr(b"\xfe\xff") == "b'\\xfe\\xff'"
    #check repr(b"\xfe\"\xff") == "b'\\xfe\"\\xff'"
    # XXX: b"\xfe\"\xff" in Nim is parsed as `b"\xfe\"` `\xff"` instead of one string lit.
    check repr(b"\xfe'\xff") ==  "b\"\\xfe'\\xff\""


