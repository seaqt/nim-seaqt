import ./qtmultimedia_pkg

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


import ./gen_qaudiobuffer_types
export gen_qaudiobuffer_types

import
  ./gen_qaudioformat_types
export
  gen_qaudioformat_types

type cQAudioBuffer*{.exportc: "QAudioBuffer", incompleteStruct.} = object

proc fcQAudioBuffer_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QAudioBuffer_operatorAssign".}
proc fcQAudioBuffer_isValid(self: pointer): bool {.importc: "QAudioBuffer_isValid".}
proc fcQAudioBuffer_format(self: pointer): pointer {.importc: "QAudioBuffer_format".}
proc fcQAudioBuffer_frameCount(self: pointer): cint {.importc: "QAudioBuffer_frameCount".}
proc fcQAudioBuffer_sampleCount(self: pointer): cint {.importc: "QAudioBuffer_sampleCount".}
proc fcQAudioBuffer_byteCount(self: pointer): cint {.importc: "QAudioBuffer_byteCount".}
proc fcQAudioBuffer_duration(self: pointer): clonglong {.importc: "QAudioBuffer_duration".}
proc fcQAudioBuffer_startTime(self: pointer): clonglong {.importc: "QAudioBuffer_startTime".}
proc fcQAudioBuffer_constData(self: pointer): pointer {.importc: "QAudioBuffer_constData".}
proc fcQAudioBuffer_dataConst(self: pointer): pointer {.importc: "QAudioBuffer_data_const".}
proc fcQAudioBuffer_data(self: pointer): pointer {.importc: "QAudioBuffer_data".}
proc fcQAudioBuffer_new(): ptr cQAudioBuffer {.importc: "QAudioBuffer_new".}
proc fcQAudioBuffer_new2(fromVal: pointer): ptr cQAudioBuffer {.importc: "QAudioBuffer_new_from".}
proc fcQAudioBuffer_new3(data: struct_seaqt_string, format: pointer): ptr cQAudioBuffer {.importc: "QAudioBuffer_new_data_format".}
proc fcQAudioBuffer_new4(numFrames: cint, format: pointer): ptr cQAudioBuffer {.importc: "QAudioBuffer_new_numFrames_format".}
proc fcQAudioBuffer_new5(data: struct_seaqt_string, format: pointer, startTime: clonglong): ptr cQAudioBuffer {.importc: "QAudioBuffer_new_data_format_startTime".}
proc fcQAudioBuffer_new6(numFrames: cint, format: pointer, startTime: clonglong): ptr cQAudioBuffer {.importc: "QAudioBuffer_new_numFrames_format_startTime".}
proc fcQAudioBuffer_delete(self: pointer) {.importc: "QAudioBuffer_delete".}

proc operatorAssign*(self: gen_qaudiobuffer_types.QAudioBuffer, fromVal: gen_qaudiobuffer_types.QAudioBuffer): void =
  fcQAudioBuffer_operatorAssign(self.h, fromVal.h)

proc isValid*(self: gen_qaudiobuffer_types.QAudioBuffer): bool =
  fcQAudioBuffer_isValid(self.h)

proc format*(self: gen_qaudiobuffer_types.QAudioBuffer): gen_qaudioformat_types.QAudioFormat =
  gen_qaudioformat_types.QAudioFormat(h: fcQAudioBuffer_format(self.h))

proc frameCount*(self: gen_qaudiobuffer_types.QAudioBuffer): cint =
  fcQAudioBuffer_frameCount(self.h)

proc sampleCount*(self: gen_qaudiobuffer_types.QAudioBuffer): cint =
  fcQAudioBuffer_sampleCount(self.h)

proc byteCount*(self: gen_qaudiobuffer_types.QAudioBuffer): cint =
  fcQAudioBuffer_byteCount(self.h)

proc duration*(self: gen_qaudiobuffer_types.QAudioBuffer): clonglong =
  fcQAudioBuffer_duration(self.h)

proc startTime*(self: gen_qaudiobuffer_types.QAudioBuffer): clonglong =
  fcQAudioBuffer_startTime(self.h)

proc constData*(self: gen_qaudiobuffer_types.QAudioBuffer): pointer =
  fcQAudioBuffer_constData(self.h)

proc data*(self: gen_qaudiobuffer_types.QAudioBuffer): pointer =
  fcQAudioBuffer_dataConst(self.h)

proc data2*(self: gen_qaudiobuffer_types.QAudioBuffer): pointer =
  fcQAudioBuffer_data(self.h)

proc create*(T: type gen_qaudiobuffer_types.QAudioBuffer): gen_qaudiobuffer_types.QAudioBuffer =
  let tmp = gen_qaudiobuffer_types.QAudioBuffer(h: fcQAudioBuffer_new())
  tmp
proc create*(T: type gen_qaudiobuffer_types.QAudioBuffer,
    fromVal: gen_qaudiobuffer_types.QAudioBuffer): gen_qaudiobuffer_types.QAudioBuffer =
  let tmp = gen_qaudiobuffer_types.QAudioBuffer(h: fcQAudioBuffer_new2(fromVal.h))
  tmp
proc create*(T: type gen_qaudiobuffer_types.QAudioBuffer,
    data: openArray[byte], format: gen_qaudioformat_types.QAudioFormat): gen_qaudiobuffer_types.QAudioBuffer =
  let tmp = gen_qaudiobuffer_types.QAudioBuffer(h: fcQAudioBuffer_new3(struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))), format.h))
  tmp
proc create*(T: type gen_qaudiobuffer_types.QAudioBuffer,
    numFrames: cint, format: gen_qaudioformat_types.QAudioFormat): gen_qaudiobuffer_types.QAudioBuffer =
  let tmp = gen_qaudiobuffer_types.QAudioBuffer(h: fcQAudioBuffer_new4(numFrames, format.h))
  tmp
proc create*(T: type gen_qaudiobuffer_types.QAudioBuffer,
    data: openArray[byte], format: gen_qaudioformat_types.QAudioFormat, startTime: clonglong): gen_qaudiobuffer_types.QAudioBuffer =
  let tmp = gen_qaudiobuffer_types.QAudioBuffer(h: fcQAudioBuffer_new5(struct_seaqt_string(data: if len(data) > 0: addr data[0] else: nil, len: csize_t(len(data))), format.h, startTime))
  tmp
proc create*(T: type gen_qaudiobuffer_types.QAudioBuffer,
    numFrames: cint, format: gen_qaudioformat_types.QAudioFormat, startTime: clonglong): gen_qaudiobuffer_types.QAudioBuffer =
  let tmp = gen_qaudiobuffer_types.QAudioBuffer(h: fcQAudioBuffer_new6(numFrames, format.h, startTime))
  tmp
proc delete*(self: gen_qaudiobuffer_types.QAudioBuffer) =
  fcQAudioBuffer_delete(self.h)
