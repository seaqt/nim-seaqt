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


{.compile("gen_qcameraviewfindersettingscontrol.cpp", QtMultimediaCFlags).}


type QCameraViewfinderSettingsControlViewfinderParameterEnum* = distinct cint
template Resolution*(_: type QCameraViewfinderSettingsControlViewfinderParameterEnum): untyped = 0
template PixelAspectRatio*(_: type QCameraViewfinderSettingsControlViewfinderParameterEnum): untyped = 1
template MinimumFrameRate*(_: type QCameraViewfinderSettingsControlViewfinderParameterEnum): untyped = 2
template MaximumFrameRate*(_: type QCameraViewfinderSettingsControlViewfinderParameterEnum): untyped = 3
template PixelFormat*(_: type QCameraViewfinderSettingsControlViewfinderParameterEnum): untyped = 4
template UserParameter*(_: type QCameraViewfinderSettingsControlViewfinderParameterEnum): untyped = 1000


import ./gen_qcameraviewfindersettingscontrol_types
export gen_qcameraviewfindersettingscontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qvariant_types,
  ./gen_qcameraviewfindersettings_types,
  ./gen_qmediacontrol
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qvariant_types,
  gen_qcameraviewfindersettings_types,
  gen_qmediacontrol

type cQCameraViewfinderSettingsControl*{.exportc: "QCameraViewfinderSettingsControl", incompleteStruct.} = object
type cQCameraViewfinderSettingsControl2*{.exportc: "QCameraViewfinderSettingsControl2", incompleteStruct.} = object

proc fcQCameraViewfinderSettingsControl_metaObject(self: pointer): pointer {.importc: "QCameraViewfinderSettingsControl_metaObject".}
proc fcQCameraViewfinderSettingsControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraViewfinderSettingsControl_metacast".}
proc fcQCameraViewfinderSettingsControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraViewfinderSettingsControl_metacall".}
proc fcQCameraViewfinderSettingsControl_trS(s: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl_tr_s".}
proc fcQCameraViewfinderSettingsControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl_trUtf8_s".}
proc fcQCameraViewfinderSettingsControl_isViewfinderParameterSupported(self: pointer, parameter: cint): bool {.importc: "QCameraViewfinderSettingsControl_isViewfinderParameterSupported".}
proc fcQCameraViewfinderSettingsControl_viewfinderParameter(self: pointer, parameter: cint): pointer {.importc: "QCameraViewfinderSettingsControl_viewfinderParameter".}
proc fcQCameraViewfinderSettingsControl_setViewfinderParameter(self: pointer, parameter: cint, value: pointer): void {.importc: "QCameraViewfinderSettingsControl_setViewfinderParameter".}
proc fcQCameraViewfinderSettingsControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl_tr_s_c".}
proc fcQCameraViewfinderSettingsControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl_tr_s_c_n".}
proc fcQCameraViewfinderSettingsControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl_trUtf8_s_c".}
proc fcQCameraViewfinderSettingsControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl_trUtf8_s_c_n".}
proc fcQCameraViewfinderSettingsControl_protectedbase_sender(self: pointer): pointer {.importc: "QCameraViewfinderSettingsControl_protectedbase_sender".}
proc fcQCameraViewfinderSettingsControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraViewfinderSettingsControl_protectedbase_senderSignalIndex".}
proc fcQCameraViewfinderSettingsControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraViewfinderSettingsControl_protectedbase_receivers".}
proc fcQCameraViewfinderSettingsControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraViewfinderSettingsControl_protectedbase_isSignalConnected".}
proc fcQCameraViewfinderSettingsControl_staticMetaObject(): pointer {.importc: "QCameraViewfinderSettingsControl_staticMetaObject".}
proc fcQCameraViewfinderSettingsControl_delete(self: pointer) {.importc: "QCameraViewfinderSettingsControl_delete".}
proc fcQCameraViewfinderSettingsControl2_metaObject(self: pointer): pointer {.importc: "QCameraViewfinderSettingsControl2_metaObject".}
proc fcQCameraViewfinderSettingsControl2_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraViewfinderSettingsControl2_metacast".}
proc fcQCameraViewfinderSettingsControl2_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraViewfinderSettingsControl2_metacall".}
proc fcQCameraViewfinderSettingsControl2_trS(s: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl2_tr_s".}
proc fcQCameraViewfinderSettingsControl2_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl2_trUtf8_s".}
proc fcQCameraViewfinderSettingsControl2_supportedViewfinderSettings(self: pointer): struct_seaqt_array {.importc: "QCameraViewfinderSettingsControl2_supportedViewfinderSettings".}
proc fcQCameraViewfinderSettingsControl2_viewfinderSettings(self: pointer): pointer {.importc: "QCameraViewfinderSettingsControl2_viewfinderSettings".}
proc fcQCameraViewfinderSettingsControl2_setViewfinderSettings(self: pointer, settings: pointer): void {.importc: "QCameraViewfinderSettingsControl2_setViewfinderSettings".}
proc fcQCameraViewfinderSettingsControl2_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl2_tr_s_c".}
proc fcQCameraViewfinderSettingsControl2_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl2_tr_s_c_n".}
proc fcQCameraViewfinderSettingsControl2_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl2_trUtf8_s_c".}
proc fcQCameraViewfinderSettingsControl2_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraViewfinderSettingsControl2_trUtf8_s_c_n".}
proc fcQCameraViewfinderSettingsControl2_protectedbase_sender(self: pointer): pointer {.importc: "QCameraViewfinderSettingsControl2_protectedbase_sender".}
proc fcQCameraViewfinderSettingsControl2_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraViewfinderSettingsControl2_protectedbase_senderSignalIndex".}
proc fcQCameraViewfinderSettingsControl2_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraViewfinderSettingsControl2_protectedbase_receivers".}
proc fcQCameraViewfinderSettingsControl2_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraViewfinderSettingsControl2_protectedbase_isSignalConnected".}
proc fcQCameraViewfinderSettingsControl2_staticMetaObject(): pointer {.importc: "QCameraViewfinderSettingsControl2_staticMetaObject".}
proc fcQCameraViewfinderSettingsControl2_delete(self: pointer) {.importc: "QCameraViewfinderSettingsControl2_delete".}

proc metaObject*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraViewfinderSettingsControl_metaObject(self.h))

proc metacast*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, param1: cstring): pointer =
  fcQCameraViewfinderSettingsControl_metacast(self.h, param1)

proc metacall*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraViewfinderSettingsControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, s: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, s: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isViewfinderParameterSupported*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, parameter: cint): bool =
  fcQCameraViewfinderSettingsControl_isViewfinderParameterSupported(self.h, cint(parameter))

proc viewfinderParameter*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, parameter: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQCameraViewfinderSettingsControl_viewfinderParameter(self.h, cint(parameter)))

proc setViewfinderParameter*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, parameter: cint, value: gen_qvariant_types.QVariant): void =
  fcQCameraViewfinderSettingsControl_setViewfinderParameter(self.h, cint(parameter), value.h)

proc tr*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraViewfinderSettingsControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraViewfinderSettingsControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraViewfinderSettingsControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl): cint =
  fcQCameraViewfinderSettingsControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, signal: cstring): cint =
  fcQCameraViewfinderSettingsControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraViewfinderSettingsControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraViewfinderSettingsControl_staticMetaObject())
proc delete*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl) =
  fcQCameraViewfinderSettingsControl_delete(self.h)
proc metaObject*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraViewfinderSettingsControl2_metaObject(self.h))

proc metacast*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, param1: cstring): pointer =
  fcQCameraViewfinderSettingsControl2_metacast(self.h, param1)

proc metacall*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraViewfinderSettingsControl2_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, s: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl2_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, s: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl2_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedViewfinderSettings*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2): seq[gen_qcameraviewfindersettings_types.QCameraViewfinderSettings] =
  var v_ma = fcQCameraViewfinderSettingsControl2_supportedViewfinderSettings(self.h)
  var vx_ret = newSeq[gen_qcameraviewfindersettings_types.QCameraViewfinderSettings](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qcameraviewfindersettings_types.QCameraViewfinderSettings(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc viewfinderSettings*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2): gen_qcameraviewfindersettings_types.QCameraViewfinderSettings =
  gen_qcameraviewfindersettings_types.QCameraViewfinderSettings(h: fcQCameraViewfinderSettingsControl2_viewfinderSettings(self.h))

proc setViewfinderSettings*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, settings: gen_qcameraviewfindersettings_types.QCameraViewfinderSettings): void =
  fcQCameraViewfinderSettingsControl2_setViewfinderSettings(self.h, settings.h)

proc tr*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, s: cstring, c: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl2_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraViewfinderSettingsControl2_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, s: cstring, c: cstring): string =
  let v_ms = fcQCameraViewfinderSettingsControl2_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraViewfinderSettingsControl2_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraViewfinderSettingsControl2_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2): cint =
  fcQCameraViewfinderSettingsControl2_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, signal: cstring): cint =
  fcQCameraViewfinderSettingsControl2_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraViewfinderSettingsControl2_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraViewfinderSettingsControl2_staticMetaObject())
proc delete*(self: gen_qcameraviewfindersettingscontrol_types.QCameraViewfinderSettingsControl2) =
  fcQCameraViewfinderSettingsControl2_delete(self.h)
