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


type QCborStreamReaderTypeEnum* = distinct uint8
template UnsignedInteger*(_: type QCborStreamReaderTypeEnum): untyped = 0
template NegativeInteger*(_: type QCborStreamReaderTypeEnum): untyped = 32
template ByteString*(_: type QCborStreamReaderTypeEnum): untyped = 64
template ByteArray*(_: type QCborStreamReaderTypeEnum): untyped = 64
template TextString*(_: type QCborStreamReaderTypeEnum): untyped = 96
template String*(_: type QCborStreamReaderTypeEnum): untyped = 96
template Array*(_: type QCborStreamReaderTypeEnum): untyped = 128
template Map*(_: type QCborStreamReaderTypeEnum): untyped = 160
template Tag*(_: type QCborStreamReaderTypeEnum): untyped = 192
template SimpleType*(_: type QCborStreamReaderTypeEnum): untyped = 224
template HalfFloat*(_: type QCborStreamReaderTypeEnum): untyped = 249
template Float16*(_: type QCborStreamReaderTypeEnum): untyped = 249
template Float*(_: type QCborStreamReaderTypeEnum): untyped = 250
template Double*(_: type QCborStreamReaderTypeEnum): untyped = 251
template Invalid*(_: type QCborStreamReaderTypeEnum): untyped = 255


type QCborStreamReaderStringResultCodeEnum* = distinct cint
template EndOfString*(_: type QCborStreamReaderStringResultCodeEnum): untyped = 0
template Ok*(_: type QCborStreamReaderStringResultCodeEnum): untyped = 1
template Error*(_: type QCborStreamReaderStringResultCodeEnum): untyped = -1


import ./gen_qcborstreamreader_types
export gen_qcborstreamreader_types

import
  ./gen_qcborcommon_types,
  ./gen_qiodevice_types,
  ./gen_qobjectdefs_types
export
  gen_qcborcommon_types,
  gen_qiodevice_types,
  gen_qobjectdefs_types

type cQCborStreamReader*{.exportc: "QCborStreamReader", incompleteStruct.} = object

proc fcQCborStreamReader_setDevice(self: pointer, device: pointer): void {.importc: "QCborStreamReader_setDevice".}
proc fcQCborStreamReader_device(self: pointer): pointer {.importc: "QCborStreamReader_device".}
proc fcQCborStreamReader_addData_QByteArray(self: pointer, data: struct_seaqt_string): void {.importc: "QCborStreamReader_addData_QByteArray".}
proc fcQCborStreamReader_addDataCharQsizetype(self: pointer, data: cstring, len: int64): void {.importc: "QCborStreamReader_addData_char_qsizetype".}
proc fcQCborStreamReader_addDataQuint8Qsizetype(self: pointer, data: ptr uint8, len: int64): void {.importc: "QCborStreamReader_addData_quint8_qsizetype".}
proc fcQCborStreamReader_reparse(self: pointer): void {.importc: "QCborStreamReader_reparse".}
proc fcQCborStreamReader_clear(self: pointer): void {.importc: "QCborStreamReader_clear".}
proc fcQCborStreamReader_reset(self: pointer): void {.importc: "QCborStreamReader_reset".}
proc fcQCborStreamReader_lastError(self: pointer): pointer {.importc: "QCborStreamReader_lastError".}
proc fcQCborStreamReader_currentOffset(self: pointer): clonglong {.importc: "QCborStreamReader_currentOffset".}
proc fcQCborStreamReader_isValid(self: pointer): bool {.importc: "QCborStreamReader_isValid".}
proc fcQCborStreamReader_containerDepth(self: pointer): cint {.importc: "QCborStreamReader_containerDepth".}
proc fcQCborStreamReader_parentContainerType(self: pointer): cint {.importc: "QCborStreamReader_parentContainerType".}
proc fcQCborStreamReader_hasNext(self: pointer): bool {.importc: "QCborStreamReader_hasNext".}
proc fcQCborStreamReader_next(self: pointer): bool {.importc: "QCborStreamReader_next".}
proc fcQCborStreamReader_typeX(self: pointer): cint {.importc: "QCborStreamReader_type".}
proc fcQCborStreamReader_isUnsignedInteger(self: pointer): bool {.importc: "QCborStreamReader_isUnsignedInteger".}
proc fcQCborStreamReader_isNegativeInteger(self: pointer): bool {.importc: "QCborStreamReader_isNegativeInteger".}
proc fcQCborStreamReader_isInteger(self: pointer): bool {.importc: "QCborStreamReader_isInteger".}
proc fcQCborStreamReader_isByteArray(self: pointer): bool {.importc: "QCborStreamReader_isByteArray".}
proc fcQCborStreamReader_isString(self: pointer): bool {.importc: "QCborStreamReader_isString".}
proc fcQCborStreamReader_isArray(self: pointer): bool {.importc: "QCborStreamReader_isArray".}
proc fcQCborStreamReader_isMap(self: pointer): bool {.importc: "QCborStreamReader_isMap".}
proc fcQCborStreamReader_isTag(self: pointer): bool {.importc: "QCborStreamReader_isTag".}
proc fcQCborStreamReader_isSimpleType(self: pointer): bool {.importc: "QCborStreamReader_isSimpleType".}
proc fcQCborStreamReader_isFloat16(self: pointer): bool {.importc: "QCborStreamReader_isFloat16".}
proc fcQCborStreamReader_isFloat(self: pointer): bool {.importc: "QCborStreamReader_isFloat".}
proc fcQCborStreamReader_isDouble(self: pointer): bool {.importc: "QCborStreamReader_isDouble".}
proc fcQCborStreamReader_isInvalid(self: pointer): bool {.importc: "QCborStreamReader_isInvalid".}
proc fcQCborStreamReader_isSimpleTypeSt(self: pointer, st: cint): bool {.importc: "QCborStreamReader_isSimpleType_st".}
proc fcQCborStreamReader_isFalse(self: pointer): bool {.importc: "QCborStreamReader_isFalse".}
proc fcQCborStreamReader_isTrue(self: pointer): bool {.importc: "QCborStreamReader_isTrue".}
proc fcQCborStreamReader_isBool(self: pointer): bool {.importc: "QCborStreamReader_isBool".}
proc fcQCborStreamReader_isNull(self: pointer): bool {.importc: "QCborStreamReader_isNull".}
proc fcQCborStreamReader_isUndefined(self: pointer): bool {.importc: "QCborStreamReader_isUndefined".}
proc fcQCborStreamReader_isLengthKnown(self: pointer): bool {.importc: "QCborStreamReader_isLengthKnown".}
proc fcQCborStreamReader_length(self: pointer): culonglong {.importc: "QCborStreamReader_length".}
proc fcQCborStreamReader_isContainer(self: pointer): bool {.importc: "QCborStreamReader_isContainer".}
proc fcQCborStreamReader_enterContainer(self: pointer): bool {.importc: "QCborStreamReader_enterContainer".}
proc fcQCborStreamReader_leaveContainer(self: pointer): bool {.importc: "QCborStreamReader_leaveContainer".}
proc fcQCborStreamReader_readAndAppendToString(self: pointer, dst: struct_seaqt_string): bool {.importc: "QCborStreamReader_readAndAppendToString".}
proc fcQCborStreamReader_readAndAppendToUtf8String(self: pointer, dst: struct_seaqt_string): bool {.importc: "QCborStreamReader_readAndAppendToUtf8String".}
proc fcQCborStreamReader_readAndAppendToByteArray(self: pointer, dst: struct_seaqt_string): bool {.importc: "QCborStreamReader_readAndAppendToByteArray".}
proc fcQCborStreamReader_currentStringChunkSize(self: pointer): int64 {.importc: "QCborStreamReader_currentStringChunkSize".}
proc fcQCborStreamReader_toBool(self: pointer): bool {.importc: "QCborStreamReader_toBool".}
proc fcQCborStreamReader_toTag(self: pointer): cint {.importc: "QCborStreamReader_toTag".}
proc fcQCborStreamReader_toUnsignedInteger(self: pointer): culonglong {.importc: "QCborStreamReader_toUnsignedInteger".}
proc fcQCborStreamReader_toNegativeInteger(self: pointer): cint {.importc: "QCborStreamReader_toNegativeInteger".}
proc fcQCborStreamReader_toSimpleType(self: pointer): cint {.importc: "QCborStreamReader_toSimpleType".}
proc fcQCborStreamReader_toFloat(self: pointer): float32 {.importc: "QCborStreamReader_toFloat".}
proc fcQCborStreamReader_toDouble(self: pointer): float64 {.importc: "QCborStreamReader_toDouble".}
proc fcQCborStreamReader_toInteger(self: pointer): clonglong {.importc: "QCborStreamReader_toInteger".}
proc fcQCborStreamReader_readAllString(self: pointer): struct_seaqt_string {.importc: "QCborStreamReader_readAllString".}
proc fcQCborStreamReader_readAllUtf8String(self: pointer): struct_seaqt_string {.importc: "QCborStreamReader_readAllUtf8String".}
proc fcQCborStreamReader_readAllByteArray(self: pointer): struct_seaqt_string {.importc: "QCborStreamReader_readAllByteArray".}
proc fcQCborStreamReader_nextMaxRecursion(self: pointer, maxRecursion: cint): bool {.importc: "QCborStreamReader_next_maxRecursion".}
proc fcQCborStreamReader_new(): ptr cQCborStreamReader {.importc: "QCborStreamReader_new".}
proc fcQCborStreamReader_new2(data: cstring, len: int64): ptr cQCborStreamReader {.importc: "QCborStreamReader_new_char_qsizetype".}
proc fcQCborStreamReader_new3(data: ptr uint8, len: int64): ptr cQCborStreamReader {.importc: "QCborStreamReader_new_quint8_qsizetype".}
proc fcQCborStreamReader_new4(data: struct_seaqt_string): ptr cQCborStreamReader {.importc: "QCborStreamReader_new_QByteArray".}
proc fcQCborStreamReader_new5(device: pointer): ptr cQCborStreamReader {.importc: "QCborStreamReader_new_QIODevice".}
proc fcQCborStreamReader_staticMetaObject(): pointer {.importc: "QCborStreamReader_staticMetaObject".}
proc fcQCborStreamReader_delete(self: pointer) {.importc: "QCborStreamReader_delete".}

proc setDevice*(self: gen_qcborstreamreader_types.QCborStreamReader, device: gen_qiodevice_types.QIODevice): void =
  fcQCborStreamReader_setDevice(self.h, device.h)

proc device*(self: gen_qcborstreamreader_types.QCborStreamReader): gen_qiodevice_types.QIODevice =
  gen_qiodevice_types.QIODevice(h: fcQCborStreamReader_device(self.h))

proc addData*(self: gen_qcborstreamreader_types.QCborStreamReader, data: openArray[byte]): void =
  fcQCborStreamReader_addData_QByteArray(self.h, struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))))

proc addData*(self: gen_qcborstreamreader_types.QCborStreamReader, data: cstring, len: int64): void =
  fcQCborStreamReader_addDataCharQsizetype(self.h, data, len)

proc addData*(self: gen_qcborstreamreader_types.QCborStreamReader, data: ptr uint8, len: int64): void =
  fcQCborStreamReader_addDataQuint8Qsizetype(self.h, data, len)

proc reparse*(self: gen_qcborstreamreader_types.QCborStreamReader): void =
  fcQCborStreamReader_reparse(self.h)

proc clear*(self: gen_qcborstreamreader_types.QCborStreamReader): void =
  fcQCborStreamReader_clear(self.h)

proc reset*(self: gen_qcborstreamreader_types.QCborStreamReader): void =
  fcQCborStreamReader_reset(self.h)

proc lastError*(self: gen_qcborstreamreader_types.QCborStreamReader): gen_qcborcommon_types.QCborError =
  gen_qcborcommon_types.QCborError(h: fcQCborStreamReader_lastError(self.h))

proc currentOffset*(self: gen_qcborstreamreader_types.QCborStreamReader): clonglong =
  fcQCborStreamReader_currentOffset(self.h)

proc isValid*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isValid(self.h)

proc containerDepth*(self: gen_qcborstreamreader_types.QCborStreamReader): cint =
  fcQCborStreamReader_containerDepth(self.h)

proc parentContainerType*(self: gen_qcborstreamreader_types.QCborStreamReader): cint =
  cint(fcQCborStreamReader_parentContainerType(self.h))

proc hasNext*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_hasNext(self.h)

proc next*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_next(self.h)

proc typeX*(self: gen_qcborstreamreader_types.QCborStreamReader): cint =
  cint(fcQCborStreamReader_typeX(self.h))

proc isUnsignedInteger*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isUnsignedInteger(self.h)

proc isNegativeInteger*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isNegativeInteger(self.h)

proc isInteger*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isInteger(self.h)

proc isByteArray*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isByteArray(self.h)

proc isString*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isString(self.h)

proc isArray*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isArray(self.h)

proc isMap*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isMap(self.h)

proc isTag*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isTag(self.h)

proc isSimpleType*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isSimpleType(self.h)

proc isFloat16*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isFloat16(self.h)

proc isFloat*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isFloat(self.h)

proc isDouble*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isDouble(self.h)

proc isInvalid*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isInvalid(self.h)

proc isSimpleType*(self: gen_qcborstreamreader_types.QCborStreamReader, st: cint): bool =
  fcQCborStreamReader_isSimpleTypeSt(self.h, cint(st))

proc isFalse*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isFalse(self.h)

proc isTrue*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isTrue(self.h)

proc isBool*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isBool(self.h)

proc isNull*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isNull(self.h)

proc isUndefined*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isUndefined(self.h)

proc isLengthKnown*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isLengthKnown(self.h)

proc length*(self: gen_qcborstreamreader_types.QCborStreamReader): culonglong =
  fcQCborStreamReader_length(self.h)

proc isContainer*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_isContainer(self.h)

proc enterContainer*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_enterContainer(self.h)

proc leaveContainer*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_leaveContainer(self.h)

proc readAndAppendToString*(self: gen_qcborstreamreader_types.QCborStreamReader, dst: openArray[char]): bool =
  fcQCborStreamReader_readAndAppendToString(self.h, struct_seaqt_string(data: if len(dst) > 0: addr dst[0] else: nil, len: csize_t(len(dst))))

proc readAndAppendToUtf8String*(self: gen_qcborstreamreader_types.QCborStreamReader, dst: openArray[byte]): bool =
  fcQCborStreamReader_readAndAppendToUtf8String(self.h, struct_seaqt_string(data: if len(dst) > 0: addr dst[0] else: nil, len: csize_t(len(dst))))

proc readAndAppendToByteArray*(self: gen_qcborstreamreader_types.QCborStreamReader, dst: openArray[byte]): bool =
  fcQCborStreamReader_readAndAppendToByteArray(self.h, struct_seaqt_string(data: if len(dst) > 0: addr dst[0] else: nil, len: csize_t(len(dst))))

proc currentStringChunkSize*(self: gen_qcborstreamreader_types.QCborStreamReader): int64 =
  fcQCborStreamReader_currentStringChunkSize(self.h)

proc toBool*(self: gen_qcborstreamreader_types.QCborStreamReader): bool =
  fcQCborStreamReader_toBool(self.h)

proc toTag*(self: gen_qcborstreamreader_types.QCborStreamReader): cint =
  cint(fcQCborStreamReader_toTag(self.h))

proc toUnsignedInteger*(self: gen_qcborstreamreader_types.QCborStreamReader): culonglong =
  fcQCborStreamReader_toUnsignedInteger(self.h)

proc toNegativeInteger*(self: gen_qcborstreamreader_types.QCborStreamReader): cint =
  cint(fcQCborStreamReader_toNegativeInteger(self.h))

proc toSimpleType*(self: gen_qcborstreamreader_types.QCborStreamReader): cint =
  cint(fcQCborStreamReader_toSimpleType(self.h))

proc toFloat*(self: gen_qcborstreamreader_types.QCborStreamReader): float32 =
  fcQCborStreamReader_toFloat(self.h)

proc toDouble*(self: gen_qcborstreamreader_types.QCborStreamReader): float64 =
  fcQCborStreamReader_toDouble(self.h)

proc toInteger*(self: gen_qcborstreamreader_types.QCborStreamReader): clonglong =
  fcQCborStreamReader_toInteger(self.h)

proc readAllString*(self: gen_qcborstreamreader_types.QCborStreamReader): string =
  let v_ms = fcQCborStreamReader_readAllString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc readAllUtf8String*(self: gen_qcborstreamreader_types.QCborStreamReader): seq[byte] =
  var v_bytearray = fcQCborStreamReader_readAllUtf8String(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc readAllByteArray*(self: gen_qcborstreamreader_types.QCborStreamReader): seq[byte] =
  var v_bytearray = fcQCborStreamReader_readAllByteArray(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc next*(self: gen_qcborstreamreader_types.QCborStreamReader, maxRecursion: cint): bool =
  fcQCborStreamReader_nextMaxRecursion(self.h, maxRecursion)

proc create*(T: type gen_qcborstreamreader_types.QCborStreamReader): gen_qcborstreamreader_types.QCborStreamReader =
  let tmp = gen_qcborstreamreader_types.QCborStreamReader(h: fcQCborStreamReader_new())
  tmp
proc create*(T: type gen_qcborstreamreader_types.QCborStreamReader,
    data: cstring, len: int64): gen_qcborstreamreader_types.QCborStreamReader =
  let tmp = gen_qcborstreamreader_types.QCborStreamReader(h: fcQCborStreamReader_new2(data, len))
  tmp
proc create*(T: type gen_qcborstreamreader_types.QCborStreamReader,
    data: ptr uint8, len: int64): gen_qcborstreamreader_types.QCborStreamReader =
  let tmp = gen_qcborstreamreader_types.QCborStreamReader(h: fcQCborStreamReader_new3(data, len))
  tmp
proc create*(T: type gen_qcborstreamreader_types.QCborStreamReader,
    data: openArray[byte]): gen_qcborstreamreader_types.QCborStreamReader =
  let tmp = gen_qcborstreamreader_types.QCborStreamReader(h: fcQCborStreamReader_new4(struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data)))))
  tmp
proc create*(T: type gen_qcborstreamreader_types.QCborStreamReader,
    device: gen_qiodevice_types.QIODevice): gen_qcborstreamreader_types.QCborStreamReader =
  let tmp = gen_qcborstreamreader_types.QCborStreamReader(h: fcQCborStreamReader_new5(device.h))
  tmp
proc staticMetaObject*(_: type gen_qcborstreamreader_types.QCborStreamReader): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCborStreamReader_staticMetaObject())
proc delete*(self: gen_qcborstreamreader_types.QCborStreamReader) =
  fcQCborStreamReader_delete(self.h)
