import ./qtquick_pkg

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


{.compile("gen_qquickitemgrabresult.cpp", QtQuickCFlags).}


import ./gen_qquickitemgrabresult_types
export gen_qquickitemgrabresult_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qurl_types,
  ../QtGui/gen_qimage_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qurl_types,
  gen_qimage_types

type cQQuickItemGrabResult*{.exportc: "QQuickItemGrabResult", incompleteStruct.} = object

proc fcQQuickItemGrabResult_metaObject(self: pointer): pointer {.importc: "QQuickItemGrabResult_metaObject".}
proc fcQQuickItemGrabResult_metacast(self: pointer, param1: cstring): pointer {.importc: "QQuickItemGrabResult_metacast".}
proc fcQQuickItemGrabResult_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QQuickItemGrabResult_metacall".}
proc fcQQuickItemGrabResult_trS(s: cstring): struct_seaqt_string {.importc: "QQuickItemGrabResult_tr_s".}
proc fcQQuickItemGrabResult_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QQuickItemGrabResult_trUtf8_s".}
proc fcQQuickItemGrabResult_image(self: pointer): pointer {.importc: "QQuickItemGrabResult_image".}
proc fcQQuickItemGrabResult_url(self: pointer): pointer {.importc: "QQuickItemGrabResult_url".}
proc fcQQuickItemGrabResult_saveToFileCQString(self: pointer, fileName: struct_seaqt_string): bool {.importc: "QQuickItemGrabResult_saveToFile_cQString".}
proc fcQQuickItemGrabResult_saveToFileConstCQString(self: pointer, fileName: struct_seaqt_string): bool {.importc: "QQuickItemGrabResult_saveToFile_const_cQString".}
proc fcQQuickItemGrabResult_ready(self: pointer): void {.importc: "QQuickItemGrabResult_ready".}
proc fcQQuickItemGrabResult_connect_ready(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QQuickItemGrabResult_connect_ready".}
proc fcQQuickItemGrabResult_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QQuickItemGrabResult_tr_s_c".}
proc fcQQuickItemGrabResult_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QQuickItemGrabResult_tr_s_c_n".}
proc fcQQuickItemGrabResult_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QQuickItemGrabResult_trUtf8_s_c".}
proc fcQQuickItemGrabResult_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QQuickItemGrabResult_trUtf8_s_c_n".}
proc fcQQuickItemGrabResult_protectedbase_sender(self: pointer): pointer {.importc: "QQuickItemGrabResult_protectedbase_sender".}
proc fcQQuickItemGrabResult_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QQuickItemGrabResult_protectedbase_senderSignalIndex".}
proc fcQQuickItemGrabResult_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QQuickItemGrabResult_protectedbase_receivers".}
proc fcQQuickItemGrabResult_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QQuickItemGrabResult_protectedbase_isSignalConnected".}
proc fcQQuickItemGrabResult_staticMetaObject(): pointer {.importc: "QQuickItemGrabResult_staticMetaObject".}
proc fcQQuickItemGrabResult_delete(self: pointer) {.importc: "QQuickItemGrabResult_delete".}

proc metaObject*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQQuickItemGrabResult_metaObject(self.h))

proc metacast*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, param1: cstring): pointer =
  fcQQuickItemGrabResult_metacast(self.h, param1)

proc metacall*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, param1: cint, param2: cint, param3: pointer): cint =
  fcQQuickItemGrabResult_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult, s: cstring): string =
  let v_ms = fcQQuickItemGrabResult_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult, s: cstring): string =
  let v_ms = fcQQuickItemGrabResult_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc image*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult): gen_qimage_types.QImage =
  gen_qimage_types.QImage(h: fcQQuickItemGrabResult_image(self.h))

proc url*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQQuickItemGrabResult_url(self.h))

proc saveToFile*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, fileName: openArray[char]): bool =
  fcQQuickItemGrabResult_saveToFileCQString(self.h, struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))))

proc saveToFile2*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, fileName: openArray[char]): bool =
  fcQQuickItemGrabResult_saveToFileConstCQString(self.h, struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))))

proc ready*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult): void =
  fcQQuickItemGrabResult_ready(self.h)

type QQuickItemGrabResultreadySlot* = proc()
proc fcQQuickItemGrabResult_slot_callback_ready(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QQuickItemGrabResultreadySlot](cast[pointer](slot))
  nimfunc[]()

proc fcQQuickItemGrabResult_slot_callback_ready_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QQuickItemGrabResultreadySlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onReady*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, slot: QQuickItemGrabResultreadySlot) =
  var tmp = new QQuickItemGrabResultreadySlot
  tmp[] = slot
  GC_ref(tmp)
  fcQQuickItemGrabResult_connect_ready(self.h, cast[int](addr tmp[]), fcQQuickItemGrabResult_slot_callback_ready, fcQQuickItemGrabResult_slot_callback_ready_release)

proc tr*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult, s: cstring, c: cstring): string =
  let v_ms = fcQQuickItemGrabResult_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQQuickItemGrabResult_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult, s: cstring, c: cstring): string =
  let v_ms = fcQQuickItemGrabResult_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQQuickItemGrabResult_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQQuickItemGrabResult_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult): cint =
  fcQQuickItemGrabResult_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, signal: cstring): cint =
  fcQQuickItemGrabResult_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQQuickItemGrabResult_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qquickitemgrabresult_types.QQuickItemGrabResult): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQQuickItemGrabResult_staticMetaObject())
proc delete*(self: gen_qquickitemgrabresult_types.QQuickItemGrabResult) =
  fcQQuickItemGrabResult_delete(self.h)
