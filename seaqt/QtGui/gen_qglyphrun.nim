import ./qtgui_pkg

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


type QGlyphRunGlyphRunFlagEnum* = distinct cint
template Overline*(_: type QGlyphRunGlyphRunFlagEnum): untyped = 1
template Underline*(_: type QGlyphRunGlyphRunFlagEnum): untyped = 2
template StrikeOut*(_: type QGlyphRunGlyphRunFlagEnum): untyped = 4
template RightToLeft*(_: type QGlyphRunGlyphRunFlagEnum): untyped = 8
template SplitLigature*(_: type QGlyphRunGlyphRunFlagEnum): untyped = 16


import ./gen_qglyphrun_types
export gen_qglyphrun_types

import
  ../QtCore/gen_qpoint_types,
  ../QtCore/gen_qrect_types,
  ./gen_qrawfont_types
export
  gen_qpoint_types,
  gen_qrect_types,
  gen_qrawfont_types

type cQGlyphRun*{.exportc: "QGlyphRun", incompleteStruct.} = object

proc fcQGlyphRun_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QGlyphRun_operatorAssign".}
proc fcQGlyphRun_swap(self: pointer, other: pointer): void {.importc: "QGlyphRun_swap".}
proc fcQGlyphRun_rawFont(self: pointer): pointer {.importc: "QGlyphRun_rawFont".}
proc fcQGlyphRun_setRawFont(self: pointer, rawFont: pointer): void {.importc: "QGlyphRun_setRawFont".}
proc fcQGlyphRun_setRawData(self: pointer, glyphIndexArray: ptr cuint, glyphPositionArray: pointer, size: cint): void {.importc: "QGlyphRun_setRawData".}
proc fcQGlyphRun_glyphIndexes(self: pointer): struct_seaqt_array {.importc: "QGlyphRun_glyphIndexes".}
proc fcQGlyphRun_setGlyphIndexes(self: pointer, glyphIndexes: struct_seaqt_array): void {.importc: "QGlyphRun_setGlyphIndexes".}
proc fcQGlyphRun_positions(self: pointer): struct_seaqt_array {.importc: "QGlyphRun_positions".}
proc fcQGlyphRun_setPositions(self: pointer, positions: struct_seaqt_array): void {.importc: "QGlyphRun_setPositions".}
proc fcQGlyphRun_clear(self: pointer): void {.importc: "QGlyphRun_clear".}
proc fcQGlyphRun_operatorEqual(self: pointer, other: pointer): bool {.importc: "QGlyphRun_operatorEqual".}
proc fcQGlyphRun_operatorNotEqual(self: pointer, other: pointer): bool {.importc: "QGlyphRun_operatorNotEqual".}
proc fcQGlyphRun_setOverline(self: pointer, overline: bool): void {.importc: "QGlyphRun_setOverline".}
proc fcQGlyphRun_overline(self: pointer): bool {.importc: "QGlyphRun_overline".}
proc fcQGlyphRun_setUnderline(self: pointer, underline: bool): void {.importc: "QGlyphRun_setUnderline".}
proc fcQGlyphRun_underline(self: pointer): bool {.importc: "QGlyphRun_underline".}
proc fcQGlyphRun_setStrikeOut(self: pointer, strikeOut: bool): void {.importc: "QGlyphRun_setStrikeOut".}
proc fcQGlyphRun_strikeOut(self: pointer): bool {.importc: "QGlyphRun_strikeOut".}
proc fcQGlyphRun_setRightToLeft(self: pointer, on: bool): void {.importc: "QGlyphRun_setRightToLeft".}
proc fcQGlyphRun_isRightToLeft(self: pointer): bool {.importc: "QGlyphRun_isRightToLeft".}
proc fcQGlyphRun_setFlagFlag(self: pointer, flag: cint): void {.importc: "QGlyphRun_setFlag_flag".}
proc fcQGlyphRun_setFlags(self: pointer, flags: cint): void {.importc: "QGlyphRun_setFlags".}
proc fcQGlyphRun_flags(self: pointer): cint {.importc: "QGlyphRun_flags".}
proc fcQGlyphRun_setBoundingRect(self: pointer, boundingRect: pointer): void {.importc: "QGlyphRun_setBoundingRect".}
proc fcQGlyphRun_boundingRect(self: pointer): pointer {.importc: "QGlyphRun_boundingRect".}
proc fcQGlyphRun_stringIndexes(self: pointer): struct_seaqt_array {.importc: "QGlyphRun_stringIndexes".}
proc fcQGlyphRun_setStringIndexes(self: pointer, stringIndexes: struct_seaqt_array): void {.importc: "QGlyphRun_setStringIndexes".}
proc fcQGlyphRun_setSourceString(self: pointer, sourceString: struct_seaqt_string): void {.importc: "QGlyphRun_setSourceString".}
proc fcQGlyphRun_sourceString(self: pointer): struct_seaqt_string {.importc: "QGlyphRun_sourceString".}
proc fcQGlyphRun_isEmpty(self: pointer): bool {.importc: "QGlyphRun_isEmpty".}
proc fcQGlyphRun_setFlagFlagEnabled(self: pointer, flag: cint, enabled: bool): void {.importc: "QGlyphRun_setFlag_flag_enabled".}
proc fcQGlyphRun_new(): ptr cQGlyphRun {.importc: "QGlyphRun_new".}
proc fcQGlyphRun_new2(fromVal: pointer): ptr cQGlyphRun {.importc: "QGlyphRun_new_from".}
proc fcQGlyphRun_delete(self: pointer) {.importc: "QGlyphRun_delete".}

proc operatorAssign*(self: gen_qglyphrun_types.QGlyphRun, fromVal: gen_qglyphrun_types.QGlyphRun): void =
  fcQGlyphRun_operatorAssign(self.h, fromVal.h)

proc swap*(self: gen_qglyphrun_types.QGlyphRun, other: gen_qglyphrun_types.QGlyphRun): void =
  fcQGlyphRun_swap(self.h, other.h)

proc rawFont*(self: gen_qglyphrun_types.QGlyphRun): gen_qrawfont_types.QRawFont =
  gen_qrawfont_types.QRawFont(h: fcQGlyphRun_rawFont(self.h))

proc setRawFont*(self: gen_qglyphrun_types.QGlyphRun, rawFont: gen_qrawfont_types.QRawFont): void =
  fcQGlyphRun_setRawFont(self.h, rawFont.h)

proc setRawData*(self: gen_qglyphrun_types.QGlyphRun, glyphIndexArray: ptr cuint, glyphPositionArray: gen_qpoint_types.QPointF, size: cint): void =
  fcQGlyphRun_setRawData(self.h, glyphIndexArray, glyphPositionArray.h, size)

proc glyphIndexes*(self: gen_qglyphrun_types.QGlyphRun): seq[cuint] =
  var v_ma = fcQGlyphRun_glyphIndexes(self.h)
  var vx_ret = newSeq[cuint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cuint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc setGlyphIndexes*(self: gen_qglyphrun_types.QGlyphRun, glyphIndexes: openArray[cuint]): void =
  var glyphIndexes_CArray = newSeq[cuint](len(glyphIndexes))
  for i in 0..<len(glyphIndexes):
    glyphIndexes_CArray[i] = glyphIndexes[i]

  fcQGlyphRun_setGlyphIndexes(self.h, struct_seaqt_array(len: csize_t(len(glyphIndexes)), data: if len(glyphIndexes) == 0: nil else: addr(glyphIndexes_CArray[0])))

proc positions*(self: gen_qglyphrun_types.QGlyphRun): seq[gen_qpoint_types.QPointF] =
  var v_ma = fcQGlyphRun_positions(self.h)
  var vx_ret = newSeq[gen_qpoint_types.QPointF](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qpoint_types.QPointF(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc setPositions*(self: gen_qglyphrun_types.QGlyphRun, positions: openArray[gen_qpoint_types.QPointF]): void =
  var positions_CArray = newSeq[pointer](len(positions))
  for i in 0..<len(positions):
    positions_CArray[i] = positions[i].h

  fcQGlyphRun_setPositions(self.h, struct_seaqt_array(len: csize_t(len(positions)), data: if len(positions) == 0: nil else: addr(positions_CArray[0])))

proc clear*(self: gen_qglyphrun_types.QGlyphRun): void =
  fcQGlyphRun_clear(self.h)

proc operatorEqual*(self: gen_qglyphrun_types.QGlyphRun, other: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_operatorEqual(self.h, other.h)

proc operatorNotEqual*(self: gen_qglyphrun_types.QGlyphRun, other: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_operatorNotEqual(self.h, other.h)

proc setOverline*(self: gen_qglyphrun_types.QGlyphRun, overline: bool): void =
  fcQGlyphRun_setOverline(self.h, overline)

proc overline*(self: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_overline(self.h)

proc setUnderline*(self: gen_qglyphrun_types.QGlyphRun, underline: bool): void =
  fcQGlyphRun_setUnderline(self.h, underline)

proc underline*(self: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_underline(self.h)

proc setStrikeOut*(self: gen_qglyphrun_types.QGlyphRun, strikeOut: bool): void =
  fcQGlyphRun_setStrikeOut(self.h, strikeOut)

proc strikeOut*(self: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_strikeOut(self.h)

proc setRightToLeft*(self: gen_qglyphrun_types.QGlyphRun, on: bool): void =
  fcQGlyphRun_setRightToLeft(self.h, on)

proc isRightToLeft*(self: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_isRightToLeft(self.h)

proc setFlag*(self: gen_qglyphrun_types.QGlyphRun, flag: cint): void =
  fcQGlyphRun_setFlagFlag(self.h, cint(flag))

proc setFlags*(self: gen_qglyphrun_types.QGlyphRun, flags: cint): void =
  fcQGlyphRun_setFlags(self.h, cint(flags))

proc flags*(self: gen_qglyphrun_types.QGlyphRun): cint =
  cint(fcQGlyphRun_flags(self.h))

proc setBoundingRect*(self: gen_qglyphrun_types.QGlyphRun, boundingRect: gen_qrect_types.QRectF): void =
  fcQGlyphRun_setBoundingRect(self.h, boundingRect.h)

proc boundingRect*(self: gen_qglyphrun_types.QGlyphRun): gen_qrect_types.QRectF =
  gen_qrect_types.QRectF(h: fcQGlyphRun_boundingRect(self.h))

proc stringIndexes*(self: gen_qglyphrun_types.QGlyphRun): seq[int64] =
  var v_ma = fcQGlyphRun_stringIndexes(self.h)
  var vx_ret = newSeq[int64](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[int64]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc setStringIndexes*(self: gen_qglyphrun_types.QGlyphRun, stringIndexes: openArray[int64]): void =
  var stringIndexes_CArray = newSeq[int64](len(stringIndexes))
  for i in 0..<len(stringIndexes):
    stringIndexes_CArray[i] = stringIndexes[i]

  fcQGlyphRun_setStringIndexes(self.h, struct_seaqt_array(len: csize_t(len(stringIndexes)), data: if len(stringIndexes) == 0: nil else: addr(stringIndexes_CArray[0])))

proc setSourceString*(self: gen_qglyphrun_types.QGlyphRun, sourceString: openArray[char]): void =
  fcQGlyphRun_setSourceString(self.h, struct_seaqt_string(data: if len(sourceString) > 0: addr sourceString[0] else: nil, len: csize_t(len(sourceString))))

proc sourceString*(self: gen_qglyphrun_types.QGlyphRun): string =
  let v_ms = fcQGlyphRun_sourceString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isEmpty*(self: gen_qglyphrun_types.QGlyphRun): bool =
  fcQGlyphRun_isEmpty(self.h)

proc setFlag*(self: gen_qglyphrun_types.QGlyphRun, flag: cint, enabled: bool): void =
  fcQGlyphRun_setFlagFlagEnabled(self.h, cint(flag), enabled)

proc create*(T: type gen_qglyphrun_types.QGlyphRun): gen_qglyphrun_types.QGlyphRun =
  let tmp = gen_qglyphrun_types.QGlyphRun(h: fcQGlyphRun_new())
  tmp
proc create*(T: type gen_qglyphrun_types.QGlyphRun,
    fromVal: gen_qglyphrun_types.QGlyphRun): gen_qglyphrun_types.QGlyphRun =
  let tmp = gen_qglyphrun_types.QGlyphRun(h: fcQGlyphRun_new2(fromVal.h))
  tmp
proc delete*(self: gen_qglyphrun_types.QGlyphRun) =
  fcQGlyphRun_delete(self.h)
