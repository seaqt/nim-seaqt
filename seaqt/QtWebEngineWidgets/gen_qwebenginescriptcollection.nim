import ./qtwebenginewidgets_pkg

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


import ./gen_qwebenginescriptcollection_types
export gen_qwebenginescriptcollection_types

import
  ./gen_qwebenginescript_types
export
  gen_qwebenginescript_types

type cQWebEngineScriptCollection*{.exportc: "QWebEngineScriptCollection", incompleteStruct.} = object

proc fcQWebEngineScriptCollection_isEmpty(self: pointer): bool {.importc: "QWebEngineScriptCollection_isEmpty".}
proc fcQWebEngineScriptCollection_count(self: pointer): cint {.importc: "QWebEngineScriptCollection_count".}
proc fcQWebEngineScriptCollection_size(self: pointer): cint {.importc: "QWebEngineScriptCollection_size".}
proc fcQWebEngineScriptCollection_contains(self: pointer, value: pointer): bool {.importc: "QWebEngineScriptCollection_contains".}
proc fcQWebEngineScriptCollection_findScript(self: pointer, name: struct_seaqt_string): pointer {.importc: "QWebEngineScriptCollection_findScript".}
proc fcQWebEngineScriptCollection_findScripts(self: pointer, name: struct_seaqt_string): struct_seaqt_array {.importc: "QWebEngineScriptCollection_findScripts".}
proc fcQWebEngineScriptCollection_insert_QWebEngineScript(self: pointer, param1: pointer): void {.importc: "QWebEngineScriptCollection_insert_QWebEngineScript".}
proc fcQWebEngineScriptCollection_insert_QListOfQWebEngineScript(self: pointer, list: struct_seaqt_array): void {.importc: "QWebEngineScriptCollection_insert_QListOfQWebEngineScript".}
proc fcQWebEngineScriptCollection_remove(self: pointer, param1: pointer): bool {.importc: "QWebEngineScriptCollection_remove".}
proc fcQWebEngineScriptCollection_clear(self: pointer): void {.importc: "QWebEngineScriptCollection_clear".}
proc fcQWebEngineScriptCollection_toList(self: pointer): struct_seaqt_array {.importc: "QWebEngineScriptCollection_toList".}
proc fcQWebEngineScriptCollection_delete(self: pointer) {.importc: "QWebEngineScriptCollection_delete".}

proc isEmpty*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection): bool =
  fcQWebEngineScriptCollection_isEmpty(self.h)

proc count*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection): cint =
  fcQWebEngineScriptCollection_count(self.h)

proc size*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection): cint =
  fcQWebEngineScriptCollection_size(self.h)

proc contains*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection, value: gen_qwebenginescript_types.QWebEngineScript): bool =
  fcQWebEngineScriptCollection_contains(self.h, value.h)

proc findScript*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection, name: openArray[char]): gen_qwebenginescript_types.QWebEngineScript =
  gen_qwebenginescript_types.QWebEngineScript(h: fcQWebEngineScriptCollection_findScript(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name)))))

proc findScripts*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection, name: openArray[char]): seq[gen_qwebenginescript_types.QWebEngineScript] =
  var v_ma = fcQWebEngineScriptCollection_findScripts(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  var vx_ret = newSeq[gen_qwebenginescript_types.QWebEngineScript](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qwebenginescript_types.QWebEngineScript(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc insert*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection, param1: gen_qwebenginescript_types.QWebEngineScript): void =
  fcQWebEngineScriptCollection_insert_QWebEngineScript(self.h, param1.h)

proc insert*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection, list: openArray[gen_qwebenginescript_types.QWebEngineScript]): void =
  var list_CArray = newSeq[pointer](len(list))
  for i in 0..<len(list):
    list_CArray[i] = list[i].h

  fcQWebEngineScriptCollection_insert_QListOfQWebEngineScript(self.h, struct_seaqt_array(len: csize_t(len(list)), data: if len(list) == 0: nil else: addr(list_CArray[0])))

proc remove*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection, param1: gen_qwebenginescript_types.QWebEngineScript): bool =
  fcQWebEngineScriptCollection_remove(self.h, param1.h)

proc clear*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection): void =
  fcQWebEngineScriptCollection_clear(self.h)

proc toList*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection): seq[gen_qwebenginescript_types.QWebEngineScript] =
  var v_ma = fcQWebEngineScriptCollection_toList(self.h)
  var vx_ret = newSeq[gen_qwebenginescript_types.QWebEngineScript](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qwebenginescript_types.QWebEngineScript(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc delete*(self: gen_qwebenginescriptcollection_types.QWebEngineScriptCollection) =
  fcQWebEngineScriptCollection_delete(self.h)
