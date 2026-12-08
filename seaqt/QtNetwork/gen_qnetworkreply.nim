import ./qtnetwork_pkg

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


{.compile("gen_qnetworkreply.cpp", QtNetworkCFlags).}


type QNetworkReplyNetworkErrorEnum* = distinct cint
template NoError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 0
template ConnectionRefusedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 1
template RemoteHostClosedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 2
template HostNotFoundError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 3
template TimeoutError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 4
template OperationCanceledError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 5
template SslHandshakeFailedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 6
template TemporaryNetworkFailureError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 7
template NetworkSessionFailedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 8
template BackgroundRequestNotAllowedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 9
template TooManyRedirectsError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 10
template InsecureRedirectError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 11
template UnknownNetworkError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 99
template ProxyConnectionRefusedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 101
template ProxyConnectionClosedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 102
template ProxyNotFoundError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 103
template ProxyTimeoutError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 104
template ProxyAuthenticationRequiredError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 105
template UnknownProxyError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 199
template ContentAccessDenied*(_: type QNetworkReplyNetworkErrorEnum): untyped = 201
template ContentOperationNotPermittedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 202
template ContentNotFoundError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 203
template AuthenticationRequiredError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 204
template ContentReSendError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 205
template ContentConflictError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 206
template ContentGoneError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 207
template UnknownContentError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 299
template ProtocolUnknownError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 301
template ProtocolInvalidOperationError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 302
template ProtocolFailure*(_: type QNetworkReplyNetworkErrorEnum): untyped = 399
template InternalServerError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 401
template OperationNotImplementedError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 402
template ServiceUnavailableError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 403
template UnknownServerError*(_: type QNetworkReplyNetworkErrorEnum): untyped = 499


import ./gen_qnetworkreply_types
export gen_qnetworkreply_types

import
  ../QtCore/gen_qiodevice,
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qurl_types,
  ../QtCore/gen_qvariant_types,
  ./gen_qhttpheaders_types,
  ./gen_qnetworkaccessmanager_types,
  ./gen_qnetworkrequest_types,
  ./gen_qsslconfiguration_types,
  ./gen_qsslerror_types,
  ./gen_qsslpresharedkeyauthenticator_types
export
  gen_qiodevice,
  gen_qmetaobject_types,
  gen_qobject_types,
  gen_qobjectdefs_types,
  gen_qurl_types,
  gen_qvariant_types,
  gen_qhttpheaders_types,
  gen_qnetworkaccessmanager_types,
  gen_qnetworkrequest_types,
  gen_qsslconfiguration_types,
  gen_qsslerror_types,
  gen_qsslpresharedkeyauthenticator_types

type cQNetworkReply*{.exportc: "QNetworkReply", incompleteStruct.} = object

proc fcQNetworkReply_metaObject(self: pointer): pointer {.importc: "QNetworkReply_metaObject".}
proc fcQNetworkReply_metacast(self: pointer, param1: cstring): pointer {.importc: "QNetworkReply_metacast".}
proc fcQNetworkReply_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QNetworkReply_metacall".}
proc fcQNetworkReply_trS(s: cstring): struct_seaqt_string {.importc: "QNetworkReply_tr_s".}
proc fcQNetworkReply_close(self: pointer): void {.importc: "QNetworkReply_close".}
proc fcQNetworkReply_isSequential(self: pointer): bool {.importc: "QNetworkReply_isSequential".}
proc fcQNetworkReply_readBufferSize(self: pointer): clonglong {.importc: "QNetworkReply_readBufferSize".}
proc fcQNetworkReply_setReadBufferSize(self: pointer, size: clonglong): void {.importc: "QNetworkReply_setReadBufferSize".}
proc fcQNetworkReply_manager(self: pointer): pointer {.importc: "QNetworkReply_manager".}
proc fcQNetworkReply_operation(self: pointer): cint {.importc: "QNetworkReply_operation".}
proc fcQNetworkReply_request(self: pointer): pointer {.importc: "QNetworkReply_request".}
proc fcQNetworkReply_error(self: pointer): cint {.importc: "QNetworkReply_error".}
proc fcQNetworkReply_isFinished(self: pointer): bool {.importc: "QNetworkReply_isFinished".}
proc fcQNetworkReply_isRunning(self: pointer): bool {.importc: "QNetworkReply_isRunning".}
proc fcQNetworkReply_url(self: pointer): pointer {.importc: "QNetworkReply_url".}
proc fcQNetworkReply_header(self: pointer, header: cint): pointer {.importc: "QNetworkReply_header".}
proc fcQNetworkReply_hasRawHeader(self: pointer, headerName: struct_seaqt_string): bool {.importc: "QNetworkReply_hasRawHeader".}
proc fcQNetworkReply_rawHeaderList(self: pointer): struct_seaqt_array {.importc: "QNetworkReply_rawHeaderList".}
proc fcQNetworkReply_rawHeader(self: pointer, headerName: struct_seaqt_string): struct_seaqt_string {.importc: "QNetworkReply_rawHeader".}
proc fcQNetworkReply_rawHeaderPairs(self: pointer): struct_seaqt_array {.importc: "QNetworkReply_rawHeaderPairs".}
proc fcQNetworkReply_headers(self: pointer): pointer {.importc: "QNetworkReply_headers".}
proc fcQNetworkReply_attribute(self: pointer, code: cint): pointer {.importc: "QNetworkReply_attribute".}
proc fcQNetworkReply_sslConfiguration(self: pointer): pointer {.importc: "QNetworkReply_sslConfiguration".}
proc fcQNetworkReply_setSslConfiguration(self: pointer, configuration: pointer): void {.importc: "QNetworkReply_setSslConfiguration".}
proc fcQNetworkReply_ignoreSslErrorsErrors(self: pointer, errors: struct_seaqt_array): void {.importc: "QNetworkReply_ignoreSslErrors_errors".}
proc fcQNetworkReply_abort(self: pointer): void {.importc: "QNetworkReply_abort".}
proc fcQNetworkReply_ignoreSslErrors(self: pointer): void {.importc: "QNetworkReply_ignoreSslErrors".}
proc fcQNetworkReply_socketStartedConnecting(self: pointer): void {.importc: "QNetworkReply_socketStartedConnecting".}
proc fcQNetworkReply_connect_socketStartedConnecting(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_socketStartedConnecting".}
proc fcQNetworkReply_requestSent(self: pointer): void {.importc: "QNetworkReply_requestSent".}
proc fcQNetworkReply_connect_requestSent(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_requestSent".}
proc fcQNetworkReply_metaDataChanged(self: pointer): void {.importc: "QNetworkReply_metaDataChanged".}
proc fcQNetworkReply_connect_metaDataChanged(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_metaDataChanged".}
proc fcQNetworkReply_finished(self: pointer): void {.importc: "QNetworkReply_finished".}
proc fcQNetworkReply_connect_finished(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_finished".}
proc fcQNetworkReply_errorOccurred(self: pointer, param1: cint): void {.importc: "QNetworkReply_errorOccurred".}
proc fcQNetworkReply_connect_errorOccurred(self: pointer, slot: int, callback: proc (slot: int, param1: cint) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_errorOccurred".}
proc fcQNetworkReply_encrypted(self: pointer): void {.importc: "QNetworkReply_encrypted".}
proc fcQNetworkReply_connect_encrypted(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_encrypted".}
proc fcQNetworkReply_sslErrors(self: pointer, errors: struct_seaqt_array): void {.importc: "QNetworkReply_sslErrors".}
proc fcQNetworkReply_connect_sslErrors(self: pointer, slot: int, callback: proc (slot: int, errors: struct_seaqt_array) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_sslErrors".}
proc fcQNetworkReply_preSharedKeyAuthenticationRequired(self: pointer, authenticator: pointer): void {.importc: "QNetworkReply_preSharedKeyAuthenticationRequired".}
proc fcQNetworkReply_connect_preSharedKeyAuthenticationRequired(self: pointer, slot: int, callback: proc (slot: int, authenticator: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_preSharedKeyAuthenticationRequired".}
proc fcQNetworkReply_redirected(self: pointer, url: pointer): void {.importc: "QNetworkReply_redirected".}
proc fcQNetworkReply_connect_redirected(self: pointer, slot: int, callback: proc (slot: int, url: pointer) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_redirected".}
proc fcQNetworkReply_redirectAllowed(self: pointer): void {.importc: "QNetworkReply_redirectAllowed".}
proc fcQNetworkReply_connect_redirectAllowed(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_redirectAllowed".}
proc fcQNetworkReply_uploadProgress(self: pointer, bytesSent: clonglong, bytesTotal: clonglong): void {.importc: "QNetworkReply_uploadProgress".}
proc fcQNetworkReply_connect_uploadProgress(self: pointer, slot: int, callback: proc (slot: int, bytesSent: clonglong, bytesTotal: clonglong) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_uploadProgress".}
proc fcQNetworkReply_downloadProgress(self: pointer, bytesReceived: clonglong, bytesTotal: clonglong): void {.importc: "QNetworkReply_downloadProgress".}
proc fcQNetworkReply_connect_downloadProgress(self: pointer, slot: int, callback: proc (slot: int, bytesReceived: clonglong, bytesTotal: clonglong) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QNetworkReply_connect_downloadProgress".}
proc fcQNetworkReply_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QNetworkReply_tr_s_c".}
proc fcQNetworkReply_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QNetworkReply_tr_s_c_n".}
proc fcQNetworkReply_protectedbase_setOperation(self: pointer, operation: cint): void {.importc: "QNetworkReply_protectedbase_setOperation".}
proc fcQNetworkReply_protectedbase_setRequest(self: pointer, request: pointer): void {.importc: "QNetworkReply_protectedbase_setRequest".}
proc fcQNetworkReply_protectedbase_setError(self: pointer, errorCode: cint, errorString: struct_seaqt_string): void {.importc: "QNetworkReply_protectedbase_setError".}
proc fcQNetworkReply_protectedbase_setFinished(self: pointer, finished: bool): void {.importc: "QNetworkReply_protectedbase_setFinished".}
proc fcQNetworkReply_protectedbase_setUrl(self: pointer, url: pointer): void {.importc: "QNetworkReply_protectedbase_setUrl".}
proc fcQNetworkReply_protectedbase_setHeader(self: pointer, header: cint, value: pointer): void {.importc: "QNetworkReply_protectedbase_setHeader".}
proc fcQNetworkReply_protectedbase_setRawHeader(self: pointer, headerName: struct_seaqt_string, value: struct_seaqt_string): void {.importc: "QNetworkReply_protectedbase_setRawHeader".}
proc fcQNetworkReply_protectedbase_setHeaders(self: pointer, newHeaders: pointer): void {.importc: "QNetworkReply_protectedbase_setHeaders".}
proc fcQNetworkReply_protectedbase_setWellKnownHeader(self: pointer, name: cint, value: struct_seaqt_string): void {.importc: "QNetworkReply_protectedbase_setWellKnownHeader".}
proc fcQNetworkReply_protectedbase_setAttribute(self: pointer, code: cint, value: pointer): void {.importc: "QNetworkReply_protectedbase_setAttribute".}
proc fcQNetworkReply_protectedbase_setOpenMode(self: pointer, openMode: cint): void {.importc: "QNetworkReply_protectedbase_setOpenMode".}
proc fcQNetworkReply_protectedbase_setErrorString(self: pointer, errorString: struct_seaqt_string): void {.importc: "QNetworkReply_protectedbase_setErrorString".}
proc fcQNetworkReply_protectedbase_sender(self: pointer): pointer {.importc: "QNetworkReply_protectedbase_sender".}
proc fcQNetworkReply_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QNetworkReply_protectedbase_senderSignalIndex".}
proc fcQNetworkReply_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QNetworkReply_protectedbase_receivers".}
proc fcQNetworkReply_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QNetworkReply_protectedbase_isSignalConnected".}
proc fcQNetworkReply_staticMetaObject(): pointer {.importc: "QNetworkReply_staticMetaObject".}
proc fcQNetworkReply_delete(self: pointer) {.importc: "QNetworkReply_delete".}

proc metaObject*(self: gen_qnetworkreply_types.QNetworkReply): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQNetworkReply_metaObject(self.h))

proc metacast*(self: gen_qnetworkreply_types.QNetworkReply, param1: cstring): pointer =
  fcQNetworkReply_metacast(self.h, param1)

proc metacall*(self: gen_qnetworkreply_types.QNetworkReply, param1: cint, param2: cint, param3: pointer): cint =
  fcQNetworkReply_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qnetworkreply_types.QNetworkReply, s: cstring): string =
  let v_ms = fcQNetworkReply_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc close*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_close(self.h)

proc isSequential*(self: gen_qnetworkreply_types.QNetworkReply): bool =
  fcQNetworkReply_isSequential(self.h)

proc readBufferSize*(self: gen_qnetworkreply_types.QNetworkReply): clonglong =
  fcQNetworkReply_readBufferSize(self.h)

proc setReadBufferSize*(self: gen_qnetworkreply_types.QNetworkReply, size: clonglong): void =
  fcQNetworkReply_setReadBufferSize(self.h, size)

proc manager*(self: gen_qnetworkreply_types.QNetworkReply): gen_qnetworkaccessmanager_types.QNetworkAccessManager =
  gen_qnetworkaccessmanager_types.QNetworkAccessManager(h: fcQNetworkReply_manager(self.h))

proc operation*(self: gen_qnetworkreply_types.QNetworkReply): cint =
  cint(fcQNetworkReply_operation(self.h))

proc request*(self: gen_qnetworkreply_types.QNetworkReply): gen_qnetworkrequest_types.QNetworkRequest =
  gen_qnetworkrequest_types.QNetworkRequest(h: fcQNetworkReply_request(self.h))

proc error*(self: gen_qnetworkreply_types.QNetworkReply): cint =
  cint(fcQNetworkReply_error(self.h))

proc isFinished*(self: gen_qnetworkreply_types.QNetworkReply): bool =
  fcQNetworkReply_isFinished(self.h)

proc isRunning*(self: gen_qnetworkreply_types.QNetworkReply): bool =
  fcQNetworkReply_isRunning(self.h)

proc url*(self: gen_qnetworkreply_types.QNetworkReply): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQNetworkReply_url(self.h))

proc header*(self: gen_qnetworkreply_types.QNetworkReply, header: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQNetworkReply_header(self.h, cint(header)))

proc hasRawHeader*(self: gen_qnetworkreply_types.QNetworkReply, headerName: openArray[char]): bool =
  fcQNetworkReply_hasRawHeader(self.h, struct_seaqt_string(data: if len(headerName) > 0: addr headerName[0] else: nil, len: csize_t(len(headerName))))

proc rawHeaderList*(self: gen_qnetworkreply_types.QNetworkReply): seq[seq[byte]] =
  var v_ma = fcQNetworkReply_rawHeaderList(self.h)
  var vx_ret = newSeq[seq[byte]](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    var vx_lv_bytearray = v_outCast[i]
    var vx_lvx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](vx_lv_bytearray.data), 0, int(vx_lv_bytearray.len)-1))
    c_free(vx_lv_bytearray.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc rawHeader*(self: gen_qnetworkreply_types.QNetworkReply, headerName: openArray[char]): seq[byte] =
  var v_bytearray = fcQNetworkReply_rawHeader(self.h, struct_seaqt_string(data: if len(headerName) > 0: addr headerName[0] else: nil, len: csize_t(len(headerName))))
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc rawHeaderPairs*(self: gen_qnetworkreply_types.QNetworkReply): seq[tuple[first: seq[byte], second: seq[byte]]] =
  var v_ma = fcQNetworkReply_rawHeaderPairs(self.h)
  var vx_ret = newSeq[tuple[first: seq[byte], second: seq[byte]]](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_map]](v_ma.data)
  for i in 0 ..< v_ma.len:
    var vx_lv_mm = v_outCast[i]
    var vx_lv_First_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](vx_lv_mm.keys)
    var vx_lv_Second_CArray = cast[ptr UncheckedArray[struct_seaqt_string]](vx_lv_mm.values)
    var vx_lv_first_bytearray = vx_lv_First_CArray[0]
    var vx_lv_firstx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](vx_lv_first_bytearray.data), 0, int(vx_lv_first_bytearray.len)-1))
    c_free(vx_lv_first_bytearray.data)
    var vx_lv_entry_First = vx_lv_firstx_ret

    var vx_lv_second_bytearray = vx_lv_Second_CArray[0]
    var vx_lv_secondx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](vx_lv_second_bytearray.data), 0, int(vx_lv_second_bytearray.len)-1))
    c_free(vx_lv_second_bytearray.data)
    var vx_lv_entry_Second = vx_lv_secondx_ret

    c_free(vx_lv_mm.keys)
    c_free(vx_lv_mm.values)
    vx_ret[i] = (first: vx_lv_entry_First , second: vx_lv_entry_Second )
  c_free(v_ma.data)
  vx_ret

proc headers*(self: gen_qnetworkreply_types.QNetworkReply): gen_qhttpheaders_types.QHttpHeaders =
  gen_qhttpheaders_types.QHttpHeaders(h: fcQNetworkReply_headers(self.h))

proc attribute*(self: gen_qnetworkreply_types.QNetworkReply, code: cint): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQNetworkReply_attribute(self.h, cint(code)))

proc sslConfiguration*(self: gen_qnetworkreply_types.QNetworkReply): gen_qsslconfiguration_types.QSslConfiguration =
  gen_qsslconfiguration_types.QSslConfiguration(h: fcQNetworkReply_sslConfiguration(self.h))

proc setSslConfiguration*(self: gen_qnetworkreply_types.QNetworkReply, configuration: gen_qsslconfiguration_types.QSslConfiguration): void =
  fcQNetworkReply_setSslConfiguration(self.h, configuration.h)

proc ignoreSslErrors*(self: gen_qnetworkreply_types.QNetworkReply, errors: openArray[gen_qsslerror_types.QSslError]): void =
  var errors_CArray = newSeq[pointer](len(errors))
  for i in 0..<len(errors):
    errors_CArray[i] = errors[i].h

  fcQNetworkReply_ignoreSslErrorsErrors(self.h, struct_seaqt_array(len: csize_t(len(errors)), data: if len(errors) == 0: nil else: addr(errors_CArray[0])))

proc abort*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_abort(self.h)

proc ignoreSslErrors*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_ignoreSslErrors(self.h)

proc socketStartedConnecting*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_socketStartedConnecting(self.h)

type QNetworkReplysocketStartedConnectingSlot* = proc()
proc fcQNetworkReply_slot_callback_socketStartedConnecting(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplysocketStartedConnectingSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQNetworkReply_slot_callback_socketStartedConnecting_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplysocketStartedConnectingSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onSocketStartedConnecting*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplysocketStartedConnectingSlot) =
  var tmp = new QNetworkReplysocketStartedConnectingSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_socketStartedConnecting(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_socketStartedConnecting, fcQNetworkReply_slot_callback_socketStartedConnecting_release)

proc requestSent*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_requestSent(self.h)

type QNetworkReplyrequestSentSlot* = proc()
proc fcQNetworkReply_slot_callback_requestSent(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyrequestSentSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQNetworkReply_slot_callback_requestSent_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyrequestSentSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRequestSent*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyrequestSentSlot) =
  var tmp = new QNetworkReplyrequestSentSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_requestSent(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_requestSent, fcQNetworkReply_slot_callback_requestSent_release)

proc metaDataChanged*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_metaDataChanged(self.h)

type QNetworkReplymetaDataChangedSlot* = proc()
proc fcQNetworkReply_slot_callback_metaDataChanged(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplymetaDataChangedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQNetworkReply_slot_callback_metaDataChanged_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplymetaDataChangedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onMetaDataChanged*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplymetaDataChangedSlot) =
  var tmp = new QNetworkReplymetaDataChangedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_metaDataChanged(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_metaDataChanged, fcQNetworkReply_slot_callback_metaDataChanged_release)

proc finished*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_finished(self.h)

type QNetworkReplyfinishedSlot* = proc()
proc fcQNetworkReply_slot_callback_finished(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyfinishedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQNetworkReply_slot_callback_finished_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyfinishedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onFinished*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyfinishedSlot) =
  var tmp = new QNetworkReplyfinishedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_finished(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_finished, fcQNetworkReply_slot_callback_finished_release)

proc errorOccurred*(self: gen_qnetworkreply_types.QNetworkReply, param1: cint): void =
  fcQNetworkReply_errorOccurred(self.h, cint(param1))

type QNetworkReplyerrorOccurredSlot* = proc(param1: cint)
proc fcQNetworkReply_slot_callback_errorOccurred(slot: int, param1: cint) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyerrorOccurredSlot](cast[pointer](slot))
  let slotval1 = cint(param1)

  nimfunc[](slotval1)

proc fcQNetworkReply_slot_callback_errorOccurred_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyerrorOccurredSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onErrorOccurred*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyerrorOccurredSlot) =
  var tmp = new QNetworkReplyerrorOccurredSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_errorOccurred(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_errorOccurred, fcQNetworkReply_slot_callback_errorOccurred_release)

proc encrypted*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_encrypted(self.h)

type QNetworkReplyencryptedSlot* = proc()
proc fcQNetworkReply_slot_callback_encrypted(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyencryptedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQNetworkReply_slot_callback_encrypted_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyencryptedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onEncrypted*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyencryptedSlot) =
  var tmp = new QNetworkReplyencryptedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_encrypted(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_encrypted, fcQNetworkReply_slot_callback_encrypted_release)

proc sslErrors*(self: gen_qnetworkreply_types.QNetworkReply, errors: openArray[gen_qsslerror_types.QSslError]): void =
  var errors_CArray = newSeq[pointer](len(errors))
  for i in 0..<len(errors):
    errors_CArray[i] = errors[i].h

  fcQNetworkReply_sslErrors(self.h, struct_seaqt_array(len: csize_t(len(errors)), data: if len(errors) == 0: nil else: addr(errors_CArray[0])))

type QNetworkReplysslErrorsSlot* = proc(errors: openArray[gen_qsslerror_types.QSslError])
proc fcQNetworkReply_slot_callback_sslErrors(slot: int, errors: struct_seaqt_array) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplysslErrorsSlot](cast[pointer](slot))
  var verrors_ma = errors
  var verrorsx_ret = newSeq[gen_qsslerror_types.QSslError](int(verrors_ma.len))
  let verrors_outCast = cast[ptr UncheckedArray[pointer]](verrors_ma.data)
  for i in 0 ..< verrors_ma.len:
    verrorsx_ret[i] = gen_qsslerror_types.QSslError(h: verrors_outCast[i])
  c_free(verrors_ma.data)
  let slotval1 = verrorsx_ret

  nimfunc[](slotval1)

proc fcQNetworkReply_slot_callback_sslErrors_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplysslErrorsSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onSslErrors*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplysslErrorsSlot) =
  var tmp = new QNetworkReplysslErrorsSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_sslErrors(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_sslErrors, fcQNetworkReply_slot_callback_sslErrors_release)

proc preSharedKeyAuthenticationRequired*(self: gen_qnetworkreply_types.QNetworkReply, authenticator: gen_qsslpresharedkeyauthenticator_types.QSslPreSharedKeyAuthenticator): void =
  fcQNetworkReply_preSharedKeyAuthenticationRequired(self.h, authenticator.h)

type QNetworkReplypreSharedKeyAuthenticationRequiredSlot* = proc(authenticator: gen_qsslpresharedkeyauthenticator_types.QSslPreSharedKeyAuthenticator)
proc fcQNetworkReply_slot_callback_preSharedKeyAuthenticationRequired(slot: int, authenticator: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplypreSharedKeyAuthenticationRequiredSlot](cast[pointer](slot))
  let slotval1 = gen_qsslpresharedkeyauthenticator_types.QSslPreSharedKeyAuthenticator(h: authenticator)

  nimfunc[](slotval1)

proc fcQNetworkReply_slot_callback_preSharedKeyAuthenticationRequired_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplypreSharedKeyAuthenticationRequiredSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onPreSharedKeyAuthenticationRequired*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplypreSharedKeyAuthenticationRequiredSlot) =
  var tmp = new QNetworkReplypreSharedKeyAuthenticationRequiredSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_preSharedKeyAuthenticationRequired(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_preSharedKeyAuthenticationRequired, fcQNetworkReply_slot_callback_preSharedKeyAuthenticationRequired_release)

proc redirected*(self: gen_qnetworkreply_types.QNetworkReply, url: gen_qurl_types.QUrl): void =
  fcQNetworkReply_redirected(self.h, url.h)

type QNetworkReplyredirectedSlot* = proc(url: gen_qurl_types.QUrl)
proc fcQNetworkReply_slot_callback_redirected(slot: int, url: pointer) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyredirectedSlot](cast[pointer](slot))
  let slotval1 = gen_qurl_types.QUrl(h: url)

  nimfunc[](slotval1)

proc fcQNetworkReply_slot_callback_redirected_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyredirectedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRedirected*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyredirectedSlot) =
  var tmp = new QNetworkReplyredirectedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_redirected(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_redirected, fcQNetworkReply_slot_callback_redirected_release)

proc redirectAllowed*(self: gen_qnetworkreply_types.QNetworkReply): void =
  fcQNetworkReply_redirectAllowed(self.h)

type QNetworkReplyredirectAllowedSlot* = proc()
proc fcQNetworkReply_slot_callback_redirectAllowed(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyredirectAllowedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQNetworkReply_slot_callback_redirectAllowed_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyredirectAllowedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onRedirectAllowed*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyredirectAllowedSlot) =
  var tmp = new QNetworkReplyredirectAllowedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_redirectAllowed(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_redirectAllowed, fcQNetworkReply_slot_callback_redirectAllowed_release)

proc uploadProgress*(self: gen_qnetworkreply_types.QNetworkReply, bytesSent: clonglong, bytesTotal: clonglong): void =
  fcQNetworkReply_uploadProgress(self.h, bytesSent, bytesTotal)

type QNetworkReplyuploadProgressSlot* = proc(bytesSent: clonglong, bytesTotal: clonglong)
proc fcQNetworkReply_slot_callback_uploadProgress(slot: int, bytesSent: clonglong, bytesTotal: clonglong) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplyuploadProgressSlot](cast[pointer](slot))
  let slotval1 = bytesSent

  let slotval2 = bytesTotal

  nimfunc[](slotval1, slotval2)

proc fcQNetworkReply_slot_callback_uploadProgress_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplyuploadProgressSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onUploadProgress*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplyuploadProgressSlot) =
  var tmp = new QNetworkReplyuploadProgressSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_uploadProgress(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_uploadProgress, fcQNetworkReply_slot_callback_uploadProgress_release)

proc downloadProgress*(self: gen_qnetworkreply_types.QNetworkReply, bytesReceived: clonglong, bytesTotal: clonglong): void =
  fcQNetworkReply_downloadProgress(self.h, bytesReceived, bytesTotal)

type QNetworkReplydownloadProgressSlot* = proc(bytesReceived: clonglong, bytesTotal: clonglong)
proc fcQNetworkReply_slot_callback_downloadProgress(slot: int, bytesReceived: clonglong, bytesTotal: clonglong) {.cdecl.} =
  let nimfunc = cast[ptr QNetworkReplydownloadProgressSlot](cast[pointer](slot))
  let slotval1 = bytesReceived

  let slotval2 = bytesTotal

  nimfunc[](slotval1, slotval2)

proc fcQNetworkReply_slot_callback_downloadProgress_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QNetworkReplydownloadProgressSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onDownloadProgress*(self: gen_qnetworkreply_types.QNetworkReply, slot: QNetworkReplydownloadProgressSlot) =
  var tmp = new QNetworkReplydownloadProgressSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQNetworkReply_connect_downloadProgress(self.h, cast[int](addr tmp[]), fcQNetworkReply_slot_callback_downloadProgress, fcQNetworkReply_slot_callback_downloadProgress_release)

proc tr*(_: type gen_qnetworkreply_types.QNetworkReply, s: cstring, c: cstring): string =
  let v_ms = fcQNetworkReply_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qnetworkreply_types.QNetworkReply, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQNetworkReply_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setOperation*(self: gen_qnetworkreply_types.QNetworkReply, operation: cint): void =
  fcQNetworkReply_protectedbase_setOperation(self.h, cint(operation))

proc setRequest*(self: gen_qnetworkreply_types.QNetworkReply, request: gen_qnetworkrequest_types.QNetworkRequest): void =
  fcQNetworkReply_protectedbase_setRequest(self.h, request.h)

proc setError*(self: gen_qnetworkreply_types.QNetworkReply, errorCode: cint, errorString: openArray[char]): void =
  fcQNetworkReply_protectedbase_setError(self.h, cint(errorCode), struct_seaqt_string(data: if len(errorString) > 0: addr errorString[0] else: nil, len: csize_t(len(errorString))))

proc setFinished*(self: gen_qnetworkreply_types.QNetworkReply, finished: bool): void =
  fcQNetworkReply_protectedbase_setFinished(self.h, finished)

proc setUrl*(self: gen_qnetworkreply_types.QNetworkReply, url: gen_qurl_types.QUrl): void =
  fcQNetworkReply_protectedbase_setUrl(self.h, url.h)

proc setHeader*(self: gen_qnetworkreply_types.QNetworkReply, header: cint, value: gen_qvariant_types.QVariant): void =
  fcQNetworkReply_protectedbase_setHeader(self.h, cint(header), value.h)

proc setRawHeader*(self: gen_qnetworkreply_types.QNetworkReply, headerName: openArray[byte], value: openArray[byte]): void =
  fcQNetworkReply_protectedbase_setRawHeader(self.h, struct_seaqt_string(data: if len(headerName) > 0: addr headerName[0] else: nil, len: csize_t(len(headerName))), struct_seaqt_string(data: if len(value) > 0: addr value[0] else: nil, len: csize_t(len(value))))

proc setHeaders*(self: gen_qnetworkreply_types.QNetworkReply, newHeaders: gen_qhttpheaders_types.QHttpHeaders): void =
  fcQNetworkReply_protectedbase_setHeaders(self.h, newHeaders.h)

proc setWellKnownHeader*(self: gen_qnetworkreply_types.QNetworkReply, name: cint, value: openArray[byte]): void =
  fcQNetworkReply_protectedbase_setWellKnownHeader(self.h, cint(name), struct_seaqt_string(data: if len(value) > 0: addr value[0] else: nil, len: csize_t(len(value))))

proc setAttribute*(self: gen_qnetworkreply_types.QNetworkReply, code: cint, value: gen_qvariant_types.QVariant): void =
  fcQNetworkReply_protectedbase_setAttribute(self.h, cint(code), value.h)

proc setOpenMode*(self: gen_qnetworkreply_types.QNetworkReply, openMode: cint): void =
  fcQNetworkReply_protectedbase_setOpenMode(self.h, cint(openMode))

proc setErrorString*(self: gen_qnetworkreply_types.QNetworkReply, errorString: openArray[char]): void =
  fcQNetworkReply_protectedbase_setErrorString(self.h, struct_seaqt_string(data: if len(errorString) > 0: addr errorString[0] else: nil, len: csize_t(len(errorString))))

proc sender*(self: gen_qnetworkreply_types.QNetworkReply): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQNetworkReply_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qnetworkreply_types.QNetworkReply): cint =
  fcQNetworkReply_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qnetworkreply_types.QNetworkReply, signal: cstring): cint =
  fcQNetworkReply_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qnetworkreply_types.QNetworkReply, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQNetworkReply_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qnetworkreply_types.QNetworkReply): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQNetworkReply_staticMetaObject())
proc delete*(self: gen_qnetworkreply_types.QNetworkReply) =
  fcQNetworkReply_delete(self.h)
