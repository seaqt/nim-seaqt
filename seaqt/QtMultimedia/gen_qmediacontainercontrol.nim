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


{.compile("gen_qmediacontainercontrol.cpp", QtMultimediaCFlags).}


import ./gen_qmediacontainercontrol_types
export gen_qmediacontainercontrol_types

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

type cQMediaContainerControl*{.exportc: "QMediaContainerControl", incompleteStruct.} = object

proc fcQMediaContainerControl_metaObject(self: pointer): pointer {.importc: "QMediaContainerControl_metaObject".}
proc fcQMediaContainerControl_metacast(self: pointer, param1: cstring): pointer {.importc: "QMediaContainerControl_metacast".}
proc fcQMediaContainerControl_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QMediaContainerControl_metacall".}
proc fcQMediaContainerControl_trS(s: cstring): struct_seaqt_string {.importc: "QMediaContainerControl_tr_s".}
proc fcQMediaContainerControl_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QMediaContainerControl_trUtf8_s".}
proc fcQMediaContainerControl_supportedContainers(self: pointer): struct_seaqt_array {.importc: "QMediaContainerControl_supportedContainers".}
proc fcQMediaContainerControl_containerFormat(self: pointer): struct_seaqt_string {.importc: "QMediaContainerControl_containerFormat".}
proc fcQMediaContainerControl_setContainerFormat(self: pointer, format: struct_seaqt_string): void {.importc: "QMediaContainerControl_setContainerFormat".}
proc fcQMediaContainerControl_containerDescription(self: pointer, formatMimeType: struct_seaqt_string): struct_seaqt_string {.importc: "QMediaContainerControl_containerDescription".}
proc fcQMediaContainerControl_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaContainerControl_tr_s_c".}
proc fcQMediaContainerControl_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaContainerControl_tr_s_c_n".}
proc fcQMediaContainerControl_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QMediaContainerControl_trUtf8_s_c".}
proc fcQMediaContainerControl_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QMediaContainerControl_trUtf8_s_c_n".}
proc fcQMediaContainerControl_protectedbase_sender(self: pointer): pointer {.importc: "QMediaContainerControl_protectedbase_sender".}
proc fcQMediaContainerControl_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QMediaContainerControl_protectedbase_senderSignalIndex".}
proc fcQMediaContainerControl_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QMediaContainerControl_protectedbase_receivers".}
proc fcQMediaContainerControl_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QMediaContainerControl_protectedbase_isSignalConnected".}
proc fcQMediaContainerControl_staticMetaObject(): pointer {.importc: "QMediaContainerControl_staticMetaObject".}
proc fcQMediaContainerControl_delete(self: pointer) {.importc: "QMediaContainerControl_delete".}

proc metaObject*(self: gen_qmediacontainercontrol_types.QMediaContainerControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaContainerControl_metaObject(self.h))

proc metacast*(self: gen_qmediacontainercontrol_types.QMediaContainerControl, param1: cstring): pointer =
  fcQMediaContainerControl_metacast(self.h, param1)

proc metacall*(self: gen_qmediacontainercontrol_types.QMediaContainerControl, param1: cint, param2: cint, param3: pointer): cint =
  fcQMediaContainerControl_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl, s: cstring): string =
  let v_ms = fcQMediaContainerControl_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl, s: cstring): string =
  let v_ms = fcQMediaContainerControl_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc supportedContainers*(self: gen_qmediacontainercontrol_types.QMediaContainerControl): seq[string] =
  var v_ma = fcQMediaContainerControl_supportedContainers(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc containerFormat*(self: gen_qmediacontainercontrol_types.QMediaContainerControl): string =
  let v_ms = fcQMediaContainerControl_containerFormat(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setContainerFormat*(self: gen_qmediacontainercontrol_types.QMediaContainerControl, format: openArray[char]): void =
  fcQMediaContainerControl_setContainerFormat(self.h, struct_seaqt_string(data: if len(format) > 0: addr format[0] else: nil, len: csize_t(len(format))))

proc containerDescription*(self: gen_qmediacontainercontrol_types.QMediaContainerControl, formatMimeType: openArray[char]): string =
  let v_ms = fcQMediaContainerControl_containerDescription(self.h, struct_seaqt_string(data: if len(formatMimeType) > 0: addr formatMimeType[0] else: nil, len: csize_t(len(formatMimeType))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl, s: cstring, c: cstring): string =
  let v_ms = fcQMediaContainerControl_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaContainerControl_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl, s: cstring, c: cstring): string =
  let v_ms = fcQMediaContainerControl_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQMediaContainerControl_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qmediacontainercontrol_types.QMediaContainerControl): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQMediaContainerControl_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qmediacontainercontrol_types.QMediaContainerControl): cint =
  fcQMediaContainerControl_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qmediacontainercontrol_types.QMediaContainerControl, signal: cstring): cint =
  fcQMediaContainerControl_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qmediacontainercontrol_types.QMediaContainerControl, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQMediaContainerControl_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qmediacontainercontrol_types.QMediaContainerControl): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQMediaContainerControl_staticMetaObject())
proc delete*(self: gen_qmediacontainercontrol_types.QMediaContainerControl) =
  fcQMediaContainerControl_delete(self.h)
