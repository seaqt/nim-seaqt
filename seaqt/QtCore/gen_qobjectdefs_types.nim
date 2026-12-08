type QMethodRawArguments* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

import ./qtcore_pkg

{.compile("gen_qobjectdefs.cpp", QtCoreCFlags).}

proc fcQMethodRawArguments_delete(self: pointer) {.importc: "QMethodRawArguments_delete".}
proc `=destroy`(self: var QMethodRawArguments) =
  if self.owned: fcQMethodRawArguments_delete(self.h)

proc `=sink`(dest: var QMethodRawArguments, source: QMethodRawArguments) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMethodRawArguments, source: QMethodRawArguments) {.error.}
proc delete*(self: sink QMethodRawArguments) =
  let h = self.h
  wasMoved(self)
  fcQMethodRawArguments_delete(h)

type QGenericArgument* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQGenericArgument_delete(self: pointer) {.importc: "QGenericArgument_delete".}
proc `=destroy`(self: var QGenericArgument) =
  if self.owned: fcQGenericArgument_delete(self.h)

proc `=sink`(dest: var QGenericArgument, source: QGenericArgument) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QGenericArgument, source: QGenericArgument) {.error.}
proc delete*(self: sink QGenericArgument) =
  let h = self.h
  wasMoved(self)
  fcQGenericArgument_delete(h)

type QGenericReturnArgument* = object of QGenericArgument
proc `=copy`(dest: var QGenericReturnArgument, source: QGenericReturnArgument) {.error.}
proc `=sink`(dest: var QGenericReturnArgument, source: QGenericReturnArgument) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

type QMetaMethodArgument* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQMetaMethodArgument_delete(self: pointer) {.importc: "QMetaMethodArgument_delete".}
proc `=destroy`(self: var QMetaMethodArgument) =
  if self.owned: fcQMetaMethodArgument_delete(self.h)

proc `=sink`(dest: var QMetaMethodArgument, source: QMetaMethodArgument) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMetaMethodArgument, source: QMetaMethodArgument) {.error.}
proc delete*(self: sink QMetaMethodArgument) =
  let h = self.h
  wasMoved(self)
  fcQMetaMethodArgument_delete(h)

type QMetaMethodReturnArgument* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQMetaMethodReturnArgument_delete(self: pointer) {.importc: "QMetaMethodReturnArgument_delete".}
proc `=destroy`(self: var QMetaMethodReturnArgument) =
  if self.owned: fcQMetaMethodReturnArgument_delete(self.h)

proc `=sink`(dest: var QMetaMethodReturnArgument, source: QMetaMethodReturnArgument) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMetaMethodReturnArgument, source: QMetaMethodReturnArgument) {.error.}
proc delete*(self: sink QMetaMethodReturnArgument) =
  let h = self.h
  wasMoved(self)
  fcQMetaMethodReturnArgument_delete(h)

type QMetaObject* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQMetaObject_delete(self: pointer) {.importc: "QMetaObject_delete".}
proc `=destroy`(self: var QMetaObject) =
  if self.owned: fcQMetaObject_delete(self.h)

proc `=sink`(dest: var QMetaObject, source: QMetaObject) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMetaObject, source: QMetaObject) {.error.}
proc delete*(self: sink QMetaObject) =
  let h = self.h
  wasMoved(self)
  fcQMetaObject_delete(h)

type QMetaObjectConnection* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQMetaObjectConnection_delete(self: pointer) {.importc: "QMetaObject__Connection_delete".}
proc `=destroy`(self: var QMetaObjectConnection) =
  if self.owned: fcQMetaObjectConnection_delete(self.h)

proc `=sink`(dest: var QMetaObjectConnection, source: QMetaObjectConnection) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMetaObjectConnection, source: QMetaObjectConnection) {.error.}
proc delete*(self: sink QMetaObjectConnection) =
  let h = self.h
  wasMoved(self)
  fcQMetaObjectConnection_delete(h)

type QMetaObjectSuperData* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQMetaObjectSuperData_delete(self: pointer) {.importc: "QMetaObject__SuperData_delete".}
proc `=destroy`(self: var QMetaObjectSuperData) =
  if self.owned: fcQMetaObjectSuperData_delete(self.h)

proc `=sink`(dest: var QMetaObjectSuperData, source: QMetaObjectSuperData) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMetaObjectSuperData, source: QMetaObjectSuperData) {.error.}
proc delete*(self: sink QMetaObjectSuperData) =
  let h = self.h
  wasMoved(self)
  fcQMetaObjectSuperData_delete(h)

type QMetaObjectData* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQMetaObjectData_delete(self: pointer) {.importc: "QMetaObject__Data_delete".}
proc `=destroy`(self: var QMetaObjectData) =
  if self.owned: fcQMetaObjectData_delete(self.h)

proc `=sink`(dest: var QMetaObjectData, source: QMetaObjectData) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QMetaObjectData, source: QMetaObjectData) {.error.}
proc delete*(self: sink QMetaObjectData) =
  let h = self.h
  wasMoved(self)
  fcQMetaObjectData_delete(h)

