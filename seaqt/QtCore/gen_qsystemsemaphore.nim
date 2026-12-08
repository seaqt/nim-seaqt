import ./qtcore_pkg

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


type QSystemSemaphoreAccessModeEnum* = distinct cint
template Open*(_: type QSystemSemaphoreAccessModeEnum): untyped = 0
template Create*(_: type QSystemSemaphoreAccessModeEnum): untyped = 1


type QSystemSemaphoreSystemSemaphoreErrorEnum* = distinct cint
template NoError*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 0
template PermissionDenied*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 1
template KeyError*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 2
template AlreadyExists*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 3
template NotFound*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 4
template OutOfResources*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 5
template UnknownError*(_: type QSystemSemaphoreSystemSemaphoreErrorEnum): untyped = 6


import ./gen_qsystemsemaphore_types
export gen_qsystemsemaphore_types

import
  ./gen_qobjectdefs_types,
  ./gen_qtipccommon_types
export
  gen_qobjectdefs_types,
  gen_qtipccommon_types

type cQSystemSemaphore*{.exportc: "QSystemSemaphore", incompleteStruct.} = object

proc fcQSystemSemaphore_trSourceText(sourceText: cstring): struct_seaqt_string {.importc: "QSystemSemaphore_tr_sourceText".}
proc fcQSystemSemaphore_setNativeKey_QNativeIpcKey(self: pointer, key: pointer): void {.importc: "QSystemSemaphore_setNativeKey_QNativeIpcKey".}
proc fcQSystemSemaphore_setNativeKey_QString(self: pointer, key: struct_seaqt_string): void {.importc: "QSystemSemaphore_setNativeKey_QString".}
proc fcQSystemSemaphore_nativeIpcKey(self: pointer): pointer {.importc: "QSystemSemaphore_nativeIpcKey".}
proc fcQSystemSemaphore_setKeyKey(self: pointer, key: struct_seaqt_string): void {.importc: "QSystemSemaphore_setKey_key".}
proc fcQSystemSemaphore_key(self: pointer): struct_seaqt_string {.importc: "QSystemSemaphore_key".}
proc fcQSystemSemaphore_acquire(self: pointer): bool {.importc: "QSystemSemaphore_acquire".}
proc fcQSystemSemaphore_release(self: pointer): bool {.importc: "QSystemSemaphore_release".}
proc fcQSystemSemaphore_error(self: pointer): cint {.importc: "QSystemSemaphore_error".}
proc fcQSystemSemaphore_errorString(self: pointer): struct_seaqt_string {.importc: "QSystemSemaphore_errorString".}
proc fcQSystemSemaphore_isKeyTypeSupported(typeVal: cint): bool {.importc: "QSystemSemaphore_isKeyTypeSupported".}
proc fcQSystemSemaphore_platformSafeKeyKey(key: struct_seaqt_string): pointer {.importc: "QSystemSemaphore_platformSafeKey_key".}
proc fcQSystemSemaphore_legacyNativeKeyKey(key: struct_seaqt_string): pointer {.importc: "QSystemSemaphore_legacyNativeKey_key".}
proc fcQSystemSemaphore_trSourceTextDisambiguation(sourceText: cstring, disambiguation: cstring): struct_seaqt_string {.importc: "QSystemSemaphore_tr_sourceText_disambiguation".}
proc fcQSystemSemaphore_trSourceTextDisambiguationN(sourceText: cstring, disambiguation: cstring, n: cint): struct_seaqt_string {.importc: "QSystemSemaphore_tr_sourceText_disambiguation_n".}
proc fcQSystemSemaphore_setNativeKey_QNativeIpcKeyInt(self: pointer, key: pointer, initialValue: cint): void {.importc: "QSystemSemaphore_setNativeKey_QNativeIpcKey_int".}
proc fcQSystemSemaphore_setNativeKey_QNativeIpcKeyInt_QSystemSemaphore_AccessMode(self: pointer, key: pointer, initialValue: cint, param3: cint): void {.importc: "QSystemSemaphore_setNativeKey_QNativeIpcKey_int_QSystemSemaphore_AccessMode".}
proc fcQSystemSemaphore_setNativeKey_QStringInt(self: pointer, key: struct_seaqt_string, initialValue: cint): void {.importc: "QSystemSemaphore_setNativeKey_QString_int".}
proc fcQSystemSemaphore_setNativeKey_QStringInt_QSystemSemaphore_AccessMode(self: pointer, key: struct_seaqt_string, initialValue: cint, mode: cint): void {.importc: "QSystemSemaphore_setNativeKey_QString_int_QSystemSemaphore_AccessMode".}
proc fcQSystemSemaphore_setNativeKey_QStringInt_QSystemSemaphore_AccessMode_QNativeIpcKey_Type(self: pointer, key: struct_seaqt_string, initialValue: cint, mode: cint, typeVal: cint): void {.importc: "QSystemSemaphore_setNativeKey_QString_int_QSystemSemaphore_AccessMode_QNativeIpcKey_Type".}
proc fcQSystemSemaphore_setKeyKeyInitialValue(self: pointer, key: struct_seaqt_string, initialValue: cint): void {.importc: "QSystemSemaphore_setKey_key_initialValue".}
proc fcQSystemSemaphore_setKeyKeyInitialValueMode(self: pointer, key: struct_seaqt_string, initialValue: cint, mode: cint): void {.importc: "QSystemSemaphore_setKey_key_initialValue_mode".}
proc fcQSystemSemaphore_releaseN(self: pointer, n: cint): bool {.importc: "QSystemSemaphore_release_n".}
proc fcQSystemSemaphore_platformSafeKeyKeyType(key: struct_seaqt_string, typeVal: cint): pointer {.importc: "QSystemSemaphore_platformSafeKey_key_type".}
proc fcQSystemSemaphore_legacyNativeKeyKeyType(key: struct_seaqt_string, typeVal: cint): pointer {.importc: "QSystemSemaphore_legacyNativeKey_key_type".}
proc fcQSystemSemaphore_new(key: pointer): ptr cQSystemSemaphore {.importc: "QSystemSemaphore_new_QNativeIpcKey".}
proc fcQSystemSemaphore_new2(key: struct_seaqt_string): ptr cQSystemSemaphore {.importc: "QSystemSemaphore_new_QString".}
proc fcQSystemSemaphore_new3(key: pointer, initialValue: cint): ptr cQSystemSemaphore {.importc: "QSystemSemaphore_new_QNativeIpcKey_int".}
proc fcQSystemSemaphore_new4(key: pointer, initialValue: cint, param3: cint): ptr cQSystemSemaphore {.importc: "QSystemSemaphore_new_QNativeIpcKey_int_QSystemSemaphore_AccessMode".}
proc fcQSystemSemaphore_new5(key: struct_seaqt_string, initialValue: cint): ptr cQSystemSemaphore {.importc: "QSystemSemaphore_new_QString_int".}
proc fcQSystemSemaphore_new6(key: struct_seaqt_string, initialValue: cint, mode: cint): ptr cQSystemSemaphore {.importc: "QSystemSemaphore_new_QString_int_QSystemSemaphore_AccessMode".}
proc fcQSystemSemaphore_staticMetaObject(): pointer {.importc: "QSystemSemaphore_staticMetaObject".}
proc fcQSystemSemaphore_delete(self: pointer) {.importc: "QSystemSemaphore_delete".}

proc tr*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, sourceText: cstring): string =
  let v_ms = fcQSystemSemaphore_trSourceText(sourceText)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: gen_qtipccommon_types.QNativeIpcKey): void =
  fcQSystemSemaphore_setNativeKey_QNativeIpcKey(self.h, key.h)

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char]): void =
  fcQSystemSemaphore_setNativeKey_QString(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))

proc nativeIpcKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore): gen_qtipccommon_types.QNativeIpcKey =
  gen_qtipccommon_types.QNativeIpcKey(h: fcQSystemSemaphore_nativeIpcKey(self.h))

proc setKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char]): void =
  fcQSystemSemaphore_setKeyKey(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))))

proc key*(self: gen_qsystemsemaphore_types.QSystemSemaphore): string =
  let v_ms = fcQSystemSemaphore_key(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc acquire*(self: gen_qsystemsemaphore_types.QSystemSemaphore): bool =
  fcQSystemSemaphore_acquire(self.h)

proc release*(self: gen_qsystemsemaphore_types.QSystemSemaphore): bool =
  fcQSystemSemaphore_release(self.h)

proc error*(self: gen_qsystemsemaphore_types.QSystemSemaphore): cint =
  cint(fcQSystemSemaphore_error(self.h))

proc errorString*(self: gen_qsystemsemaphore_types.QSystemSemaphore): string =
  let v_ms = fcQSystemSemaphore_errorString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isKeyTypeSupported*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, typeVal: cint): bool =
  fcQSystemSemaphore_isKeyTypeSupported(cint(typeVal))

proc platformSafeKey*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char]): gen_qtipccommon_types.QNativeIpcKey =
  gen_qtipccommon_types.QNativeIpcKey(h: fcQSystemSemaphore_platformSafeKeyKey(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key)))))

proc legacyNativeKey*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char]): gen_qtipccommon_types.QNativeIpcKey =
  gen_qtipccommon_types.QNativeIpcKey(h: fcQSystemSemaphore_legacyNativeKeyKey(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key)))))

proc tr*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, sourceText: cstring, disambiguation: cstring): string =
  let v_ms = fcQSystemSemaphore_trSourceTextDisambiguation(sourceText, disambiguation)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, sourceText: cstring, disambiguation: cstring, n: cint): string =
  let v_ms = fcQSystemSemaphore_trSourceTextDisambiguationN(sourceText, disambiguation, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: gen_qtipccommon_types.QNativeIpcKey, initialValue: cint): void =
  fcQSystemSemaphore_setNativeKey_QNativeIpcKeyInt(self.h, key.h, initialValue)

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: gen_qtipccommon_types.QNativeIpcKey, initialValue: cint, param3: cint): void =
  fcQSystemSemaphore_setNativeKey_QNativeIpcKeyInt_QSystemSemaphore_AccessMode(self.h, key.h, initialValue, cint(param3))

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], initialValue: cint): void =
  fcQSystemSemaphore_setNativeKey_QStringInt(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue)

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], initialValue: cint, mode: cint): void =
  fcQSystemSemaphore_setNativeKey_QStringInt_QSystemSemaphore_AccessMode(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue, cint(mode))

proc setNativeKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], initialValue: cint, mode: cint, typeVal: cint): void =
  fcQSystemSemaphore_setNativeKey_QStringInt_QSystemSemaphore_AccessMode_QNativeIpcKey_Type(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue, cint(mode), cint(typeVal))

proc setKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], initialValue: cint): void =
  fcQSystemSemaphore_setKeyKeyInitialValue(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue)

proc setKey*(self: gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], initialValue: cint, mode: cint): void =
  fcQSystemSemaphore_setKeyKeyInitialValueMode(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue, cint(mode))

proc release*(self: gen_qsystemsemaphore_types.QSystemSemaphore, n: cint): bool =
  fcQSystemSemaphore_releaseN(self.h, n)

proc platformSafeKey*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], typeVal: cint): gen_qtipccommon_types.QNativeIpcKey =
  gen_qtipccommon_types.QNativeIpcKey(h: fcQSystemSemaphore_platformSafeKeyKeyType(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), cint(typeVal)))

proc legacyNativeKey*(_: type gen_qsystemsemaphore_types.QSystemSemaphore, key: openArray[char], typeVal: cint): gen_qtipccommon_types.QNativeIpcKey =
  gen_qtipccommon_types.QNativeIpcKey(h: fcQSystemSemaphore_legacyNativeKeyKeyType(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), cint(typeVal)))

proc create*(T: type gen_qsystemsemaphore_types.QSystemSemaphore,
    key: gen_qtipccommon_types.QNativeIpcKey): gen_qsystemsemaphore_types.QSystemSemaphore =
  let tmp = gen_qsystemsemaphore_types.QSystemSemaphore(h: fcQSystemSemaphore_new(key.h))
  tmp
proc create*(T: type gen_qsystemsemaphore_types.QSystemSemaphore,
    key: openArray[char]): gen_qsystemsemaphore_types.QSystemSemaphore =
  let tmp = gen_qsystemsemaphore_types.QSystemSemaphore(h: fcQSystemSemaphore_new2(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key)))))
  tmp
proc create*(T: type gen_qsystemsemaphore_types.QSystemSemaphore,
    key: gen_qtipccommon_types.QNativeIpcKey, initialValue: cint): gen_qsystemsemaphore_types.QSystemSemaphore =
  let tmp = gen_qsystemsemaphore_types.QSystemSemaphore(h: fcQSystemSemaphore_new3(key.h, initialValue))
  tmp
proc create*(T: type gen_qsystemsemaphore_types.QSystemSemaphore,
    key: gen_qtipccommon_types.QNativeIpcKey, initialValue: cint, param3: cint): gen_qsystemsemaphore_types.QSystemSemaphore =
  let tmp = gen_qsystemsemaphore_types.QSystemSemaphore(h: fcQSystemSemaphore_new4(key.h, initialValue, cint(param3)))
  tmp
proc create*(T: type gen_qsystemsemaphore_types.QSystemSemaphore,
    key: openArray[char], initialValue: cint): gen_qsystemsemaphore_types.QSystemSemaphore =
  let tmp = gen_qsystemsemaphore_types.QSystemSemaphore(h: fcQSystemSemaphore_new5(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue))
  tmp
proc create*(T: type gen_qsystemsemaphore_types.QSystemSemaphore,
    key: openArray[char], initialValue: cint, mode: cint): gen_qsystemsemaphore_types.QSystemSemaphore =
  let tmp = gen_qsystemsemaphore_types.QSystemSemaphore(h: fcQSystemSemaphore_new6(struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key))), initialValue, cint(mode)))
  tmp
proc staticMetaObject*(_: type gen_qsystemsemaphore_types.QSystemSemaphore): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQSystemSemaphore_staticMetaObject())
proc delete*(self: gen_qsystemsemaphore_types.QSystemSemaphore) =
  fcQSystemSemaphore_delete(self.h)
