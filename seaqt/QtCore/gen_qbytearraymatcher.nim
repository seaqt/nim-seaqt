import ./qtcore_pkg

{.push raises: [].}

from system/ansi_c import c_free, c_malloc

type
  struct_seaqt_string {.used.} = object
    len: csize_t
    data: pointer

  struct_seaqt_array {.used.} = object
    len: csize_t
    data: pointer

  struct_seaqt_map {.used.} = object
    len: csize_t
    keys: pointer
    values: pointer

  miqt_uintptr_t {.importc: "uintptr_t", header: "stdint.h", used.} = uint
  miqt_intptr_t {.importc: "intptr_t", header: "stdint.h", used.} = int

func fromBytes(T: type string, v: struct_seaqt_string): string {.used.} =
  if v.len > 0:
    let len = cast[int](v.len)
    result = newStringUninit(len)
    when nimvm:
      let d = cast[ptr UncheckedArray[char]](v.data)
      for i in 0..<len:
        result[i] = d[i]
    else:
      copyMem(addr result[0], v.data, len)


import ./gen_qbytearraymatcher_types
export gen_qbytearraymatcher_types


type cQByteArrayMatcher*{.exportc: "QByteArrayMatcher", incompleteStruct.} = object
type cQStaticByteArrayMatcherBase*{.exportc: "QStaticByteArrayMatcherBase", incompleteStruct.} = object

proc fcQByteArrayMatcher_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QByteArrayMatcher_operatorAssign".}
proc fcQByteArrayMatcher_setPattern(self: pointer, pattern: struct_seaqt_string): void {.importc: "QByteArrayMatcher_setPattern".}
proc fcQByteArrayMatcher_indexInStrLen(self: pointer, str: cstring, len: int64): int64 {.importc: "QByteArrayMatcher_indexIn_str_len".}
proc fcQByteArrayMatcher_indexInData(self: pointer, data: struct_seaqt_string): int64 {.importc: "QByteArrayMatcher_indexIn_data".}
proc fcQByteArrayMatcher_pattern(self: pointer): struct_seaqt_string {.importc: "QByteArrayMatcher_pattern".}
proc fcQByteArrayMatcher_indexInStrLenFrom(self: pointer, str: cstring, len: int64, fromVal: int64): int64 {.importc: "QByteArrayMatcher_indexIn_str_len_from".}
proc fcQByteArrayMatcher_indexInDataFrom(self: pointer, data: struct_seaqt_string, fromVal: int64): int64 {.importc: "QByteArrayMatcher_indexIn_data_from".}
proc fcQByteArrayMatcher_new(): ptr cQByteArrayMatcher {.importc: "QByteArrayMatcher_new".}
proc fcQByteArrayMatcher_new2(pattern: struct_seaqt_string): ptr cQByteArrayMatcher {.importc: "QByteArrayMatcher_new_QByteArray".}
proc fcQByteArrayMatcher_new3(pattern: struct_seaqt_string): ptr cQByteArrayMatcher {.importc: "QByteArrayMatcher_new_QByteArrayView".}
proc fcQByteArrayMatcher_new4(pattern: cstring): ptr cQByteArrayMatcher {.importc: "QByteArrayMatcher_new_char".}
proc fcQByteArrayMatcher_new5(fromVal: pointer): ptr cQByteArrayMatcher {.importc: "QByteArrayMatcher_new_QByteArrayMatcher".}
proc fcQByteArrayMatcher_new6(pattern: cstring, length: int64): ptr cQByteArrayMatcher {.importc: "QByteArrayMatcher_new_char_qsizetype".}
proc fcQByteArrayMatcher_delete(self: pointer) {.importc: "QByteArrayMatcher_delete".}
proc fcQStaticByteArrayMatcherBase_protectedbase_indexOfIn(self: pointer, needle: cstring, nlen: csize_t, haystack: cstring, hlen: int64, fromVal: int64): int64 {.importc: "QStaticByteArrayMatcherBase_protectedbase_indexOfIn".}

proc operatorAssign*(self: gen_qbytearraymatcher_types.QByteArrayMatcher, fromVal: gen_qbytearraymatcher_types.QByteArrayMatcher): void =
  fcQByteArrayMatcher_operatorAssign(self.h, fromVal.h)

proc setPattern*(self: gen_qbytearraymatcher_types.QByteArrayMatcher, pattern: openArray[byte]): void =
  fcQByteArrayMatcher_setPattern(self.h, struct_seaqt_string(data: if len(pattern) > 0: addr pattern[0] else: nil, len: csize_t(len(pattern))))

proc indexIn*(self: gen_qbytearraymatcher_types.QByteArrayMatcher, str: cstring, len: int64): int64 =
  fcQByteArrayMatcher_indexInStrLen(self.h, str, len)

proc indexIn*(self: gen_qbytearraymatcher_types.QByteArrayMatcher, data: openArray[byte]): int64 =
  fcQByteArrayMatcher_indexInData(self.h, struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))))

proc pattern*(self: gen_qbytearraymatcher_types.QByteArrayMatcher): seq[byte] =
  var v_bytearray = fcQByteArrayMatcher_pattern(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc indexIn*(self: gen_qbytearraymatcher_types.QByteArrayMatcher, str: cstring, len: int64, fromVal: int64): int64 =
  fcQByteArrayMatcher_indexInStrLenFrom(self.h, str, len, fromVal)

proc indexIn*(self: gen_qbytearraymatcher_types.QByteArrayMatcher, data: openArray[byte], fromVal: int64): int64 =
  fcQByteArrayMatcher_indexInDataFrom(self.h, struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))), fromVal)

proc create*(T: type gen_qbytearraymatcher_types.QByteArrayMatcher): gen_qbytearraymatcher_types.QByteArrayMatcher =
  let tmp = gen_qbytearraymatcher_types.QByteArrayMatcher(h: fcQByteArrayMatcher_new())
  tmp
proc create*(T: type gen_qbytearraymatcher_types.QByteArrayMatcher,
    pattern: openArray[byte]): gen_qbytearraymatcher_types.QByteArrayMatcher =
  let tmp = gen_qbytearraymatcher_types.QByteArrayMatcher(h: fcQByteArrayMatcher_new2(struct_seaqt_string(data: if len(pattern) > 0: addr pattern[0] else: nil, len: csize_t(len(pattern)))))
  tmp
proc create2*(T: type gen_qbytearraymatcher_types.QByteArrayMatcher,
    pattern: openArray[byte]): gen_qbytearraymatcher_types.QByteArrayMatcher =
  let tmp = gen_qbytearraymatcher_types.QByteArrayMatcher(h: fcQByteArrayMatcher_new3(struct_seaqt_string(data: if len(pattern) > 0: addr pattern[0] else: nil, len: csize_t(len(pattern)))))
  tmp
proc create*(T: type gen_qbytearraymatcher_types.QByteArrayMatcher,
    pattern: cstring): gen_qbytearraymatcher_types.QByteArrayMatcher =
  let tmp = gen_qbytearraymatcher_types.QByteArrayMatcher(h: fcQByteArrayMatcher_new4(pattern))
  tmp
proc create*(T: type gen_qbytearraymatcher_types.QByteArrayMatcher,
    fromVal: gen_qbytearraymatcher_types.QByteArrayMatcher): gen_qbytearraymatcher_types.QByteArrayMatcher =
  let tmp = gen_qbytearraymatcher_types.QByteArrayMatcher(h: fcQByteArrayMatcher_new5(fromVal.h))
  tmp
proc create*(T: type gen_qbytearraymatcher_types.QByteArrayMatcher,
    pattern: cstring, length: int64): gen_qbytearraymatcher_types.QByteArrayMatcher =
  let tmp = gen_qbytearraymatcher_types.QByteArrayMatcher(h: fcQByteArrayMatcher_new6(pattern, length))
  tmp
proc delete*(self: gen_qbytearraymatcher_types.QByteArrayMatcher) =
  fcQByteArrayMatcher_delete(self.h)
proc indexOfIn*(self: gen_qbytearraymatcher_types.QStaticByteArrayMatcherBase, needle: cstring, nlen: csize_t, haystack: cstring, hlen: int64, fromVal: int64): int64 =
  fcQStaticByteArrayMatcherBase_protectedbase_indexOfIn(self.h, needle, nlen, haystack, hlen, fromVal)

