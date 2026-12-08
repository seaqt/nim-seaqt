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


type QtPrivateBindableWarningsReasonEnum* = distinct cint
template InvalidInterface*(_: type QtPrivateBindableWarningsReasonEnum): untyped = 0
template NonBindableInterface*(_: type QtPrivateBindableWarningsReasonEnum): untyped = 1
template ReadOnlyInterface*(_: type QtPrivateBindableWarningsReasonEnum): untyped = 2


type QPropertyBindingErrorTypeEnum* = distinct cint
template NoError*(_: type QPropertyBindingErrorTypeEnum): untyped = 0
template BindingLoop*(_: type QPropertyBindingErrorTypeEnum): untyped = 1
template EvaluationError*(_: type QPropertyBindingErrorTypeEnum): untyped = 2
template UnknownError*(_: type QPropertyBindingErrorTypeEnum): untyped = 3


type QPropertyObserverBaseObserverTagEnum* = distinct cint
template ObserverNotifiesBinding*(_: type QPropertyObserverBaseObserverTagEnum): untyped = 0
template ObserverNotifiesChangeHandler*(_: type QPropertyObserverBaseObserverTagEnum): untyped = 1
template ObserverIsPlaceholder*(_: type QPropertyObserverBaseObserverTagEnum): untyped = 2


import ./gen_qproperty_types
export gen_qproperty_types

import
  ./gen_qmetatype_types,
  ./gen_qpropertyprivate_types
export
  gen_qmetatype_types,
  gen_qpropertyprivate_types

type cQScopedPropertyUpdateGroup*{.exportc: "QScopedPropertyUpdateGroup", incompleteStruct.} = object
type cQPropertyBindingSourceLocation*{.exportc: "QPropertyBindingSourceLocation", incompleteStruct.} = object
type cQPropertyBindingError*{.exportc: "QPropertyBindingError", incompleteStruct.} = object
type cQUntypedPropertyBinding*{.exportc: "QUntypedPropertyBinding", incompleteStruct.} = object
type cQPropertyObserverBase*{.exportc: "QPropertyObserverBase", incompleteStruct.} = object
type cQPropertyObserver*{.exportc: "QPropertyObserver", incompleteStruct.} = object
type cQPropertyNotifier*{.exportc: "QPropertyNotifier", incompleteStruct.} = object
type cQUntypedBindable*{.exportc: "QUntypedBindable", incompleteStruct.} = object

proc fcQScopedPropertyUpdateGroup_new(): ptr cQScopedPropertyUpdateGroup {.importc: "QScopedPropertyUpdateGroup_new".}
proc fcQScopedPropertyUpdateGroup_delete(self: pointer) {.importc: "QScopedPropertyUpdateGroup_delete".}
proc fcQPropertyBindingSourceLocation_fileName(self: pointer): cstring {.importc: "QPropertyBindingSourceLocation_fileName".}
proc fcQPropertyBindingSourceLocation_setFileName(self: pointer, fileName: cstring): void {.importc: "QPropertyBindingSourceLocation_setFileName".}
proc fcQPropertyBindingSourceLocation_functionName(self: pointer): cstring {.importc: "QPropertyBindingSourceLocation_functionName".}
proc fcQPropertyBindingSourceLocation_setFunctionName(self: pointer, functionName: cstring): void {.importc: "QPropertyBindingSourceLocation_setFunctionName".}
proc fcQPropertyBindingSourceLocation_line(self: pointer): cuint {.importc: "QPropertyBindingSourceLocation_line".}
proc fcQPropertyBindingSourceLocation_setLine(self: pointer, line: cuint): void {.importc: "QPropertyBindingSourceLocation_setLine".}
proc fcQPropertyBindingSourceLocation_column(self: pointer): cuint {.importc: "QPropertyBindingSourceLocation_column".}
proc fcQPropertyBindingSourceLocation_setColumn(self: pointer, column: cuint): void {.importc: "QPropertyBindingSourceLocation_setColumn".}
proc fcQPropertyBindingSourceLocation_new(): ptr cQPropertyBindingSourceLocation {.importc: "QPropertyBindingSourceLocation_new".}
proc fcQPropertyBindingSourceLocation_new2(fromVal: pointer): ptr cQPropertyBindingSourceLocation {.importc: "QPropertyBindingSourceLocation_new_from".}
proc fcQPropertyBindingSourceLocation_delete(self: pointer) {.importc: "QPropertyBindingSourceLocation_delete".}
proc fcQPropertyBindingError_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QPropertyBindingError_operatorAssign".}
proc fcQPropertyBindingError_hasError(self: pointer): bool {.importc: "QPropertyBindingError_hasError".}
proc fcQPropertyBindingError_typeX(self: pointer): cint {.importc: "QPropertyBindingError_type".}
proc fcQPropertyBindingError_description(self: pointer): struct_seaqt_string {.importc: "QPropertyBindingError_description".}
proc fcQPropertyBindingError_new(): ptr cQPropertyBindingError {.importc: "QPropertyBindingError_new".}
proc fcQPropertyBindingError_new2(typeVal: cint): ptr cQPropertyBindingError {.importc: "QPropertyBindingError_new_type".}
proc fcQPropertyBindingError_new3(fromVal: pointer): ptr cQPropertyBindingError {.importc: "QPropertyBindingError_new_from".}
proc fcQPropertyBindingError_new4(typeVal: cint, description: struct_seaqt_string): ptr cQPropertyBindingError {.importc: "QPropertyBindingError_new_type_description".}
proc fcQPropertyBindingError_delete(self: pointer) {.importc: "QPropertyBindingError_delete".}
proc fcQUntypedPropertyBinding_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QUntypedPropertyBinding_operatorAssign".}
proc fcQUntypedPropertyBinding_isNull(self: pointer): bool {.importc: "QUntypedPropertyBinding_isNull".}
proc fcQUntypedPropertyBinding_error(self: pointer): pointer {.importc: "QUntypedPropertyBinding_error".}
proc fcQUntypedPropertyBinding_valueMetaType(self: pointer): pointer {.importc: "QUntypedPropertyBinding_valueMetaType".}
proc fcQUntypedPropertyBinding_new(): ptr cQUntypedPropertyBinding {.importc: "QUntypedPropertyBinding_new".}
proc fcQUntypedPropertyBinding_new2(metaType: pointer, vtable: pointer, function: pointer, location: pointer): ptr cQUntypedPropertyBinding {.importc: "QUntypedPropertyBinding_new_metaType_vtable_function_location".}
proc fcQUntypedPropertyBinding_new3(fromVal: pointer): ptr cQUntypedPropertyBinding {.importc: "QUntypedPropertyBinding_new_from".}
proc fcQUntypedPropertyBinding_delete(self: pointer) {.importc: "QUntypedPropertyBinding_delete".}
proc fcQPropertyObserverBase_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QPropertyObserverBase_operatorAssign".}
proc fcQPropertyObserverBase_new(): ptr cQPropertyObserverBase {.importc: "QPropertyObserverBase_new".}
proc fcQPropertyObserverBase_new2(fromVal: pointer): ptr cQPropertyObserverBase {.importc: "QPropertyObserverBase_new_from".}
proc fcQPropertyObserverBase_delete(self: pointer) {.importc: "QPropertyObserverBase_delete".}
proc fcQPropertyObserver_protectedbase_aliasedProperty(self: pointer): pointer {.importc: "QPropertyObserver_protectedbase_aliasedProperty".}
proc fcQPropertyObserver_new(): ptr cQPropertyObserver {.importc: "QPropertyObserver_new".}
proc fcQPropertyObserver_delete(self: pointer) {.importc: "QPropertyObserver_delete".}
proc fcQPropertyNotifier_protectedbase_aliasedProperty(self: pointer): pointer {.importc: "QPropertyNotifier_protectedbase_aliasedProperty".}
proc fcQPropertyNotifier_new(): ptr cQPropertyNotifier {.importc: "QPropertyNotifier_new".}
proc fcQPropertyNotifier_delete(self: pointer) {.importc: "QPropertyNotifier_delete".}
proc fcQUntypedBindable_isValid(self: pointer): bool {.importc: "QUntypedBindable_isValid".}
proc fcQUntypedBindable_isBindable(self: pointer): bool {.importc: "QUntypedBindable_isBindable".}
proc fcQUntypedBindable_isReadOnly(self: pointer): bool {.importc: "QUntypedBindable_isReadOnly".}
proc fcQUntypedBindable_makeBinding(self: pointer): pointer {.importc: "QUntypedBindable_makeBinding".}
proc fcQUntypedBindable_takeBinding(self: pointer): pointer {.importc: "QUntypedBindable_takeBinding".}
proc fcQUntypedBindable_observe(self: pointer, observer: pointer): void {.importc: "QUntypedBindable_observe".}
proc fcQUntypedBindable_binding(self: pointer): pointer {.importc: "QUntypedBindable_binding".}
proc fcQUntypedBindable_setBinding(self: pointer, binding: pointer): bool {.importc: "QUntypedBindable_setBinding".}
proc fcQUntypedBindable_hasBinding(self: pointer): bool {.importc: "QUntypedBindable_hasBinding".}
proc fcQUntypedBindable_metaType(self: pointer): pointer {.importc: "QUntypedBindable_metaType".}
proc fcQUntypedBindable_makeBindingLocation(self: pointer, location: pointer): pointer {.importc: "QUntypedBindable_makeBinding_location".}
proc fcQUntypedBindable_new(): ptr cQUntypedBindable {.importc: "QUntypedBindable_new".}
proc fcQUntypedBindable_new2(fromVal: pointer): ptr cQUntypedBindable {.importc: "QUntypedBindable_new_from".}
proc fcQUntypedBindable_delete(self: pointer) {.importc: "QUntypedBindable_delete".}

proc create*(T: type gen_qproperty_types.QScopedPropertyUpdateGroup): gen_qproperty_types.QScopedPropertyUpdateGroup =
  let tmp = gen_qproperty_types.QScopedPropertyUpdateGroup(h: fcQScopedPropertyUpdateGroup_new())
  tmp
proc delete*(self: gen_qproperty_types.QScopedPropertyUpdateGroup) =
  fcQScopedPropertyUpdateGroup_delete(self.h)
proc fileName*(self: gen_qproperty_types.QPropertyBindingSourceLocation): cstring =
  (fcQPropertyBindingSourceLocation_fileName(self.h))

proc setFileName*(self: gen_qproperty_types.QPropertyBindingSourceLocation, fileName: cstring): void =
  fcQPropertyBindingSourceLocation_setFileName(self.h, fileName)

proc functionName*(self: gen_qproperty_types.QPropertyBindingSourceLocation): cstring =
  (fcQPropertyBindingSourceLocation_functionName(self.h))

proc setFunctionName*(self: gen_qproperty_types.QPropertyBindingSourceLocation, functionName: cstring): void =
  fcQPropertyBindingSourceLocation_setFunctionName(self.h, functionName)

proc line*(self: gen_qproperty_types.QPropertyBindingSourceLocation): cuint =
  fcQPropertyBindingSourceLocation_line(self.h)

proc setLine*(self: gen_qproperty_types.QPropertyBindingSourceLocation, line: cuint): void =
  fcQPropertyBindingSourceLocation_setLine(self.h, line)

proc column*(self: gen_qproperty_types.QPropertyBindingSourceLocation): cuint =
  fcQPropertyBindingSourceLocation_column(self.h)

proc setColumn*(self: gen_qproperty_types.QPropertyBindingSourceLocation, column: cuint): void =
  fcQPropertyBindingSourceLocation_setColumn(self.h, column)

proc create*(T: type gen_qproperty_types.QPropertyBindingSourceLocation): gen_qproperty_types.QPropertyBindingSourceLocation =
  let tmp = gen_qproperty_types.QPropertyBindingSourceLocation(h: fcQPropertyBindingSourceLocation_new())
  tmp
proc create*(T: type gen_qproperty_types.QPropertyBindingSourceLocation,
    fromVal: gen_qproperty_types.QPropertyBindingSourceLocation): gen_qproperty_types.QPropertyBindingSourceLocation =
  let tmp = gen_qproperty_types.QPropertyBindingSourceLocation(h: fcQPropertyBindingSourceLocation_new2(fromVal.h))
  tmp
proc delete*(self: gen_qproperty_types.QPropertyBindingSourceLocation) =
  fcQPropertyBindingSourceLocation_delete(self.h)
proc operatorAssign*(self: gen_qproperty_types.QPropertyBindingError, fromVal: gen_qproperty_types.QPropertyBindingError): void =
  fcQPropertyBindingError_operatorAssign(self.h, fromVal.h)

proc hasError*(self: gen_qproperty_types.QPropertyBindingError): bool =
  fcQPropertyBindingError_hasError(self.h)

proc typeX*(self: gen_qproperty_types.QPropertyBindingError): cint =
  cint(fcQPropertyBindingError_typeX(self.h))

proc description*(self: gen_qproperty_types.QPropertyBindingError): string =
  let v_ms = fcQPropertyBindingError_description(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc create*(T: type gen_qproperty_types.QPropertyBindingError): gen_qproperty_types.QPropertyBindingError =
  let tmp = gen_qproperty_types.QPropertyBindingError(h: fcQPropertyBindingError_new())
  tmp
proc create*(T: type gen_qproperty_types.QPropertyBindingError,
    typeVal: cint): gen_qproperty_types.QPropertyBindingError =
  let tmp = gen_qproperty_types.QPropertyBindingError(h: fcQPropertyBindingError_new2(cint(typeVal)))
  tmp
proc create*(T: type gen_qproperty_types.QPropertyBindingError,
    fromVal: gen_qproperty_types.QPropertyBindingError): gen_qproperty_types.QPropertyBindingError =
  let tmp = gen_qproperty_types.QPropertyBindingError(h: fcQPropertyBindingError_new3(fromVal.h))
  tmp
proc create*(T: type gen_qproperty_types.QPropertyBindingError,
    typeVal: cint, description: openArray[char]): gen_qproperty_types.QPropertyBindingError =
  let tmp = gen_qproperty_types.QPropertyBindingError(h: fcQPropertyBindingError_new4(cint(typeVal), struct_seaqt_string(data: if len(description) > 0: addr description[0] else: nil, len: csize_t(len(description)))))
  tmp
proc delete*(self: gen_qproperty_types.QPropertyBindingError) =
  fcQPropertyBindingError_delete(self.h)
proc operatorAssign*(self: gen_qproperty_types.QUntypedPropertyBinding, fromVal: gen_qproperty_types.QUntypedPropertyBinding): void =
  fcQUntypedPropertyBinding_operatorAssign(self.h, fromVal.h)

proc isNull*(self: gen_qproperty_types.QUntypedPropertyBinding): bool =
  fcQUntypedPropertyBinding_isNull(self.h)

proc error*(self: gen_qproperty_types.QUntypedPropertyBinding): gen_qproperty_types.QPropertyBindingError =
  gen_qproperty_types.QPropertyBindingError(h: fcQUntypedPropertyBinding_error(self.h))

proc valueMetaType*(self: gen_qproperty_types.QUntypedPropertyBinding): gen_qmetatype_types.QMetaType =
  gen_qmetatype_types.QMetaType(h: fcQUntypedPropertyBinding_valueMetaType(self.h))

proc create*(T: type gen_qproperty_types.QUntypedPropertyBinding): gen_qproperty_types.QUntypedPropertyBinding =
  let tmp = gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedPropertyBinding_new())
  tmp
proc create*(T: type gen_qproperty_types.QUntypedPropertyBinding,
    metaType: gen_qmetatype_types.QMetaType, vtable: pointer, function: pointer, location: gen_qproperty_types.QPropertyBindingSourceLocation): gen_qproperty_types.QUntypedPropertyBinding =
  let tmp = gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedPropertyBinding_new2(metaType.h, vtable, function, location.h))
  tmp
proc create*(T: type gen_qproperty_types.QUntypedPropertyBinding,
    fromVal: gen_qproperty_types.QUntypedPropertyBinding): gen_qproperty_types.QUntypedPropertyBinding =
  let tmp = gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedPropertyBinding_new3(fromVal.h))
  tmp
proc delete*(self: gen_qproperty_types.QUntypedPropertyBinding) =
  fcQUntypedPropertyBinding_delete(self.h)
proc operatorAssign*(self: gen_qproperty_types.QPropertyObserverBase, fromVal: gen_qproperty_types.QPropertyObserverBase): void =
  fcQPropertyObserverBase_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qproperty_types.QPropertyObserverBase): gen_qproperty_types.QPropertyObserverBase =
  let tmp = gen_qproperty_types.QPropertyObserverBase(h: fcQPropertyObserverBase_new())
  tmp
proc create*(T: type gen_qproperty_types.QPropertyObserverBase,
    fromVal: gen_qproperty_types.QPropertyObserverBase): gen_qproperty_types.QPropertyObserverBase =
  let tmp = gen_qproperty_types.QPropertyObserverBase(h: fcQPropertyObserverBase_new2(fromVal.h))
  tmp
proc delete*(self: gen_qproperty_types.QPropertyObserverBase) =
  fcQPropertyObserverBase_delete(self.h)
proc aliasedProperty*(self: gen_qproperty_types.QPropertyObserver): gen_qpropertyprivate_types.QUntypedPropertyData =
  gen_qpropertyprivate_types.QUntypedPropertyData(h: fcQPropertyObserver_protectedbase_aliasedProperty(self.h))

proc create*(T: type gen_qproperty_types.QPropertyObserver): gen_qproperty_types.QPropertyObserver =
  let tmp = gen_qproperty_types.QPropertyObserver(h: fcQPropertyObserver_new())
  tmp
proc delete*(self: gen_qproperty_types.QPropertyObserver) =
  fcQPropertyObserver_delete(self.h)
proc aliasedProperty*(self: gen_qproperty_types.QPropertyNotifier): gen_qpropertyprivate_types.QUntypedPropertyData =
  gen_qpropertyprivate_types.QUntypedPropertyData(h: fcQPropertyNotifier_protectedbase_aliasedProperty(self.h))

proc create*(T: type gen_qproperty_types.QPropertyNotifier): gen_qproperty_types.QPropertyNotifier =
  let tmp = gen_qproperty_types.QPropertyNotifier(h: fcQPropertyNotifier_new())
  tmp
proc delete*(self: gen_qproperty_types.QPropertyNotifier) =
  fcQPropertyNotifier_delete(self.h)
proc isValid*(self: gen_qproperty_types.QUntypedBindable): bool =
  fcQUntypedBindable_isValid(self.h)

proc isBindable*(self: gen_qproperty_types.QUntypedBindable): bool =
  fcQUntypedBindable_isBindable(self.h)

proc isReadOnly*(self: gen_qproperty_types.QUntypedBindable): bool =
  fcQUntypedBindable_isReadOnly(self.h)

proc makeBinding*(self: gen_qproperty_types.QUntypedBindable): gen_qproperty_types.QUntypedPropertyBinding =
  gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedBindable_makeBinding(self.h))

proc takeBinding*(self: gen_qproperty_types.QUntypedBindable): gen_qproperty_types.QUntypedPropertyBinding =
  gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedBindable_takeBinding(self.h))

proc observe*(self: gen_qproperty_types.QUntypedBindable, observer: gen_qproperty_types.QPropertyObserver): void =
  fcQUntypedBindable_observe(self.h, observer.h)

proc binding*(self: gen_qproperty_types.QUntypedBindable): gen_qproperty_types.QUntypedPropertyBinding =
  gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedBindable_binding(self.h))

proc setBinding*(self: gen_qproperty_types.QUntypedBindable, binding: gen_qproperty_types.QUntypedPropertyBinding): bool =
  fcQUntypedBindable_setBinding(self.h, binding.h)

proc hasBinding*(self: gen_qproperty_types.QUntypedBindable): bool =
  fcQUntypedBindable_hasBinding(self.h)

proc metaType*(self: gen_qproperty_types.QUntypedBindable): gen_qmetatype_types.QMetaType =
  gen_qmetatype_types.QMetaType(h: fcQUntypedBindable_metaType(self.h))

proc makeBinding*(self: gen_qproperty_types.QUntypedBindable, location: gen_qproperty_types.QPropertyBindingSourceLocation): gen_qproperty_types.QUntypedPropertyBinding =
  gen_qproperty_types.QUntypedPropertyBinding(h: fcQUntypedBindable_makeBindingLocation(self.h, location.h))

proc create*(T: type gen_qproperty_types.QUntypedBindable): gen_qproperty_types.QUntypedBindable =
  let tmp = gen_qproperty_types.QUntypedBindable(h: fcQUntypedBindable_new())
  tmp
proc create*(T: type gen_qproperty_types.QUntypedBindable,
    fromVal: gen_qproperty_types.QUntypedBindable): gen_qproperty_types.QUntypedBindable =
  let tmp = gen_qproperty_types.QUntypedBindable(h: fcQUntypedBindable_new2(fromVal.h))
  tmp
proc delete*(self: gen_qproperty_types.QUntypedBindable) =
  fcQUntypedBindable_delete(self.h)
