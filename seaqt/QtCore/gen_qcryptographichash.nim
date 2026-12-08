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


type QCryptographicHashAlgorithmEnum* = distinct cint
template Md4*(_: type QCryptographicHashAlgorithmEnum): untyped = 0
template Md5*(_: type QCryptographicHashAlgorithmEnum): untyped = 1
template Sha1*(_: type QCryptographicHashAlgorithmEnum): untyped = 2
template Sha224*(_: type QCryptographicHashAlgorithmEnum): untyped = 3
template Sha256*(_: type QCryptographicHashAlgorithmEnum): untyped = 4
template Sha384*(_: type QCryptographicHashAlgorithmEnum): untyped = 5
template Sha512*(_: type QCryptographicHashAlgorithmEnum): untyped = 6
template Keccak_224*(_: type QCryptographicHashAlgorithmEnum): untyped = 7
template Keccak_256*(_: type QCryptographicHashAlgorithmEnum): untyped = 8
template Keccak_384*(_: type QCryptographicHashAlgorithmEnum): untyped = 9
template Keccak_512*(_: type QCryptographicHashAlgorithmEnum): untyped = 10
template RealSha3_224*(_: type QCryptographicHashAlgorithmEnum): untyped = 11
template RealSha3_256*(_: type QCryptographicHashAlgorithmEnum): untyped = 12
template RealSha3_384*(_: type QCryptographicHashAlgorithmEnum): untyped = 13
template RealSha3_512*(_: type QCryptographicHashAlgorithmEnum): untyped = 14
template Sha3_224*(_: type QCryptographicHashAlgorithmEnum): untyped = 11
template Sha3_256*(_: type QCryptographicHashAlgorithmEnum): untyped = 12
template Sha3_384*(_: type QCryptographicHashAlgorithmEnum): untyped = 13
template Sha3_512*(_: type QCryptographicHashAlgorithmEnum): untyped = 14
template Blake2b_160*(_: type QCryptographicHashAlgorithmEnum): untyped = 15
template Blake2b_256*(_: type QCryptographicHashAlgorithmEnum): untyped = 16
template Blake2b_384*(_: type QCryptographicHashAlgorithmEnum): untyped = 17
template Blake2b_512*(_: type QCryptographicHashAlgorithmEnum): untyped = 18
template Blake2s_128*(_: type QCryptographicHashAlgorithmEnum): untyped = 19
template Blake2s_160*(_: type QCryptographicHashAlgorithmEnum): untyped = 20
template Blake2s_224*(_: type QCryptographicHashAlgorithmEnum): untyped = 21
template Blake2s_256*(_: type QCryptographicHashAlgorithmEnum): untyped = 22
template NumAlgorithms*(_: type QCryptographicHashAlgorithmEnum): untyped = 23


import ./gen_qcryptographichash_types
export gen_qcryptographichash_types

import
  ./gen_qiodevice_types,
  ./gen_qobjectdefs_types
export
  gen_qiodevice_types,
  gen_qobjectdefs_types

type cQCryptographicHash*{.exportc: "QCryptographicHash", incompleteStruct.} = object

proc fcQCryptographicHash_swap(self: pointer, other: pointer): void {.importc: "QCryptographicHash_swap".}
proc fcQCryptographicHash_reset(self: pointer): void {.importc: "QCryptographicHash_reset".}
proc fcQCryptographicHash_algorithm(self: pointer): cint {.importc: "QCryptographicHash_algorithm".}
proc fcQCryptographicHash_addDataDataLength(self: pointer, data: cstring, length: int64): void {.importc: "QCryptographicHash_addData_data_length".}
proc fcQCryptographicHash_addDataData(self: pointer, data: struct_seaqt_string): void {.importc: "QCryptographicHash_addData_data".}
proc fcQCryptographicHash_addDataDevice(self: pointer, device: pointer): bool {.importc: "QCryptographicHash_addData_device".}
proc fcQCryptographicHash_resultX(self: pointer): struct_seaqt_string {.importc: "QCryptographicHash_result".}
proc fcQCryptographicHash_resultView(self: pointer): struct_seaqt_string {.importc: "QCryptographicHash_resultView".}
proc fcQCryptographicHash_hash(data: struct_seaqt_string, methodVal: cint): struct_seaqt_string {.importc: "QCryptographicHash_hash".}
proc fcQCryptographicHash_hashLength(methodVal: cint): cint {.importc: "QCryptographicHash_hashLength".}
proc fcQCryptographicHash_supportsAlgorithm(methodVal: cint): bool {.importc: "QCryptographicHash_supportsAlgorithm".}
proc fcQCryptographicHash_new(methodVal: cint): ptr cQCryptographicHash {.importc: "QCryptographicHash_new".}
proc fcQCryptographicHash_staticMetaObject(): pointer {.importc: "QCryptographicHash_staticMetaObject".}
proc fcQCryptographicHash_delete(self: pointer) {.importc: "QCryptographicHash_delete".}

proc swap*(self: gen_qcryptographichash_types.QCryptographicHash, other: gen_qcryptographichash_types.QCryptographicHash): void =
  fcQCryptographicHash_swap(self.h, other.h)

proc reset*(self: gen_qcryptographichash_types.QCryptographicHash): void =
  fcQCryptographicHash_reset(self.h)

proc algorithm*(self: gen_qcryptographichash_types.QCryptographicHash): cint =
  cint(fcQCryptographicHash_algorithm(self.h))

proc addData*(self: gen_qcryptographichash_types.QCryptographicHash, data: cstring, length: int64): void =
  fcQCryptographicHash_addDataDataLength(self.h, data, length)

proc addData*(self: gen_qcryptographichash_types.QCryptographicHash, data: openArray[byte]): void =
  fcQCryptographicHash_addDataData(self.h, struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))))

proc addData*(self: gen_qcryptographichash_types.QCryptographicHash, device: gen_qiodevice_types.QIODevice): bool =
  fcQCryptographicHash_addDataDevice(self.h, device.h)

proc resultX*(self: gen_qcryptographichash_types.QCryptographicHash): seq[byte] =
  var v_bytearray = fcQCryptographicHash_resultX(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc resultView*(self: gen_qcryptographichash_types.QCryptographicHash): seq[byte] =
  var v_bytearray = fcQCryptographicHash_resultView(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc hash*(_: type gen_qcryptographichash_types.QCryptographicHash, data: openArray[byte], methodVal: cint): seq[byte] =
  var v_bytearray = fcQCryptographicHash_hash(struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))), cint(methodVal))
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc hashLength*(_: type gen_qcryptographichash_types.QCryptographicHash, methodVal: cint): cint =
  fcQCryptographicHash_hashLength(cint(methodVal))

proc supportsAlgorithm*(_: type gen_qcryptographichash_types.QCryptographicHash, methodVal: cint): bool =
  fcQCryptographicHash_supportsAlgorithm(cint(methodVal))

proc create*(T: type gen_qcryptographichash_types.QCryptographicHash,
    methodVal: cint): gen_qcryptographichash_types.QCryptographicHash =
  let tmp = gen_qcryptographichash_types.QCryptographicHash(h: fcQCryptographicHash_new(cint(methodVal)))
  tmp
proc staticMetaObject*(_: type gen_qcryptographichash_types.QCryptographicHash): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQCryptographicHash_staticMetaObject())
proc delete*(self: gen_qcryptographichash_types.QCryptographicHash) =
  fcQCryptographicHash_delete(self.h)
