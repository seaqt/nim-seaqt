import ./qtqml_pkg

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


type QQmlFileStatusEnum* = distinct cint
template Null*(_: type QQmlFileStatusEnum): untyped = 0
template Ready*(_: type QQmlFileStatusEnum): untyped = 1
template Error*(_: type QQmlFileStatusEnum): untyped = 2
template Loading*(_: type QQmlFileStatusEnum): untyped = 3


import ./gen_qqmlfile_types
export gen_qqmlfile_types

import
  ../QtCore/gen_qobject_types,
  ../QtCore/gen_qurl_types,
  ./gen_qqmlengine_types
export
  gen_qobject_types,
  gen_qurl_types,
  gen_qqmlengine_types

type cQQmlFile*{.exportc: "QQmlFile", incompleteStruct.} = object

proc fcQQmlFile_isNull(self: pointer): bool {.importc: "QQmlFile_isNull".}
proc fcQQmlFile_isReady(self: pointer): bool {.importc: "QQmlFile_isReady".}
proc fcQQmlFile_isError(self: pointer): bool {.importc: "QQmlFile_isError".}
proc fcQQmlFile_isLoading(self: pointer): bool {.importc: "QQmlFile_isLoading".}
proc fcQQmlFile_url(self: pointer): pointer {.importc: "QQmlFile_url".}
proc fcQQmlFile_status(self: pointer): cint {.importc: "QQmlFile_status".}
proc fcQQmlFile_error(self: pointer): struct_seaqt_string {.importc: "QQmlFile_error".}
proc fcQQmlFile_size(self: pointer): clonglong {.importc: "QQmlFile_size".}
proc fcQQmlFile_data(self: pointer): cstring {.importc: "QQmlFile_data".}
proc fcQQmlFile_dataByteArray(self: pointer): struct_seaqt_string {.importc: "QQmlFile_dataByteArray".}
proc fcQQmlFile_load_QQmlEngine_QUrl(self: pointer, param1: pointer, param2: pointer): void {.importc: "QQmlFile_load_QQmlEngine_QUrl".}
proc fcQQmlFile_load_QQmlEngine_QString(self: pointer, param1: pointer, param2: struct_seaqt_string): void {.importc: "QQmlFile_load_QQmlEngine_QString".}
proc fcQQmlFile_clear(self: pointer): void {.importc: "QQmlFile_clear".}
proc fcQQmlFile_clear_QObject(self: pointer, param1: pointer): void {.importc: "QQmlFile_clear_QObject".}
proc fcQQmlFile_connectFinished_QObjectChar(self: pointer, param1: pointer, param2: cstring): bool {.importc: "QQmlFile_connectFinished_QObject_char".}
proc fcQQmlFile_connectFinished_QObjectInt(self: pointer, param1: pointer, param2: cint): bool {.importc: "QQmlFile_connectFinished_QObject_int".}
proc fcQQmlFile_connectDownloadProgress_QObjectChar(self: pointer, param1: pointer, param2: cstring): bool {.importc: "QQmlFile_connectDownloadProgress_QObject_char".}
proc fcQQmlFile_connectDownloadProgress_QObjectInt(self: pointer, param1: pointer, param2: cint): bool {.importc: "QQmlFile_connectDownloadProgress_QObject_int".}
proc fcQQmlFile_isSynchronous_QString(url: struct_seaqt_string): bool {.importc: "QQmlFile_isSynchronous_QString".}
proc fcQQmlFile_isSynchronous_QUrl(url: pointer): bool {.importc: "QQmlFile_isSynchronous_QUrl".}
proc fcQQmlFile_isLocalFile_QString(url: struct_seaqt_string): bool {.importc: "QQmlFile_isLocalFile_QString".}
proc fcQQmlFile_isLocalFile_QUrl(url: pointer): bool {.importc: "QQmlFile_isLocalFile_QUrl".}
proc fcQQmlFile_urlToLocalFileOrQrc_QString(param1: struct_seaqt_string): struct_seaqt_string {.importc: "QQmlFile_urlToLocalFileOrQrc_QString".}
proc fcQQmlFile_urlToLocalFileOrQrc_QUrl(param1: pointer): struct_seaqt_string {.importc: "QQmlFile_urlToLocalFileOrQrc_QUrl".}
proc fcQQmlFile_new(): ptr cQQmlFile {.importc: "QQmlFile_new".}
proc fcQQmlFile_new2(param1: pointer, param2: pointer): ptr cQQmlFile {.importc: "QQmlFile_new_QQmlEngine_QUrl".}
proc fcQQmlFile_new3(param1: pointer, param2: struct_seaqt_string): ptr cQQmlFile {.importc: "QQmlFile_new_QQmlEngine_QString".}
proc fcQQmlFile_delete(self: pointer) {.importc: "QQmlFile_delete".}

proc isNull*(self: gen_qqmlfile_types.QQmlFile): bool =
  fcQQmlFile_isNull(self.h)

proc isReady*(self: gen_qqmlfile_types.QQmlFile): bool =
  fcQQmlFile_isReady(self.h)

proc isError*(self: gen_qqmlfile_types.QQmlFile): bool =
  fcQQmlFile_isError(self.h)

proc isLoading*(self: gen_qqmlfile_types.QQmlFile): bool =
  fcQQmlFile_isLoading(self.h)

proc url*(self: gen_qqmlfile_types.QQmlFile): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQQmlFile_url(self.h))

proc status*(self: gen_qqmlfile_types.QQmlFile): cint =
  cint(fcQQmlFile_status(self.h))

proc error*(self: gen_qqmlfile_types.QQmlFile): string =
  let v_ms = fcQQmlFile_error(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc size*(self: gen_qqmlfile_types.QQmlFile): clonglong =
  fcQQmlFile_size(self.h)

proc data*(self: gen_qqmlfile_types.QQmlFile): cstring =
  (fcQQmlFile_data(self.h))

proc dataByteArray*(self: gen_qqmlfile_types.QQmlFile): seq[byte] =
  var v_bytearray = fcQQmlFile_dataByteArray(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc load*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qqmlengine_types.QQmlEngine, param2: gen_qurl_types.QUrl): void =
  fcQQmlFile_load_QQmlEngine_QUrl(self.h, param1.h, param2.h)

proc load*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qqmlengine_types.QQmlEngine, param2: openArray[char]): void =
  fcQQmlFile_load_QQmlEngine_QString(self.h, param1.h, struct_seaqt_string(data: if len(param2) > 0: addr param2[0] else: nil, len: csize_t(len(param2))))

proc clear*(self: gen_qqmlfile_types.QQmlFile): void =
  fcQQmlFile_clear(self.h)

proc clear*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qobject_types.QObject): void =
  fcQQmlFile_clear_QObject(self.h, param1.h)

proc connectFinished*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qobject_types.QObject, param2: cstring): bool =
  fcQQmlFile_connectFinished_QObjectChar(self.h, param1.h, param2)

proc connectFinished*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qobject_types.QObject, param2: cint): bool =
  fcQQmlFile_connectFinished_QObjectInt(self.h, param1.h, param2)

proc connectDownloadProgress*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qobject_types.QObject, param2: cstring): bool =
  fcQQmlFile_connectDownloadProgress_QObjectChar(self.h, param1.h, param2)

proc connectDownloadProgress*(self: gen_qqmlfile_types.QQmlFile, param1: gen_qobject_types.QObject, param2: cint): bool =
  fcQQmlFile_connectDownloadProgress_QObjectInt(self.h, param1.h, param2)

proc isSynchronous*(_: type gen_qqmlfile_types.QQmlFile, url: openArray[char]): bool =
  fcQQmlFile_isSynchronous_QString(struct_seaqt_string(data: if len(url) > 0: addr url[0] else: nil, len: csize_t(len(url))))

proc isSynchronous*(_: type gen_qqmlfile_types.QQmlFile, url: gen_qurl_types.QUrl): bool =
  fcQQmlFile_isSynchronous_QUrl(url.h)

proc isLocalFile*(_: type gen_qqmlfile_types.QQmlFile, url: openArray[char]): bool =
  fcQQmlFile_isLocalFile_QString(struct_seaqt_string(data: if len(url) > 0: addr url[0] else: nil, len: csize_t(len(url))))

proc isLocalFile*(_: type gen_qqmlfile_types.QQmlFile, url: gen_qurl_types.QUrl): bool =
  fcQQmlFile_isLocalFile_QUrl(url.h)

proc urlToLocalFileOrQrc*(_: type gen_qqmlfile_types.QQmlFile, param1: openArray[char]): string =
  let v_ms = fcQQmlFile_urlToLocalFileOrQrc_QString(struct_seaqt_string(data: if len(param1) > 0: addr param1[0] else: nil, len: csize_t(len(param1))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc urlToLocalFileOrQrc*(_: type gen_qqmlfile_types.QQmlFile, param1: gen_qurl_types.QUrl): string =
  let v_ms = fcQQmlFile_urlToLocalFileOrQrc_QUrl(param1.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc create*(T: type gen_qqmlfile_types.QQmlFile): gen_qqmlfile_types.QQmlFile =
  let tmp = gen_qqmlfile_types.QQmlFile(h: fcQQmlFile_new())
  tmp
proc create*(T: type gen_qqmlfile_types.QQmlFile,
    param1: gen_qqmlengine_types.QQmlEngine, param2: gen_qurl_types.QUrl): gen_qqmlfile_types.QQmlFile =
  let tmp = gen_qqmlfile_types.QQmlFile(h: fcQQmlFile_new2(param1.h, param2.h))
  tmp
proc create*(T: type gen_qqmlfile_types.QQmlFile,
    param1: gen_qqmlengine_types.QQmlEngine, param2: openArray[char]): gen_qqmlfile_types.QQmlFile =
  let tmp = gen_qqmlfile_types.QQmlFile(h: fcQQmlFile_new3(param1.h, struct_seaqt_string(data: if len(param2) > 0: addr param2[0] else: nil, len: csize_t(len(param2)))))
  tmp
proc delete*(self: gen_qqmlfile_types.QQmlFile) =
  fcQQmlFile_delete(self.h)
