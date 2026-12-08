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


type QStaticTextPerformanceHintEnum* = distinct cint
template ModerateCaching*(_: type QStaticTextPerformanceHintEnum): untyped = 0
template AggressiveCaching*(_: type QStaticTextPerformanceHintEnum): untyped = 1


import ./gen_qstatictext_types
export gen_qstatictext_types

import
  ../QtCore/gen_qsize_types,
  ./gen_qfont_types,
  ./gen_qtextoption_types,
  ./gen_qtransform_types
export
  gen_qsize_types,
  gen_qfont_types,
  gen_qtextoption_types,
  gen_qtransform_types

type cQStaticText*{.exportc: "QStaticText", incompleteStruct.} = object

proc fcQStaticText_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QStaticText_operatorAssign".}
proc fcQStaticText_swap(self: pointer, other: pointer): void {.importc: "QStaticText_swap".}
proc fcQStaticText_setText(self: pointer, text: struct_seaqt_string): void {.importc: "QStaticText_setText".}
proc fcQStaticText_text(self: pointer): struct_seaqt_string {.importc: "QStaticText_text".}
proc fcQStaticText_setTextFormat(self: pointer, textFormat: cint): void {.importc: "QStaticText_setTextFormat".}
proc fcQStaticText_textFormat(self: pointer): cint {.importc: "QStaticText_textFormat".}
proc fcQStaticText_setTextWidth(self: pointer, textWidth: float64): void {.importc: "QStaticText_setTextWidth".}
proc fcQStaticText_textWidth(self: pointer): float64 {.importc: "QStaticText_textWidth".}
proc fcQStaticText_setTextOption(self: pointer, textOption: pointer): void {.importc: "QStaticText_setTextOption".}
proc fcQStaticText_textOption(self: pointer): pointer {.importc: "QStaticText_textOption".}
proc fcQStaticText_size(self: pointer): pointer {.importc: "QStaticText_size".}
proc fcQStaticText_prepare(self: pointer): void {.importc: "QStaticText_prepare".}
proc fcQStaticText_setPerformanceHint(self: pointer, performanceHint: cint): void {.importc: "QStaticText_setPerformanceHint".}
proc fcQStaticText_performanceHint(self: pointer): cint {.importc: "QStaticText_performanceHint".}
proc fcQStaticText_operatorEqual(self: pointer, param1: pointer): bool {.importc: "QStaticText_operatorEqual".}
proc fcQStaticText_operatorNotEqual(self: pointer, param1: pointer): bool {.importc: "QStaticText_operatorNotEqual".}
proc fcQStaticText_prepareMatrix(self: pointer, matrix: pointer): void {.importc: "QStaticText_prepare_matrix".}
proc fcQStaticText_prepareMatrixFont(self: pointer, matrix: pointer, font: pointer): void {.importc: "QStaticText_prepare_matrix_font".}
proc fcQStaticText_new(): ptr cQStaticText {.importc: "QStaticText_new".}
proc fcQStaticText_new2(text: struct_seaqt_string): ptr cQStaticText {.importc: "QStaticText_new_text".}
proc fcQStaticText_new3(fromVal: pointer): ptr cQStaticText {.importc: "QStaticText_new_from".}
proc fcQStaticText_delete(self: pointer) {.importc: "QStaticText_delete".}

proc operatorAssign*(self: gen_qstatictext_types.QStaticText, fromVal: gen_qstatictext_types.QStaticText): void =
  fcQStaticText_operatorAssign(self.h, fromVal.h)

proc swap*(self: gen_qstatictext_types.QStaticText, other: gen_qstatictext_types.QStaticText): void =
  fcQStaticText_swap(self.h, other.h)

proc setText*(self: gen_qstatictext_types.QStaticText, text: openArray[char]): void =
  fcQStaticText_setText(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc text*(self: gen_qstatictext_types.QStaticText): string =
  let v_ms = fcQStaticText_text(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setTextFormat*(self: gen_qstatictext_types.QStaticText, textFormat: cint): void =
  fcQStaticText_setTextFormat(self.h, cint(textFormat))

proc textFormat*(self: gen_qstatictext_types.QStaticText): cint =
  cint(fcQStaticText_textFormat(self.h))

proc setTextWidth*(self: gen_qstatictext_types.QStaticText, textWidth: float64): void =
  fcQStaticText_setTextWidth(self.h, textWidth)

proc textWidth*(self: gen_qstatictext_types.QStaticText): float64 =
  fcQStaticText_textWidth(self.h)

proc setTextOption*(self: gen_qstatictext_types.QStaticText, textOption: gen_qtextoption_types.QTextOption): void =
  fcQStaticText_setTextOption(self.h, textOption.h)

proc textOption*(self: gen_qstatictext_types.QStaticText): gen_qtextoption_types.QTextOption =
  gen_qtextoption_types.QTextOption(h: fcQStaticText_textOption(self.h))

proc size*(self: gen_qstatictext_types.QStaticText): gen_qsize_types.QSizeF =
  gen_qsize_types.QSizeF(h: fcQStaticText_size(self.h))

proc prepare*(self: gen_qstatictext_types.QStaticText): void =
  fcQStaticText_prepare(self.h)

proc setPerformanceHint*(self: gen_qstatictext_types.QStaticText, performanceHint: cint): void =
  fcQStaticText_setPerformanceHint(self.h, cint(performanceHint))

proc performanceHint*(self: gen_qstatictext_types.QStaticText): cint =
  cint(fcQStaticText_performanceHint(self.h))

proc operatorEqual*(self: gen_qstatictext_types.QStaticText, param1: gen_qstatictext_types.QStaticText): bool =
  fcQStaticText_operatorEqual(self.h, param1.h)

proc operatorNotEqual*(self: gen_qstatictext_types.QStaticText, param1: gen_qstatictext_types.QStaticText): bool =
  fcQStaticText_operatorNotEqual(self.h, param1.h)

proc prepare*(self: gen_qstatictext_types.QStaticText, matrix: gen_qtransform_types.QTransform): void =
  fcQStaticText_prepareMatrix(self.h, matrix.h)

proc prepare*(self: gen_qstatictext_types.QStaticText, matrix: gen_qtransform_types.QTransform, font: gen_qfont_types.QFont): void =
  fcQStaticText_prepareMatrixFont(self.h, matrix.h, font.h)

proc create*(T: type gen_qstatictext_types.QStaticText): gen_qstatictext_types.QStaticText =
  let tmp = gen_qstatictext_types.QStaticText(h: fcQStaticText_new())
  tmp
proc create*(T: type gen_qstatictext_types.QStaticText,
    text: openArray[char]): gen_qstatictext_types.QStaticText =
  let tmp = gen_qstatictext_types.QStaticText(h: fcQStaticText_new2(struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text)))))
  tmp
proc create*(T: type gen_qstatictext_types.QStaticText,
    fromVal: gen_qstatictext_types.QStaticText): gen_qstatictext_types.QStaticText =
  let tmp = gen_qstatictext_types.QStaticText(h: fcQStaticText_new3(fromVal.h))
  tmp
proc delete*(self: gen_qstatictext_types.QStaticText) =
  fcQStaticText_delete(self.h)
