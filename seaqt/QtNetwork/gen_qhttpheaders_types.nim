type QHttpHeaderRangeSpec* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

import ./qtnetwork_pkg

{.compile("gen_qhttpheaders.cpp", QtNetworkCFlags).}

proc fcQHttpHeaderRangeSpec_delete(self: pointer) {.importc: "QHttpHeaderRangeSpec_delete".}
proc `=destroy`(self: var QHttpHeaderRangeSpec) =
  if self.owned: fcQHttpHeaderRangeSpec_delete(self.h)

proc `=sink`(dest: var QHttpHeaderRangeSpec, source: QHttpHeaderRangeSpec) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QHttpHeaderRangeSpec, source: QHttpHeaderRangeSpec) {.error.}
proc delete*(self: sink QHttpHeaderRangeSpec) =
  let h = self.h
  wasMoved(self)
  fcQHttpHeaderRangeSpec_delete(h)

type QHttpHeaderRangeSet* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQHttpHeaderRangeSet_delete(self: pointer) {.importc: "QHttpHeaderRangeSet_delete".}
proc `=destroy`(self: var QHttpHeaderRangeSet) =
  if self.owned: fcQHttpHeaderRangeSet_delete(self.h)

proc `=sink`(dest: var QHttpHeaderRangeSet, source: QHttpHeaderRangeSet) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QHttpHeaderRangeSet, source: QHttpHeaderRangeSet) {.error.}
proc delete*(self: sink QHttpHeaderRangeSet) =
  let h = self.h
  wasMoved(self)
  fcQHttpHeaderRangeSet_delete(h)

type QHttpHeaders* {.inheritable, pure.} = object
  h*: pointer
  owned*: bool

proc fcQHttpHeaders_delete(self: pointer) {.importc: "QHttpHeaders_delete".}
proc `=destroy`(self: var QHttpHeaders) =
  if self.owned: fcQHttpHeaders_delete(self.h)

proc `=sink`(dest: var QHttpHeaders, source: QHttpHeaders) =
  `=destroy`(dest)
  wasMoved(dest)
  dest.h = source.h
  dest.owned = source.owned

proc `=copy`(dest: var QHttpHeaders, source: QHttpHeaders) {.error.}
proc delete*(self: sink QHttpHeaders) =
  let h = self.h
  wasMoved(self)
  fcQHttpHeaders_delete(h)

