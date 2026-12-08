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


{.compile("gen_qcamerainfocontrol.cpp", QtMultimediaCFlags).}


import ./gen_qcamerainfocontrol_types
export gen_qcamerainfocontrol_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qmediacontrol
export
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qmediacontrol

type cQCameraInfoControl*{.exportc: "QCameraInfoControl", incompleteStruct.} = object

proc fcQCameraInfoControl_metaObject(self: pointer): pointer {.importc: "QCameraInfoControl_metaObject".}
proc fcQCameraInfoControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QCameraInfoControl_metacast".}
proc fcQCameraInfoControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QCameraInfoControl_metacall".}
proc fcQCameraInfoControl_trS(s: cstring): struct_seaqt_string {.importc: "QCameraInfoControl_tr_s".}
proc fcQCameraInfoControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QCameraInfoControl_trUtf8_s".}
proc fcQCameraInfoControl_cameraPosition(self: pointer, deviceName: struct_seaqt_string): cint {.importc: "QCameraInfoControl_cameraPosition".}
proc fcQCameraInfoControl_cameraOrientation(self: pointer, deviceName: struct_seaqt_string): cint {.importc: "QCameraInfoControl_cameraOrientation".}
proc fcQCameraInfoControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraInfoControl_tr_s_c".}
proc fcQCameraInfoControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraInfoControl_tr_s_c_n".}
proc fcQCameraInfoControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QCameraInfoControl_trUtf8_s_c".}
proc fcQCameraInfoControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QCameraInfoControl_trUtf8_s_c_n".}
proc fcQCameraInfoControl_protectedbase_sender(self: pointer): pointer {.importc: "QCameraInfoControl_protectedbase_sender".}
proc fcQCameraInfoControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QCameraInfoControl_protectedbase_senderSignalIndex".}
proc fcQCameraInfoControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QCameraInfoControl_protectedbase_receivers".}
proc fcQCameraInfoControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QCameraInfoControl_protectedbase_isSignalConnected".}
proc fcQCameraInfoControl_staticMetaObject(): pointer {.importc: "QCameraInfoControl_staticMetaObject".}
proc fcQCameraInfoControl_delete(self: pointer) {.importc: "QCameraInfoControl_delete".}

proc metaObject*(self: gen_qcamerainfocontrol_types.QCameraInfoControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraInfoControl_metaObject(self.h))

proc metacast*(self: gen_qcamerainfocontrol_types.QCameraInfoControl, param1: cstring): pointer =
  fcQCameraInfoControl_metacast(self.h, param1)

proc metacall*(self: gen_qcamerainfocontrol_types.QCameraInfoControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQCameraInfoControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl, s: cstring): string =
  let v_ms = fcQCameraInfoControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl, s: cstring): string =
  let v_ms = fcQCameraInfoControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc cameraPosition*(self: gen_qcamerainfocontrol_types.QCameraInfoControl, deviceName: openArray[char]): cint =
  cint(fcQCameraInfoControl_cameraPosition(self.h, struct_seaqt_string(data: if len(deviceName) > 0: addr deviceName[0] else: nil, len: csize_t(len(deviceName)))))

proc cameraOrientation*(self: gen_qcamerainfocontrol_types.QCameraInfoControl, deviceName: openArray[char]): cint =
  fcQCameraInfoControl_cameraOrientation(self.h, struct_seaqt_string(data: if len(deviceName) > 0: addr deviceName[0] else: nil, len: csize_t(len(deviceName))))

proc tr*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraInfoControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraInfoControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl, s: cstring, c: cstring): string =
  let v_ms = fcQCameraInfoControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQCameraInfoControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qcamerainfocontrol_types.QCameraInfoControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQCameraInfoControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qcamerainfocontrol_types.QCameraInfoControl): cint =
  fcQCameraInfoControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qcamerainfocontrol_types.QCameraInfoControl, signal: cstring): cint =
  fcQCameraInfoControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qcamerainfocontrol_types.QCameraInfoControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQCameraInfoControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qcamerainfocontrol_types.QCameraInfoControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCameraInfoControl_staticMetaObject())
proc delete*(self: gen_qcamerainfocontrol_types.QCameraInfoControl) =
  fcQCameraInfoControl_delete(self.h)
