import ./qtmultimedia_pkg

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


{.compile("gen_qaudioencodersettingscontrol.cpp", QtMultimediaCFlags).}


import ./gen_qaudioencodersettingscontrol_types
export gen_qaudioencodersettingscontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qmediacontrol,
  ./gen_qmediaencodersettings_types
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qmediacontrol,
  gen_qmediaencodersettings_types

type cQAudioEncoderSettingsControl*{.exportc: "QAudioEncoderSettingsControl", incompleteStruct.} = object

proc fcQAudioEncoderSettingsControl_metaObject(self: pointer): pointer {.importc: "QAudioEncoderSettingsControl_metaObject".}
proc fcQAudioEncoderSettingsControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QAudioEncoderSettingsControl_metacast".}
proc fcQAudioEncoderSettingsControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QAudioEncoderSettingsControl_metacall".}
proc fcQAudioEncoderSettingsControl_trS(s: cstring): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_tr_s".}
proc fcQAudioEncoderSettingsControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_trUtf8_s".}
proc fcQAudioEncoderSettingsControl_supportedAudioCodecs(self: pointer): struct_seaqt_array {.importc: "QAudioEncoderSettingsControl_supportedAudioCodecs".}
proc fcQAudioEncoderSettingsControl_codecDescription(self: pointer, codecName: struct_seaqt_string): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_codecDescription".}
proc fcQAudioEncoderSettingsControl_supportedSampleRates(self: pointer, settings: pointer, continuous: ptr bool): struct_seaqt_array {.importc: "QAudioEncoderSettingsControl_supportedSampleRates".}
proc fcQAudioEncoderSettingsControl_audioSettings(self: pointer): pointer {.importc: "QAudioEncoderSettingsControl_audioSettings".}
proc fcQAudioEncoderSettingsControl_setAudioSettings(self: pointer, settings: pointer): void {.importc: "QAudioEncoderSettingsControl_setAudioSettings".}
proc fcQAudioEncoderSettingsControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_tr_s_c".}
proc fcQAudioEncoderSettingsControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_tr_s_c_n".}
proc fcQAudioEncoderSettingsControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_trUtf8_s_c".}
proc fcQAudioEncoderSettingsControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QAudioEncoderSettingsControl_trUtf8_s_c_n".}
proc fcQAudioEncoderSettingsControl_protectedbase_sender(self: pointer): pointer {.importc: "QAudioEncoderSettingsControl_protectedbase_sender".}
proc fcQAudioEncoderSettingsControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QAudioEncoderSettingsControl_protectedbase_senderSignalIndex".}
proc fcQAudioEncoderSettingsControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QAudioEncoderSettingsControl_protectedbase_receivers".}
proc fcQAudioEncoderSettingsControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QAudioEncoderSettingsControl_protectedbase_isSignalConnected".}
proc fcQAudioEncoderSettingsControl_staticMetaObject(): pointer {.importc: "QAudioEncoderSettingsControl_staticMetaObject".}
proc fcQAudioEncoderSettingsControl_delete(self: pointer) {.importc: "QAudioEncoderSettingsControl_delete".}

proc metaObject*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAudioEncoderSettingsControl_metaObject(self.h))

proc metacast*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, param1: cstring): pointer =
  fcQAudioEncoderSettingsControl_metacast(self.h, param1)

proc metacall*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQAudioEncoderSettingsControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, s: cstring): string =
  let v_ms = fcQAudioEncoderSettingsControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, s: cstring): string =
  let v_ms = fcQAudioEncoderSettingsControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedAudioCodecs*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl): seq[string] =
  var v_ma = fcQAudioEncoderSettingsControl_supportedAudioCodecs(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc codecDescription*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, codecName: openArray[char]): string =
  let v_ms = fcQAudioEncoderSettingsControl_codecDescription(self.h, struct_seaqt_string(data: if len(codecName) > 0: addr codecName[0] else: nil, len: csize_t(len(codecName))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedSampleRates*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, settings: gen_qmediaencodersettings_types.QAudioEncoderSettings, continuous: ptr bool): seq[cint] =
  var v_ma = fcQAudioEncoderSettingsControl_supportedSampleRates(self.h, settings.h, continuous)
  var vx_ret = newSeq[cint](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[cint]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = v_outCast[i]
  c_free(v_ma.data)
  vx_ret

proc audioSettings*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl): gen_qmediaencodersettings_types.QAudioEncoderSettings =
  gen_qmediaencodersettings_types.QAudioEncoderSettings(h: fcQAudioEncoderSettingsControl_audioSettings(self.h))

proc setAudioSettings*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, settings: gen_qmediaencodersettings_types.QAudioEncoderSettings): void =
  fcQAudioEncoderSettingsControl_setAudioSettings(self.h, settings.h)

proc tr*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, s: cstring, c: cstring): string =
  let v_ms = fcQAudioEncoderSettingsControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAudioEncoderSettingsControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, s: cstring, c: cstring): string =
  let v_ms = fcQAudioEncoderSettingsControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQAudioEncoderSettingsControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQAudioEncoderSettingsControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl): cint =
  fcQAudioEncoderSettingsControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, signal: cstring): cint =
  fcQAudioEncoderSettingsControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQAudioEncoderSettingsControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQAudioEncoderSettingsControl_staticMetaObject())
proc delete*(self: gen_qaudioencodersettingscontrol_types.QAudioEncoderSettingsControl) =
  fcQAudioEncoderSettingsControl_delete(self.h)
