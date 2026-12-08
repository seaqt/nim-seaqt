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


{.compile("gen_qdatastream.cpp", QtCoreCFlags).}


type QDataStreamVersionEnum* = distinct cint
template Qt_1_0*(_: type QDataStreamVersionEnum): untyped = 1
template Qt_2_0*(_: type QDataStreamVersionEnum): untyped = 2
template Qt_2_1*(_: type QDataStreamVersionEnum): untyped = 3
template Qt_3_0*(_: type QDataStreamVersionEnum): untyped = 4
template Qt_3_1*(_: type QDataStreamVersionEnum): untyped = 5
template Qt_3_3*(_: type QDataStreamVersionEnum): untyped = 6
template Qt_4_0*(_: type QDataStreamVersionEnum): untyped = 7
template Qt_4_1*(_: type QDataStreamVersionEnum): untyped = 7
template Qt_4_2*(_: type QDataStreamVersionEnum): untyped = 8
template Qt_4_3*(_: type QDataStreamVersionEnum): untyped = 9
template Qt_4_4*(_: type QDataStreamVersionEnum): untyped = 10
template Qt_4_5*(_: type QDataStreamVersionEnum): untyped = 11
template Qt_4_6*(_: type QDataStreamVersionEnum): untyped = 12
template Qt_4_7*(_: type QDataStreamVersionEnum): untyped = 12
template Qt_4_8*(_: type QDataStreamVersionEnum): untyped = 12
template Qt_4_9*(_: type QDataStreamVersionEnum): untyped = 12
template Qt_5_0*(_: type QDataStreamVersionEnum): untyped = 13
template Qt_5_1*(_: type QDataStreamVersionEnum): untyped = 14
template Qt_5_2*(_: type QDataStreamVersionEnum): untyped = 15
template Qt_5_3*(_: type QDataStreamVersionEnum): untyped = 15
template Qt_5_4*(_: type QDataStreamVersionEnum): untyped = 16
template Qt_5_5*(_: type QDataStreamVersionEnum): untyped = 16
template Qt_5_6*(_: type QDataStreamVersionEnum): untyped = 17
template Qt_5_7*(_: type QDataStreamVersionEnum): untyped = 17
template Qt_5_8*(_: type QDataStreamVersionEnum): untyped = 17
template Qt_5_9*(_: type QDataStreamVersionEnum): untyped = 17
template Qt_5_10*(_: type QDataStreamVersionEnum): untyped = 17
template Qt_5_11*(_: type QDataStreamVersionEnum): untyped = 17
template Qt_5_12*(_: type QDataStreamVersionEnum): untyped = 18
template Qt_5_13*(_: type QDataStreamVersionEnum): untyped = 19
template Qt_5_14*(_: type QDataStreamVersionEnum): untyped = 19
template Qt_5_15*(_: type QDataStreamVersionEnum): untyped = 19
template Qt_6_0*(_: type QDataStreamVersionEnum): untyped = 20
template Qt_6_1*(_: type QDataStreamVersionEnum): untyped = 20
template Qt_6_2*(_: type QDataStreamVersionEnum): untyped = 20
template Qt_6_3*(_: type QDataStreamVersionEnum): untyped = 20
template Qt_6_4*(_: type QDataStreamVersionEnum): untyped = 20
template Qt_6_5*(_: type QDataStreamVersionEnum): untyped = 20
template Qt_6_6*(_: type QDataStreamVersionEnum): untyped = 21
template Qt_6_7*(_: type QDataStreamVersionEnum): untyped = 22
template Qt_6_8*(_: type QDataStreamVersionEnum): untyped = 22
template Qt_6_9*(_: type QDataStreamVersionEnum): untyped = 22
template Qt_6_10*(_: type QDataStreamVersionEnum): untyped = 23
template Qt_6_11*(_: type QDataStreamVersionEnum): untyped = 24
template Qt_6_12*(_: type QDataStreamVersionEnum): untyped = 24
template Qt_DefaultCompiledVersion*(_: type QDataStreamVersionEnum): untyped = 24


type QDataStreamByteOrderEnum* = distinct cint
template BigEndian*(_: type QDataStreamByteOrderEnum): untyped = 0
template LittleEndian*(_: type QDataStreamByteOrderEnum): untyped = 1


type QDataStreamStatusEnum* = distinct cint
template Ok*(_: type QDataStreamStatusEnum): untyped = 0
template ReadPastEnd*(_: type QDataStreamStatusEnum): untyped = 1
template ReadCorruptData*(_: type QDataStreamStatusEnum): untyped = 2
template WriteFailed*(_: type QDataStreamStatusEnum): untyped = 3
template SizeLimitExceeded*(_: type QDataStreamStatusEnum): untyped = 4


type QDataStreamFloatingPointPrecisionEnum* = distinct cint
template SinglePrecision*(_: type QDataStreamFloatingPointPrecisionEnum): untyped = 0
template DoublePrecision*(_: type QDataStreamFloatingPointPrecisionEnum): untyped = 1


import ./gen_qdatastream_types
export gen_qdatastream_types

import
  ./gen_qiodevice_types,
  ./gen_qiodevicebase,
  ./gen_qobjectdefs_types
export
  gen_qiodevice_types,
  gen_qiodevicebase,
  gen_qobjectdefs_types

type cQDataStream*{.exportc: "QDataStream", incompleteStruct.} = object

proc fcQDataStream_device(self: pointer): pointer {.importc: "QDataStream_device".}
proc fcQDataStream_setDevice(self: pointer, device: pointer): void {.importc: "QDataStream_setDevice".}
proc fcQDataStream_atEnd(self: pointer): bool {.importc: "QDataStream_atEnd".}
proc fcQDataStream_status(self: pointer): cint {.importc: "QDataStream_status".}
proc fcQDataStream_setStatus(self: pointer, status: cint): void {.importc: "QDataStream_setStatus".}
proc fcQDataStream_resetStatus(self: pointer): void {.importc: "QDataStream_resetStatus".}
proc fcQDataStream_floatingPointPrecision(self: pointer): cint {.importc: "QDataStream_floatingPointPrecision".}
proc fcQDataStream_setFloatingPointPrecision(self: pointer, precision: cint): void {.importc: "QDataStream_setFloatingPointPrecision".}
proc fcQDataStream_byteOrder(self: pointer): cint {.importc: "QDataStream_byteOrder".}
proc fcQDataStream_setByteOrder(self: pointer, byteOrder: cint): void {.importc: "QDataStream_setByteOrder".}
proc fcQDataStream_version(self: pointer): cint {.importc: "QDataStream_version".}
proc fcQDataStream_setVersion(self: pointer, version: cint): void {.importc: "QDataStream_setVersion".}
proc fcQDataStream_operatorShiftRightChar(self: pointer, i: ptr cchar): void {.importc: "QDataStream_operatorShiftRight_char".}
proc fcQDataStream_operatorShiftRightQint8(self: pointer, i: ptr cschar): void {.importc: "QDataStream_operatorShiftRight_qint8".}
proc fcQDataStream_operatorShiftRightQuint8(self: pointer, i: ptr uint8): void {.importc: "QDataStream_operatorShiftRight_quint8".}
proc fcQDataStream_operatorShiftRightQint16(self: pointer, i: ptr cshort): void {.importc: "QDataStream_operatorShiftRight_qint16".}
proc fcQDataStream_operatorShiftRightQuint16(self: pointer, i: ptr cushort): void {.importc: "QDataStream_operatorShiftRight_quint16".}
proc fcQDataStream_operatorShiftRightQint32(self: pointer, i: ptr cint): void {.importc: "QDataStream_operatorShiftRight_qint32".}
proc fcQDataStream_operatorShiftRightQuint32(self: pointer, i: ptr cuint): void {.importc: "QDataStream_operatorShiftRight_quint32".}
proc fcQDataStream_operatorShiftRightQint64(self: pointer, i: ptr clonglong): void {.importc: "QDataStream_operatorShiftRight_qint64".}
proc fcQDataStream_operatorShiftRightQuint64(self: pointer, i: ptr culonglong): void {.importc: "QDataStream_operatorShiftRight_quint64".}
proc fcQDataStream_operatorShiftRightBool(self: pointer, i: ptr bool): void {.importc: "QDataStream_operatorShiftRight_bool".}
proc fcQDataStream_operatorShiftRightFloat(self: pointer, f: ptr float32): void {.importc: "QDataStream_operatorShiftRight_float".}
proc fcQDataStream_operatorShiftRightDouble(self: pointer, f: ptr float64): void {.importc: "QDataStream_operatorShiftRight_double".}
proc fcQDataStream_operatorShiftRightPchar(self: pointer, str: cstring): void {.importc: "QDataStream_operatorShiftRight_pchar".}
proc fcQDataStream_operatorShiftLeftChar(self: pointer, i: cchar): void {.importc: "QDataStream_operatorShiftLeft_char".}
proc fcQDataStream_operatorShiftLeftQint8(self: pointer, i: cschar): void {.importc: "QDataStream_operatorShiftLeft_qint8".}
proc fcQDataStream_operatorShiftLeftQuint8(self: pointer, i: uint8): void {.importc: "QDataStream_operatorShiftLeft_quint8".}
proc fcQDataStream_operatorShiftLeftQint16(self: pointer, i: cshort): void {.importc: "QDataStream_operatorShiftLeft_qint16".}
proc fcQDataStream_operatorShiftLeftQuint16(self: pointer, i: cushort): void {.importc: "QDataStream_operatorShiftLeft_quint16".}
proc fcQDataStream_operatorShiftLeftQint32(self: pointer, i: cint): void {.importc: "QDataStream_operatorShiftLeft_qint32".}
proc fcQDataStream_operatorShiftLeftQuint32(self: pointer, i: cuint): void {.importc: "QDataStream_operatorShiftLeft_quint32".}
proc fcQDataStream_operatorShiftLeftQint64(self: pointer, i: clonglong): void {.importc: "QDataStream_operatorShiftLeft_qint64".}
proc fcQDataStream_operatorShiftLeftQuint64(self: pointer, i: culonglong): void {.importc: "QDataStream_operatorShiftLeft_quint64".}
proc fcQDataStream_operatorShiftLeftFloat(self: pointer, f: float32): void {.importc: "QDataStream_operatorShiftLeft_float".}
proc fcQDataStream_operatorShiftLeftDouble(self: pointer, f: float64): void {.importc: "QDataStream_operatorShiftLeft_double".}
proc fcQDataStream_operatorShiftLeftPcchar(self: pointer, str: cstring): void {.importc: "QDataStream_operatorShiftLeft_pcchar".}
proc fcQDataStream_ToBool(self: pointer): bool {.importc: "QDataStream_ToBool".}
proc fcQDataStream_readBytesCharUint(self: pointer, param1: cstring, len: ptr cuint): pointer {.importc: "QDataStream_readBytes_char_uint".}
proc fcQDataStream_readBytesCharQint64(self: pointer, param1: cstring, len: ptr clonglong): pointer {.importc: "QDataStream_readBytes_char_qint64".}
proc fcQDataStream_readRawData(self: pointer, param1: cstring, len: clonglong): clonglong {.importc: "QDataStream_readRawData".}
proc fcQDataStream_writeBytes(self: pointer, param1: cstring, len: clonglong): void {.importc: "QDataStream_writeBytes".}
proc fcQDataStream_writeRawData(self: pointer, param1: cstring, len: clonglong): clonglong {.importc: "QDataStream_writeRawData".}
proc fcQDataStream_skipRawData(self: pointer, len: clonglong): clonglong {.importc: "QDataStream_skipRawData".}
proc fcQDataStream_startTransaction(self: pointer): void {.importc: "QDataStream_startTransaction".}
proc fcQDataStream_commitTransaction(self: pointer): bool {.importc: "QDataStream_commitTransaction".}
proc fcQDataStream_rollbackTransaction(self: pointer): void {.importc: "QDataStream_rollbackTransaction".}
proc fcQDataStream_abortTransaction(self: pointer): void {.importc: "QDataStream_abortTransaction".}
proc fcQDataStream_isDeviceTransactionStarted(self: pointer): bool {.importc: "QDataStream_isDeviceTransactionStarted".}
proc fcQDataStream_new(): ptr cQDataStream {.importc: "QDataStream_new".}
proc fcQDataStream_new2(param1: pointer): ptr cQDataStream {.importc: "QDataStream_new_QIODevice".}
proc fcQDataStream_new3(param1: struct_seaqt_string): ptr cQDataStream {.importc: "QDataStream_new_QByteArray".}
proc fcQDataStream_staticMetaObject(): pointer {.importc: "QDataStream_staticMetaObject".}
proc fcQDataStream_delete(self: pointer) {.importc: "QDataStream_delete".}

proc device*(self: gen_qdatastream_types.QDataStream): gen_qiodevice_types.QIODevice =
  gen_qiodevice_types.QIODevice(h: fcQDataStream_device(self.h))

proc setDevice*(self: gen_qdatastream_types.QDataStream, device: gen_qiodevice_types.QIODevice): void =
  fcQDataStream_setDevice(self.h, device.h)

proc atEnd*(self: gen_qdatastream_types.QDataStream): bool =
  fcQDataStream_atEnd(self.h)

proc status*(self: gen_qdatastream_types.QDataStream): cint =
  cint(fcQDataStream_status(self.h))

proc setStatus*(self: gen_qdatastream_types.QDataStream, status: cint): void =
  fcQDataStream_setStatus(self.h, cint(status))

proc resetStatus*(self: gen_qdatastream_types.QDataStream): void =
  fcQDataStream_resetStatus(self.h)

proc floatingPointPrecision*(self: gen_qdatastream_types.QDataStream): cint =
  cint(fcQDataStream_floatingPointPrecision(self.h))

proc setFloatingPointPrecision*(self: gen_qdatastream_types.QDataStream, precision: cint): void =
  fcQDataStream_setFloatingPointPrecision(self.h, cint(precision))

proc byteOrder*(self: gen_qdatastream_types.QDataStream): cint =
  cint(fcQDataStream_byteOrder(self.h))

proc setByteOrder*(self: gen_qdatastream_types.QDataStream, byteOrder: cint): void =
  fcQDataStream_setByteOrder(self.h, cint(byteOrder))

proc version*(self: gen_qdatastream_types.QDataStream): cint =
  fcQDataStream_version(self.h)

proc setVersion*(self: gen_qdatastream_types.QDataStream, version: cint): void =
  fcQDataStream_setVersion(self.h, version)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr cchar): void =
  fcQDataStream_operatorShiftRightChar(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr cschar): void =
  fcQDataStream_operatorShiftRightQint8(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr uint8): void =
  fcQDataStream_operatorShiftRightQuint8(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr cshort): void =
  fcQDataStream_operatorShiftRightQint16(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr cushort): void =
  fcQDataStream_operatorShiftRightQuint16(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr cint): void =
  fcQDataStream_operatorShiftRightQint32(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr cuint): void =
  fcQDataStream_operatorShiftRightQuint32(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr clonglong): void =
  fcQDataStream_operatorShiftRightQint64(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr culonglong): void =
  fcQDataStream_operatorShiftRightQuint64(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, i: ptr bool): void =
  fcQDataStream_operatorShiftRightBool(self.h, i)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, f: ptr float32): void =
  fcQDataStream_operatorShiftRightFloat(self.h, f)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, f: ptr float64): void =
  fcQDataStream_operatorShiftRightDouble(self.h, f)

proc operatorShiftRight*(self: gen_qdatastream_types.QDataStream, str: cstring): void =
  fcQDataStream_operatorShiftRightPchar(self.h, str)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: cchar): void =
  fcQDataStream_operatorShiftLeftChar(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: cschar): void =
  fcQDataStream_operatorShiftLeftQint8(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: uint8): void =
  fcQDataStream_operatorShiftLeftQuint8(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: cshort): void =
  fcQDataStream_operatorShiftLeftQint16(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: cushort): void =
  fcQDataStream_operatorShiftLeftQuint16(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: cint): void =
  fcQDataStream_operatorShiftLeftQint32(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: cuint): void =
  fcQDataStream_operatorShiftLeftQuint32(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: clonglong): void =
  fcQDataStream_operatorShiftLeftQint64(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, i: culonglong): void =
  fcQDataStream_operatorShiftLeftQuint64(self.h, i)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, f: float32): void =
  fcQDataStream_operatorShiftLeftFloat(self.h, f)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, f: float64): void =
  fcQDataStream_operatorShiftLeftDouble(self.h, f)

proc operatorShiftLeft*(self: gen_qdatastream_types.QDataStream, str: cstring): void =
  fcQDataStream_operatorShiftLeftPcchar(self.h, str)

proc ToBool*(self: gen_qdatastream_types.QDataStream): bool =
  fcQDataStream_ToBool(self.h)

proc readBytes*(self: gen_qdatastream_types.QDataStream, param1: cstring, len: ptr cuint): gen_qdatastream_types.QDataStream =
  gen_qdatastream_types.QDataStream(h: fcQDataStream_readBytesCharUint(self.h, param1, len))

proc readBytes*(self: gen_qdatastream_types.QDataStream, param1: cstring, len: ptr clonglong): gen_qdatastream_types.QDataStream =
  gen_qdatastream_types.QDataStream(h: fcQDataStream_readBytesCharQint64(self.h, param1, len))

proc readRawData*(self: gen_qdatastream_types.QDataStream, param1: cstring, len: clonglong): clonglong =
  fcQDataStream_readRawData(self.h, param1, len)

proc writeBytes*(self: gen_qdatastream_types.QDataStream, param1: cstring, len: clonglong): void =
  fcQDataStream_writeBytes(self.h, param1, len)

proc writeRawData*(self: gen_qdatastream_types.QDataStream, param1: cstring, len: clonglong): clonglong =
  fcQDataStream_writeRawData(self.h, param1, len)

proc skipRawData*(self: gen_qdatastream_types.QDataStream, len: clonglong): clonglong =
  fcQDataStream_skipRawData(self.h, len)

proc startTransaction*(self: gen_qdatastream_types.QDataStream): void =
  fcQDataStream_startTransaction(self.h)

proc commitTransaction*(self: gen_qdatastream_types.QDataStream): bool =
  fcQDataStream_commitTransaction(self.h)

proc rollbackTransaction*(self: gen_qdatastream_types.QDataStream): void =
  fcQDataStream_rollbackTransaction(self.h)

proc abortTransaction*(self: gen_qdatastream_types.QDataStream): void =
  fcQDataStream_abortTransaction(self.h)

proc isDeviceTransactionStarted*(self: gen_qdatastream_types.QDataStream): bool =
  fcQDataStream_isDeviceTransactionStarted(self.h)

proc create*(T: type gen_qdatastream_types.QDataStream): gen_qdatastream_types.QDataStream =
  let tmp = gen_qdatastream_types.QDataStream(h: fcQDataStream_new())
  tmp
proc create*(T: type gen_qdatastream_types.QDataStream,
    param1: gen_qiodevice_types.QIODevice): gen_qdatastream_types.QDataStream =
  let tmp = gen_qdatastream_types.QDataStream(h: fcQDataStream_new2(param1.h))
  tmp
proc create*(T: type gen_qdatastream_types.QDataStream,
    param1: openArray[byte]): gen_qdatastream_types.QDataStream =
  let tmp = gen_qdatastream_types.QDataStream(h: fcQDataStream_new3(struct_seaqt_string(data: if len(param1) > 0: addr param1[0] else: nil, len: csize_t(len(param1)))))
  tmp
proc staticMetaObject*(_: type gen_qdatastream_types.QDataStream): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQDataStream_staticMetaObject())
proc delete*(self: gen_qdatastream_types.QDataStream) =
  fcQDataStream_delete(self.h)
