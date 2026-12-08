import ./qtgui_pkg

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


import ./gen_qtextdocumentwriter_types
export gen_qtextdocumentwriter_types

import
  ../QtCore/gen_qiodevice_types,
  ../QtCore/gen_qtextcodec_types,
  ./gen_qtextdocument_types,
  ./gen_qtextdocumentfragment_types
export
  gen_qiodevice_types,
  gen_qtextcodec_types,
  gen_qtextdocument_types,
  gen_qtextdocumentfragment_types

type cQTextDocumentWriter*{.exportc: "QTextDocumentWriter", incompleteStruct.} = object

proc fcQTextDocumentWriter_setFormat(self: pointer, format: struct_seaqt_string): void {.importc: "QTextDocumentWriter_setFormat".}
proc fcQTextDocumentWriter_format(self: pointer): struct_seaqt_string {.importc: "QTextDocumentWriter_format".}
proc fcQTextDocumentWriter_setDevice(self: pointer, device: pointer): void {.importc: "QTextDocumentWriter_setDevice".}
proc fcQTextDocumentWriter_device(self: pointer): pointer {.importc: "QTextDocumentWriter_device".}
proc fcQTextDocumentWriter_setFileName(self: pointer, fileName: struct_seaqt_string): void {.importc: "QTextDocumentWriter_setFileName".}
proc fcQTextDocumentWriter_fileName(self: pointer): struct_seaqt_string {.importc: "QTextDocumentWriter_fileName".}
proc fcQTextDocumentWriter_writeDocument(self: pointer, document: pointer): bool {.importc: "QTextDocumentWriter_write_document".}
proc fcQTextDocumentWriter_writeFragment(self: pointer, fragment: pointer): bool {.importc: "QTextDocumentWriter_write_fragment".}
proc fcQTextDocumentWriter_setCodec(self: pointer, codec: pointer): void {.importc: "QTextDocumentWriter_setCodec".}
proc fcQTextDocumentWriter_codec(self: pointer): pointer {.importc: "QTextDocumentWriter_codec".}
proc fcQTextDocumentWriter_supportedDocumentFormats(): struct_seaqt_array {.importc: "QTextDocumentWriter_supportedDocumentFormats".}
proc fcQTextDocumentWriter_new(): ptr cQTextDocumentWriter {.importc: "QTextDocumentWriter_new".}
proc fcQTextDocumentWriter_new2(device: pointer, format: struct_seaqt_string): ptr cQTextDocumentWriter {.importc: "QTextDocumentWriter_new_device_format".}
proc fcQTextDocumentWriter_new3(fileName: struct_seaqt_string): ptr cQTextDocumentWriter {.importc: "QTextDocumentWriter_new_fileName".}
proc fcQTextDocumentWriter_new4(fileName: struct_seaqt_string, format: struct_seaqt_string): ptr cQTextDocumentWriter {.importc: "QTextDocumentWriter_new_fileName_format".}
proc fcQTextDocumentWriter_delete(self: pointer) {.importc: "QTextDocumentWriter_delete".}

proc setFormat*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter, format: openArray[byte]): void =
  fcQTextDocumentWriter_setFormat(self.h, struct_seaqt_string(data: if len(format) > 0: addr format[0] else: nil, len: csize_t(len(format))))

proc format*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter): seq[byte] =
  var v_bytearray = fcQTextDocumentWriter_format(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc setDevice*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter, device: gen_qiodevice_types.QIODevice): void =
  fcQTextDocumentWriter_setDevice(self.h, device.h)

proc device*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter): gen_qiodevice_types.QIODevice =
  gen_qiodevice_types.QIODevice(h: fcQTextDocumentWriter_device(self.h))

proc setFileName*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter, fileName: openArray[char]): void =
  fcQTextDocumentWriter_setFileName(self.h, struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))))

proc fileName*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter): string =
  let v_ms = fcQTextDocumentWriter_fileName(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc write*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter, document: gen_qtextdocument_types.QTextDocument): bool =
  fcQTextDocumentWriter_writeDocument(self.h, document.h)

proc write*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter, fragment: gen_qtextdocumentfragment_types.QTextDocumentFragment): bool =
  fcQTextDocumentWriter_writeFragment(self.h, fragment.h)

proc setCodec*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter, codec: gen_qtextcodec_types.QTextCodec): void =
  fcQTextDocumentWriter_setCodec(self.h, codec.h)

proc codec*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter): gen_qtextcodec_types.QTextCodec =
  gen_qtextcodec_types.QTextCodec(h: fcQTextDocumentWriter_codec(self.h))

proc supportedDocumentFormats*(_: type gen_qtextdocumentwriter_types.QTextDocumentWriter): seq[seq[byte]] =
  var v_ma = fcQTextDocumentWriter_supportedDocumentFormats()
  var vx_ret = newSeq[seq[byte]](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    var vx_lv_bytearray = v_outCast[i]
    var vx_lvx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](vx_lv_bytearray.data), 0, int(vx_lv_bytearray.len)-1))
    c_free(vx_lv_bytearray.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc create*(T: type gen_qtextdocumentwriter_types.QTextDocumentWriter): gen_qtextdocumentwriter_types.QTextDocumentWriter =
  let tmp = gen_qtextdocumentwriter_types.QTextDocumentWriter(h: fcQTextDocumentWriter_new())
  tmp
proc create*(T: type gen_qtextdocumentwriter_types.QTextDocumentWriter,
    device: gen_qiodevice_types.QIODevice, format: openArray[byte]): gen_qtextdocumentwriter_types.QTextDocumentWriter =
  let tmp = gen_qtextdocumentwriter_types.QTextDocumentWriter(h: fcQTextDocumentWriter_new2(device.h, struct_seaqt_string(data: if len(format) > 0: addr format[0] else: nil, len: csize_t(len(format)))))
  tmp
proc create*(T: type gen_qtextdocumentwriter_types.QTextDocumentWriter,
    fileName: openArray[char]): gen_qtextdocumentwriter_types.QTextDocumentWriter =
  let tmp = gen_qtextdocumentwriter_types.QTextDocumentWriter(h: fcQTextDocumentWriter_new3(struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName)))))
  tmp
proc create*(T: type gen_qtextdocumentwriter_types.QTextDocumentWriter,
    fileName: openArray[char], format: openArray[byte]): gen_qtextdocumentwriter_types.QTextDocumentWriter =
  let tmp = gen_qtextdocumentwriter_types.QTextDocumentWriter(h: fcQTextDocumentWriter_new4(struct_seaqt_string(data: if len(fileName) > 0: addr fileName[0] else: nil, len: csize_t(len(fileName))), struct_seaqt_string(data: if len(format) > 0: addr format[0] else: nil, len: csize_t(len(format)))))
  tmp
proc delete*(self: gen_qtextdocumentwriter_types.QTextDocumentWriter) =
  fcQTextDocumentWriter_delete(self.h)
