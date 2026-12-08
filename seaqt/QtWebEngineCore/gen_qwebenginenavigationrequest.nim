import ./qtwebenginecore_pkg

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


{.compile("gen_qwebenginenavigationrequest.cpp", QtWebEngineCoreCFlags).}


type QWebEngineNavigationRequestNavigationTypeEnum* = distinct cint
template LinkClickedNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 0
template TypedNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 1
template FormSubmittedNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 2
template BackForwardNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 3
template ReloadNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 4
template OtherNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 5
template RedirectNavigation*(_: type QWebEngineNavigationRequestNavigationTypeEnum): untyped = 6


type QWebEngineNavigationRequestNavigationRequestActionEnum* = distinct cint
template AcceptRequest*(_: type QWebEngineNavigationRequestNavigationRequestActionEnum): untyped = 0
template IgnoreRequest*(_: type QWebEngineNavigationRequestNavigationRequestActionEnum): untyped = 255


import ./gen_qwebenginenavigationrequest_types
export gen_qwebenginenavigationrequest_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qurl_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qurl_types

type cQWebEngineNavigationRequest*{.exportc: "QWebEngineNavigationRequest", incompleteStruct.} = object

proc fcQWebEngineNavigationRequest_metaObject(self: pointer): pointer {.importc: "QWebEngineNavigationRequest_metaObject".}
proc fcQWebEngineNavigationRequest_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebEngineNavigationRequest_metacast".}
proc fcQWebEngineNavigationRequest_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebEngineNavigationRequest_metacall".}
proc fcQWebEngineNavigationRequest_trS(s: cstring): struct_seaqt_string {.importc: "QWebEngineNavigationRequest_tr_s".}
proc fcQWebEngineNavigationRequest_url(self: pointer): pointer {.importc: "QWebEngineNavigationRequest_url".}
proc fcQWebEngineNavigationRequest_isMainFrame(self: pointer): bool {.importc: "QWebEngineNavigationRequest_isMainFrame".}
proc fcQWebEngineNavigationRequest_hasFormData(self: pointer): bool {.importc: "QWebEngineNavigationRequest_hasFormData".}
proc fcQWebEngineNavigationRequest_navigationType(self: pointer): cint {.importc: "QWebEngineNavigationRequest_navigationType".}
proc fcQWebEngineNavigationRequest_isUserInitiated(self: pointer): bool {.importc: "QWebEngineNavigationRequest_isUserInitiated".}
proc fcQWebEngineNavigationRequest_accept(self: pointer): void {.importc: "QWebEngineNavigationRequest_accept".}
proc fcQWebEngineNavigationRequest_reject(self: pointer): void {.importc: "QWebEngineNavigationRequest_reject".}
proc fcQWebEngineNavigationRequest_actionChanged(self: pointer): void {.importc: "QWebEngineNavigationRequest_actionChanged".}
proc fcQWebEngineNavigationRequest_connect_actionChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebEngineNavigationRequest_connect_actionChanged".}
proc fcQWebEngineNavigationRequest_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebEngineNavigationRequest_tr_s_c".}
proc fcQWebEngineNavigationRequest_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebEngineNavigationRequest_tr_s_c_n".}
proc fcQWebEngineNavigationRequest_protectedbase_sender(self: pointer): pointer {.importc: "QWebEngineNavigationRequest_protectedbase_sender".}
proc fcQWebEngineNavigationRequest_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebEngineNavigationRequest_protectedbase_senderSignalIndex".}
proc fcQWebEngineNavigationRequest_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebEngineNavigationRequest_protectedbase_receivers".}
proc fcQWebEngineNavigationRequest_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebEngineNavigationRequest_protectedbase_isSignalConnected".}
proc fcQWebEngineNavigationRequest_staticMetaObject(): pointer {.importc: "QWebEngineNavigationRequest_staticMetaObject".}
proc fcQWebEngineNavigationRequest_delete(self: pointer) {.importc: "QWebEngineNavigationRequest_delete".}

proc metaObject*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebEngineNavigationRequest_metaObject(self.h))

proc metacast*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, param1: cstring): pointer =
  fcQWebEngineNavigationRequest_metacast(self.h, param1)

proc metacall*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebEngineNavigationRequest_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, s: cstring): string =
  let v_ms = fcQWebEngineNavigationRequest_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc url*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQWebEngineNavigationRequest_url(self.h))

proc isMainFrame*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): bool =
  fcQWebEngineNavigationRequest_isMainFrame(self.h)

proc hasFormData*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): bool =
  fcQWebEngineNavigationRequest_hasFormData(self.h)

proc navigationType*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): cint =
  cint(fcQWebEngineNavigationRequest_navigationType(self.h))

proc isUserInitiated*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): bool =
  fcQWebEngineNavigationRequest_isUserInitiated(self.h)

proc accept*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): void =
  fcQWebEngineNavigationRequest_accept(self.h)

proc reject*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): void =
  fcQWebEngineNavigationRequest_reject(self.h)

proc actionChanged*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): void =
  fcQWebEngineNavigationRequest_actionChanged(self.h)

type QWebEngineNavigationRequestactionChangedSlot* = proc()
proc fcQWebEngineNavigationRequest_slot_callback_actionChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QWebEngineNavigationRequestactionChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQWebEngineNavigationRequest_slot_callback_actionChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebEngineNavigationRequestactionChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onActionChanged*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, slot: QWebEngineNavigationRequestactionChangedSlot) =
  var tmp = new QWebEngineNavigationRequestactionChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebEngineNavigationRequest_connect_actionChanged(self.h, cast[int](addr tmp[]), fcQWebEngineNavigationRequest_slot_callback_actionChanged, fcQWebEngineNavigationRequest_slot_callback_actionChanged_release)

proc tr*(_: type gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, s: cstring, c: cstring): string =
  let v_ms = fcQWebEngineNavigationRequest_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebEngineNavigationRequest_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebEngineNavigationRequest_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): cint =
  fcQWebEngineNavigationRequest_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, signal: cstring): cint =
  fcQWebEngineNavigationRequest_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebEngineNavigationRequest_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebEngineNavigationRequest_staticMetaObject())
proc delete*(self: gen_qwebenginenavigationrequest_types.QWebEngineNavigationRequest) =
  fcQWebEngineNavigationRequest_delete(self.h)
