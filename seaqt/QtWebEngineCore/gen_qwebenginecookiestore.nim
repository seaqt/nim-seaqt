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


import ./gen_qwebenginecookiestore_types
export gen_qwebenginecookiestore_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qurl_types,
  ../QtNetwork/gen_qnetworkcookie_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qurl_types,
  gen_qnetworkcookie_types

type cQWebEngineCookieStore*{.exportc: "QWebEngineCookieStore", incompleteStruct.} = object
type cQWebEngineCookieStoreFilterRequest*{.exportc: "QWebEngineCookieStore__FilterRequest", incompleteStruct.} = object

proc fcQWebEngineCookieStore_metaObject(self: pointer): pointer {.importc: "QWebEngineCookieStore_metaObject".}
proc fcQWebEngineCookieStore_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebEngineCookieStore_metacast".}
proc fcQWebEngineCookieStore_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebEngineCookieStore_metacall".}
proc fcQWebEngineCookieStore_trS(s: cstring): struct_seaqt_string {.importc: "QWebEngineCookieStore_tr_s".}
proc fcQWebEngineCookieStore_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QWebEngineCookieStore_trUtf8_s".}
proc fcQWebEngineCookieStore_setCookieCookie(self: pointer, cookie: pointer): void {.importc: "QWebEngineCookieStore_setCookie_cookie".}
proc fcQWebEngineCookieStore_deleteCookieCookie(self: pointer, cookie: pointer): void {.importc: "QWebEngineCookieStore_deleteCookie_cookie".}
proc fcQWebEngineCookieStore_deleteSessionCookies(self: pointer): void {.importc: "QWebEngineCookieStore_deleteSessionCookies".}
proc fcQWebEngineCookieStore_deleteAllCookies(self: pointer): void {.importc: "QWebEngineCookieStore_deleteAllCookies".}
proc fcQWebEngineCookieStore_loadAllCookies(self: pointer): void {.importc: "QWebEngineCookieStore_loadAllCookies".}
proc fcQWebEngineCookieStore_cookieAdded(self: pointer, cookie: pointer): void {.importc: "QWebEngineCookieStore_cookieAdded".}
proc fcQWebEngineCookieStore_connect_cookieAdded(self: pointer, slot: int, callback: proc (slot: int, cookie: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebEngineCookieStore_connect_cookieAdded".}
proc fcQWebEngineCookieStore_cookieRemoved(self: pointer, cookie: pointer): void {.importc: "QWebEngineCookieStore_cookieRemoved".}
proc fcQWebEngineCookieStore_connect_cookieRemoved(self: pointer, slot: int, callback: proc (slot: int, cookie: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebEngineCookieStore_connect_cookieRemoved".}
proc fcQWebEngineCookieStore_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebEngineCookieStore_tr_s_c".}
proc fcQWebEngineCookieStore_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebEngineCookieStore_tr_s_c_n".}
proc fcQWebEngineCookieStore_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebEngineCookieStore_trUtf8_s_c".}
proc fcQWebEngineCookieStore_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebEngineCookieStore_trUtf8_s_c_n".}
proc fcQWebEngineCookieStore_setCookieCookieOrigin(self: pointer, cookie: pointer, origin: pointer): void {.importc: "QWebEngineCookieStore_setCookie_cookie_origin".}
proc fcQWebEngineCookieStore_deleteCookieCookieOrigin(self: pointer, cookie: pointer, origin: pointer): void {.importc: "QWebEngineCookieStore_deleteCookie_cookie_origin".}
proc fcQWebEngineCookieStore_protectedbase_sender(self: pointer): pointer {.importc: "QWebEngineCookieStore_protectedbase_sender".}
proc fcQWebEngineCookieStore_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebEngineCookieStore_protectedbase_senderSignalIndex".}
proc fcQWebEngineCookieStore_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebEngineCookieStore_protectedbase_receivers".}
proc fcQWebEngineCookieStore_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebEngineCookieStore_protectedbase_isSignalConnected".}
proc fcQWebEngineCookieStore_staticMetaObject(): pointer {.importc: "QWebEngineCookieStore_staticMetaObject".}
proc fcQWebEngineCookieStore_delete(self: pointer) {.importc: "QWebEngineCookieStore_delete".}
proc fcQWebEngineCookieStoreFilterRequest_firstPartyUrl(self: pointer): pointer {.importc: "QWebEngineCookieStore__FilterRequest_firstPartyUrl".}
proc fcQWebEngineCookieStoreFilterRequest_setFirstPartyUrl(self: pointer, firstPartyUrl: pointer): void {.importc: "QWebEngineCookieStore__FilterRequest_setFirstPartyUrl".}
proc fcQWebEngineCookieStoreFilterRequest_origin(self: pointer): pointer {.importc: "QWebEngineCookieStore__FilterRequest_origin".}
proc fcQWebEngineCookieStoreFilterRequest_setOrigin(self: pointer, origin: pointer): void {.importc: "QWebEngineCookieStore__FilterRequest_setOrigin".}
proc fcQWebEngineCookieStoreFilterRequest_thirdParty(self: pointer): bool {.importc: "QWebEngineCookieStore__FilterRequest_thirdParty".}
proc fcQWebEngineCookieStoreFilterRequest_setThirdParty(self: pointer, thirdParty: bool): void {.importc: "QWebEngineCookieStore__FilterRequest_setThirdParty".}
proc fcQWebEngineCookieStoreFilterRequest_ReservedFlag(self: pointer): bool {.importc: "QWebEngineCookieStore__FilterRequest__reservedFlag".}
proc fcQWebEngineCookieStoreFilterRequest_setReservedFlag(self: pointer, x_reservedFlag: bool): void {.importc: "QWebEngineCookieStore__FilterRequest_set_reservedFlag".}
proc fcQWebEngineCookieStoreFilterRequest_ReservedType(self: pointer): cushort {.importc: "QWebEngineCookieStore__FilterRequest__reservedType".}
proc fcQWebEngineCookieStoreFilterRequest_setReservedType(self: pointer, x_reservedType: cushort): void {.importc: "QWebEngineCookieStore__FilterRequest_set_reservedType".}
proc fcQWebEngineCookieStoreFilterRequest_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebEngineCookieStore__FilterRequest_operatorAssign".}
proc fcQWebEngineCookieStoreFilterRequest_new(fromVal: pointer): ptr cQWebEngineCookieStoreFilterRequest {.importc: "QWebEngineCookieStore__FilterRequest_new_from".}
proc fcQWebEngineCookieStoreFilterRequest_new2(): ptr cQWebEngineCookieStoreFilterRequest {.importc: "QWebEngineCookieStore__FilterRequest_new".}
proc fcQWebEngineCookieStoreFilterRequest_delete(self: pointer) {.importc: "QWebEngineCookieStore__FilterRequest_delete".}

proc metaObject*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebEngineCookieStore_metaObject(self.h))

proc metacast*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, param1: cstring): pointer =
  fcQWebEngineCookieStore_metacast(self.h, param1)

proc metacall*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebEngineCookieStore_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore, s: cstring): string =
  let v_ms = fcQWebEngineCookieStore_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore, s: cstring): string =
  let v_ms = fcQWebEngineCookieStore_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setCookie*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, cookie: gen_qnetworkcookie_types.QNetworkCookie): void =
  fcQWebEngineCookieStore_setCookieCookie(self.h, cookie.h)

proc deleteCookie*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, cookie: gen_qnetworkcookie_types.QNetworkCookie): void =
  fcQWebEngineCookieStore_deleteCookieCookie(self.h, cookie.h)

proc deleteSessionCookies*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore): void =
  fcQWebEngineCookieStore_deleteSessionCookies(self.h)

proc deleteAllCookies*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore): void =
  fcQWebEngineCookieStore_deleteAllCookies(self.h)

proc loadAllCookies*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore): void =
  fcQWebEngineCookieStore_loadAllCookies(self.h)

proc cookieAdded*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, cookie: gen_qnetworkcookie_types.QNetworkCookie): void =
  fcQWebEngineCookieStore_cookieAdded(self.h, cookie.h)

type QWebEngineCookieStorecookieAddedSlot* = proc(cookie: gen_qnetworkcookie_types.QNetworkCookie)
proc fcQWebEngineCookieStore_slot_callback_cookieAdded(slot: int, cookie: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QWebEngineCookieStorecookieAddedSlot](cast[pointer](slot))
  let slotval1 = gen_qnetworkcookie_types.QNetworkCookie(h: cookie)

  nimfunc[](slotval1)

proc fcQWebEngineCookieStore_slot_callback_cookieAdded_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebEngineCookieStorecookieAddedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCookieAdded*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, slot: QWebEngineCookieStorecookieAddedSlot) =
  var tmp = new QWebEngineCookieStorecookieAddedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebEngineCookieStore_connect_cookieAdded(self.h, cast[int](addr tmp[]), fcQWebEngineCookieStore_slot_callback_cookieAdded, fcQWebEngineCookieStore_slot_callback_cookieAdded_release)

proc cookieRemoved*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, cookie: gen_qnetworkcookie_types.QNetworkCookie): void =
  fcQWebEngineCookieStore_cookieRemoved(self.h, cookie.h)

type QWebEngineCookieStorecookieRemovedSlot* = proc(cookie: gen_qnetworkcookie_types.QNetworkCookie)
proc fcQWebEngineCookieStore_slot_callback_cookieRemoved(slot: int, cookie: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QWebEngineCookieStorecookieRemovedSlot](cast[pointer](slot))
  let slotval1 = gen_qnetworkcookie_types.QNetworkCookie(h: cookie)

  nimfunc[](slotval1)

proc fcQWebEngineCookieStore_slot_callback_cookieRemoved_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebEngineCookieStorecookieRemovedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onCookieRemoved*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, slot: QWebEngineCookieStorecookieRemovedSlot) =
  var tmp = new QWebEngineCookieStorecookieRemovedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebEngineCookieStore_connect_cookieRemoved(self.h, cast[int](addr tmp[]), fcQWebEngineCookieStore_slot_callback_cookieRemoved, fcQWebEngineCookieStore_slot_callback_cookieRemoved_release)

proc tr*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore, s: cstring, c: cstring): string =
  let v_ms = fcQWebEngineCookieStore_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebEngineCookieStore_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore, s: cstring, c: cstring): string =
  let v_ms = fcQWebEngineCookieStore_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebEngineCookieStore_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setCookie*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, cookie: gen_qnetworkcookie_types.QNetworkCookie, origin: gen_qurl_types.QUrl): void =
  fcQWebEngineCookieStore_setCookieCookieOrigin(self.h, cookie.h, origin.h)

proc deleteCookie*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, cookie: gen_qnetworkcookie_types.QNetworkCookie, origin: gen_qurl_types.QUrl): void =
  fcQWebEngineCookieStore_deleteCookieCookieOrigin(self.h, cookie.h, origin.h)

proc sender*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebEngineCookieStore_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore): cint =
  fcQWebEngineCookieStore_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, signal: cstring): cint =
  fcQWebEngineCookieStore_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebEngineCookieStore_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebenginecookiestore_types.QWebEngineCookieStore): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebEngineCookieStore_staticMetaObject())
proc delete*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStore) =
  fcQWebEngineCookieStore_delete(self.h)
proc firstPartyUrl*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQWebEngineCookieStoreFilterRequest_firstPartyUrl(self.h))

proc setFirstPartyUrl*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest, firstPartyUrl: gen_qurl_types.QUrl): void =
  fcQWebEngineCookieStoreFilterRequest_setFirstPartyUrl(self.h, firstPartyUrl.h)

proc origin*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQWebEngineCookieStoreFilterRequest_origin(self.h))

proc setOrigin*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest, origin: gen_qurl_types.QUrl): void =
  fcQWebEngineCookieStoreFilterRequest_setOrigin(self.h, origin.h)

proc thirdParty*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): bool =
  fcQWebEngineCookieStoreFilterRequest_thirdParty(self.h)

proc setThirdParty*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest, thirdParty: bool): void =
  fcQWebEngineCookieStoreFilterRequest_setThirdParty(self.h, thirdParty)

proc ReservedFlag*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): bool =
  fcQWebEngineCookieStoreFilterRequest_ReservedFlag(self.h)

proc setReservedFlag*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest, x_reservedFlag: bool): void =
  fcQWebEngineCookieStoreFilterRequest_setReservedFlag(self.h, x_reservedFlag)

proc ReservedType*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): cushort =
  fcQWebEngineCookieStoreFilterRequest_ReservedType(self.h)

proc setReservedType*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest, x_reservedType: cushort): void =
  fcQWebEngineCookieStoreFilterRequest_setReservedType(self.h, x_reservedType)

proc operatorAssign*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest, fromVal: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): void =
  fcQWebEngineCookieStoreFilterRequest_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest,
    fromVal: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest =
  let tmp = gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest(h: fcQWebEngineCookieStoreFilterRequest_new(fromVal.h))
  tmp
proc create*(T: type gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest): gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest =
  let tmp = gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest(h: fcQWebEngineCookieStoreFilterRequest_new2())
  tmp
proc delete*(self: gen_qwebenginecookiestore_types.QWebEngineCookieStoreFilterRequest) =
  fcQWebEngineCookieStoreFilterRequest_delete(self.h)
