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


import ./gen_qhttp2configuration_types
export gen_qhttp2configuration_types


type cQHttp2Configuration*{.exportc: "QHttp2Configuration", incompleteStruct.} = object

proc fcQHttp2Configuration_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QHttp2Configuration_operatorAssign".}
proc fcQHttp2Configuration_setServerPushEnabled(self: pointer, enable: bool): void {.importc: "QHttp2Configuration_setServerPushEnabled".}
proc fcQHttp2Configuration_serverPushEnabled(self: pointer): bool {.importc: "QHttp2Configuration_serverPushEnabled".}
proc fcQHttp2Configuration_setHuffmanCompressionEnabled(self: pointer, enable: bool): void {.importc: "QHttp2Configuration_setHuffmanCompressionEnabled".}
proc fcQHttp2Configuration_huffmanCompressionEnabled(self: pointer): bool {.importc: "QHttp2Configuration_huffmanCompressionEnabled".}
proc fcQHttp2Configuration_setSessionReceiveWindowSize(self: pointer, size: cuint): bool {.importc: "QHttp2Configuration_setSessionReceiveWindowSize".}
proc fcQHttp2Configuration_sessionReceiveWindowSize(self: pointer): cuint {.importc: "QHttp2Configuration_sessionReceiveWindowSize".}
proc fcQHttp2Configuration_setStreamReceiveWindowSize(self: pointer, size: cuint): bool {.importc: "QHttp2Configuration_setStreamReceiveWindowSize".}
proc fcQHttp2Configuration_streamReceiveWindowSize(self: pointer): cuint {.importc: "QHttp2Configuration_streamReceiveWindowSize".}
proc fcQHttp2Configuration_setMaxFrameSize(self: pointer, size: cuint): bool {.importc: "QHttp2Configuration_setMaxFrameSize".}
proc fcQHttp2Configuration_maxFrameSize(self: pointer): cuint {.importc: "QHttp2Configuration_maxFrameSize".}
proc fcQHttp2Configuration_setMaxConcurrentStreams(self: pointer, value: cuint): void {.importc: "QHttp2Configuration_setMaxConcurrentStreams".}
proc fcQHttp2Configuration_maxConcurrentStreams(self: pointer): cuint {.importc: "QHttp2Configuration_maxConcurrentStreams".}
proc fcQHttp2Configuration_swap(self: pointer, other: pointer): void {.importc: "QHttp2Configuration_swap".}
proc fcQHttp2Configuration_new(): ptr cQHttp2Configuration {.importc: "QHttp2Configuration_new".}
proc fcQHttp2Configuration_new2(fromVal: pointer): ptr cQHttp2Configuration {.importc: "QHttp2Configuration_new_from".}
proc fcQHttp2Configuration_delete(self: pointer) {.importc: "QHttp2Configuration_delete".}

proc operatorAssign*(self: gen_qhttp2configuration_types.QHttp2Configuration, fromVal: gen_qhttp2configuration_types.QHttp2Configuration): void =
  fcQHttp2Configuration_operatorAssign(self.h, fromVal.h)

proc setServerPushEnabled*(self: gen_qhttp2configuration_types.QHttp2Configuration, enable: bool): void =
  fcQHttp2Configuration_setServerPushEnabled(self.h, enable)

proc serverPushEnabled*(self: gen_qhttp2configuration_types.QHttp2Configuration): bool =
  fcQHttp2Configuration_serverPushEnabled(self.h)

proc setHuffmanCompressionEnabled*(self: gen_qhttp2configuration_types.QHttp2Configuration, enable: bool): void =
  fcQHttp2Configuration_setHuffmanCompressionEnabled(self.h, enable)

proc huffmanCompressionEnabled*(self: gen_qhttp2configuration_types.QHttp2Configuration): bool =
  fcQHttp2Configuration_huffmanCompressionEnabled(self.h)

proc setSessionReceiveWindowSize*(self: gen_qhttp2configuration_types.QHttp2Configuration, size: cuint): bool =
  fcQHttp2Configuration_setSessionReceiveWindowSize(self.h, size)

proc sessionReceiveWindowSize*(self: gen_qhttp2configuration_types.QHttp2Configuration): cuint =
  fcQHttp2Configuration_sessionReceiveWindowSize(self.h)

proc setStreamReceiveWindowSize*(self: gen_qhttp2configuration_types.QHttp2Configuration, size: cuint): bool =
  fcQHttp2Configuration_setStreamReceiveWindowSize(self.h, size)

proc streamReceiveWindowSize*(self: gen_qhttp2configuration_types.QHttp2Configuration): cuint =
  fcQHttp2Configuration_streamReceiveWindowSize(self.h)

proc setMaxFrameSize*(self: gen_qhttp2configuration_types.QHttp2Configuration, size: cuint): bool =
  fcQHttp2Configuration_setMaxFrameSize(self.h, size)

proc maxFrameSize*(self: gen_qhttp2configuration_types.QHttp2Configuration): cuint =
  fcQHttp2Configuration_maxFrameSize(self.h)

proc setMaxConcurrentStreams*(self: gen_qhttp2configuration_types.QHttp2Configuration, value: cuint): void =
  fcQHttp2Configuration_setMaxConcurrentStreams(self.h, value)

proc maxConcurrentStreams*(self: gen_qhttp2configuration_types.QHttp2Configuration): cuint =
  fcQHttp2Configuration_maxConcurrentStreams(self.h)

proc swap*(self: gen_qhttp2configuration_types.QHttp2Configuration, other: gen_qhttp2configuration_types.QHttp2Configuration): void =
  fcQHttp2Configuration_swap(self.h, other.h)

proc create*(T: type gen_qhttp2configuration_types.QHttp2Configuration): gen_qhttp2configuration_types.QHttp2Configuration =
  let tmp = gen_qhttp2configuration_types.QHttp2Configuration(h: fcQHttp2Configuration_new())
  tmp
proc create*(T: type gen_qhttp2configuration_types.QHttp2Configuration,
    fromVal: gen_qhttp2configuration_types.QHttp2Configuration): gen_qhttp2configuration_types.QHttp2Configuration =
  let tmp = gen_qhttp2configuration_types.QHttp2Configuration(h: fcQHttp2Configuration_new2(fromVal.h))
  tmp
proc delete*(self: gen_qhttp2configuration_types.QHttp2Configuration) =
  fcQHttp2Configuration_delete(self.h)
