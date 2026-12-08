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


import ./gen_qversionnumber_types
export gen_qversionnumber_types


type cQVersionNumber*{.exportc: "QVersionNumber", incompleteStruct.} = object
type cQTypeRevision*{.exportc: "QTypeRevision", incompleteStruct.} = object

proc fcQVersionNumber_isNull(self: pointer): bool {.importc: "QVersionNumber_isNull".}
proc fcQVersionNumber_isNormalized(self: pointer): bool {.importc: "QVersionNumber_isNormalized".}
proc fcQVersionNumber_majorVersion(self: pointer): cint {.importc: "QVersionNumber_majorVersion".}
proc fcQVersionNumber_minorVersion(self: pointer): cint {.importc: "QVersionNumber_minorVersion".}
proc fcQVersionNumber_microVersion(self: pointer): cint {.importc: "QVersionNumber_microVersion".}
proc fcQVersionNumber_normalized(self: pointer): pointer {.importc: "QVersionNumber_normalized".}
proc fcQVersionNumber_segments(self: pointer): struct_seaqt_array {.importc: "QVersionNumber_segments".}
proc fcQVersionNumber_segmentAt(self: pointer, index: int64): cint {.importc: "QVersionNumber_segmentAt".}
proc fcQVersionNumber_segmentCount(self: pointer): int64 {.importc: "QVersionNumber_segmentCount".}
proc fcQVersionNumber_isPrefixOf(self: pointer, other: pointer): bool {.importc: "QVersionNumber_isPrefixOf".}
proc fcQVersionNumber_compare(v1: pointer, v2: pointer): cint {.importc: "QVersionNumber_compare".}
proc fcQVersionNumber_commonPrefix(v1: pointer, v2: pointer): pointer {.importc: "QVersionNumber_commonPrefix".}
proc fcQVersionNumber_toString(self: pointer): struct_seaqt_string {.importc: "QVersionNumber_toString".}
proc fcQVersionNumber_fromStringString(stringVal: struct_seaqt_string): pointer {.importc: "QVersionNumber_fromString_string".}
proc fcQVersionNumber_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QVersionNumber_operatorAssign".}
proc fcQVersionNumber_fromStringStringSuffixIndex(stringVal: struct_seaqt_string, suffixIndex: ptr int64): pointer {.importc: "QVersionNumber_fromString_string_suffixIndex".}
proc fcQVersionNumber_new(): ptr cQVersionNumber {.importc: "QVersionNumber_new".}
proc fcQVersionNumber_new2(seg: struct_seaqt_array): ptr cQVersionNumber {.importc: "QVersionNumber_new_seg".}
proc fcQVersionNumber_new3(maj: cint): ptr cQVersionNumber {.importc: "QVersionNumber_new_maj".}
proc fcQVersionNumber_new4(maj: cint, min: cint): ptr cQVersionNumber {.importc: "QVersionNumber_new_maj_min".}
proc fcQVersionNumber_new5(maj: cint, min: cint, mic: cint): ptr cQVersionNumber {.importc: "QVersionNumber_new_maj_min_mic".}
proc fcQVersionNumber_new6(fromVal: pointer): ptr cQVersionNumber {.importc: "QVersionNumber_new_from".}
proc fcQVersionNumber_delete(self: pointer) {.importc: "QVersionNumber_delete".}
proc fcQTypeRevision_zero(): pointer {.importc: "QTypeRevision_zero".}
proc fcQTypeRevision_hasMajorVersion(self: pointer): bool {.importc: "QTypeRevision_hasMajorVersion".}
proc fcQTypeRevision_majorVersion(self: pointer): uint8 {.importc: "QTypeRevision_majorVersion".}
proc fcQTypeRevision_hasMinorVersion(self: pointer): bool {.importc: "QTypeRevision_hasMinorVersion".}
proc fcQTypeRevision_minorVersion(self: pointer): uint8 {.importc: "QTypeRevision_minorVersion".}
proc fcQTypeRevision_isValid(self: pointer): bool {.importc: "QTypeRevision_isValid".}
proc fcQTypeRevision_new(): ptr cQTypeRevision {.importc: "QTypeRevision_new".}
proc fcQTypeRevision_new2(fromVal: pointer): ptr cQTypeRevision {.importc: "QTypeRevision_new_from".}
proc fcQTypeRevision_delete(self: pointer) {.importc: "QTypeRevision_delete".}

proc isNull*(self: gen_qversionnumber_types.QVersionNumber): bool =
  fcQVersionNumber_isNull(self.h)

proc isNormalized*(self: gen_qversionnumber_types.QVersionNumber): bool =
  fcQVersionNumber_isNormalized(self.h)

proc majorVersion*(self: gen_qversionnumber_types.QVersionNumber): cint =
  fcQVersionNumber_majorVersion(self.h)

proc minorVersion*(self: gen_qversionnumber_types.QVersionNumber): cint =
  fcQVersionNumber_minorVersion(self.h)

proc microVersion*(self: gen_qversionnumber_types.QVersionNumber): cint =
  fcQVersionNumber_microVersion(self.h)

proc normalized*(self: gen_qversionnumber_types.QVersionNumber): gen_qversionnumber_types.QVersionNumber =
  gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_normalized(self.h))

proc segments*(self: gen_qversionnumber_types.QVersionNumber): seq[cint] =
  var v_ma = fcQVersionNumber_segments(self.h)
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc segmentAt*(self: gen_qversionnumber_types.QVersionNumber, index: int64): cint =
  fcQVersionNumber_segmentAt(self.h, index)

proc segmentCount*(self: gen_qversionnumber_types.QVersionNumber): int64 =
  fcQVersionNumber_segmentCount(self.h)

proc isPrefixOf*(self: gen_qversionnumber_types.QVersionNumber, other: gen_qversionnumber_types.QVersionNumber): bool =
  fcQVersionNumber_isPrefixOf(self.h, other.h)

proc compare*(_: type gen_qversionnumber_types.QVersionNumber, v1: gen_qversionnumber_types.QVersionNumber, v2: gen_qversionnumber_types.QVersionNumber): cint =
  fcQVersionNumber_compare(v1.h, v2.h)

proc commonPrefix*(_: type gen_qversionnumber_types.QVersionNumber, v1: gen_qversionnumber_types.QVersionNumber, v2: gen_qversionnumber_types.QVersionNumber): gen_qversionnumber_types.QVersionNumber =
  gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_commonPrefix(v1.h, v2.h))

proc toString*(self: gen_qversionnumber_types.QVersionNumber): string =
  let v_ms = fcQVersionNumber_toString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc fromString*(_: type gen_qversionnumber_types.QVersionNumber, stringVal: openArray[char]): gen_qversionnumber_types.QVersionNumber =
  gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_fromStringString(struct_seaqt_string(data: if len(stringVal) > 0: addr stringVal[0] else: nil, len: csize_t(len(stringVal)))))

proc operatorAssign*(self: gen_qversionnumber_types.QVersionNumber, fromVal: gen_qversionnumber_types.QVersionNumber): void =
  fcQVersionNumber_operatorAssign(self.h, fromVal.h)

proc fromString*(_: type gen_qversionnumber_types.QVersionNumber, stringVal: openArray[char], suffixIndex: ptr int64): gen_qversionnumber_types.QVersionNumber =
  gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_fromStringStringSuffixIndex(struct_seaqt_string(data: if len(stringVal) > 0: addr stringVal[0] else: nil, len: csize_t(len(stringVal))), suffixIndex))

proc create*(T: type gen_qversionnumber_types.QVersionNumber): gen_qversionnumber_types.QVersionNumber =
  let tmp = gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_new())
  tmp
proc create*(T: type gen_qversionnumber_types.QVersionNumber,
    seg: openArray[cint]): gen_qversionnumber_types.QVersionNumber =
  var seg_CArray = newSeq[cint](len(seg))
  for i in 0..<len(seg):
    seg_CArray[i] = seg[i]

  let tmp = gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_new2(struct_seaqt_array(len: csize_t(len(seg)), data: if len(seg) == 0: nil else: addr(seg_CArray[0]))))
  tmp
proc create*(T: type gen_qversionnumber_types.QVersionNumber,
    maj: cint): gen_qversionnumber_types.QVersionNumber =
  let tmp = gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_new3(maj))
  tmp
proc create*(T: type gen_qversionnumber_types.QVersionNumber,
    maj: cint, min: cint): gen_qversionnumber_types.QVersionNumber =
  let tmp = gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_new4(maj, min))
  tmp
proc create*(T: type gen_qversionnumber_types.QVersionNumber,
    maj: cint, min: cint, mic: cint): gen_qversionnumber_types.QVersionNumber =
  let tmp = gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_new5(maj, min, mic))
  tmp
proc create*(T: type gen_qversionnumber_types.QVersionNumber,
    fromVal: gen_qversionnumber_types.QVersionNumber): gen_qversionnumber_types.QVersionNumber =
  let tmp = gen_qversionnumber_types.QVersionNumber(h: fcQVersionNumber_new6(fromVal.h))
  tmp
proc delete*(self: gen_qversionnumber_types.QVersionNumber) =
  fcQVersionNumber_delete(self.h)
proc zero*(_: type gen_qversionnumber_types.QTypeRevision): gen_qversionnumber_types.QTypeRevision =
  gen_qversionnumber_types.QTypeRevision(h: fcQTypeRevision_zero())

proc hasMajorVersion*(self: gen_qversionnumber_types.QTypeRevision): bool =
  fcQTypeRevision_hasMajorVersion(self.h)

proc majorVersion*(self: gen_qversionnumber_types.QTypeRevision): uint8 =
  fcQTypeRevision_majorVersion(self.h)

proc hasMinorVersion*(self: gen_qversionnumber_types.QTypeRevision): bool =
  fcQTypeRevision_hasMinorVersion(self.h)

proc minorVersion*(self: gen_qversionnumber_types.QTypeRevision): uint8 =
  fcQTypeRevision_minorVersion(self.h)

proc isValid*(self: gen_qversionnumber_types.QTypeRevision): bool =
  fcQTypeRevision_isValid(self.h)

proc create*(T: type gen_qversionnumber_types.QTypeRevision): gen_qversionnumber_types.QTypeRevision =
  let tmp = gen_qversionnumber_types.QTypeRevision(h: fcQTypeRevision_new())
  tmp
proc create*(T: type gen_qversionnumber_types.QTypeRevision,
    fromVal: gen_qversionnumber_types.QTypeRevision): gen_qversionnumber_types.QTypeRevision =
  let tmp = gen_qversionnumber_types.QTypeRevision(h: fcQTypeRevision_new2(fromVal.h))
  tmp
proc delete*(self: gen_qversionnumber_types.QTypeRevision) =
  fcQTypeRevision_delete(self.h)
