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


type QWebSelectDataItemTypeEnum* = distinct cint
template Option*(_: type QWebSelectDataItemTypeEnum): untyped = 0
template Group*(_: type QWebSelectDataItemTypeEnum): untyped = 1
template Separator*(_: type QWebSelectDataItemTypeEnum): untyped = 2


type QWebHapticFeedbackPlayerHapticStrengthEnum* = distinct cint
template None*(_: type QWebHapticFeedbackPlayerHapticStrengthEnum): untyped = 0
template Weak*(_: type QWebHapticFeedbackPlayerHapticStrengthEnum): untyped = 1
template Medium*(_: type QWebHapticFeedbackPlayerHapticStrengthEnum): untyped = 2
template Strong*(_: type QWebHapticFeedbackPlayerHapticStrengthEnum): untyped = 3


type QWebHapticFeedbackPlayerHapticEventEnum* = distinct cint
template Press*(_: type QWebHapticFeedbackPlayerHapticEventEnum): untyped = 0
template Release*(_: type QWebHapticFeedbackPlayerHapticEventEnum): untyped = 1


type QWebTouchModifierPaddingDirectionEnum* = distinct cint
template Up*(_: type QWebTouchModifierPaddingDirectionEnum): untyped = 0
template Right*(_: type QWebTouchModifierPaddingDirectionEnum): untyped = 1
template Down*(_: type QWebTouchModifierPaddingDirectionEnum): untyped = 2
template Left*(_: type QWebTouchModifierPaddingDirectionEnum): untyped = 3


type QWebKitPlatformPluginExtensionEnum* = distinct cint
template MultipleSelections*(_: type QWebKitPlatformPluginExtensionEnum): untyped = 0
template Notifications*(_: type QWebKitPlatformPluginExtensionEnum): untyped = 1
template Haptics*(_: type QWebKitPlatformPluginExtensionEnum): untyped = 2
template TouchInteraction*(_: type QWebKitPlatformPluginExtensionEnum): untyped = 3
template FullScreenVideoPlayer*(_: type QWebKitPlatformPluginExtensionEnum): untyped = 4
template SpellChecker*(_: type QWebKitPlatformPluginExtensionEnum): untyped = 5


import ./gen_qwebkitplatformplugin_types
export gen_qwebkitplatformplugin_types

import
  ../QtCore/gen_qmetaobject_types,
  ../QtCore/gen_qobject,
  ../QtCore/gen_qobjectdefs_types,
  ../QtCore/gen_qrect_types,
  ../QtCore/gen_qurl_types,
  ../QtGui/gen_qcolor_types,
  ../QtGui/gen_qfont_types
export
  gen_qmetaobject_types,
  gen_qobject,
  gen_qobjectdefs_types,
  gen_qrect_types,
  gen_qurl_types,
  gen_qcolor_types,
  gen_qfont_types

type cQWebSelectData*{.exportc: "QWebSelectData", incompleteStruct.} = object
type cQWebSelectMethod*{.exportc: "QWebSelectMethod", incompleteStruct.} = object
type cQWebNotificationData*{.exportc: "QWebNotificationData", incompleteStruct.} = object
type cQWebNotificationPresenter*{.exportc: "QWebNotificationPresenter", incompleteStruct.} = object
type cQWebHapticFeedbackPlayer*{.exportc: "QWebHapticFeedbackPlayer", incompleteStruct.} = object
type cQWebTouchModifier*{.exportc: "QWebTouchModifier", incompleteStruct.} = object
type cQWebSpellChecker*{.exportc: "QWebSpellChecker", incompleteStruct.} = object
type cQWebKitPlatformPlugin*{.exportc: "QWebKitPlatformPlugin", incompleteStruct.} = object
type cQWebSpellCheckerGrammarDetail*{.exportc: "QWebSpellChecker__GrammarDetail", incompleteStruct.} = object

proc fcQWebSelectData_itemType(self: pointer, param1: cint): cint {.importc: "QWebSelectData_itemType".}
proc fcQWebSelectData_itemText(self: pointer, index: cint): struct_seaqt_string {.importc: "QWebSelectData_itemText".}
proc fcQWebSelectData_itemToolTip(self: pointer, index: cint): struct_seaqt_string {.importc: "QWebSelectData_itemToolTip".}
proc fcQWebSelectData_itemIsEnabled(self: pointer, index: cint): bool {.importc: "QWebSelectData_itemIsEnabled".}
proc fcQWebSelectData_itemIsSelected(self: pointer, index: cint): bool {.importc: "QWebSelectData_itemIsSelected".}
proc fcQWebSelectData_itemCount(self: pointer): cint {.importc: "QWebSelectData_itemCount".}
proc fcQWebSelectData_multiple(self: pointer): bool {.importc: "QWebSelectData_multiple".}
proc fcQWebSelectData_backgroundColor(self: pointer): pointer {.importc: "QWebSelectData_backgroundColor".}
proc fcQWebSelectData_foregroundColor(self: pointer): pointer {.importc: "QWebSelectData_foregroundColor".}
proc fcQWebSelectData_itemBackgroundColor(self: pointer, index: cint): pointer {.importc: "QWebSelectData_itemBackgroundColor".}
proc fcQWebSelectData_itemForegroundColor(self: pointer, index: cint): pointer {.importc: "QWebSelectData_itemForegroundColor".}
proc fcQWebSelectData_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebSelectData_operatorAssign".}
proc fcQWebSelectData_delete(self: pointer) {.importc: "QWebSelectData_delete".}
proc fcQWebSelectMethod_metaObject(self: pointer): pointer {.importc: "QWebSelectMethod_metaObject".}
proc fcQWebSelectMethod_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebSelectMethod_metacast".}
proc fcQWebSelectMethod_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebSelectMethod_metacall".}
proc fcQWebSelectMethod_trS(s: cstring): struct_seaqt_string {.importc: "QWebSelectMethod_tr_s".}
proc fcQWebSelectMethod_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QWebSelectMethod_trUtf8_s".}
proc fcQWebSelectMethod_show(self: pointer, param1: pointer): void {.importc: "QWebSelectMethod_show".}
proc fcQWebSelectMethod_hide(self: pointer): void {.importc: "QWebSelectMethod_hide".}
proc fcQWebSelectMethod_setGeometry(self: pointer, geometry: pointer): void {.importc: "QWebSelectMethod_setGeometry".}
proc fcQWebSelectMethod_setFont(self: pointer, font: pointer): void {.importc: "QWebSelectMethod_setFont".}
proc fcQWebSelectMethod_selectItem(self: pointer, index: cint, allowMultiplySelections: bool, shift: bool): void {.importc: "QWebSelectMethod_selectItem".}
proc fcQWebSelectMethod_connect_selectItem(self: pointer, slot: int, callback: proc (slot: int, index: cint, allowMultiplySelections: bool, shift: bool) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebSelectMethod_connect_selectItem".}
proc fcQWebSelectMethod_didHide(self: pointer): void {.importc: "QWebSelectMethod_didHide".}
proc fcQWebSelectMethod_connect_didHide(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebSelectMethod_connect_didHide".}
proc fcQWebSelectMethod_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebSelectMethod_tr_s_c".}
proc fcQWebSelectMethod_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebSelectMethod_tr_s_c_n".}
proc fcQWebSelectMethod_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebSelectMethod_trUtf8_s_c".}
proc fcQWebSelectMethod_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebSelectMethod_trUtf8_s_c_n".}
proc fcQWebSelectMethod_protectedbase_sender(self: pointer): pointer {.importc: "QWebSelectMethod_protectedbase_sender".}
proc fcQWebSelectMethod_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebSelectMethod_protectedbase_senderSignalIndex".}
proc fcQWebSelectMethod_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebSelectMethod_protectedbase_receivers".}
proc fcQWebSelectMethod_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebSelectMethod_protectedbase_isSignalConnected".}
proc fcQWebSelectMethod_staticMetaObject(): pointer {.importc: "QWebSelectMethod_staticMetaObject".}
proc fcQWebSelectMethod_delete(self: pointer) {.importc: "QWebSelectMethod_delete".}
proc fcQWebNotificationData_title(self: pointer): struct_seaqt_string {.importc: "QWebNotificationData_title".}
proc fcQWebNotificationData_message(self: pointer): struct_seaqt_string {.importc: "QWebNotificationData_message".}
proc fcQWebNotificationData_iconUrl(self: pointer): pointer {.importc: "QWebNotificationData_iconUrl".}
proc fcQWebNotificationData_openerPageUrl(self: pointer): pointer {.importc: "QWebNotificationData_openerPageUrl".}
proc fcQWebNotificationData_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebNotificationData_operatorAssign".}
proc fcQWebNotificationData_delete(self: pointer) {.importc: "QWebNotificationData_delete".}
proc fcQWebNotificationPresenter_metaObject(self: pointer): pointer {.importc: "QWebNotificationPresenter_metaObject".}
proc fcQWebNotificationPresenter_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebNotificationPresenter_metacast".}
proc fcQWebNotificationPresenter_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebNotificationPresenter_metacall".}
proc fcQWebNotificationPresenter_trS(s: cstring): struct_seaqt_string {.importc: "QWebNotificationPresenter_tr_s".}
proc fcQWebNotificationPresenter_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QWebNotificationPresenter_trUtf8_s".}
proc fcQWebNotificationPresenter_showNotification(self: pointer, param1: pointer): void {.importc: "QWebNotificationPresenter_showNotification".}
proc fcQWebNotificationPresenter_notificationClosed(self: pointer): void {.importc: "QWebNotificationPresenter_notificationClosed".}
proc fcQWebNotificationPresenter_connect_notificationClosed(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebNotificationPresenter_connect_notificationClosed".}
proc fcQWebNotificationPresenter_notificationClicked(self: pointer): void {.importc: "QWebNotificationPresenter_notificationClicked".}
proc fcQWebNotificationPresenter_connect_notificationClicked(self: pointer, slot: int, callback: proc (slot: int) {.cdecl.}, release: proc(slot: int) {.cdecl.}) {.importc: "QWebNotificationPresenter_connect_notificationClicked".}
proc fcQWebNotificationPresenter_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebNotificationPresenter_tr_s_c".}
proc fcQWebNotificationPresenter_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebNotificationPresenter_tr_s_c_n".}
proc fcQWebNotificationPresenter_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebNotificationPresenter_trUtf8_s_c".}
proc fcQWebNotificationPresenter_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebNotificationPresenter_trUtf8_s_c_n".}
proc fcQWebNotificationPresenter_protectedbase_sender(self: pointer): pointer {.importc: "QWebNotificationPresenter_protectedbase_sender".}
proc fcQWebNotificationPresenter_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebNotificationPresenter_protectedbase_senderSignalIndex".}
proc fcQWebNotificationPresenter_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebNotificationPresenter_protectedbase_receivers".}
proc fcQWebNotificationPresenter_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebNotificationPresenter_protectedbase_isSignalConnected".}
proc fcQWebNotificationPresenter_staticMetaObject(): pointer {.importc: "QWebNotificationPresenter_staticMetaObject".}
proc fcQWebNotificationPresenter_delete(self: pointer) {.importc: "QWebNotificationPresenter_delete".}
proc fcQWebHapticFeedbackPlayer_metaObject(self: pointer): pointer {.importc: "QWebHapticFeedbackPlayer_metaObject".}
proc fcQWebHapticFeedbackPlayer_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebHapticFeedbackPlayer_metacast".}
proc fcQWebHapticFeedbackPlayer_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebHapticFeedbackPlayer_metacall".}
proc fcQWebHapticFeedbackPlayer_trS(s: cstring): struct_seaqt_string {.importc: "QWebHapticFeedbackPlayer_tr_s".}
proc fcQWebHapticFeedbackPlayer_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QWebHapticFeedbackPlayer_trUtf8_s".}
proc fcQWebHapticFeedbackPlayer_playHapticFeedback(self: pointer, param1: cint, hapticType: struct_seaqt_string, param3: cint): void {.importc: "QWebHapticFeedbackPlayer_playHapticFeedback".}
proc fcQWebHapticFeedbackPlayer_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebHapticFeedbackPlayer_tr_s_c".}
proc fcQWebHapticFeedbackPlayer_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebHapticFeedbackPlayer_tr_s_c_n".}
proc fcQWebHapticFeedbackPlayer_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebHapticFeedbackPlayer_trUtf8_s_c".}
proc fcQWebHapticFeedbackPlayer_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebHapticFeedbackPlayer_trUtf8_s_c_n".}
proc fcQWebHapticFeedbackPlayer_protectedbase_sender(self: pointer): pointer {.importc: "QWebHapticFeedbackPlayer_protectedbase_sender".}
proc fcQWebHapticFeedbackPlayer_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebHapticFeedbackPlayer_protectedbase_senderSignalIndex".}
proc fcQWebHapticFeedbackPlayer_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebHapticFeedbackPlayer_protectedbase_receivers".}
proc fcQWebHapticFeedbackPlayer_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebHapticFeedbackPlayer_protectedbase_isSignalConnected".}
proc fcQWebHapticFeedbackPlayer_staticMetaObject(): pointer {.importc: "QWebHapticFeedbackPlayer_staticMetaObject".}
proc fcQWebHapticFeedbackPlayer_delete(self: pointer) {.importc: "QWebHapticFeedbackPlayer_delete".}
proc fcQWebTouchModifier_metaObject(self: pointer): pointer {.importc: "QWebTouchModifier_metaObject".}
proc fcQWebTouchModifier_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebTouchModifier_metacast".}
proc fcQWebTouchModifier_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebTouchModifier_metacall".}
proc fcQWebTouchModifier_trS(s: cstring): struct_seaqt_string {.importc: "QWebTouchModifier_tr_s".}
proc fcQWebTouchModifier_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QWebTouchModifier_trUtf8_s".}
proc fcQWebTouchModifier_hitTestPaddingForTouch(self: pointer, param1: cint): cuint {.importc: "QWebTouchModifier_hitTestPaddingForTouch".}
proc fcQWebTouchModifier_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebTouchModifier_tr_s_c".}
proc fcQWebTouchModifier_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebTouchModifier_tr_s_c_n".}
proc fcQWebTouchModifier_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebTouchModifier_trUtf8_s_c".}
proc fcQWebTouchModifier_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebTouchModifier_trUtf8_s_c_n".}
proc fcQWebTouchModifier_protectedbase_sender(self: pointer): pointer {.importc: "QWebTouchModifier_protectedbase_sender".}
proc fcQWebTouchModifier_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebTouchModifier_protectedbase_senderSignalIndex".}
proc fcQWebTouchModifier_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebTouchModifier_protectedbase_receivers".}
proc fcQWebTouchModifier_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebTouchModifier_protectedbase_isSignalConnected".}
proc fcQWebTouchModifier_staticMetaObject(): pointer {.importc: "QWebTouchModifier_staticMetaObject".}
proc fcQWebTouchModifier_delete(self: pointer) {.importc: "QWebTouchModifier_delete".}
proc fcQWebSpellChecker_metaObject(self: pointer): pointer {.importc: "QWebSpellChecker_metaObject".}
proc fcQWebSpellChecker_metacast(self: pointer, param1: cstring): pointer {.importc: "QWebSpellChecker_metacast".}
proc fcQWebSpellChecker_metacall(self: pointer, param1: cint, param2: cint, param3: pointer): cint {.importc: "QWebSpellChecker_metacall".}
proc fcQWebSpellChecker_trS(s: cstring): struct_seaqt_string {.importc: "QWebSpellChecker_tr_s".}
proc fcQWebSpellChecker_trUtf8S(s: cstring): struct_seaqt_string {.importc: "QWebSpellChecker_trUtf8_s".}
proc fcQWebSpellChecker_isContinousSpellCheckingEnabled(self: pointer): bool {.importc: "QWebSpellChecker_isContinousSpellCheckingEnabled".}
proc fcQWebSpellChecker_toggleContinousSpellChecking(self: pointer): void {.importc: "QWebSpellChecker_toggleContinousSpellChecking".}
proc fcQWebSpellChecker_learnWord(self: pointer, word: struct_seaqt_string): void {.importc: "QWebSpellChecker_learnWord".}
proc fcQWebSpellChecker_ignoreWordInSpellDocument(self: pointer, word: struct_seaqt_string): void {.importc: "QWebSpellChecker_ignoreWordInSpellDocument".}
proc fcQWebSpellChecker_checkSpellingOfString(self: pointer, word: struct_seaqt_string, misspellingLocation: ptr cint, misspellingLength: ptr cint): void {.importc: "QWebSpellChecker_checkSpellingOfString".}
proc fcQWebSpellChecker_autoCorrectSuggestionForMisspelledWord(self: pointer, word: struct_seaqt_string): struct_seaqt_string {.importc: "QWebSpellChecker_autoCorrectSuggestionForMisspelledWord".}
proc fcQWebSpellChecker_guessesForWord(self: pointer, word: struct_seaqt_string, context: struct_seaqt_string, guesses: struct_seaqt_array): void {.importc: "QWebSpellChecker_guessesForWord".}
proc fcQWebSpellChecker_isGrammarCheckingEnabled(self: pointer): bool {.importc: "QWebSpellChecker_isGrammarCheckingEnabled".}
proc fcQWebSpellChecker_toggleGrammarChecking(self: pointer): void {.importc: "QWebSpellChecker_toggleGrammarChecking".}
proc fcQWebSpellChecker_checkGrammarOfString(self: pointer, param1: struct_seaqt_string, param2: struct_seaqt_array, badGrammarLocation: ptr cint, badGrammarLength: ptr cint): void {.importc: "QWebSpellChecker_checkGrammarOfString".}
proc fcQWebSpellChecker_trSC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebSpellChecker_tr_s_c".}
proc fcQWebSpellChecker_trSCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebSpellChecker_tr_s_c_n".}
proc fcQWebSpellChecker_trUtf8SC(s: cstring, c: cstring): struct_seaqt_string {.importc: "QWebSpellChecker_trUtf8_s_c".}
proc fcQWebSpellChecker_trUtf8SCN(s: cstring, c: cstring, n: cint): struct_seaqt_string {.importc: "QWebSpellChecker_trUtf8_s_c_n".}
proc fcQWebSpellChecker_protectedbase_sender(self: pointer): pointer {.importc: "QWebSpellChecker_protectedbase_sender".}
proc fcQWebSpellChecker_protectedbase_senderSignalIndex(self: pointer): cint {.importc: "QWebSpellChecker_protectedbase_senderSignalIndex".}
proc fcQWebSpellChecker_protectedbase_receivers(self: pointer, signal: cstring): cint {.importc: "QWebSpellChecker_protectedbase_receivers".}
proc fcQWebSpellChecker_protectedbase_isSignalConnected(self: pointer, signal: pointer): bool {.importc: "QWebSpellChecker_protectedbase_isSignalConnected".}
proc fcQWebSpellChecker_staticMetaObject(): pointer {.importc: "QWebSpellChecker_staticMetaObject".}
proc fcQWebSpellChecker_delete(self: pointer) {.importc: "QWebSpellChecker_delete".}
proc fcQWebKitPlatformPlugin_supportsExtension(self: pointer, param1: cint): bool {.importc: "QWebKitPlatformPlugin_supportsExtension".}
proc fcQWebKitPlatformPlugin_createExtension(self: pointer, param1: cint): pointer {.importc: "QWebKitPlatformPlugin_createExtension".}
proc fcQWebKitPlatformPlugin_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebKitPlatformPlugin_operatorAssign".}
proc fcQWebKitPlatformPlugin_delete(self: pointer) {.importc: "QWebKitPlatformPlugin_delete".}
proc fcQWebSpellCheckerGrammarDetail_location(self: pointer): cint {.importc: "QWebSpellChecker__GrammarDetail_location".}
proc fcQWebSpellCheckerGrammarDetail_setLocation(self: pointer, location: cint): void {.importc: "QWebSpellChecker__GrammarDetail_setLocation".}
proc fcQWebSpellCheckerGrammarDetail_length(self: pointer): cint {.importc: "QWebSpellChecker__GrammarDetail_length".}
proc fcQWebSpellCheckerGrammarDetail_setLength(self: pointer, length: cint): void {.importc: "QWebSpellChecker__GrammarDetail_setLength".}
proc fcQWebSpellCheckerGrammarDetail_guesses(self: pointer): struct_seaqt_array {.importc: "QWebSpellChecker__GrammarDetail_guesses".}
proc fcQWebSpellCheckerGrammarDetail_setGuesses(self: pointer, guesses: struct_seaqt_array): void {.importc: "QWebSpellChecker__GrammarDetail_setGuesses".}
proc fcQWebSpellCheckerGrammarDetail_userDescription(self: pointer): struct_seaqt_string {.importc: "QWebSpellChecker__GrammarDetail_userDescription".}
proc fcQWebSpellCheckerGrammarDetail_setUserDescription(self: pointer, userDescription: struct_seaqt_string): void {.importc: "QWebSpellChecker__GrammarDetail_setUserDescription".}
proc fcQWebSpellCheckerGrammarDetail_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QWebSpellChecker__GrammarDetail_operatorAssign".}
proc fcQWebSpellCheckerGrammarDetail_new(fromVal: pointer): ptr cQWebSpellCheckerGrammarDetail {.importc: "QWebSpellChecker__GrammarDetail_new_from".}
proc fcQWebSpellCheckerGrammarDetail_new2(): ptr cQWebSpellCheckerGrammarDetail {.importc: "QWebSpellChecker__GrammarDetail_new".}
proc fcQWebSpellCheckerGrammarDetail_delete(self: pointer) {.importc: "QWebSpellChecker__GrammarDetail_delete".}

proc itemType*(self: gen_qwebkitplatformplugin_types.QWebSelectData, param1: cint): cint =
  cint(fcQWebSelectData_itemType(self.h, param1))

proc itemText*(self: gen_qwebkitplatformplugin_types.QWebSelectData, index: cint): string =
  let v_ms = fcQWebSelectData_itemText(self.h, index)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc itemToolTip*(self: gen_qwebkitplatformplugin_types.QWebSelectData, index: cint): string =
  let v_ms = fcQWebSelectData_itemToolTip(self.h, index)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc itemIsEnabled*(self: gen_qwebkitplatformplugin_types.QWebSelectData, index: cint): bool =
  fcQWebSelectData_itemIsEnabled(self.h, index)

proc itemIsSelected*(self: gen_qwebkitplatformplugin_types.QWebSelectData, index: cint): bool =
  fcQWebSelectData_itemIsSelected(self.h, index)

proc itemCount*(self: gen_qwebkitplatformplugin_types.QWebSelectData): cint =
  fcQWebSelectData_itemCount(self.h)

proc multiple*(self: gen_qwebkitplatformplugin_types.QWebSelectData): bool =
  fcQWebSelectData_multiple(self.h)

proc backgroundColor*(self: gen_qwebkitplatformplugin_types.QWebSelectData): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQWebSelectData_backgroundColor(self.h))

proc foregroundColor*(self: gen_qwebkitplatformplugin_types.QWebSelectData): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQWebSelectData_foregroundColor(self.h))

proc itemBackgroundColor*(self: gen_qwebkitplatformplugin_types.QWebSelectData, index: cint): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQWebSelectData_itemBackgroundColor(self.h, index))

proc itemForegroundColor*(self: gen_qwebkitplatformplugin_types.QWebSelectData, index: cint): gen_qcolor_types.QColor =
  gen_qcolor_types.QColor(h: fcQWebSelectData_itemForegroundColor(self.h, index))

proc operatorAssign*(self: gen_qwebkitplatformplugin_types.QWebSelectData, fromVal: gen_qwebkitplatformplugin_types.QWebSelectData): void =
  fcQWebSelectData_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qwebkitplatformplugin_types.QWebSelectData) =
  fcQWebSelectData_delete(self.h)
proc metaObject*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebSelectMethod_metaObject(self.h))

proc metacast*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, param1: cstring): pointer =
  fcQWebSelectMethod_metacast(self.h, param1)

proc metacall*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebSelectMethod_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod, s: cstring): string =
  let v_ms = fcQWebSelectMethod_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod, s: cstring): string =
  let v_ms = fcQWebSelectMethod_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc show*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, param1: gen_qwebkitplatformplugin_types.QWebSelectData): void =
  fcQWebSelectMethod_show(self.h, param1.h)

proc hide*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod): void =
  fcQWebSelectMethod_hide(self.h)

proc setGeometry*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, geometry: gen_qrect_types.QRect): void =
  fcQWebSelectMethod_setGeometry(self.h, geometry.h)

proc setFont*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, font: gen_qfont_types.QFont): void =
  fcQWebSelectMethod_setFont(self.h, font.h)

proc selectItem*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, index: cint, allowMultiplySelections: bool, shift: bool): void =
  fcQWebSelectMethod_selectItem(self.h, index, allowMultiplySelections, shift)

type QWebSelectMethodselectItemSlot* = proc(index: cint, allowMultiplySelections: bool, shift: bool)
proc fcQWebSelectMethod_slot_callback_selectItem(slot: int, index: cint, allowMultiplySelections: bool, shift: bool) {.cdecl.} =
  let nimfunc = cast[ptr QWebSelectMethodselectItemSlot](cast[pointer](slot))
  let slotval1 = index

  let slotval2 = allowMultiplySelections

  let slotval3 = shift

  nimfunc[](slotval1, slotval2, slotval3)

proc fcQWebSelectMethod_slot_callback_selectItem_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebSelectMethodselectItemSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onSelectItem*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, slot: QWebSelectMethodselectItemSlot) =
  var tmp = new QWebSelectMethodselectItemSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebSelectMethod_connect_selectItem(self.h, cast[int](addr tmp[]), fcQWebSelectMethod_slot_callback_selectItem, fcQWebSelectMethod_slot_callback_selectItem_release)

proc didHide*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod): void =
  fcQWebSelectMethod_didHide(self.h)

type QWebSelectMethoddidHideSlot* = proc()
proc fcQWebSelectMethod_slot_callback_didHide(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QWebSelectMethoddidHideSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQWebSelectMethod_slot_callback_didHide_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebSelectMethoddidHideSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onDidHide*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, slot: QWebSelectMethoddidHideSlot) =
  var tmp = new QWebSelectMethoddidHideSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebSelectMethod_connect_didHide(self.h, cast[int](addr tmp[]), fcQWebSelectMethod_slot_callback_didHide, fcQWebSelectMethod_slot_callback_didHide_release)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod, s: cstring, c: cstring): string =
  let v_ms = fcQWebSelectMethod_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebSelectMethod_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod, s: cstring, c: cstring): string =
  let v_ms = fcQWebSelectMethod_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebSelectMethod_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebSelectMethod_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod): cint =
  fcQWebSelectMethod_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, signal: cstring): cint =
  fcQWebSelectMethod_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebSelectMethod_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebkitplatformplugin_types.QWebSelectMethod): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebSelectMethod_staticMetaObject())
proc delete*(self: gen_qwebkitplatformplugin_types.QWebSelectMethod) =
  fcQWebSelectMethod_delete(self.h)
proc title*(self: gen_qwebkitplatformplugin_types.QWebNotificationData): string =
  let v_ms = fcQWebNotificationData_title(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc message*(self: gen_qwebkitplatformplugin_types.QWebNotificationData): string =
  let v_ms = fcQWebNotificationData_message(self.h)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc iconUrl*(self: gen_qwebkitplatformplugin_types.QWebNotificationData): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQWebNotificationData_iconUrl(self.h))

proc openerPageUrl*(self: gen_qwebkitplatformplugin_types.QWebNotificationData): gen_qurl_types.QUrl =
  gen_qurl_types.QUrl(h: fcQWebNotificationData_openerPageUrl(self.h))

proc operatorAssign*(self: gen_qwebkitplatformplugin_types.QWebNotificationData, fromVal: gen_qwebkitplatformplugin_types.QWebNotificationData): void =
  fcQWebNotificationData_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qwebkitplatformplugin_types.QWebNotificationData) =
  fcQWebNotificationData_delete(self.h)
proc metaObject*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebNotificationPresenter_metaObject(self.h))

proc metacast*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, param1: cstring): pointer =
  fcQWebNotificationPresenter_metacast(self.h, param1)

proc metacall*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebNotificationPresenter_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter, s: cstring): string =
  let v_ms = fcQWebNotificationPresenter_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter, s: cstring): string =
  let v_ms = fcQWebNotificationPresenter_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc showNotification*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, param1: gen_qwebkitplatformplugin_types.QWebNotificationData): void =
  fcQWebNotificationPresenter_showNotification(self.h, param1.h)

proc notificationClosed*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter): void =
  fcQWebNotificationPresenter_notificationClosed(self.h)

type QWebNotificationPresenternotificationClosedSlot* = proc()
proc fcQWebNotificationPresenter_slot_callback_notificationClosed(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QWebNotificationPresenternotificationClosedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQWebNotificationPresenter_slot_callback_notificationClosed_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebNotificationPresenternotificationClosedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onNotificationClosed*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, slot: QWebNotificationPresenternotificationClosedSlot) =
  var tmp = new QWebNotificationPresenternotificationClosedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebNotificationPresenter_connect_notificationClosed(self.h, cast[int](addr tmp[]), fcQWebNotificationPresenter_slot_callback_notificationClosed, fcQWebNotificationPresenter_slot_callback_notificationClosed_release)

proc notificationClicked*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter): void =
  fcQWebNotificationPresenter_notificationClicked(self.h)

type QWebNotificationPresenternotificationClickedSlot* = proc()
proc fcQWebNotificationPresenter_slot_callback_notificationClicked(slot: int) {.cdecl.} =
  let nimfunc = cast[ptr QWebNotificationPresenternotificationClickedSlot](cast[pointer](slot))
  nimfunc[]()

proc fcQWebNotificationPresenter_slot_callback_notificationClicked_release(slot: int) {.cdecl.} =
  let nimfunc = cast[ref QWebNotificationPresenternotificationClickedSlot](cast[pointer](slot))
  GC_unref(nimfunc)

proc onNotificationClicked*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, slot: QWebNotificationPresenternotificationClickedSlot) =
  var tmp = new QWebNotificationPresenternotificationClickedSlot
  tmp[] = slot
  GC_ref(tmp)
  fcQWebNotificationPresenter_connect_notificationClicked(self.h, cast[int](addr tmp[]), fcQWebNotificationPresenter_slot_callback_notificationClicked, fcQWebNotificationPresenter_slot_callback_notificationClicked_release)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter, s: cstring, c: cstring): string =
  let v_ms = fcQWebNotificationPresenter_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebNotificationPresenter_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter, s: cstring, c: cstring): string =
  let v_ms = fcQWebNotificationPresenter_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebNotificationPresenter_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebNotificationPresenter_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter): cint =
  fcQWebNotificationPresenter_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, signal: cstring): cint =
  fcQWebNotificationPresenter_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebNotificationPresenter_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebkitplatformplugin_types.QWebNotificationPresenter): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebNotificationPresenter_staticMetaObject())
proc delete*(self: gen_qwebkitplatformplugin_types.QWebNotificationPresenter) =
  fcQWebNotificationPresenter_delete(self.h)
proc metaObject*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebHapticFeedbackPlayer_metaObject(self.h))

proc metacast*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, param1: cstring): pointer =
  fcQWebHapticFeedbackPlayer_metacast(self.h, param1)

proc metacall*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebHapticFeedbackPlayer_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, s: cstring): string =
  let v_ms = fcQWebHapticFeedbackPlayer_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, s: cstring): string =
  let v_ms = fcQWebHapticFeedbackPlayer_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc playHapticFeedback*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, param1: cint, hapticType: openArray[char], param3: cint): void =
  fcQWebHapticFeedbackPlayer_playHapticFeedback(self.h, cint(param1), struct_seaqt_string(data: if len(hapticType) > 0: addr hapticType[0] else: nil, len: csize_t(len(hapticType))), cint(param3))

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, s: cstring, c: cstring): string =
  let v_ms = fcQWebHapticFeedbackPlayer_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebHapticFeedbackPlayer_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, s: cstring, c: cstring): string =
  let v_ms = fcQWebHapticFeedbackPlayer_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebHapticFeedbackPlayer_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebHapticFeedbackPlayer_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer): cint =
  fcQWebHapticFeedbackPlayer_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, signal: cstring): cint =
  fcQWebHapticFeedbackPlayer_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebHapticFeedbackPlayer_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebHapticFeedbackPlayer_staticMetaObject())
proc delete*(self: gen_qwebkitplatformplugin_types.QWebHapticFeedbackPlayer) =
  fcQWebHapticFeedbackPlayer_delete(self.h)
proc metaObject*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebTouchModifier_metaObject(self.h))

proc metacast*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier, param1: cstring): pointer =
  fcQWebTouchModifier_metacast(self.h, param1)

proc metacall*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebTouchModifier_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier, s: cstring): string =
  let v_ms = fcQWebTouchModifier_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier, s: cstring): string =
  let v_ms = fcQWebTouchModifier_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc hitTestPaddingForTouch*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier, param1: cint): cuint =
  fcQWebTouchModifier_hitTestPaddingForTouch(self.h, cint(param1))

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier, s: cstring, c: cstring): string =
  let v_ms = fcQWebTouchModifier_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebTouchModifier_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier, s: cstring, c: cstring): string =
  let v_ms = fcQWebTouchModifier_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebTouchModifier_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebTouchModifier_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier): cint =
  fcQWebTouchModifier_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier, signal: cstring): cint =
  fcQWebTouchModifier_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebTouchModifier_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebkitplatformplugin_types.QWebTouchModifier): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebTouchModifier_staticMetaObject())
proc delete*(self: gen_qwebkitplatformplugin_types.QWebTouchModifier) =
  fcQWebTouchModifier_delete(self.h)
proc metaObject*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebSpellChecker_metaObject(self.h))

proc metacast*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, param1: cstring): pointer =
  fcQWebSpellChecker_metacast(self.h, param1)

proc metacall*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, param1: cint, param2: cint, param3: pointer): cint =
  fcQWebSpellChecker_metacall(self.h, cint(param1), param2, param3)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker, s: cstring): string =
  let v_ms = fcQWebSpellChecker_trS(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker, s: cstring): string =
  let v_ms = fcQWebSpellChecker_trUtf8S(s)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc isContinousSpellCheckingEnabled*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): bool =
  fcQWebSpellChecker_isContinousSpellCheckingEnabled(self.h)

proc toggleContinousSpellChecking*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): void =
  fcQWebSpellChecker_toggleContinousSpellChecking(self.h)

proc learnWord*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, word: openArray[char]): void =
  fcQWebSpellChecker_learnWord(self.h, struct_seaqt_string(data: if len(word) > 0: addr word[0] else: nil, len: csize_t(len(word))))

proc ignoreWordInSpellDocument*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, word: openArray[char]): void =
  fcQWebSpellChecker_ignoreWordInSpellDocument(self.h, struct_seaqt_string(data: if len(word) > 0: addr word[0] else: nil, len: csize_t(len(word))))

proc checkSpellingOfString*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, word: openArray[char], misspellingLocation: ptr cint, misspellingLength: ptr cint): void =
  fcQWebSpellChecker_checkSpellingOfString(self.h, struct_seaqt_string(data: if len(word) > 0: addr word[0] else: nil, len: csize_t(len(word))), misspellingLocation, misspellingLength)

proc autoCorrectSuggestionForMisspelledWord*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, word: openArray[char]): string =
  let v_ms = fcQWebSpellChecker_autoCorrectSuggestionForMisspelledWord(self.h, struct_seaqt_string(data: if len(word) > 0: addr word[0] else: nil, len: csize_t(len(word))))
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc guessesForWord*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, word: openArray[char], context: openArray[char], guesses: openArray[string]): void =
  var guesses_CArray = newSeq[struct_seaqt_string](len(guesses))
  for i in 0..<len(guesses):
    guesses_CArray[i] = struct_seaqt_string(data: if len(guesses[i]) > 0: addr guesses[i][0] else: nil, len: csize_t(len(guesses[i])))

  fcQWebSpellChecker_guessesForWord(self.h, struct_seaqt_string(data: if len(word) > 0: addr word[0] else: nil, len: csize_t(len(word))), struct_seaqt_string(data: if len(context) > 0: addr context[0] else: nil, len: csize_t(len(context))), struct_seaqt_array(len: csize_t(len(guesses)), data: if len(guesses) == 0: nil else: addr(guesses_CArray[0])))

proc isGrammarCheckingEnabled*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): bool =
  fcQWebSpellChecker_isGrammarCheckingEnabled(self.h)

proc toggleGrammarChecking*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): void =
  fcQWebSpellChecker_toggleGrammarChecking(self.h)

proc checkGrammarOfString*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, param1: openArray[char], param2: openArray[gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail], badGrammarLocation: ptr cint, badGrammarLength: ptr cint): void =
  var param2_CArray = newSeq[pointer](len(param2))
  for i in 0..<len(param2):
    param2_CArray[i] = param2[i].h

  fcQWebSpellChecker_checkGrammarOfString(self.h, struct_seaqt_string(data: if len(param1) > 0: addr param1[0] else: nil, len: csize_t(len(param1))), struct_seaqt_array(len: csize_t(len(param2)), data: if len(param2) == 0: nil else: addr(param2_CArray[0])), badGrammarLocation, badGrammarLength)

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker, s: cstring, c: cstring): string =
  let v_ms = fcQWebSpellChecker_trSC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc tr*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebSpellChecker_trSCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker, s: cstring, c: cstring): string =
  let v_ms = fcQWebSpellChecker_trUtf8SC(s, c)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc trUtf8*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker, s: cstring, c: cstring, n: cint): string =
  let v_ms = fcQWebSpellChecker_trUtf8SCN(s, c, n)
  let vx_ret = string.fromBytes(v_ms)
  c_free(v_ms.data)
  vx_ret

proc sender*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebSpellChecker_protectedbase_sender(self.h))

proc senderSignalIndex*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker): cint =
  fcQWebSpellChecker_protectedbase_senderSignalIndex(self.h)

proc receivers*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, signal: cstring): cint =
  fcQWebSpellChecker_protectedbase_receivers(self.h, signal)

proc isSignalConnected*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker, signal: gen_qmetaobject_types.QMetaMethod): bool =
  fcQWebSpellChecker_protectedbase_isSignalConnected(self.h, signal.h)

proc staticMetaObject*(_: type gen_qwebkitplatformplugin_types.QWebSpellChecker): gen_qobjectdefs_types.QMetaObject =
  gen_qobjectdefs_types.QMetaObject(h: fcQWebSpellChecker_staticMetaObject())
proc delete*(self: gen_qwebkitplatformplugin_types.QWebSpellChecker) =
  fcQWebSpellChecker_delete(self.h)
proc supportsExtension*(self: gen_qwebkitplatformplugin_types.QWebKitPlatformPlugin, param1: cint): bool =
  fcQWebKitPlatformPlugin_supportsExtension(self.h, cint(param1))

proc createExtension*(self: gen_qwebkitplatformplugin_types.QWebKitPlatformPlugin, param1: cint): gen_qobject_types.QObject =
  gen_qobject_types.QObject(h: fcQWebKitPlatformPlugin_createExtension(self.h, cint(param1)))

proc operatorAssign*(self: gen_qwebkitplatformplugin_types.QWebKitPlatformPlugin, fromVal: gen_qwebkitplatformplugin_types.QWebKitPlatformPlugin): void =
  fcQWebKitPlatformPlugin_operatorAssign(self.h, fromVal.h)

proc delete*(self: gen_qwebkitplatformplugin_types.QWebKitPlatformPlugin) =
  fcQWebKitPlatformPlugin_delete(self.h)
proc location*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): cint =
  fcQWebSpellCheckerGrammarDetail_location(self.h)

proc setLocation*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail, location: cint): void =
  fcQWebSpellCheckerGrammarDetail_setLocation(self.h, location)

proc length*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): cint =
  fcQWebSpellCheckerGrammarDetail_length(self.h)

proc setLength*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail, length: cint): void =
  fcQWebSpellCheckerGrammarDetail_setLength(self.h, length)

proc guesses*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): seq[string] =
  var vguesses_ma = fcQWebSpellCheckerGrammarDetail_guesses(self.h)
  var vguessesx_ret = newSeq[string](int(vguesses_ma.len))
  let vguesses_outCast = cast[ptr UncheckedArray[struct_seaqt_string]](vguesses_ma.data)
  for i in 0 ..< vguesses_ma.len:
    let vguesses_lv_ms = vguesses_outCast[i]
    let vguesses_lvx_ret = string.fromBytes(vguesses_lv_ms)
    c_free(vguesses_lv_ms.data)
    vguessesx_ret[i] = vguesses_lvx_ret
  c_free(vguesses_ma.data)
  vguessesx_ret

proc setGuesses*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail, guesses: openArray[string]): void =
  var guesses_CArray = newSeq[struct_seaqt_string](len(guesses))
  for i in 0..<len(guesses):
    guesses_CArray[i] = struct_seaqt_string(data: if len(guesses[i]) > 0: addr guesses[i][0] else: nil, len: csize_t(len(guesses[i])))

  fcQWebSpellCheckerGrammarDetail_setGuesses(self.h, struct_seaqt_array(len: csize_t(len(guesses)), data: if len(guesses) == 0: nil else: addr(guesses_CArray[0])))

proc userDescription*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): string =
  let vuserDescription_ms = fcQWebSpellCheckerGrammarDetail_userDescription(self.h)
  let vuserDescriptionx_ret = string.fromBytes(vuserDescription_ms)
  c_free(vuserDescription_ms.data)
  vuserDescriptionx_ret

proc setUserDescription*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail, userDescription: openArray[char]): void =
  fcQWebSpellCheckerGrammarDetail_setUserDescription(self.h, struct_seaqt_string(data: if len(userDescription) > 0: addr userDescription[0] else: nil, len: csize_t(len(userDescription))))

proc operatorAssign*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail, fromVal: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): void =
  fcQWebSpellCheckerGrammarDetail_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail,
    fromVal: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail =
  let tmp = gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail(h: fcQWebSpellCheckerGrammarDetail_new(fromVal.h))
  tmp
proc create*(T: type gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail): gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail =
  let tmp = gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail(h: fcQWebSpellCheckerGrammarDetail_new2())
  tmp
proc delete*(self: gen_qwebkitplatformplugin_types.QWebSpellCheckerGrammarDetail) =
  fcQWebSpellCheckerGrammarDetail_delete(self.h)
