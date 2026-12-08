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


import ./gen_qsslkeyingmaterial_types
export gen_qsslkeyingmaterial_types


type cQSslKeyingMaterial*{.exportc: "QSslKeyingMaterial", incompleteStruct.} = object

proc fcQSslKeyingMaterial_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QSslKeyingMaterial_operatorAssign".}
proc fcQSslKeyingMaterial_isValid(self: pointer): bool {.importc: "QSslKeyingMaterial_isValid".}
proc fcQSslKeyingMaterial_label(self: pointer): struct_seaqt_string {.importc: "QSslKeyingMaterial_label".}
proc fcQSslKeyingMaterial_context(self: pointer): struct_seaqt_string {.importc: "QSslKeyingMaterial_context".}
proc fcQSslKeyingMaterial_value(self: pointer): struct_seaqt_string {.importc: "QSslKeyingMaterial_value".}
proc fcQSslKeyingMaterial_requestedSize(self: pointer): int64 {.importc: "QSslKeyingMaterial_requestedSize".}
proc fcQSslKeyingMaterial_clone(self: pointer): pointer {.importc: "QSslKeyingMaterial_clone".}
proc fcQSslKeyingMaterial_swap(self: pointer, other: pointer): void {.importc: "QSslKeyingMaterial_swap".}
proc fcQSslKeyingMaterial_new(): ptr cQSslKeyingMaterial {.importc: "QSslKeyingMaterial_new".}
proc fcQSslKeyingMaterial_new2(label: struct_seaqt_string, size: int64): ptr cQSslKeyingMaterial {.importc: "QSslKeyingMaterial_new_label_size".}
proc fcQSslKeyingMaterial_new3(label: struct_seaqt_string, size: int64, context: struct_seaqt_string): ptr cQSslKeyingMaterial {.importc: "QSslKeyingMaterial_new_label_size_context".}
proc fcQSslKeyingMaterial_new4(fromVal: pointer): ptr cQSslKeyingMaterial {.importc: "QSslKeyingMaterial_new_from".}
proc fcQSslKeyingMaterial_delete(self: pointer) {.importc: "QSslKeyingMaterial_delete".}

proc operatorAssign*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial, fromVal: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): void =
  fcQSslKeyingMaterial_operatorAssign(self.h, fromVal.h)

proc isValid*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): bool =
  fcQSslKeyingMaterial_isValid(self.h)

proc label*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): seq[byte] =
  var v_bytearray = fcQSslKeyingMaterial_label(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc context*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): seq[byte] =
  var v_bytearray = fcQSslKeyingMaterial_context(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc value*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): seq[byte] =
  var v_bytearray = fcQSslKeyingMaterial_value(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc requestedSize*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): int64 =
  fcQSslKeyingMaterial_requestedSize(self.h)

proc clone*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): gen_qsslkeyingmaterial_types.QSslKeyingMaterial =
  gen_qsslkeyingmaterial_types.QSslKeyingMaterial(h: fcQSslKeyingMaterial_clone(self.h))

proc swap*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial, other: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): void =
  fcQSslKeyingMaterial_swap(self.h, other.h)

proc create*(T: type gen_qsslkeyingmaterial_types.QSslKeyingMaterial): gen_qsslkeyingmaterial_types.QSslKeyingMaterial =
  let tmp = gen_qsslkeyingmaterial_types.QSslKeyingMaterial(h: fcQSslKeyingMaterial_new())
  tmp
proc create*(T: type gen_qsslkeyingmaterial_types.QSslKeyingMaterial,
    label: openArray[byte], size: int64): gen_qsslkeyingmaterial_types.QSslKeyingMaterial =
  let tmp = gen_qsslkeyingmaterial_types.QSslKeyingMaterial(h: fcQSslKeyingMaterial_new2(struct_seaqt_string(data: if len(label) > 0: addr label[0] else: nil, len: csize_t(len(label))), size))
  tmp
proc create*(T: type gen_qsslkeyingmaterial_types.QSslKeyingMaterial,
    label: openArray[byte], size: int64, context: openArray[byte]): gen_qsslkeyingmaterial_types.QSslKeyingMaterial =
  let tmp = gen_qsslkeyingmaterial_types.QSslKeyingMaterial(h: fcQSslKeyingMaterial_new3(struct_seaqt_string(data: if len(label) > 0: addr label[0] else: nil, len: csize_t(len(label))), size, struct_seaqt_string(data: if len(context) > 0: addr context[0] else: nil, len: csize_t(len(context)))))
  tmp
proc create*(T: type gen_qsslkeyingmaterial_types.QSslKeyingMaterial,
    fromVal: gen_qsslkeyingmaterial_types.QSslKeyingMaterial): gen_qsslkeyingmaterial_types.QSslKeyingMaterial =
  let tmp = gen_qsslkeyingmaterial_types.QSslKeyingMaterial(h: fcQSslKeyingMaterial_new4(fromVal.h))
  tmp
proc delete*(self: gen_qsslkeyingmaterial_types.QSslKeyingMaterial) =
  fcQSslKeyingMaterial_delete(self.h)
