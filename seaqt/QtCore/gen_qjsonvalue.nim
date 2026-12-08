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


type QJsonValueTypeEnum* = distinct cint
template Null*(_: type QJsonValueTypeEnum): untyped = 0
template Bool*(_: type QJsonValueTypeEnum): untyped = 1
template Double*(_: type QJsonValueTypeEnum): untyped = 2
template String*(_: type QJsonValueTypeEnum): untyped = 3
template Array*(_: type QJsonValueTypeEnum): untyped = 4
template Object*(_: type QJsonValueTypeEnum): untyped = 5
template Undefined*(_: type QJsonValueTypeEnum): untyped = 128


import ./gen_qjsonvalue_types
export gen_qjsonvalue_types

import
  ./gen_qjsonarray_types,
  ./gen_qjsonobject_types,
  ./gen_qjsonparseerror_types,
  ./gen_qvariant_types
export
  gen_qjsonarray_types,
  gen_qjsonobject_types,
  gen_qjsonparseerror_types,
  gen_qvariant_types

type cQJsonValue*{.exportc: "QJsonValue", incompleteStruct.} = object
type cQJsonValueConstRef*{.exportc: "QJsonValueConstRef", incompleteStruct.} = object
type cQJsonValueRef*{.exportc: "QJsonValueRef", incompleteStruct.} = object

proc fcQJsonValue_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QJsonValue_operatorAssign".}
proc fcQJsonValue_swap(self: pointer, other: pointer): void {.importc: "QJsonValue_swap".}
proc fcQJsonValue_fromVariant(variant: pointer): pointer {.importc: "QJsonValue_fromVariant".}
proc fcQJsonValue_toVariant(self: pointer): pointer {.importc: "QJsonValue_toVariant".}
proc fcQJsonValue_fromJsonJson(json: struct_seaqt_string): pointer {.importc: "QJsonValue_fromJson_json".}
proc fcQJsonValue_toJson(self: pointer): struct_seaqt_string {.importc: "QJsonValue_toJson".}
proc fcQJsonValue_typeX(self: pointer): cint {.importc: "QJsonValue_type".}
proc fcQJsonValue_isNull(self: pointer): bool {.importc: "QJsonValue_isNull".}
proc fcQJsonValue_isBool(self: pointer): bool {.importc: "QJsonValue_isBool".}
proc fcQJsonValue_isDouble(self: pointer): bool {.importc: "QJsonValue_isDouble".}
proc fcQJsonValue_isString(self: pointer): bool {.importc: "QJsonValue_isString".}
proc fcQJsonValue_isArray(self: pointer): bool {.importc: "QJsonValue_isArray".}
proc fcQJsonValue_isObject(self: pointer): bool {.importc: "QJsonValue_isObject".}
proc fcQJsonValue_isUndefined(self: pointer): bool {.importc: "QJsonValue_isUndefined".}
proc fcQJsonValue_toBool(self: pointer): bool {.importc: "QJsonValue_toBool".}
proc fcQJsonValue_toInt(self: pointer): cint {.importc: "QJsonValue_toInt".}
proc fcQJsonValue_toInteger(self: pointer): clonglong {.importc: "QJsonValue_toInteger".}
proc fcQJsonValue_toDouble(self: pointer): float64 {.importc: "QJsonValue_toDouble".}
proc fcQJsonValue_toString(self: pointer): struct_seaqt_string {.importc: "QJsonValue_toString".}
proc fcQJsonValue_toStringDefaultValue(self: pointer, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QJsonValue_toString_defaultValue".}
proc fcQJsonValue_toStringView(self: pointer): struct_seaqt_string {.importc: "QJsonValue_toStringView".}
proc fcQJsonValue_toArray(self: pointer): pointer {.importc: "QJsonValue_toArray".}
proc fcQJsonValue_toArrayDefaultValue(self: pointer, defaultValue: pointer): pointer {.importc: "QJsonValue_toArray_defaultValue".}
proc fcQJsonValue_toObject(self: pointer): pointer {.importc: "QJsonValue_toObject".}
proc fcQJsonValue_toObjectDefaultValue(self: pointer, defaultValue: pointer): pointer {.importc: "QJsonValue_toObject_defaultValue".}
proc fcQJsonValue_operatorSubscript_QString(self: pointer, key: struct_seaqt_string): pointer {.importc: "QJsonValue_operatorSubscript_QString".}
proc fcQJsonValue_operatorSubscriptQsizetype(self: pointer, i: int64): pointer {.importc: "QJsonValue_operatorSubscript_qsizetype".}
proc fcQJsonValue_fromJsonJsonError(json: struct_seaqt_string, error: pointer): pointer {.importc: "QJsonValue_fromJson_json_error".}
proc fcQJsonValue_toJsonFormat(self: pointer, format: cint): struct_seaqt_string {.importc: "QJsonValue_toJson_format".}
proc fcQJsonValue_toBoolDefaultValue(self: pointer, defaultValue: bool): bool {.importc: "QJsonValue_toBool_defaultValue".}
proc fcQJsonValue_toIntDefaultValue(self: pointer, defaultValue: cint): cint {.importc: "QJsonValue_toInt_defaultValue".}
proc fcQJsonValue_toIntegerDefaultValue(self: pointer, defaultValue: clonglong): clonglong {.importc: "QJsonValue_toInteger_defaultValue".}
proc fcQJsonValue_toDoubleDefaultValue(self: pointer, defaultValue: float64): float64 {.importc: "QJsonValue_toDouble_defaultValue".}
proc fcQJsonValue_toStringViewDefaultValue(self: pointer, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QJsonValue_toStringView_defaultValue".}
proc fcQJsonValue_new(): ptr cQJsonValue {.importc: "QJsonValue_new".}
proc fcQJsonValue_new2(b: bool): ptr cQJsonValue {.importc: "QJsonValue_new_bool".}
proc fcQJsonValue_new3(n: float64): ptr cQJsonValue {.importc: "QJsonValue_new_double".}
proc fcQJsonValue_new4(n: cint): ptr cQJsonValue {.importc: "QJsonValue_new_int".}
proc fcQJsonValue_new5(v: clonglong): ptr cQJsonValue {.importc: "QJsonValue_new_qint64".}
proc fcQJsonValue_new6(s: struct_seaqt_string): ptr cQJsonValue {.importc: "QJsonValue_new_QString".}
proc fcQJsonValue_new7(s: cstring): ptr cQJsonValue {.importc: "QJsonValue_new_char".}
proc fcQJsonValue_new8(a: pointer): ptr cQJsonValue {.importc: "QJsonValue_new_QJsonArray".}
proc fcQJsonValue_new9(o: pointer): ptr cQJsonValue {.importc: "QJsonValue_new_QJsonObject".}
proc fcQJsonValue_new10(fromVal: pointer): ptr cQJsonValue {.importc: "QJsonValue_new_QJsonValue".}
proc fcQJsonValue_new11(param1: cint): ptr cQJsonValue {.importc: "QJsonValue_new_QJsonValue_Type".}
proc fcQJsonValue_delete(self: pointer) {.importc: "QJsonValue_delete".}
proc fcQJsonValueConstRef_ToQJsonValue(self: pointer): pointer {.importc: "QJsonValueConstRef_ToQJsonValue".}
proc fcQJsonValueConstRef_toVariant(self: pointer): pointer {.importc: "QJsonValueConstRef_toVariant".}
proc fcQJsonValueConstRef_typeX(self: pointer): cint {.importc: "QJsonValueConstRef_type".}
proc fcQJsonValueConstRef_isNull(self: pointer): bool {.importc: "QJsonValueConstRef_isNull".}
proc fcQJsonValueConstRef_isBool(self: pointer): bool {.importc: "QJsonValueConstRef_isBool".}
proc fcQJsonValueConstRef_isDouble(self: pointer): bool {.importc: "QJsonValueConstRef_isDouble".}
proc fcQJsonValueConstRef_isString(self: pointer): bool {.importc: "QJsonValueConstRef_isString".}
proc fcQJsonValueConstRef_isArray(self: pointer): bool {.importc: "QJsonValueConstRef_isArray".}
proc fcQJsonValueConstRef_isObject(self: pointer): bool {.importc: "QJsonValueConstRef_isObject".}
proc fcQJsonValueConstRef_isUndefined(self: pointer): bool {.importc: "QJsonValueConstRef_isUndefined".}
proc fcQJsonValueConstRef_toBool(self: pointer): bool {.importc: "QJsonValueConstRef_toBool".}
proc fcQJsonValueConstRef_toInt(self: pointer): cint {.importc: "QJsonValueConstRef_toInt".}
proc fcQJsonValueConstRef_toInteger(self: pointer): clonglong {.importc: "QJsonValueConstRef_toInteger".}
proc fcQJsonValueConstRef_toDouble(self: pointer): float64 {.importc: "QJsonValueConstRef_toDouble".}
proc fcQJsonValueConstRef_toString(self: pointer): struct_seaqt_string {.importc: "QJsonValueConstRef_toString".}
proc fcQJsonValueConstRef_toStringView(self: pointer): struct_seaqt_string {.importc: "QJsonValueConstRef_toStringView".}
proc fcQJsonValueConstRef_toArray(self: pointer): pointer {.importc: "QJsonValueConstRef_toArray".}
proc fcQJsonValueConstRef_toObject(self: pointer): pointer {.importc: "QJsonValueConstRef_toObject".}
proc fcQJsonValueConstRef_operatorSubscriptQsizetype(self: pointer, i: int64): pointer {.importc: "QJsonValueConstRef_operatorSubscript_qsizetype".}
proc fcQJsonValueConstRef_toBoolDefaultValue(self: pointer, defaultValue: bool): bool {.importc: "QJsonValueConstRef_toBool_defaultValue".}
proc fcQJsonValueConstRef_toIntDefaultValue(self: pointer, defaultValue: cint): cint {.importc: "QJsonValueConstRef_toInt_defaultValue".}
proc fcQJsonValueConstRef_toIntegerDefaultValue(self: pointer, defaultValue: clonglong): clonglong {.importc: "QJsonValueConstRef_toInteger_defaultValue".}
proc fcQJsonValueConstRef_toDoubleDefaultValue(self: pointer, defaultValue: float64): float64 {.importc: "QJsonValueConstRef_toDouble_defaultValue".}
proc fcQJsonValueConstRef_toStringDefaultValue(self: pointer, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QJsonValueConstRef_toString_defaultValue".}
proc fcQJsonValueConstRef_toStringViewDefaultValue(self: pointer, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QJsonValueConstRef_toStringView_defaultValue".}
proc fcQJsonValueConstRef_protectedbase_objectKey(self: pointer): struct_seaqt_string {.importc: "QJsonValueConstRef_protectedbase_objectKey".}
proc fcQJsonValueConstRef_protectedbase_objectKeyView(self: pointer): struct_seaqt_string {.importc: "QJsonValueConstRef_protectedbase_objectKeyView".}
proc fcQJsonValueConstRef_protectedbase_rebind(self: pointer, other: pointer): void {.importc: "QJsonValueConstRef_protectedbase_rebind".}
proc fcQJsonValueConstRef_new(fromVal: pointer): ptr cQJsonValueConstRef {.importc: "QJsonValueConstRef_new".}
proc fcQJsonValueConstRef_delete(self: pointer) {.importc: "QJsonValueConstRef_delete".}
proc fcQJsonValueRef_operatorAssignVal(self: pointer, val: pointer): void {.importc: "QJsonValueRef_operatorAssign_val".}
proc fcQJsonValueRef_operatorAssignFrom(self: pointer, fromVal: pointer): void {.importc: "QJsonValueRef_operatorAssign_from".}
proc fcQJsonValueRef_ToQJsonValue(self: pointer): pointer {.importc: "QJsonValueRef_ToQJsonValue".}
proc fcQJsonValueRef_toVariant(self: pointer): pointer {.importc: "QJsonValueRef_toVariant".}
proc fcQJsonValueRef_typeX(self: pointer): cint {.importc: "QJsonValueRef_type".}
proc fcQJsonValueRef_isNull(self: pointer): bool {.importc: "QJsonValueRef_isNull".}
proc fcQJsonValueRef_isBool(self: pointer): bool {.importc: "QJsonValueRef_isBool".}
proc fcQJsonValueRef_isDouble(self: pointer): bool {.importc: "QJsonValueRef_isDouble".}
proc fcQJsonValueRef_isString(self: pointer): bool {.importc: "QJsonValueRef_isString".}
proc fcQJsonValueRef_isArray(self: pointer): bool {.importc: "QJsonValueRef_isArray".}
proc fcQJsonValueRef_isObject(self: pointer): bool {.importc: "QJsonValueRef_isObject".}
proc fcQJsonValueRef_isUndefined(self: pointer): bool {.importc: "QJsonValueRef_isUndefined".}
proc fcQJsonValueRef_toBool(self: pointer): bool {.importc: "QJsonValueRef_toBool".}
proc fcQJsonValueRef_toInt(self: pointer): cint {.importc: "QJsonValueRef_toInt".}
proc fcQJsonValueRef_toInteger(self: pointer): clonglong {.importc: "QJsonValueRef_toInteger".}
proc fcQJsonValueRef_toDouble(self: pointer): float64 {.importc: "QJsonValueRef_toDouble".}
proc fcQJsonValueRef_toString(self: pointer): struct_seaqt_string {.importc: "QJsonValueRef_toString".}
proc fcQJsonValueRef_toStringView(self: pointer): struct_seaqt_string {.importc: "QJsonValueRef_toStringView".}
proc fcQJsonValueRef_toArray(self: pointer): pointer {.importc: "QJsonValueRef_toArray".}
proc fcQJsonValueRef_toObject(self: pointer): pointer {.importc: "QJsonValueRef_toObject".}
proc fcQJsonValueRef_operatorSubscriptQsizetype(self: pointer, i: int64): pointer {.importc: "QJsonValueRef_operatorSubscript_qsizetype".}
proc fcQJsonValueRef_toBoolDefaultValue(self: pointer, defaultValue: bool): bool {.importc: "QJsonValueRef_toBool_defaultValue".}
proc fcQJsonValueRef_toIntDefaultValue(self: pointer, defaultValue: cint): cint {.importc: "QJsonValueRef_toInt_defaultValue".}
proc fcQJsonValueRef_toIntegerDefaultValue(self: pointer, defaultValue: clonglong): clonglong {.importc: "QJsonValueRef_toInteger_defaultValue".}
proc fcQJsonValueRef_toDoubleDefaultValue(self: pointer, defaultValue: float64): float64 {.importc: "QJsonValueRef_toDouble_defaultValue".}
proc fcQJsonValueRef_toStringDefaultValue(self: pointer, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QJsonValueRef_toString_defaultValue".}
proc fcQJsonValueRef_toStringViewDefaultValue(self: pointer, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QJsonValueRef_toStringView_defaultValue".}
proc fcQJsonValueRef_protectedbase_objectKey(self: pointer): struct_seaqt_string {.importc: "QJsonValueRef_protectedbase_objectKey".}
proc fcQJsonValueRef_protectedbase_objectKeyView(self: pointer): struct_seaqt_string {.importc: "QJsonValueRef_protectedbase_objectKeyView".}
proc fcQJsonValueRef_protectedbase_rebind(self: pointer, other: pointer): void {.importc: "QJsonValueRef_protectedbase_rebind".}
proc fcQJsonValueRef_new(fromVal: pointer): ptr cQJsonValueRef {.importc: "QJsonValueRef_new_from".}
proc fcQJsonValueRef_new2(array: pointer, idx: int64): ptr cQJsonValueRef {.importc: "QJsonValueRef_new_array_idx".}
proc fcQJsonValueRef_new3(objectVal: pointer, idx: int64): ptr cQJsonValueRef {.importc: "QJsonValueRef_new_object_idx".}
proc fcQJsonValueRef_delete(self: pointer) {.importc: "QJsonValueRef_delete".}

proc operatorAssign*(self: gen_qjsonvalue_types.QJsonValue, fromVal: gen_qjsonvalue_types.QJsonValue): void =
  fcQJsonValue_operatorAssign(self.h, fromVal.h)

proc swap*(self: gen_qjsonvalue_types.QJsonValue, other: gen_qjsonvalue_types.QJsonValue): void =
  fcQJsonValue_swap(self.h, other.h)

proc fromVariant*(_: type gen_qjsonvalue_types.QJsonValue, variant: gen_qvariant_types.QVariant): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_fromVariant(variant.h))

proc toVariant*(self: gen_qjsonvalue_types.QJsonValue): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQJsonValue_toVariant(self.h))

proc fromJson*(_: type gen_qjsonvalue_types.QJsonValue, json: openArray[byte]): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_fromJsonJson(struct_seaqt_string(data: if len(json) > 0: addr json[0] else: nil, len: csize_t(len(json)))))

proc toJson*(self: gen_qjsonvalue_types.QJsonValue): seq[byte] =
  var v_bytearray = fcQJsonValue_toJson(self.h)
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc typeX*(self: gen_qjsonvalue_types.QJsonValue): cint =
  cint(fcQJsonValue_typeX(self.h))

proc isNull*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isNull(self.h)

proc isBool*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isBool(self.h)

proc isDouble*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isDouble(self.h)

proc isString*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isString(self.h)

proc isArray*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isArray(self.h)

proc isObject*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isObject(self.h)

proc isUndefined*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_isUndefined(self.h)

proc toBool*(self: gen_qjsonvalue_types.QJsonValue): bool =
  fcQJsonValue_toBool(self.h)

proc toInt*(self: gen_qjsonvalue_types.QJsonValue): cint =
  fcQJsonValue_toInt(self.h)

proc toInteger*(self: gen_qjsonvalue_types.QJsonValue): clonglong =
  fcQJsonValue_toInteger(self.h)

proc toDouble*(self: gen_qjsonvalue_types.QJsonValue): float64 =
  fcQJsonValue_toDouble(self.h)

proc toString*(self: gen_qjsonvalue_types.QJsonValue): string =
  let v_ms = fcQJsonValue_toString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toString*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: openArray[char]): string =
  let v_ms = fcQJsonValue_toStringDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toStringView*(self: gen_qjsonvalue_types.QJsonValue): string =
  let v_ms = fcQJsonValue_toStringView(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toArray*(self: gen_qjsonvalue_types.QJsonValue): gen_qjsonarray_types.QJsonArray =
  gen_qjsonarray_types.QJsonArray(h: fcQJsonValue_toArray(self.h))

proc toArray*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: gen_qjsonarray_types.QJsonArray): gen_qjsonarray_types.QJsonArray =
  gen_qjsonarray_types.QJsonArray(h: fcQJsonValue_toArrayDefaultValue(self.h, defaultValue.h))

proc toObject*(self: gen_qjsonvalue_types.QJsonValue): gen_qjsonobject_types.QJsonObject =
  gen_qjsonobject_types.QJsonObject(h: fcQJsonValue_toObject(self.h))

proc toObject*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: gen_qjsonobject_types.QJsonObject): gen_qjsonobject_types.QJsonObject =
  gen_qjsonobject_types.QJsonObject(h: fcQJsonValue_toObjectDefaultValue(self.h, defaultValue.h))

proc operatorSubscript*(self: gen_qjsonvalue_types.QJsonValue, key: openArray[char]): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_operatorSubscript_QString(self.h, struct_seaqt_string(data: if len(key) > 0: addr key[0] else: nil, len: csize_t(len(key)))))

proc operatorSubscript*(self: gen_qjsonvalue_types.QJsonValue, i: int64): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_operatorSubscriptQsizetype(self.h, i))

proc fromJson*(_: type gen_qjsonvalue_types.QJsonValue, json: openArray[byte], error: gen_qjsonparseerror_types.QJsonParseError): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_fromJsonJsonError(struct_seaqt_string(data: if len(json) > 0: addr json[0] else: nil, len: csize_t(len(json))), error.h))

proc toJson*(self: gen_qjsonvalue_types.QJsonValue, format: cint): seq[byte] =
  var v_bytearray = fcQJsonValue_toJsonFormat(self.h, cint(format))
  var vx_ret = @(toOpenArray(cast[ptr UncheckedArray[byte]](v_bytearray.data), 0, int(v_bytearray.len)-1))
  c_free(v_bytearray.data)
  vx_ret

proc toBool*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: bool): bool =
  fcQJsonValue_toBoolDefaultValue(self.h, defaultValue)

proc toInt*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: cint): cint =
  fcQJsonValue_toIntDefaultValue(self.h, defaultValue)

proc toInteger*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: clonglong): clonglong =
  fcQJsonValue_toIntegerDefaultValue(self.h, defaultValue)

proc toDouble*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: float64): float64 =
  fcQJsonValue_toDoubleDefaultValue(self.h, defaultValue)

proc toStringView*(self: gen_qjsonvalue_types.QJsonValue, defaultValue: openArray[char]): string =
  let v_ms = fcQJsonValue_toStringViewDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc create*(T: type gen_qjsonvalue_types.QJsonValue): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new())
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    b: bool): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new2(b))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    n: float64): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new3(n))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    n: cint): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new4(n))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    v: clonglong): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new5(v))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    s: openArray[char]): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new6(struct_seaqt_string(data: if len(s) > 0: addr s[0] else: nil, len: csize_t(len(s)))))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    s: cstring): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new7(s))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    a: gen_qjsonarray_types.QJsonArray): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new8(a.h))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    o: gen_qjsonobject_types.QJsonObject): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new9(o.h))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValue,
    fromVal: gen_qjsonvalue_types.QJsonValue): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new10(fromVal.h))
  tmp
proc create2*(T: type gen_qjsonvalue_types.QJsonValue,
    param1: cint): gen_qjsonvalue_types.QJsonValue =
  let tmp = gen_qjsonvalue_types.QJsonValue(h: fcQJsonValue_new11(cint(param1)))
  tmp
proc delete*(self: gen_qjsonvalue_types.QJsonValue) =
  fcQJsonValue_delete(self.h)
proc ToQJsonValue*(self: gen_qjsonvalue_types.QJsonValueConstRef): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValueConstRef_ToQJsonValue(self.h))

proc toVariant*(self: gen_qjsonvalue_types.QJsonValueConstRef): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQJsonValueConstRef_toVariant(self.h))

proc typeX*(self: gen_qjsonvalue_types.QJsonValueConstRef): cint =
  cint(fcQJsonValueConstRef_typeX(self.h))

proc isNull*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isNull(self.h)

proc isBool*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isBool(self.h)

proc isDouble*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isDouble(self.h)

proc isString*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isString(self.h)

proc isArray*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isArray(self.h)

proc isObject*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isObject(self.h)

proc isUndefined*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_isUndefined(self.h)

proc toBool*(self: gen_qjsonvalue_types.QJsonValueConstRef): bool =
  fcQJsonValueConstRef_toBool(self.h)

proc toInt*(self: gen_qjsonvalue_types.QJsonValueConstRef): cint =
  fcQJsonValueConstRef_toInt(self.h)

proc toInteger*(self: gen_qjsonvalue_types.QJsonValueConstRef): clonglong =
  fcQJsonValueConstRef_toInteger(self.h)

proc toDouble*(self: gen_qjsonvalue_types.QJsonValueConstRef): float64 =
  fcQJsonValueConstRef_toDouble(self.h)

proc toString*(self: gen_qjsonvalue_types.QJsonValueConstRef): string =
  let v_ms = fcQJsonValueConstRef_toString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toStringView*(self: gen_qjsonvalue_types.QJsonValueConstRef): string =
  let v_ms = fcQJsonValueConstRef_toStringView(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toArray*(self: gen_qjsonvalue_types.QJsonValueConstRef): gen_qjsonarray_types.QJsonArray =
  gen_qjsonarray_types.QJsonArray(h: fcQJsonValueConstRef_toArray(self.h))

proc toObject*(self: gen_qjsonvalue_types.QJsonValueConstRef): gen_qjsonobject_types.QJsonObject =
  gen_qjsonobject_types.QJsonObject(h: fcQJsonValueConstRef_toObject(self.h))

proc operatorSubscript*(self: gen_qjsonvalue_types.QJsonValueConstRef, i: int64): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValueConstRef_operatorSubscriptQsizetype(self.h, i))

proc toBool*(self: gen_qjsonvalue_types.QJsonValueConstRef, defaultValue: bool): bool =
  fcQJsonValueConstRef_toBoolDefaultValue(self.h, defaultValue)

proc toInt*(self: gen_qjsonvalue_types.QJsonValueConstRef, defaultValue: cint): cint =
  fcQJsonValueConstRef_toIntDefaultValue(self.h, defaultValue)

proc toInteger*(self: gen_qjsonvalue_types.QJsonValueConstRef, defaultValue: clonglong): clonglong =
  fcQJsonValueConstRef_toIntegerDefaultValue(self.h, defaultValue)

proc toDouble*(self: gen_qjsonvalue_types.QJsonValueConstRef, defaultValue: float64): float64 =
  fcQJsonValueConstRef_toDoubleDefaultValue(self.h, defaultValue)

proc toString*(self: gen_qjsonvalue_types.QJsonValueConstRef, defaultValue: openArray[char]): string =
  let v_ms = fcQJsonValueConstRef_toStringDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toStringView*(self: gen_qjsonvalue_types.QJsonValueConstRef, defaultValue: openArray[char]): string =
  let v_ms = fcQJsonValueConstRef_toStringViewDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc objectKey*(self: gen_qjsonvalue_types.QJsonValueConstRef): string =
  let v_ms = fcQJsonValueConstRef_protectedbase_objectKey(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc objectKeyView*(self: gen_qjsonvalue_types.QJsonValueConstRef): string =
  let v_ms = fcQJsonValueConstRef_protectedbase_objectKeyView(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc rebind*(self: gen_qjsonvalue_types.QJsonValueConstRef, other: gen_qjsonvalue_types.QJsonValueConstRef): void =
  fcQJsonValueConstRef_protectedbase_rebind(self.h, other.h)

proc create*(T: type gen_qjsonvalue_types.QJsonValueConstRef,
    fromVal: gen_qjsonvalue_types.QJsonValueConstRef): gen_qjsonvalue_types.QJsonValueConstRef =
  let tmp = gen_qjsonvalue_types.QJsonValueConstRef(h: fcQJsonValueConstRef_new(fromVal.h))
  tmp
proc delete*(self: gen_qjsonvalue_types.QJsonValueConstRef) =
  fcQJsonValueConstRef_delete(self.h)
proc operatorAssign*(self: gen_qjsonvalue_types.QJsonValueRef, val: gen_qjsonvalue_types.QJsonValue): void =
  fcQJsonValueRef_operatorAssignVal(self.h, val.h)

proc operatorAssign*(self: gen_qjsonvalue_types.QJsonValueRef, fromVal: gen_qjsonvalue_types.QJsonValueRef): void =
  fcQJsonValueRef_operatorAssignFrom(self.h, fromVal.h)

proc ToQJsonValue*(self: gen_qjsonvalue_types.QJsonValueRef): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValueRef_ToQJsonValue(self.h))

proc toVariant*(self: gen_qjsonvalue_types.QJsonValueRef): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQJsonValueRef_toVariant(self.h))

proc typeX*(self: gen_qjsonvalue_types.QJsonValueRef): cint =
  cint(fcQJsonValueRef_typeX(self.h))

proc isNull*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isNull(self.h)

proc isBool*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isBool(self.h)

proc isDouble*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isDouble(self.h)

proc isString*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isString(self.h)

proc isArray*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isArray(self.h)

proc isObject*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isObject(self.h)

proc isUndefined*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_isUndefined(self.h)

proc toBool*(self: gen_qjsonvalue_types.QJsonValueRef): bool =
  fcQJsonValueRef_toBool(self.h)

proc toInt*(self: gen_qjsonvalue_types.QJsonValueRef): cint =
  fcQJsonValueRef_toInt(self.h)

proc toInteger*(self: gen_qjsonvalue_types.QJsonValueRef): clonglong =
  fcQJsonValueRef_toInteger(self.h)

proc toDouble*(self: gen_qjsonvalue_types.QJsonValueRef): float64 =
  fcQJsonValueRef_toDouble(self.h)

proc toString*(self: gen_qjsonvalue_types.QJsonValueRef): string =
  let v_ms = fcQJsonValueRef_toString(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toStringView*(self: gen_qjsonvalue_types.QJsonValueRef): string =
  let v_ms = fcQJsonValueRef_toStringView(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toArray*(self: gen_qjsonvalue_types.QJsonValueRef): gen_qjsonarray_types.QJsonArray =
  gen_qjsonarray_types.QJsonArray(h: fcQJsonValueRef_toArray(self.h))

proc toObject*(self: gen_qjsonvalue_types.QJsonValueRef): gen_qjsonobject_types.QJsonObject =
  gen_qjsonobject_types.QJsonObject(h: fcQJsonValueRef_toObject(self.h))

proc operatorSubscript*(self: gen_qjsonvalue_types.QJsonValueRef, i: int64): gen_qjsonvalue_types.QJsonValue =
  gen_qjsonvalue_types.QJsonValue(h: fcQJsonValueRef_operatorSubscriptQsizetype(self.h, i))

proc toBool*(self: gen_qjsonvalue_types.QJsonValueRef, defaultValue: bool): bool =
  fcQJsonValueRef_toBoolDefaultValue(self.h, defaultValue)

proc toInt*(self: gen_qjsonvalue_types.QJsonValueRef, defaultValue: cint): cint =
  fcQJsonValueRef_toIntDefaultValue(self.h, defaultValue)

proc toInteger*(self: gen_qjsonvalue_types.QJsonValueRef, defaultValue: clonglong): clonglong =
  fcQJsonValueRef_toIntegerDefaultValue(self.h, defaultValue)

proc toDouble*(self: gen_qjsonvalue_types.QJsonValueRef, defaultValue: float64): float64 =
  fcQJsonValueRef_toDoubleDefaultValue(self.h, defaultValue)

proc toString*(self: gen_qjsonvalue_types.QJsonValueRef, defaultValue: openArray[char]): string =
  let v_ms = fcQJsonValueRef_toStringDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc toStringView*(self: gen_qjsonvalue_types.QJsonValueRef, defaultValue: openArray[char]): string =
  let v_ms = fcQJsonValueRef_toStringViewDefaultValue(self.h, struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc objectKey*(self: gen_qjsonvalue_types.QJsonValueRef): string =
  let v_ms = fcQJsonValueRef_protectedbase_objectKey(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc objectKeyView*(self: gen_qjsonvalue_types.QJsonValueRef): string =
  let v_ms = fcQJsonValueRef_protectedbase_objectKeyView(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc rebind*(self: gen_qjsonvalue_types.QJsonValueRef, other: gen_qjsonvalue_types.QJsonValueConstRef): void =
  fcQJsonValueRef_protectedbase_rebind(self.h, other.h)

proc create*(T: type gen_qjsonvalue_types.QJsonValueRef,
    fromVal: gen_qjsonvalue_types.QJsonValueRef): gen_qjsonvalue_types.QJsonValueRef =
  let tmp = gen_qjsonvalue_types.QJsonValueRef(h: fcQJsonValueRef_new(fromVal.h))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValueRef,
    array: gen_qjsonarray_types.QJsonArray, idx: int64): gen_qjsonvalue_types.QJsonValueRef =
  let tmp = gen_qjsonvalue_types.QJsonValueRef(h: fcQJsonValueRef_new2(array.h, idx))
  tmp
proc create*(T: type gen_qjsonvalue_types.QJsonValueRef,
    objectVal: gen_qjsonobject_types.QJsonObject, idx: int64): gen_qjsonvalue_types.QJsonValueRef =
  let tmp = gen_qjsonvalue_types.QJsonValueRef(h: fcQJsonValueRef_new3(objectVal.h, idx))
  tmp
proc delete*(self: gen_qjsonvalue_types.QJsonValueRef) =
  fcQJsonValueRef_delete(self.h)
