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


type QtMocHelpersdetailTypeCompletenessForMetaTypeEnum* = distinct bool
template TypeMayBeIncomplete*(_: type QtMocHelpersdetailTypeCompletenessForMetaTypeEnum): untyped = false
template TypeMustBeComplete*(_: type QtMocHelpersdetailTypeCompletenessForMetaTypeEnum): untyped = true


import ./gen_qtmochelpers_types
export gen_qtmochelpers_types


type cQtMocHelpersNoType*{.exportc: "QtMocHelpers__NoType", incompleteStruct.} = object

proc fcQtMocHelpersNoType_delete(self: pointer) {.importc: "QtMocHelpers__NoType_delete".}

proc delete*(self: gen_qtmochelpers_types.QtMocHelpersNoType) =
  fcQtMocHelpersNoType_delete(self.h)
