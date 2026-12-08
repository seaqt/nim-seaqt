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


type QCommandLineOptionFlagEnum* = distinct cint
template HiddenFromHelp*(_: type QCommandLineOptionFlagEnum): untyped = 1
template ShortOptionStyle*(_: type QCommandLineOptionFlagEnum): untyped = 2


import ./gen_qcommandlineoption_types
export gen_qcommandlineoption_types


type cQCommandLineOption*{.exportc: "QCommandLineOption", incompleteStruct.} = object

proc fcQCommandLineOption_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QCommandLineOption_operatorAssign".}
proc fcQCommandLineOption_swap(self: pointer, other: pointer): void {.importc: "QCommandLineOption_swap".}
proc fcQCommandLineOption_names(self: pointer): struct_seaqt_array {.importc: "QCommandLineOption_names".}
proc fcQCommandLineOption_setValueName(self: pointer, name: struct_seaqt_string): void {.importc: "QCommandLineOption_setValueName".}
proc fcQCommandLineOption_valueName(self: pointer): struct_seaqt_string {.importc: "QCommandLineOption_valueName".}
proc fcQCommandLineOption_setDescription(self: pointer, description: struct_seaqt_string): void {.importc: "QCommandLineOption_setDescription".}
proc fcQCommandLineOption_description(self: pointer): struct_seaqt_string {.importc: "QCommandLineOption_description".}
proc fcQCommandLineOption_setDefaultValue(self: pointer, defaultValue: struct_seaqt_string): void {.importc: "QCommandLineOption_setDefaultValue".}
proc fcQCommandLineOption_setDefaultValues(self: pointer, defaultValues: struct_seaqt_array): void {.importc: "QCommandLineOption_setDefaultValues".}
proc fcQCommandLineOption_defaultValues(self: pointer): struct_seaqt_array {.importc: "QCommandLineOption_defaultValues".}
proc fcQCommandLineOption_flags(self: pointer): cint {.importc: "QCommandLineOption_flags".}
proc fcQCommandLineOption_setFlags(self: pointer, aflags: cint): void {.importc: "QCommandLineOption_setFlags".}
proc fcQCommandLineOption_setHidden(self: pointer, hidden: bool): void {.importc: "QCommandLineOption_setHidden".}
proc fcQCommandLineOption_isHidden(self: pointer): bool {.importc: "QCommandLineOption_isHidden".}
proc fcQCommandLineOption_new(name: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_name".}
proc fcQCommandLineOption_new2(names: struct_seaqt_array): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_names".}
proc fcQCommandLineOption_new3(name: struct_seaqt_string, description: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_name_description".}
proc fcQCommandLineOption_new4(names: struct_seaqt_array, description: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_names_description".}
proc fcQCommandLineOption_new5(fromVal: pointer): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_from".}
proc fcQCommandLineOption_new6(name: struct_seaqt_string, description: struct_seaqt_string, valueName: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_name_description_valueName".}
proc fcQCommandLineOption_new7(name: struct_seaqt_string, description: struct_seaqt_string, valueName: struct_seaqt_string, defaultValue: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_name_description_valueName_defaultValue".}
proc fcQCommandLineOption_new8(names: struct_seaqt_array, description: struct_seaqt_string, valueName: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_names_description_valueName".}
proc fcQCommandLineOption_new9(names: struct_seaqt_array, description: struct_seaqt_string, valueName: struct_seaqt_string, defaultValue: struct_seaqt_string): ptr cQCommandLineOption {.importc: "QCommandLineOption_new_names_description_valueName_defaultValue".}
proc fcQCommandLineOption_delete(self: pointer) {.importc: "QCommandLineOption_delete".}

proc operatorAssign*(self: gen_qcommandlineoption_types.QCommandLineOption, fromVal: gen_qcommandlineoption_types.QCommandLineOption): void =
  fcQCommandLineOption_operatorAssign(self.h, fromVal.h)

proc swap*(self: gen_qcommandlineoption_types.QCommandLineOption, other: gen_qcommandlineoption_types.QCommandLineOption): void =
  fcQCommandLineOption_swap(self.h, other.h)

proc names*(self: gen_qcommandlineoption_types.QCommandLineOption): seq[string] =
  var v_ma = fcQCommandLineOption_names(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc setValueName*(self: gen_qcommandlineoption_types.QCommandLineOption, name: openArray[char]): void =
  fcQCommandLineOption_setValueName(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc valueName*(self: gen_qcommandlineoption_types.QCommandLineOption): string =
  let v_ms = fcQCommandLineOption_valueName(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setDescription*(self: gen_qcommandlineoption_types.QCommandLineOption, description: openArray[char]): void =
  fcQCommandLineOption_setDescription(self.h, struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description))))

proc description*(self: gen_qcommandlineoption_types.QCommandLineOption): string =
  let v_ms = fcQCommandLineOption_description(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setDefaultValue*(self: gen_qcommandlineoption_types.QCommandLineOption, defaultValue: openArray[char]): void =
  fcQCommandLineOption_setDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))

proc setDefaultValues*(self: gen_qcommandlineoption_types.QCommandLineOption, defaultValues: openArray[string]): void =
  var defaultValues_CArray = newSeq[struct_seaqt_string](len(defaultValues))
  for i in 0..<len(defaultValues):
    defaultValues_CArray[i] = struct_seaqt_string(data: if len(defaultValues[i]) > 0: addr defaultValues[i][0] else: nil, len: csize_t(len(defaultValues[i])))

  fcQCommandLineOption_setDefaultValues(self.h, struct_seaqt_array(len: csize_t(len(defaultValues)), data: if len(defaultValues) == 0: nil else: addr(defaultValues_CArray[0])))

proc defaultValues*(self: gen_qcommandlineoption_types.QCommandLineOption): seq[string] =
  var v_ma = fcQCommandLineOption_defaultValues(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc flags*(self: gen_qcommandlineoption_types.QCommandLineOption): cint =
  cint(fcQCommandLineOption_flags(self.h))

proc setFlags*(self: gen_qcommandlineoption_types.QCommandLineOption, aflags: cint): void =
  fcQCommandLineOption_setFlags(self.h, cint(aflags))

proc setHidden*(self: gen_qcommandlineoption_types.QCommandLineOption, hidden: bool): void =
  fcQCommandLineOption_setHidden(self.h, hidden)

proc isHidden*(self: gen_qcommandlineoption_types.QCommandLineOption): bool =
  fcQCommandLineOption_isHidden(self.h)

proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    name: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new(struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name)))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    names: openArray[string]): gen_qcommandlineoption_types.QCommandLineOption =
  var names_CArray = newSeq[struct_seaqt_string](len(names))
  for i in 0..<len(names):
    names_CArray[i] = struct_seaqt_string(data: if len(names[i]) > 0: addr names[i][0] else: nil, len: csize_t(len(names[i])))

  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new2(struct_seaqt_array(len: csize_t(len(names)), data: if len(names) == 0: nil else: addr(names_CArray[0]))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    name: openArray[char], description: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new3(struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description)))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    names: openArray[string], description: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  var names_CArray = newSeq[struct_seaqt_string](len(names))
  for i in 0..<len(names):
    names_CArray[i] = struct_seaqt_string(data: if len(names[i]) > 0: addr names[i][0] else: nil, len: csize_t(len(names[i])))

  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new4(struct_seaqt_array(len: csize_t(len(names)), data: if len(names) == 0: nil else: addr(names_CArray[0])), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description)))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    fromVal: gen_qcommandlineoption_types.QCommandLineOption): gen_qcommandlineoption_types.QCommandLineOption =
  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new5(fromVal.h))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    name: openArray[char], description: openArray[char], valueName: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new6(struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description))), struct_seaqt_string(data: if len(valueName) > 0: addr valueName[0] else: nil, len: csize_t(len(valueName)))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    name: openArray[char], description: openArray[char], valueName: openArray[char], defaultValue: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new7(struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description))), struct_seaqt_string(data: if len(valueName) > 0: addr valueName[0] else: nil, len: csize_t(len(valueName))), struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue)))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    names: openArray[string], description: openArray[char], valueName: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  var names_CArray = newSeq[struct_seaqt_string](len(names))
  for i in 0..<len(names):
    names_CArray[i] = struct_seaqt_string(data: if len(names[i]) > 0: addr names[i][0] else: nil, len: csize_t(len(names[i])))

  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new8(struct_seaqt_array(len: csize_t(len(names)), data: if len(names) == 0: nil else: addr(names_CArray[0])), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description))), struct_seaqt_string(data: if len(valueName) > 0: addr valueName[0] else: nil, len: csize_t(len(valueName)))))
  tmp
proc create*(T: type gen_qcommandlineoption_types.QCommandLineOption,
    names: openArray[string], description: openArray[char], valueName: openArray[char], defaultValue: openArray[char]): gen_qcommandlineoption_types.QCommandLineOption =
  var names_CArray = newSeq[struct_seaqt_string](len(names))
  for i in 0..<len(names):
    names_CArray[i] = struct_seaqt_string(data: if len(names[i]) > 0: addr names[i][0] else: nil, len: csize_t(len(names[i])))

  let tmp = gen_qcommandlineoption_types.QCommandLineOption(h: fcQCommandLineOption_new9(struct_seaqt_array(len: csize_t(len(names)), data: if len(names) == 0: nil else: addr(names_CArray[0])), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description))), struct_seaqt_string(data: if len(valueName) > 0: addr valueName[0] else: nil, len: csize_t(len(valueName))), struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue)))))
  tmp
proc delete*(self: gen_qcommandlineoption_types.QCommandLineOption) =
  fcQCommandLineOption_delete(self.h)
