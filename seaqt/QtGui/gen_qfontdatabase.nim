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


type QFontDatabaseWritingSystemEnum* = distinct cint
template Any*(_: type QFontDatabaseWritingSystemEnum): untyped = 0
template Latin*(_: type QFontDatabaseWritingSystemEnum): untyped = 1
template Greek*(_: type QFontDatabaseWritingSystemEnum): untyped = 2
template Cyrillic*(_: type QFontDatabaseWritingSystemEnum): untyped = 3
template Armenian*(_: type QFontDatabaseWritingSystemEnum): untyped = 4
template Hebrew*(_: type QFontDatabaseWritingSystemEnum): untyped = 5
template Arabic*(_: type QFontDatabaseWritingSystemEnum): untyped = 6
template Syriac*(_: type QFontDatabaseWritingSystemEnum): untyped = 7
template Thaana*(_: type QFontDatabaseWritingSystemEnum): untyped = 8
template Devanagari*(_: type QFontDatabaseWritingSystemEnum): untyped = 9
template Bengali*(_: type QFontDatabaseWritingSystemEnum): untyped = 10
template Gurmukhi*(_: type QFontDatabaseWritingSystemEnum): untyped = 11
template Gujarati*(_: type QFontDatabaseWritingSystemEnum): untyped = 12
template Oriya*(_: type QFontDatabaseWritingSystemEnum): untyped = 13
template Tamil*(_: type QFontDatabaseWritingSystemEnum): untyped = 14
template Telugu*(_: type QFontDatabaseWritingSystemEnum): untyped = 15
template Kannada*(_: type QFontDatabaseWritingSystemEnum): untyped = 16
template Malayalam*(_: type QFontDatabaseWritingSystemEnum): untyped = 17
template Sinhala*(_: type QFontDatabaseWritingSystemEnum): untyped = 18
template Thai*(_: type QFontDatabaseWritingSystemEnum): untyped = 19
template Lao*(_: type QFontDatabaseWritingSystemEnum): untyped = 20
template Tibetan*(_: type QFontDatabaseWritingSystemEnum): untyped = 21
template Myanmar*(_: type QFontDatabaseWritingSystemEnum): untyped = 22
template Georgian*(_: type QFontDatabaseWritingSystemEnum): untyped = 23
template Khmer*(_: type QFontDatabaseWritingSystemEnum): untyped = 24
template SimplifiedChinese*(_: type QFontDatabaseWritingSystemEnum): untyped = 25
template TraditionalChinese*(_: type QFontDatabaseWritingSystemEnum): untyped = 26
template Japanese*(_: type QFontDatabaseWritingSystemEnum): untyped = 27
template Korean*(_: type QFontDatabaseWritingSystemEnum): untyped = 28
template Vietnamese*(_: type QFontDatabaseWritingSystemEnum): untyped = 29
template Symbol*(_: type QFontDatabaseWritingSystemEnum): untyped = 30
template Other*(_: type QFontDatabaseWritingSystemEnum): untyped = 30
template Ogham*(_: type QFontDatabaseWritingSystemEnum): untyped = 31
template Runic*(_: type QFontDatabaseWritingSystemEnum): untyped = 32
template Nko*(_: type QFontDatabaseWritingSystemEnum): untyped = 33
template WritingSystemsCount*(_: type QFontDatabaseWritingSystemEnum): untyped = 34


type QFontDatabaseSystemFontEnum* = distinct cint
template GeneralFont*(_: type QFontDatabaseSystemFontEnum): untyped = 0
template FixedFont*(_: type QFontDatabaseSystemFontEnum): untyped = 1
template TitleFont*(_: type QFontDatabaseSystemFontEnum): untyped = 2
template SmallestReadableFont*(_: type QFontDatabaseSystemFontEnum): untyped = 3


import ./gen_qfontdatabase_types
export gen_qfontdatabase_types

import
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qfont_types,
  ./gen_qfontinfo_types
export
  gen_qobjectdefs_types,
  gen_qfont_types,
  gen_qfontinfo_types

type cQFontDatabase*{.exportc: "QFontDatabase", incompleteStruct.} = object

proc fcQFontDatabase_standardSizes(): struct_seaqt_array {.importc: "QFontDatabase_standardSizes".}
proc fcQFontDatabase_writingSystems(): struct_seaqt_array {.importc: "QFontDatabase_writingSystems".}
proc fcQFontDatabase_writingSystemsFamily(family: struct_seaqt_string): struct_seaqt_array {.importc: "QFontDatabase_writingSystems_family".}
proc fcQFontDatabase_families(): struct_seaqt_array {.importc: "QFontDatabase_families".}
proc fcQFontDatabase_styles(family: struct_seaqt_string): struct_seaqt_array {.importc: "QFontDatabase_styles".}
proc fcQFontDatabase_pointSizesFamily(family: struct_seaqt_string): struct_seaqt_array {.importc: "QFontDatabase_pointSizes_family".}
proc fcQFontDatabase_smoothSizes(family: struct_seaqt_string, style: struct_seaqt_string): struct_seaqt_array {.importc: "QFontDatabase_smoothSizes".}
proc fcQFontDatabase_styleStringFont(font: pointer): struct_seaqt_string {.importc: "QFontDatabase_styleString_font".}
proc fcQFontDatabase_styleStringFontInfo(fontInfo: pointer): struct_seaqt_string {.importc: "QFontDatabase_styleString_fontInfo".}
proc fcQFontDatabase_font(family: struct_seaqt_string, style: struct_seaqt_string, pointSize: cint): pointer {.importc: "QFontDatabase_font".}
proc fcQFontDatabase_isBitmapScalableFamily(family: struct_seaqt_string): bool {.importc: "QFontDatabase_isBitmapScalable_family".}
proc fcQFontDatabase_isSmoothlyScalableFamily(family: struct_seaqt_string): bool {.importc: "QFontDatabase_isSmoothlyScalable_family".}
proc fcQFontDatabase_isScalableFamily(family: struct_seaqt_string): bool {.importc: "QFontDatabase_isScalable_family".}
proc fcQFontDatabase_isFixedPitchFamily(family: struct_seaqt_string): bool {.importc: "QFontDatabase_isFixedPitch_family".}
proc fcQFontDatabase_italic(family: struct_seaqt_string, style: struct_seaqt_string): bool {.importc: "QFontDatabase_italic".}
proc fcQFontDatabase_bold(family: struct_seaqt_string, style: struct_seaqt_string): bool {.importc: "QFontDatabase_bold".}
proc fcQFontDatabase_weight(family: struct_seaqt_string, style: struct_seaqt_string): cint {.importc: "QFontDatabase_weight".}
proc fcQFontDatabase_hasFamily(family: struct_seaqt_string): bool {.importc: "QFontDatabase_hasFamily".}
proc fcQFontDatabase_isPrivateFamily(family: struct_seaqt_string): bool {.importc: "QFontDatabase_isPrivateFamily".}
proc fcQFontDatabase_writingSystemName(writingSystem: cint): struct_seaqt_string {.importc: "QFontDatabase_writingSystemName".}
proc fcQFontDatabase_writingSystemSample(writingSystem: cint): struct_seaqt_string {.importc: "QFontDatabase_writingSystemSample".}
proc fcQFontDatabase_addApplicationFont(fileName: struct_seaqt_string): cint {.importc: "QFontDatabase_addApplicationFont".}
proc fcQFontDatabase_addApplicationFontFromData(fontData: struct_seaqt_string): cint {.importc: "QFontDatabase_addApplicationFontFromData".}
proc fcQFontDatabase_applicationFontFamilies(id: cint): struct_seaqt_array {.importc: "QFontDatabase_applicationFontFamilies".}
proc fcQFontDatabase_removeApplicationFont(id: cint): bool {.importc: "QFontDatabase_removeApplicationFont".}
proc fcQFontDatabase_removeAllApplicationFonts(): bool {.importc: "QFontDatabase_removeAllApplicationFonts".}
proc fcQFontDatabase_addApplicationFallbackFontFamily(script: cint, familyName: struct_seaqt_string): void {.importc: "QFontDatabase_addApplicationFallbackFontFamily".}
proc fcQFontDatabase_removeApplicationFallbackFontFamily(script: cint, familyName: struct_seaqt_string): bool {.importc: "QFontDatabase_removeApplicationFallbackFontFamily".}
proc fcQFontDatabase_setApplicationFallbackFontFamilies(param1: cint, familyNames: struct_seaqt_array): void {.importc: "QFontDatabase_setApplicationFallbackFontFamilies".}
proc fcQFontDatabase_applicationFallbackFontFamilies(script: cint): struct_seaqt_array {.importc: "QFontDatabase_applicationFallbackFontFamilies".}
proc fcQFontDatabase_addApplicationEmojiFontFamily(familyName: struct_seaqt_string): void {.importc: "QFontDatabase_addApplicationEmojiFontFamily".}
proc fcQFontDatabase_removeApplicationEmojiFontFamily(familyName: struct_seaqt_string): bool {.importc: "QFontDatabase_removeApplicationEmojiFontFamily".}
proc fcQFontDatabase_setApplicationEmojiFontFamilies(familyNames: struct_seaqt_array): void {.importc: "QFontDatabase_setApplicationEmojiFontFamilies".}
proc fcQFontDatabase_applicationEmojiFontFamilies(): struct_seaqt_array {.importc: "QFontDatabase_applicationEmojiFontFamilies".}
proc fcQFontDatabase_systemFont(typeVal: cint): pointer {.importc: "QFontDatabase_systemFont".}
proc fcQFontDatabase_familiesWritingSystem(writingSystem: cint): struct_seaqt_array {.importc: "QFontDatabase_families_writingSystem".}
proc fcQFontDatabase_pointSizesFamilyStyle(family: struct_seaqt_string, style: struct_seaqt_string): struct_seaqt_array {.importc: "QFontDatabase_pointSizes_family_style".}
proc fcQFontDatabase_isBitmapScalableFamilyStyle(family: struct_seaqt_string, style: struct_seaqt_string): bool {.importc: "QFontDatabase_isBitmapScalable_family_style".}
proc fcQFontDatabase_isSmoothlyScalableFamilyStyle(family: struct_seaqt_string, style: struct_seaqt_string): bool {.importc: "QFontDatabase_isSmoothlyScalable_family_style".}
proc fcQFontDatabase_isScalableFamilyStyle(family: struct_seaqt_string, style: struct_seaqt_string): bool {.importc: "QFontDatabase_isScalable_family_style".}
proc fcQFontDatabase_isFixedPitchFamilyStyle(family: struct_seaqt_string, style: struct_seaqt_string): bool {.importc: "QFontDatabase_isFixedPitch_family_style".}
proc fcQFontDatabase_new(): ptr cQFontDatabase {.importc: "QFontDatabase_new".}
proc fcQFontDatabase_staticMetaObject(): pointer {.importc: "QFontDatabase_staticMetaObject".}
proc fcQFontDatabase_delete(self: pointer) {.importc: "QFontDatabase_delete".}

proc standardSizes*(_: type gen_qfontdatabase_types.QFontDatabase): seq[cint] =
  var v_ma = fcQFontDatabase_standardSizes()
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc writingSystems*(_: type gen_qfontdatabase_types.QFontDatabase): seq[cint] =
  var v_ma = fcQFontDatabase_writingSystems()
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = cint(v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc writingSystems*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): seq[cint] =
  var v_ma = fcQFontDatabase_writingSystemsFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = cint(v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc families*(_: type gen_qfontdatabase_types.QFontDatabase): seq[string] =
  var v_ma = fcQFontDatabase_families()
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc styles*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): seq[string] =
  var v_ma = fcQFontDatabase_styles(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc pointSizes*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): seq[cint] =
  var v_ma = fcQFontDatabase_pointSizesFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc smoothSizes*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): seq[cint] =
  var v_ma = fcQFontDatabase_smoothSizes(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc styleString*(_: type gen_qfontdatabase_types.QFontDatabase, font: gen_qfont_types.QFont): string =
  let v_ms = fcQFontDatabase_styleStringFont(font.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc styleString*(_: type gen_qfontdatabase_types.QFontDatabase, fontInfo: gen_qfontinfo_types.QFontInfo): string =
  let v_ms = fcQFontDatabase_styleStringFontInfo(fontInfo.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc font*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char], pointSize: cint): gen_qfont_types.QFont =
  gen_qfont_types.QFont(h: fcQFontDatabase_font(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))), pointSize))

proc isBitmapScalable*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): bool =
  fcQFontDatabase_isBitmapScalableFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))

proc isSmoothlyScalable*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): bool =
  fcQFontDatabase_isSmoothlyScalableFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))

proc isScalable*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): bool =
  fcQFontDatabase_isScalableFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))

proc isFixedPitch*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): bool =
  fcQFontDatabase_isFixedPitchFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))

proc italic*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): bool =
  fcQFontDatabase_italic(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc bold*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): bool =
  fcQFontDatabase_bold(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc weight*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): cint =
  fcQFontDatabase_weight(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc hasFamily*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): bool =
  fcQFontDatabase_hasFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))

proc isPrivateFamily*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char]): bool =
  fcQFontDatabase_isPrivateFamily(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))))

proc writingSystemName*(_: type gen_qfontdatabase_types.QFontDatabase, writingSystem: cint): string =
  let v_ms = fcQFontDatabase_writingSystemName(cint(writingSystem))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc writingSystemSample*(_: type gen_qfontdatabase_types.QFontDatabase, writingSystem: cint): string =
  let v_ms = fcQFontDatabase_writingSystemSample(cint(writingSystem))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc addApplicationFont*(_: type gen_qfontdatabase_types.QFontDatabase, fileName: openArray[char]): cint =
  fcQFontDatabase_addApplicationFont(struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))))

proc addApplicationFontFromData*(_: type gen_qfontdatabase_types.QFontDatabase, fontData: openArray[byte]): cint =
  fcQFontDatabase_addApplicationFontFromData(struct_seaqt_string(data: if len(fontData) > 0: addr fontData[0] else: nil, len: csize_t(len(fontData))))

proc applicationFontFamilies*(_: type gen_qfontdatabase_types.QFontDatabase, id: cint): seq[string] =
  var v_ma = fcQFontDatabase_applicationFontFamilies(id)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc removeApplicationFont*(_: type gen_qfontdatabase_types.QFontDatabase, id: cint): bool =
  fcQFontDatabase_removeApplicationFont(id)

proc removeAllApplicationFonts*(_: type gen_qfontdatabase_types.QFontDatabase): bool =
  fcQFontDatabase_removeAllApplicationFonts()

proc addApplicationFallbackFontFamily*(_: type gen_qfontdatabase_types.QFontDatabase, script: cint, familyName: openArray[char]): void =
  fcQFontDatabase_addApplicationFallbackFontFamily(cint(script), struct_seaqt_string(data: if len(familyName) > 0: addr familyName[0] else: nil, len: csize_t(len(familyName))))

proc removeApplicationFallbackFontFamily*(_: type gen_qfontdatabase_types.QFontDatabase, script: cint, familyName: openArray[char]): bool =
  fcQFontDatabase_removeApplicationFallbackFontFamily(cint(script), struct_seaqt_string(data: if len(familyName) > 0: addr familyName[0] else: nil, len: csize_t(len(familyName))))

proc setApplicationFallbackFontFamilies*(_: type gen_qfontdatabase_types.QFontDatabase, param1: cint, familyNames: openArray[string]): void =
  var familyNames_CArray = newSeq[struct_seaqt_string](len(familyNames))
  for i in 0..<len(familyNames):
    familyNames_CArray[i] = struct_seaqt_string(data: if len(familyNames[i]) > 0: addr familyNames[i][0] else: nil, len: csize_t(len(familyNames[i])))

  fcQFontDatabase_setApplicationFallbackFontFamilies(cint(param1), struct_seaqt_array(len: csize_t(len(familyNames)), data: if len(familyNames) == 0: nil else: addr(familyNames_CArray[0])))

proc applicationFallbackFontFamilies*(_: type gen_qfontdatabase_types.QFontDatabase, script: cint): seq[string] =
  var v_ma = fcQFontDatabase_applicationFallbackFontFamilies(cint(script))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc addApplicationEmojiFontFamily*(_: type gen_qfontdatabase_types.QFontDatabase, familyName: openArray[char]): void =
  fcQFontDatabase_addApplicationEmojiFontFamily(struct_seaqt_string(data: if len(familyName) > 0: addr familyName[0] else: nil, len: csize_t(len(familyName))))

proc removeApplicationEmojiFontFamily*(_: type gen_qfontdatabase_types.QFontDatabase, familyName: openArray[char]): bool =
  fcQFontDatabase_removeApplicationEmojiFontFamily(struct_seaqt_string(data: if len(familyName) > 0: addr familyName[0] else: nil, len: csize_t(len(familyName))))

proc setApplicationEmojiFontFamilies*(_: type gen_qfontdatabase_types.QFontDatabase, familyNames: openArray[string]): void =
  var familyNames_CArray = newSeq[struct_seaqt_string](len(familyNames))
  for i in 0..<len(familyNames):
    familyNames_CArray[i] = struct_seaqt_string(data: if len(familyNames[i]) > 0: addr familyNames[i][0] else: nil, len: csize_t(len(familyNames[i])))

  fcQFontDatabase_setApplicationEmojiFontFamilies(struct_seaqt_array(len: csize_t(len(familyNames)), data: if len(familyNames) == 0: nil else: addr(familyNames_CArray[0])))

proc applicationEmojiFontFamilies*(_: type gen_qfontdatabase_types.QFontDatabase): seq[string] =
  var v_ma = fcQFontDatabase_applicationEmojiFontFamilies()
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc systemFont*(_: type gen_qfontdatabase_types.QFontDatabase, typeVal: cint): gen_qfont_types.QFont =
  gen_qfont_types.QFont(h: fcQFontDatabase_systemFont(cint(typeVal)))

proc families*(_: type gen_qfontdatabase_types.QFontDatabase, writingSystem: cint): seq[string] =
  var v_ma = fcQFontDatabase_familiesWritingSystem(cint(writingSystem))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc pointSizes*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): seq[cint] =
  var v_ma = fcQFontDatabase_pointSizesFamilyStyle(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc isBitmapScalable*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): bool =
  fcQFontDatabase_isBitmapScalableFamilyStyle(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc isSmoothlyScalable*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): bool =
  fcQFontDatabase_isSmoothlyScalableFamilyStyle(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc isScalable*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): bool =
  fcQFontDatabase_isScalableFamilyStyle(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc isFixedPitch*(_: type gen_qfontdatabase_types.QFontDatabase, family: openArray[char], style: openArray[char]): bool =
  fcQFontDatabase_isFixedPitchFamilyStyle(struct_seaqt_string(data: if len(family) > 0: addr family[0] else: nil, len: csize_t(len(family))), struct_seaqt_string(data: if len(style) > 0: addr style[0] else: nil, len: csize_t(len(style))))

proc create*(T: type gen_qfontdatabase_types.QFontDatabase): gen_qfontdatabase_types.QFontDatabase =
  let tmp = gen_qfontdatabase_types.QFontDatabase(h: fcQFontDatabase_new())
  tmp
proc staticMetaObject*(_: type gen_qfontdatabase_types.QFontDatabase): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQFontDatabase_staticMetaObject())
proc delete*(self: gen_qfontdatabase_types.QFontDatabase) =
  fcQFontDatabase_delete(self.h)
