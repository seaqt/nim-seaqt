import ./qtwebkit_pkg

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


type QWebElementStyleResolveStrategyEnum* = distinct cint
template InlineStyle*(_: type QWebElementStyleResolveStrategyEnum): untyped = 0
template CascadedStyle*(_: type QWebElementStyleResolveStrategyEnum): untyped = 1
template ComputedStyle*(_: type QWebElementStyleResolveStrategyEnum): untyped = 2


import ./gen_qwebelement_types
export gen_qwebelement_types

import
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qvariant_types,
  ../QtGui/gen_qpainter_types
export
  gen_qrect_types,
  gen_qvariant_types,
  gen_qpainter_types

type cQWebElement*{.exportc: "QWebElement", incompleteStruct.} = object
type cQWebElementCollection*{.exportc: "QWebElementCollection", incompleteStruct.} = object
type cQWebElementCollectionconst_iterator*{.exportc: "QWebElementCollection__const_iterator", incompleteStruct.} = object
type cQWebElementCollectioniterator*{.exportc: "QWebElementCollection__iterator", incompleteStruct.} = object

proc fcQWebElement_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebElement_operatorAssign".}
proc fcQWebElement_operatorEqual(self: pointer, o: pointer): bool {.importc: "QWebElement_operatorEqual".}
proc fcQWebElement_operatorNotEqual(self: pointer, o: pointer): bool {.importc: "QWebElement_operatorNotEqual".}
proc fcQWebElement_isNull(self: pointer): bool {.importc: "QWebElement_isNull".}
proc fcQWebElement_findAll(self: pointer, selectorQuery: struct_seaqt_string): pointer {.importc: "QWebElement_findAll".}
proc fcQWebElement_findFirst(self: pointer, selectorQuery: struct_seaqt_string): pointer {.importc: "QWebElement_findFirst".}
proc fcQWebElement_setPlainText(self: pointer, text: struct_seaqt_string): void {.importc: "QWebElement_setPlainText".}
proc fcQWebElement_toPlainText(self: pointer): struct_seaqt_string {.importc: "QWebElement_toPlainText".}
proc fcQWebElement_setOuterXml(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_setOuterXml".}
proc fcQWebElement_toOuterXml(self: pointer): struct_seaqt_string {.importc: "QWebElement_toOuterXml".}
proc fcQWebElement_setInnerXml(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_setInnerXml".}
proc fcQWebElement_toInnerXml(self: pointer): struct_seaqt_string {.importc: "QWebElement_toInnerXml".}
proc fcQWebElement_setAttribute(self: pointer, name: struct_seaqt_string, value: struct_seaqt_string): void {.importc: "QWebElement_setAttribute".}
proc fcQWebElement_setAttributeNS(self: pointer, namespaceUri: struct_seaqt_string, name: struct_seaqt_string, value: struct_seaqt_string): void {.importc: "QWebElement_setAttributeNS".}
proc fcQWebElement_attributeName(self: pointer, name: struct_seaqt_string): struct_seaqt_string {.importc: "QWebElement_attribute_name".}
proc fcQWebElement_attributeNSNamespaceUriName(self: pointer, namespaceUri: struct_seaqt_string, name: struct_seaqt_string): struct_seaqt_string {.importc: "QWebElement_attributeNS_namespaceUri_name".}
proc fcQWebElement_hasAttribute(self: pointer, name: struct_seaqt_string): bool {.importc: "QWebElement_hasAttribute".}
proc fcQWebElement_hasAttributeNS(self: pointer, namespaceUri: struct_seaqt_string, name: struct_seaqt_string): bool {.importc: "QWebElement_hasAttributeNS".}
proc fcQWebElement_removeAttribute(self: pointer, name: struct_seaqt_string): void {.importc: "QWebElement_removeAttribute".}
proc fcQWebElement_removeAttributeNS(self: pointer, namespaceUri: struct_seaqt_string, name: struct_seaqt_string): void {.importc: "QWebElement_removeAttributeNS".}
proc fcQWebElement_hasAttributes(self: pointer): bool {.importc: "QWebElement_hasAttributes".}
proc fcQWebElement_attributeNames(self: pointer): struct_seaqt_array {.importc: "QWebElement_attributeNames".}
proc fcQWebElement_classes(self: pointer): struct_seaqt_array {.importc: "QWebElement_classes".}
proc fcQWebElement_hasClass(self: pointer, name: struct_seaqt_string): bool {.importc: "QWebElement_hasClass".}
proc fcQWebElement_addClass(self: pointer, name: struct_seaqt_string): void {.importc: "QWebElement_addClass".}
proc fcQWebElement_removeClass(self: pointer, name: struct_seaqt_string): void {.importc: "QWebElement_removeClass".}
proc fcQWebElement_toggleClass(self: pointer, name: struct_seaqt_string): void {.importc: "QWebElement_toggleClass".}
proc fcQWebElement_hasFocus(self: pointer): bool {.importc: "QWebElement_hasFocus".}
proc fcQWebElement_setFocus(self: pointer): void {.importc: "QWebElement_setFocus".}
proc fcQWebElement_geometry(self: pointer): pointer {.importc: "QWebElement_geometry".}
proc fcQWebElement_tagName(self: pointer): struct_seaqt_string {.importc: "QWebElement_tagName".}
proc fcQWebElement_prefix(self: pointer): struct_seaqt_string {.importc: "QWebElement_prefix".}
proc fcQWebElement_localName(self: pointer): struct_seaqt_string {.importc: "QWebElement_localName".}
proc fcQWebElement_namespaceUri(self: pointer): struct_seaqt_string {.importc: "QWebElement_namespaceUri".}
proc fcQWebElement_parent(self: pointer): pointer {.importc: "QWebElement_parent".}
proc fcQWebElement_firstChild(self: pointer): pointer {.importc: "QWebElement_firstChild".}
proc fcQWebElement_lastChild(self: pointer): pointer {.importc: "QWebElement_lastChild".}
proc fcQWebElement_nextSibling(self: pointer): pointer {.importc: "QWebElement_nextSibling".}
proc fcQWebElement_previousSibling(self: pointer): pointer {.importc: "QWebElement_previousSibling".}
proc fcQWebElement_document(self: pointer): pointer {.importc: "QWebElement_document".}
proc fcQWebElement_appendInsideMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_appendInside_markup".}
proc fcQWebElement_appendInsideElement(self: pointer, element: pointer): void {.importc: "QWebElement_appendInside_element".}
proc fcQWebElement_prependInsideMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_prependInside_markup".}
proc fcQWebElement_prependInsideElement(self: pointer, element: pointer): void {.importc: "QWebElement_prependInside_element".}
proc fcQWebElement_appendOutsideMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_appendOutside_markup".}
proc fcQWebElement_appendOutsideElement(self: pointer, element: pointer): void {.importc: "QWebElement_appendOutside_element".}
proc fcQWebElement_prependOutsideMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_prependOutside_markup".}
proc fcQWebElement_prependOutsideElement(self: pointer, element: pointer): void {.importc: "QWebElement_prependOutside_element".}
proc fcQWebElement_encloseContentsWithElement(self: pointer, element: pointer): void {.importc: "QWebElement_encloseContentsWith_element".}
proc fcQWebElement_encloseContentsWithMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_encloseContentsWith_markup".}
proc fcQWebElement_encloseWithMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_encloseWith_markup".}
proc fcQWebElement_encloseWithElement(self: pointer, element: pointer): void {.importc: "QWebElement_encloseWith_element".}
proc fcQWebElement_replaceMarkup(self: pointer, markup: struct_seaqt_string): void {.importc: "QWebElement_replace_markup".}
proc fcQWebElement_replaceElement(self: pointer, element: pointer): void {.importc: "QWebElement_replace_element".}
proc fcQWebElement_clone(self: pointer): pointer {.importc: "QWebElement_clone".}
proc fcQWebElement_takeFromDocument(self: pointer): pointer {.importc: "QWebElement_takeFromDocument".}
proc fcQWebElement_removeFromDocument(self: pointer): void {.importc: "QWebElement_removeFromDocument".}
proc fcQWebElement_removeAllChildren(self: pointer): void {.importc: "QWebElement_removeAllChildren".}
proc fcQWebElement_evaluateJavaScript(self: pointer, scriptSource: struct_seaqt_string): pointer {.importc: "QWebElement_evaluateJavaScript".}
proc fcQWebElement_styleProperty(self: pointer, name: struct_seaqt_string, strategy: cint): struct_seaqt_string {.importc: "QWebElement_styleProperty".}
proc fcQWebElement_setStyleProperty(self: pointer, name: struct_seaqt_string, value: struct_seaqt_string): void {.importc: "QWebElement_setStyleProperty".}
proc fcQWebElement_renderPainter(self: pointer, painter: pointer): void {.importc: "QWebElement_render_painter".}
proc fcQWebElement_renderPainterClipRect(self: pointer, painter: pointer, clipRect: pointer): void {.importc: "QWebElement_render_painter_clipRect".}
proc fcQWebElement_attributeNameDefaultValue(self: pointer, name: struct_seaqt_string, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QWebElement_attribute_name_defaultValue".}
proc fcQWebElement_attributeNSNamespaceUriNameDefaultValue(self: pointer, namespaceUri: struct_seaqt_string, name: struct_seaqt_string, defaultValue: struct_seaqt_string): struct_seaqt_string {.importc: "QWebElement_attributeNS_namespaceUri_name_defaultValue".}
proc fcQWebElement_attributeNamesNamespaceUri(self: pointer, namespaceUri: struct_seaqt_string): struct_seaqt_array {.importc: "QWebElement_attributeNames_namespaceUri".}
proc fcQWebElement_new(): ptr cQWebElement {.importc: "QWebElement_new".}
proc fcQWebElement_new2(fromVal: pointer): ptr cQWebElement {.importc: "QWebElement_new_from".}
proc fcQWebElement_delete(self: pointer) {.importc: "QWebElement_delete".}
proc fcQWebElementCollection_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebElementCollection_operatorAssign".}
proc fcQWebElementCollection_operatorPlus(self: pointer, other: pointer): pointer {.importc: "QWebElementCollection_operatorPlus".}
proc fcQWebElementCollection_operatorPlusAssign(self: pointer, other: pointer): pointer {.importc: "QWebElementCollection_operatorPlusAssign".}
proc fcQWebElementCollection_append(self: pointer, collection: pointer): void {.importc: "QWebElementCollection_append".}
proc fcQWebElementCollection_count(self: pointer): cint {.importc: "QWebElementCollection_count".}
proc fcQWebElementCollection_at(self: pointer, i: cint): pointer {.importc: "QWebElementCollection_at".}
proc fcQWebElementCollection_operatorSubscript(self: pointer, i: cint): pointer {.importc: "QWebElementCollection_operatorSubscript".}
proc fcQWebElementCollection_first(self: pointer): pointer {.importc: "QWebElementCollection_first".}
proc fcQWebElementCollection_last(self: pointer): pointer {.importc: "QWebElementCollection_last".}
proc fcQWebElementCollection_toList(self: pointer): struct_seaqt_array {.importc: "QWebElementCollection_toList".}
proc fcQWebElementCollection_beginConst(self: pointer): pointer {.importc: "QWebElementCollection_begin_const".}
proc fcQWebElementCollection_endConst(self: pointer): pointer {.importc: "QWebElementCollection_end_const".}
proc fcQWebElementCollection_constBegin(self: pointer): pointer {.importc: "QWebElementCollection_constBegin".}
proc fcQWebElementCollection_constEnd(self: pointer): pointer {.importc: "QWebElementCollection_constEnd".}
proc fcQWebElementCollection_begin(self: pointer): pointer {.importc: "QWebElementCollection_begin".}
proc fcQWebElementCollection_endX(self: pointer): pointer {.importc: "QWebElementCollection_end".}
proc fcQWebElementCollection_new(): ptr cQWebElementCollection {.importc: "QWebElementCollection_new".}
proc fcQWebElementCollection_new2(contextElement: pointer, query: struct_seaqt_string): ptr cQWebElementCollection {.importc: "QWebElementCollection_new_contextElement_query".}
proc fcQWebElementCollection_new3(fromVal: pointer): ptr cQWebElementCollection {.importc: "QWebElementCollection_new_from".}
proc fcQWebElementCollection_delete(self: pointer) {.importc: "QWebElementCollection_delete".}
proc fcQWebElementCollectionconst_iterator_operatorMultiply(self: pointer): pointer {.importc: "QWebElementCollection__const_iterator_operatorMultiply".}
proc fcQWebElementCollectionconst_iterator_operatorEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__const_iterator_operatorEqual".}
proc fcQWebElementCollectionconst_iterator_operatorNotEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__const_iterator_operatorNotEqual".}
proc fcQWebElementCollectionconst_iterator_operatorLesser(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__const_iterator_operatorLesser".}
proc fcQWebElementCollectionconst_iterator_operatorLesserOrEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__const_iterator_operatorLesserOrEqual".}
proc fcQWebElementCollectionconst_iterator_operatorGreater(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__const_iterator_operatorGreater".}
proc fcQWebElementCollectionconst_iterator_operatorGreaterOrEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__const_iterator_operatorGreaterOrEqual".}
proc fcQWebElementCollectionconst_iterator_operatorPlusPlus(self: pointer): pointer {.importc: "QWebElementCollection__const_iterator_operatorPlusPlus".}
proc fcQWebElementCollectionconst_iterator_operatorPlusPlusInt(self: pointer, param1: cint): pointer {.importc: "QWebElementCollection__const_iterator_operatorPlusPlus_int".}
proc fcQWebElementCollectionconst_iterator_operatorMinusMinus(self: pointer): pointer {.importc: "QWebElementCollection__const_iterator_operatorMinusMinus".}
proc fcQWebElementCollectionconst_iterator_operatorMinusMinusInt(self: pointer, param1: cint): pointer {.importc: "QWebElementCollection__const_iterator_operatorMinusMinus_int".}
proc fcQWebElementCollectionconst_iterator_operatorPlusAssign(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__const_iterator_operatorPlusAssign".}
proc fcQWebElementCollectionconst_iterator_operatorMinusAssign(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__const_iterator_operatorMinusAssign".}
proc fcQWebElementCollectionconst_iterator_operatorPlus(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__const_iterator_operatorPlus".}
proc fcQWebElementCollectionconst_iterator_operatorMinusInt(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__const_iterator_operatorMinus_int".}
proc fcQWebElementCollectionconst_iterator_operatorMinus_QWebElementCollectionConstIterator(self: pointer, j: pointer): cint {.importc: "QWebElementCollection__const_iterator_operatorMinus_QWebElementCollection_const_iterator".}
proc fcQWebElementCollectionconst_iterator_new(collection_x: pointer, index: cint): ptr cQWebElementCollectionconst_iterator {.importc: "QWebElementCollection__const_iterator_new_collection__index".}
proc fcQWebElementCollectionconst_iterator_new2(fromVal: pointer): ptr cQWebElementCollectionconst_iterator {.importc: "QWebElementCollection__const_iterator_new_from".}
proc fcQWebElementCollectionconst_iterator_delete(self: pointer) {.importc: "QWebElementCollection__const_iterator_delete".}
proc fcQWebElementCollectioniterator_operatorMultiply(self: pointer): pointer {.importc: "QWebElementCollection__iterator_operatorMultiply".}
proc fcQWebElementCollectioniterator_operatorEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__iterator_operatorEqual".}
proc fcQWebElementCollectioniterator_operatorNotEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__iterator_operatorNotEqual".}
proc fcQWebElementCollectioniterator_operatorLesser(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__iterator_operatorLesser".}
proc fcQWebElementCollectioniterator_operatorLesserOrEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__iterator_operatorLesserOrEqual".}
proc fcQWebElementCollectioniterator_operatorGreater(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__iterator_operatorGreater".}
proc fcQWebElementCollectioniterator_operatorGreaterOrEqual(self: pointer, o: pointer): bool {.importc: "QWebElementCollection__iterator_operatorGreaterOrEqual".}
proc fcQWebElementCollectioniterator_operatorPlusPlus(self: pointer): pointer {.importc: "QWebElementCollection__iterator_operatorPlusPlus".}
proc fcQWebElementCollectioniterator_operatorPlusPlusInt(self: pointer, param1: cint): pointer {.importc: "QWebElementCollection__iterator_operatorPlusPlus_int".}
proc fcQWebElementCollectioniterator_operatorMinusMinus(self: pointer): pointer {.importc: "QWebElementCollection__iterator_operatorMinusMinus".}
proc fcQWebElementCollectioniterator_operatorMinusMinusInt(self: pointer, param1: cint): pointer {.importc: "QWebElementCollection__iterator_operatorMinusMinus_int".}
proc fcQWebElementCollectioniterator_operatorPlusAssign(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__iterator_operatorPlusAssign".}
proc fcQWebElementCollectioniterator_operatorMinusAssign(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__iterator_operatorMinusAssign".}
proc fcQWebElementCollectioniterator_operatorPlus(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__iterator_operatorPlus".}
proc fcQWebElementCollectioniterator_operatorMinusInt(self: pointer, j: cint): pointer {.importc: "QWebElementCollection__iterator_operatorMinus_int".}
proc fcQWebElementCollectioniterator_operatorMinus_QWebElementCollectionIterator(self: pointer, j: pointer): cint {.importc: "QWebElementCollection__iterator_operatorMinus_QWebElementCollection_iterator".}
proc fcQWebElementCollectioniterator_new(collection_x: pointer, index: cint): ptr cQWebElementCollectioniterator {.importc: "QWebElementCollection__iterator_new_collection__index".}
proc fcQWebElementCollectioniterator_new2(fromVal: pointer): ptr cQWebElementCollectioniterator {.importc: "QWebElementCollection__iterator_new_from".}
proc fcQWebElementCollectioniterator_delete(self: pointer) {.importc: "QWebElementCollection__iterator_delete".}

proc operatorAssign*(self: gen_qwebelement_types.QWebElement, fromVal: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_operatorAssign(self.h, fromVal.h)

proc operatorEqual*(self: gen_qwebelement_types.QWebElement, o: gen_qwebelement_types.QWebElement): bool =
  fcQWebElement_operatorEqual(self.h, o.h)

proc operatorNotEqual*(self: gen_qwebelement_types.QWebElement, o: gen_qwebelement_types.QWebElement): bool =
  fcQWebElement_operatorNotEqual(self.h, o.h)

proc isNull*(self: gen_qwebelement_types.QWebElement): bool =
  fcQWebElement_isNull(self.h)

proc findAll*(self: gen_qwebelement_types.QWebElement, selectorQuery: openArray[char]): gen_qwebelement_types.QWebElementCollection =
  gen_qwebelement_types.QWebElementCollection(h: fcQWebElement_findAll(self.h, struct_seaqt_string(data: if len(selectorQuery) > 0: addr selectorQuery[0] else: nil, len: csize_t(len(selectorQuery)))))

proc findFirst*(self: gen_qwebelement_types.QWebElement, selectorQuery: openArray[char]): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_findFirst(self.h, struct_seaqt_string(data: if len(selectorQuery) > 0: addr selectorQuery[0] else: nil, len: csize_t(len(selectorQuery)))))

proc setPlainText*(self: gen_qwebelement_types.QWebElement, text: openArray[char]): void =
  fcQWebElement_setPlainText(self.h, struct_seaqt_string(data: if len(text) > 0: addr text[0] else: nil, len: csize_t(len(text))))

proc toPlainText*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_toPlainText(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setOuterXml*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_setOuterXml(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc toOuterXml*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_toOuterXml(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setInnerXml*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_setInnerXml(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc toInnerXml*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_toInnerXml(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setAttribute*(self: gen_qwebelement_types.QWebElement, name: openArray[char], value: openArray[char]): void =
  fcQWebElement_setAttribute(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(value) > 0: addr value[0] else: nil, len: csize_t(len(value))))

proc setAttributeNS*(self: gen_qwebelement_types.QWebElement, namespaceUri: openArray[char], name: openArray[char], value: openArray[char]): void =
  fcQWebElement_setAttributeNS(self.h, struct_seaqt_string(data: if len(namespaceUri) > 0: addr namespaceUri[0] else: nil, len: csize_t(len(namespaceUri))), struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(value) > 0: addr value[0] else: nil, len: csize_t(len(value))))

proc attribute*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): string =
  let v_ms = fcQWebElement_attributeName(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc attributeNS*(self: gen_qwebelement_types.QWebElement, namespaceUri: openArray[char], name: openArray[char]): string =
  let v_ms = fcQWebElement_attributeNSNamespaceUriName(self.h, struct_seaqt_string(data: if len(namespaceUri) > 0: addr namespaceUri[0] else: nil, len: csize_t(len(namespaceUri))), struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc hasAttribute*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): bool =
  fcQWebElement_hasAttribute(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc hasAttributeNS*(self: gen_qwebelement_types.QWebElement, namespaceUri: openArray[char], name: openArray[char]): bool =
  fcQWebElement_hasAttributeNS(self.h, struct_seaqt_string(data: if len(namespaceUri) > 0: addr namespaceUri[0] else: nil, len: csize_t(len(namespaceUri))), struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc removeAttribute*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): void =
  fcQWebElement_removeAttribute(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc removeAttributeNS*(self: gen_qwebelement_types.QWebElement, namespaceUri: openArray[char], name: openArray[char]): void =
  fcQWebElement_removeAttributeNS(self.h, struct_seaqt_string(data: if len(namespaceUri) > 0: addr namespaceUri[0] else: nil, len: csize_t(len(namespaceUri))), struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc hasAttributes*(self: gen_qwebelement_types.QWebElement): bool =
  fcQWebElement_hasAttributes(self.h)

proc attributeNames*(self: gen_qwebelement_types.QWebElement): seq[string] =
  var v_ma = fcQWebElement_attributeNames(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc classes*(self: gen_qwebelement_types.QWebElement): seq[string] =
  var v_ma = fcQWebElement_classes(self.h)
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc hasClass*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): bool =
  fcQWebElement_hasClass(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc addClass*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): void =
  fcQWebElement_addClass(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc removeClass*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): void =
  fcQWebElement_removeClass(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc toggleClass*(self: gen_qwebelement_types.QWebElement, name: openArray[char]): void =
  fcQWebElement_toggleClass(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))))

proc hasFocus*(self: gen_qwebelement_types.QWebElement): bool =
  fcQWebElement_hasFocus(self.h)

proc setFocus*(self: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_setFocus(self.h)

proc geometry*(self: gen_qwebelement_types.QWebElement): gen_qrect_types.QRect =
  gen_qrect_types.QRect(h: fcQWebElement_geometry(self.h))

proc tagName*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_tagName(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc prefix*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_prefix(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc localName*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_localName(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc namespaceUri*(self: gen_qwebelement_types.QWebElement): string =
  let v_ms = fcQWebElement_namespaceUri(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc parent*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_parent(self.h))

proc firstChild*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_firstChild(self.h))

proc lastChild*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_lastChild(self.h))

proc nextSibling*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_nextSibling(self.h))

proc previousSibling*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_previousSibling(self.h))

proc document*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_document(self.h))

proc appendInside*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_appendInsideMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc appendInside*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_appendInsideElement(self.h, element.h)

proc prependInside*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_prependInsideMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc prependInside*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_prependInsideElement(self.h, element.h)

proc appendOutside*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_appendOutsideMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc appendOutside*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_appendOutsideElement(self.h, element.h)

proc prependOutside*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_prependOutsideMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc prependOutside*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_prependOutsideElement(self.h, element.h)

proc encloseContentsWith*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_encloseContentsWithElement(self.h, element.h)

proc encloseContentsWith*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_encloseContentsWithMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc encloseWith*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_encloseWithMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc encloseWith*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_encloseWithElement(self.h, element.h)

proc replace*(self: gen_qwebelement_types.QWebElement, markup: openArray[char]): void =
  fcQWebElement_replaceMarkup(self.h, struct_seaqt_string(data: if len(markup) > 0: addr markup[0] else: nil, len: csize_t(len(markup))))

proc replace*(self: gen_qwebelement_types.QWebElement, element: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_replaceElement(self.h, element.h)

proc clone*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_clone(self.h))

proc takeFromDocument*(self: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElement_takeFromDocument(self.h))

proc removeFromDocument*(self: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_removeFromDocument(self.h)

proc removeAllChildren*(self: gen_qwebelement_types.QWebElement): void =
  fcQWebElement_removeAllChildren(self.h)

proc evaluateJavaScript*(self: gen_qwebelement_types.QWebElement, scriptSource: openArray[char]): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQWebElement_evaluateJavaScript(self.h, struct_seaqt_string(data: if len(scriptSource) > 0: addr scriptSource[0] else: nil, len: csize_t(len(scriptSource)))))

proc styleProperty*(self: gen_qwebelement_types.QWebElement, name: openArray[char], strategy: cint): string =
  let v_ms = fcQWebElement_styleProperty(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), cint(strategy))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc setStyleProperty*(self: gen_qwebelement_types.QWebElement, name: openArray[char], value: openArray[char]): void =
  fcQWebElement_setStyleProperty(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(value) > 0: addr value[0] else: nil, len: csize_t(len(value))))

proc render*(self: gen_qwebelement_types.QWebElement, painter: gen_qpainter_types.QPainter): void =
  fcQWebElement_renderPainter(self.h, painter.h)

proc render*(self: gen_qwebelement_types.QWebElement, painter: gen_qpainter_types.QPainter, clipRect: gen_qrect_types.QRect): void =
  fcQWebElement_renderPainterClipRect(self.h, painter.h, clipRect.h)

proc attribute*(self: gen_qwebelement_types.QWebElement, name: openArray[char], defaultValue: openArray[char]): string =
  let v_ms = fcQWebElement_attributeNameDefaultValue(self.h, struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc attributeNS*(self: gen_qwebelement_types.QWebElement, namespaceUri: openArray[char], name: openArray[char], defaultValue: openArray[char]): string =
  let v_ms = fcQWebElement_attributeNSNamespaceUriNameDefaultValue(self.h, struct_seaqt_string(data: if len(namespaceUri) > 0: addr namespaceUri[0] else: nil, len: csize_t(len(namespaceUri))), struct_seaqt_string(data: if len(name) > 0: addr name[0] else: nil, len: csize_t(len(name))), struct_seaqt_string(data: if len(defaultValue) > 0: addr defaultValue[0] else: nil, len: csize_t(len(defaultValue))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc attributeNames*(self: gen_qwebelement_types.QWebElement, namespaceUri: openArray[char]): seq[string] =
  var v_ma = fcQWebElement_attributeNamesNamespaceUri(self.h, struct_seaqt_string(data: if len(namespaceUri) > 0: addr namespaceUri[0] else: nil, len: csize_t(len(namespaceUri))))
  var vx_ret = newSeq[string](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](v_ma.data)
  for i in 0 ..< v_ma.len:
    let vx_lv_ms = v_outCast[i]
    let vx_lvx_ret = string.fromBytes(vx_lv_ms)
    c_free(vx_lv_ms.data)
    vx_ret[i] = vx_lvx_ret
  c_free(v_ma.data)
  vx_ret

proc create*(T: type gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  let tmp = gen_qwebelement_types.QWebElement(h: fcQWebElement_new())
  tmp
proc create*(T: type gen_qwebelement_types.QWebElement,
    fromVal: gen_qwebelement_types.QWebElement): gen_qwebelement_types.QWebElement =
  let tmp = gen_qwebelement_types.QWebElement(h: fcQWebElement_new2(fromVal.h))
  tmp
proc delete*(self: gen_qwebelement_types.QWebElement) =
  fcQWebElement_delete(self.h)
proc operatorAssign*(self: gen_qwebelement_types.QWebElementCollection, fromVal: gen_qwebelement_types.QWebElementCollection): void =
  fcQWebElementCollection_operatorAssign(self.h, fromVal.h)

proc operatorPlus*(self: gen_qwebelement_types.QWebElementCollection, other: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollection =
  gen_qwebelement_types.QWebElementCollection(h: fcQWebElementCollection_operatorPlus(self.h, other.h))

proc operatorPlusAssign*(self: gen_qwebelement_types.QWebElementCollection, other: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollection =
  gen_qwebelement_types.QWebElementCollection(h: fcQWebElementCollection_operatorPlusAssign(self.h, other.h))

proc append*(self: gen_qwebelement_types.QWebElementCollection, collection: gen_qwebelement_types.QWebElementCollection): void =
  fcQWebElementCollection_append(self.h, collection.h)

proc count*(self: gen_qwebelement_types.QWebElementCollection): cint =
  fcQWebElementCollection_count(self.h)

proc at*(self: gen_qwebelement_types.QWebElementCollection, i: cint): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElementCollection_at(self.h, i))

proc operatorSubscript*(self: gen_qwebelement_types.QWebElementCollection, i: cint): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElementCollection_operatorSubscript(self.h, i))

proc first*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElementCollection_first(self.h))

proc last*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElementCollection_last(self.h))

proc toList*(self: gen_qwebelement_types.QWebElementCollection): seq[gen_qwebelement_types.QWebElement] =
  var v_ma = fcQWebElementCollection_toList(self.h)
  var vx_ret = newSeq[gen_qwebelement_types.QWebElement](int(v_ma.len))
  let v_outCast = cast[ptr UncheckedArray[pointer]](v_ma.data)
  for i in 0 ..< v_ma.len:
    vx_ret[i] = gen_qwebelement_types.QWebElement(h: v_outCast[i])
  c_free(v_ma.data)
  vx_ret

proc begin*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollection_beginConst(self.h))

proc endX*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollection_endConst(self.h))

proc constBegin*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollection_constBegin(self.h))

proc constEnd*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollection_constEnd(self.h))

proc begin2*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollection_begin(self.h))

proc endX2*(self: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollection_endX(self.h))

proc create*(T: type gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollection =
  let tmp = gen_qwebelement_types.QWebElementCollection(h: fcQWebElementCollection_new())
  tmp
proc create*(T: type gen_qwebelement_types.QWebElementCollection,
    contextElement: gen_qwebelement_types.QWebElement, query: openArray[char]): gen_qwebelement_types.QWebElementCollection =
  let tmp = gen_qwebelement_types.QWebElementCollection(h: fcQWebElementCollection_new2(contextElement.h, struct_seaqt_string(data: if len(query) > 0: addr query[0] else: nil, len: csize_t(len(query)))))
  tmp
proc create*(T: type gen_qwebelement_types.QWebElementCollection,
    fromVal: gen_qwebelement_types.QWebElementCollection): gen_qwebelement_types.QWebElementCollection =
  let tmp = gen_qwebelement_types.QWebElementCollection(h: fcQWebElementCollection_new3(fromVal.h))
  tmp
proc delete*(self: gen_qwebelement_types.QWebElementCollection) =
  fcQWebElementCollection_delete(self.h)
proc operatorMultiply*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElementCollectionconst_iterator_operatorMultiply(self.h))

proc operatorEqual*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, o: gen_qwebelement_types.QWebElementCollectionconst_iterator): bool =
  fcQWebElementCollectionconst_iterator_operatorEqual(self.h, o.h)

proc operatorNotEqual*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, o: gen_qwebelement_types.QWebElementCollectionconst_iterator): bool =
  fcQWebElementCollectionconst_iterator_operatorNotEqual(self.h, o.h)

proc operatorLesser*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, o: gen_qwebelement_types.QWebElementCollectionconst_iterator): bool =
  fcQWebElementCollectionconst_iterator_operatorLesser(self.h, o.h)

proc operatorLesserOrEqual*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, o: gen_qwebelement_types.QWebElementCollectionconst_iterator): bool =
  fcQWebElementCollectionconst_iterator_operatorLesserOrEqual(self.h, o.h)

proc operatorGreater*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, o: gen_qwebelement_types.QWebElementCollectionconst_iterator): bool =
  fcQWebElementCollectionconst_iterator_operatorGreater(self.h, o.h)

proc operatorGreaterOrEqual*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, o: gen_qwebelement_types.QWebElementCollectionconst_iterator): bool =
  fcQWebElementCollectionconst_iterator_operatorGreaterOrEqual(self.h, o.h)

proc operatorPlusPlus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorPlusPlus(self.h))

proc operatorPlusPlus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, param1: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorPlusPlusInt(self.h, param1))

proc operatorMinusMinus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorMinusMinus(self.h))

proc operatorMinusMinus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, param1: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorMinusMinusInt(self.h, param1))

proc operatorPlusAssign*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, j: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorPlusAssign(self.h, j))

proc operatorMinusAssign*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, j: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorMinusAssign(self.h, j))

proc operatorPlus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, j: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorPlus(self.h, j))

proc operatorMinus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, j: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_operatorMinusInt(self.h, j))

proc operatorMinus*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator, j: gen_qwebelement_types.QWebElementCollectionconst_iterator): cint =
  fcQWebElementCollectionconst_iterator_operatorMinus_QWebElementCollectionConstIterator(self.h, j.h)

proc create*(T: type gen_qwebelement_types.QWebElementCollectionconst_iterator,
    collection_x: gen_qwebelement_types.QWebElementCollection, index: cint): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  let tmp = gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_new(collection_x.h, index))
  tmp
proc create*(T: type gen_qwebelement_types.QWebElementCollectionconst_iterator,
    fromVal: gen_qwebelement_types.QWebElementCollectionconst_iterator): gen_qwebelement_types.QWebElementCollectionconst_iterator =
  let tmp = gen_qwebelement_types.QWebElementCollectionconst_iterator(h: fcQWebElementCollectionconst_iterator_new2(fromVal.h))
  tmp
proc delete*(self: gen_qwebelement_types.QWebElementCollectionconst_iterator) =
  fcQWebElementCollectionconst_iterator_delete(self.h)
proc operatorMultiply*(self: gen_qwebelement_types.QWebElementCollectioniterator): gen_qwebelement_types.QWebElement =
  gen_qwebelement_types.QWebElement(h: fcQWebElementCollectioniterator_operatorMultiply(self.h))

proc operatorEqual*(self: gen_qwebelement_types.QWebElementCollectioniterator, o: gen_qwebelement_types.QWebElementCollectioniterator): bool =
  fcQWebElementCollectioniterator_operatorEqual(self.h, o.h)

proc operatorNotEqual*(self: gen_qwebelement_types.QWebElementCollectioniterator, o: gen_qwebelement_types.QWebElementCollectioniterator): bool =
  fcQWebElementCollectioniterator_operatorNotEqual(self.h, o.h)

proc operatorLesser*(self: gen_qwebelement_types.QWebElementCollectioniterator, o: gen_qwebelement_types.QWebElementCollectioniterator): bool =
  fcQWebElementCollectioniterator_operatorLesser(self.h, o.h)

proc operatorLesserOrEqual*(self: gen_qwebelement_types.QWebElementCollectioniterator, o: gen_qwebelement_types.QWebElementCollectioniterator): bool =
  fcQWebElementCollectioniterator_operatorLesserOrEqual(self.h, o.h)

proc operatorGreater*(self: gen_qwebelement_types.QWebElementCollectioniterator, o: gen_qwebelement_types.QWebElementCollectioniterator): bool =
  fcQWebElementCollectioniterator_operatorGreater(self.h, o.h)

proc operatorGreaterOrEqual*(self: gen_qwebelement_types.QWebElementCollectioniterator, o: gen_qwebelement_types.QWebElementCollectioniterator): bool =
  fcQWebElementCollectioniterator_operatorGreaterOrEqual(self.h, o.h)

proc operatorPlusPlus*(self: gen_qwebelement_types.QWebElementCollectioniterator): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorPlusPlus(self.h))

proc operatorPlusPlus*(self: gen_qwebelement_types.QWebElementCollectioniterator, param1: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorPlusPlusInt(self.h, param1))

proc operatorMinusMinus*(self: gen_qwebelement_types.QWebElementCollectioniterator): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorMinusMinus(self.h))

proc operatorMinusMinus*(self: gen_qwebelement_types.QWebElementCollectioniterator, param1: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorMinusMinusInt(self.h, param1))

proc operatorPlusAssign*(self: gen_qwebelement_types.QWebElementCollectioniterator, j: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorPlusAssign(self.h, j))

proc operatorMinusAssign*(self: gen_qwebelement_types.QWebElementCollectioniterator, j: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorMinusAssign(self.h, j))

proc operatorPlus*(self: gen_qwebelement_types.QWebElementCollectioniterator, j: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorPlus(self.h, j))

proc operatorMinus*(self: gen_qwebelement_types.QWebElementCollectioniterator, j: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_operatorMinusInt(self.h, j))

proc operatorMinus*(self: gen_qwebelement_types.QWebElementCollectioniterator, j: gen_qwebelement_types.QWebElementCollectioniterator): cint =
  fcQWebElementCollectioniterator_operatorMinus_QWebElementCollectionIterator(self.h, j.h)

proc create*(T: type gen_qwebelement_types.QWebElementCollectioniterator,
    collection_x: gen_qwebelement_types.QWebElementCollection, index: cint): gen_qwebelement_types.QWebElementCollectioniterator =
  let tmp = gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_new(collection_x.h, index))
  tmp
proc create*(T: type gen_qwebelement_types.QWebElementCollectioniterator,
    fromVal: gen_qwebelement_types.QWebElementCollectioniterator): gen_qwebelement_types.QWebElementCollectioniterator =
  let tmp = gen_qwebelement_types.QWebElementCollectioniterator(h: fcQWebElementCollectioniterator_new2(fromVal.h))
  tmp
proc delete*(self: gen_qwebelement_types.QWebElementCollectioniterator) =
  fcQWebElementCollectioniterator_delete(self.h)
