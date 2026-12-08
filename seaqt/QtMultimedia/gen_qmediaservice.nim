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


{.compile("gen_qmediaservice.cpp", QtMultimediaCFlags).}


import ./gen_qmediaservice_types
export gen_qmediaservice_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ./gen_qmediacontrol_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qmediacontrol_types

type cQMediaService*{.exportc: "QMediaService", incompleteStruct.} = object

proc fcQMediaService_metaObject(self: pointer): pointer {.importc: "QMediaService_metaObject".}
proc fcQMediaService_metacast(self: pointer, param1: cstring): pointer {.importc: "QMediaService_metacast".}
proc fcQMediaService_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QMediaService_metacall".}
proc fcQMediaService_trS(s: cstring): struct_seaqt_string {.importc: "QMediaService_tr_s".}
proc fcQMediaService_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QMediaService_trUtf8_s".}
proc fcQMediaService_requestControl(self: pointer, name: cstring): pointer {.importc: "QMediaService_requestControl".}
proc fcQMediaService_releaseControl(self: pointer, control: pointer): void {.importc: "QMediaService_releaseControl".}
proc fcQMediaService_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaService_tr_s_c".}
proc fcQMediaService_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaService_tr_s_c_n".}
proc fcQMediaService_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaService_trUtf8_s_c".}
proc fcQMediaService_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaService_trUtf8_s_c_n".}
proc fcQMediaService_protectedbase_sender(self: pointer): pointer {.importc: "QMediaService_protectedbase_sender".}
proc fcQMediaService_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QMediaService_protectedbase_senderSignalIndex".}
proc fcQMediaService_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QMediaService_protectedbase_receivers".}
proc fcQMediaService_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QMediaService_protectedbase_isSignalConnected".}
proc fcQMediaService_staticMetaObject(): pointer {.importc: "QMediaService_staticMetaObject".}
proc fcQMediaService_delete(self: pointer) {.importc: "QMediaService_delete".}

proc metaObject*(self: gen_qmediaservice_types.QMediaService): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaService_metaObject(self.h))

proc metacast*(self: gen_qmediaservice_types.QMediaService, param1: cstring): pointer =
  fcQMediaService_metacast(self.h, param1)

proc metacall*(self: gen_qmediaservice_types.QMediaService, param1: cint, param2: cint, param3: pointer): cint =
  fcQMediaService_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qmediaservice_types.QMediaService, s: cstring): string =
  let v_ms = fcQMediaService_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaservice_types.QMediaService, s: cstring): string =
  let v_ms = fcQMediaService_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc requestControl*(self: gen_qmediaservice_types.QMediaService, name: cstring): gen_qmediacontrol_types.QMediaControl =
  gen_qmediacontrol_types.QMediaControl(h: fcQMediaService_requestControl(self.h, name))

proc releaseControl*(self: gen_qmediaservice_types.QMediaService, control: gen_qmediacontrol_types.QMediaControl): void =
  fcQMediaService_releaseControl(self.h, control.h)

proc tr*(_: type gen_qmediaservice_types.QMediaService, s: cstring, c: cstring): string =
  let v_ms = fcQMediaService_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qmediaservice_types.QMediaService, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaService_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaservice_types.QMediaService, s: cstring, c: cstring): string =
  let v_ms = fcQMediaService_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediaservice_types.QMediaService, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaService_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qmediaservice_types.QMediaService): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQMediaService_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qmediaservice_types.QMediaService): cint =
  fcQMediaService_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qmediaservice_types.QMediaService, signal: cstring): cint =
  fcQMediaService_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qmediaservice_types.QMediaService, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQMediaService_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qmediaservice_types.QMediaService): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaService_staticMetaObject())
proc delete*(self: gen_qmediaservice_types.QMediaService) =
  fcQMediaService_delete(self.h)
