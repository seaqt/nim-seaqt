#pragma once
#ifndef SEAQT_QTWEBKITWIDGETS_GEN_QWEBPAGE_H
#define SEAQT_QTWEBKITWIDGETS_GEN_QWEBPAGE_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#pragma GCC diagnostic ignored "-Wdeprecated-declarations"

#include "../libseaqt-runtime.h"

#ifdef __cplusplus
extern "C" {
#endif

#ifdef __cplusplus
class QAction;
class QChildEvent;
class QContextMenuEvent;
class QEvent;
class QMenu;
class QMetaMethod;
class QMetaObject;
class QNetworkAccessManager;
class QNetworkReply;
class QNetworkRequest;
class QObject;
class QPalette;
class QPoint;
class QRect;
class QSize;
class QSizeF;
class QTimerEvent;
class QUndoStack;
class QUrl;
class QVariant;
class QWebElement;
class QWebFrame;
class QWebFullScreenRequest;
class QWebHistory;
class QWebHistoryItem;
class QWebPage;
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ChooseMultipleFilesExtensionOption)
typedef QWebPage::ChooseMultipleFilesExtensionOption QWebPage__ChooseMultipleFilesExtensionOption;
#else
class QWebPage__ChooseMultipleFilesExtensionOption;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ChooseMultipleFilesExtensionReturn)
typedef QWebPage::ChooseMultipleFilesExtensionReturn QWebPage__ChooseMultipleFilesExtensionReturn;
#else
class QWebPage__ChooseMultipleFilesExtensionReturn;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ErrorPageExtensionOption)
typedef QWebPage::ErrorPageExtensionOption QWebPage__ErrorPageExtensionOption;
#else
class QWebPage__ErrorPageExtensionOption;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ErrorPageExtensionReturn)
typedef QWebPage::ErrorPageExtensionReturn QWebPage__ErrorPageExtensionReturn;
#else
class QWebPage__ErrorPageExtensionReturn;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ExtensionOption)
typedef QWebPage::ExtensionOption QWebPage__ExtensionOption;
#else
class QWebPage__ExtensionOption;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ExtensionReturn)
typedef QWebPage::ExtensionReturn QWebPage__ExtensionReturn;
#else
class QWebPage__ExtensionReturn;
#endif
#if defined(WORKAROUND_INNER_CLASS_DEFINITION_QWebPage__ViewportAttributes)
typedef QWebPage::ViewportAttributes QWebPage__ViewportAttributes;
#else
class QWebPage__ViewportAttributes;
#endif
class QWebPluginFactory;
class QWebSecurityOrigin;
class QWebSettings;
class QWidget;
#else
typedef struct QAction QAction;
typedef struct QChildEvent QChildEvent;
typedef struct QContextMenuEvent QContextMenuEvent;
typedef struct QEvent QEvent;
typedef struct QMenu QMenu;
typedef struct QMetaMethod QMetaMethod;
typedef struct QMetaObject QMetaObject;
typedef struct QNetworkAccessManager QNetworkAccessManager;
typedef struct QNetworkReply QNetworkReply;
typedef struct QNetworkRequest QNetworkRequest;
typedef struct QObject QObject;
typedef struct QPalette QPalette;
typedef struct QPoint QPoint;
typedef struct QRect QRect;
typedef struct QSize QSize;
typedef struct QSizeF QSizeF;
typedef struct QTimerEvent QTimerEvent;
typedef struct QUndoStack QUndoStack;
typedef struct QUrl QUrl;
typedef struct QVariant QVariant;
typedef struct QWebElement QWebElement;
typedef struct QWebFrame QWebFrame;
typedef struct QWebFullScreenRequest QWebFullScreenRequest;
typedef struct QWebHistory QWebHistory;
typedef struct QWebHistoryItem QWebHistoryItem;
typedef struct QWebPage QWebPage;
typedef struct QWebPage__ChooseMultipleFilesExtensionOption QWebPage__ChooseMultipleFilesExtensionOption;
typedef struct QWebPage__ChooseMultipleFilesExtensionReturn QWebPage__ChooseMultipleFilesExtensionReturn;
typedef struct QWebPage__ErrorPageExtensionOption QWebPage__ErrorPageExtensionOption;
typedef struct QWebPage__ErrorPageExtensionReturn QWebPage__ErrorPageExtensionReturn;
typedef struct QWebPage__ExtensionOption QWebPage__ExtensionOption;
typedef struct QWebPage__ExtensionReturn QWebPage__ExtensionReturn;
typedef struct QWebPage__ViewportAttributes QWebPage__ViewportAttributes;
typedef struct QWebPluginFactory QWebPluginFactory;
typedef struct QWebSecurityOrigin QWebSecurityOrigin;
typedef struct QWebSettings QWebSettings;
typedef struct QWidget QWidget;
#endif

typedef struct VirtualQWebPage VirtualQWebPage;
typedef struct QWebPage_VTable{
	void (*destructor)(VirtualQWebPage* self);
	QMetaObject* (*metaObject)(const VirtualQWebPage* self);
	void* (*metacast)(VirtualQWebPage* self, const char* param1);
	int (*metacall)(VirtualQWebPage* self, int param1, int param2, void** param3);
	void (*triggerAction)(VirtualQWebPage* self, int action, bool checked);
	bool (*event)(VirtualQWebPage* self, QEvent* param1);
	bool (*extension)(VirtualQWebPage* self, int extension, QWebPage__ExtensionOption* option, QWebPage__ExtensionReturn* output);
	bool (*supportsExtension)(const VirtualQWebPage* self, int extension);
	bool (*shouldInterruptJavaScript)(VirtualQWebPage* self);
	QWebPage* (*createWindow)(VirtualQWebPage* self, int type);
	QObject* (*createPlugin)(VirtualQWebPage* self, struct seaqt_string classid, QUrl* url, struct seaqt_array /* of struct seaqt_string */  paramNames, struct seaqt_array /* of struct seaqt_string */  paramValues);
	bool (*acceptNavigationRequest)(VirtualQWebPage* self, QWebFrame* frame, QNetworkRequest* request, int type);
	struct seaqt_string (*chooseFile)(VirtualQWebPage* self, QWebFrame* originatingFrame, struct seaqt_string oldFile);
	void (*javaScriptAlert)(VirtualQWebPage* self, QWebFrame* originatingFrame, struct seaqt_string msg);
	bool (*javaScriptConfirm)(VirtualQWebPage* self, QWebFrame* originatingFrame, struct seaqt_string msg);
	void (*javaScriptConsoleMessage)(VirtualQWebPage* self, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
	struct seaqt_string (*userAgentForUrl)(const VirtualQWebPage* self, QUrl* url);
	bool (*eventFilter)(VirtualQWebPage* self, QObject* watched, QEvent* event);
	void (*timerEvent)(VirtualQWebPage* self, QTimerEvent* event);
	void (*childEvent)(VirtualQWebPage* self, QChildEvent* event);
	void (*customEvent)(VirtualQWebPage* self, QEvent* event);
	void (*connectNotify)(VirtualQWebPage* self, QMetaMethod* signal);
	void (*disconnectNotify)(VirtualQWebPage* self, QMetaMethod* signal);
}QWebPage_VTable;

void* QWebPage_vdata(VirtualQWebPage* self);
VirtualQWebPage* vdata_QWebPage(void* vdata);

VirtualQWebPage* QWebPage_new(const QWebPage_VTable* vtbl, size_t vdata);
VirtualQWebPage* QWebPage_new_parent(const QWebPage_VTable* vtbl, size_t vdata, QObject* parent);

void QWebPage_virtbase(QWebPage* src, QObject** outptr_QObject);
QMetaObject* QWebPage_metaObject(const QWebPage* self);
void* QWebPage_metacast(QWebPage* self, const char* param1);
int QWebPage_metacall(QWebPage* self, int param1, int param2, void** param3);
struct seaqt_string QWebPage_tr_s(const char* s);
struct seaqt_string QWebPage_trUtf8_s(const char* s);
QWebFrame* QWebPage_mainFrame(const QWebPage* self);
QWebFrame* QWebPage_currentFrame(const QWebPage* self);
QWebFrame* QWebPage_frameAt(const QWebPage* self, QPoint* pos);
QWebHistory* QWebPage_history(const QWebPage* self);
QWebSettings* QWebPage_settings(const QWebPage* self);
void QWebPage_setView(QWebPage* self, QWidget* view);
QWidget* QWebPage_view(const QWebPage* self);
bool QWebPage_isModified(const QWebPage* self);
QUndoStack* QWebPage_undoStack(const QWebPage* self);
void QWebPage_setNetworkAccessManager(QWebPage* self, QNetworkAccessManager* manager);
QNetworkAccessManager* QWebPage_networkAccessManager(const QWebPage* self);
void QWebPage_setPluginFactory(QWebPage* self, QWebPluginFactory* factory);
QWebPluginFactory* QWebPage_pluginFactory(const QWebPage* self);
unsigned long long QWebPage_totalBytes(const QWebPage* self);
unsigned long long QWebPage_bytesReceived(const QWebPage* self);
int QWebPage_visibilityState(const QWebPage* self);
void QWebPage_setVisibilityState(QWebPage* self, int visibilityState);
bool QWebPage_recentlyAudible(const QWebPage* self);
bool QWebPage_hasSelection(const QWebPage* self);
struct seaqt_string QWebPage_selectedText(const QWebPage* self);
struct seaqt_string QWebPage_selectedHtml(const QWebPage* self);
QAction* QWebPage_action(const QWebPage* self, int action);
QAction* QWebPage_customAction(const QWebPage* self, int action);
void QWebPage_triggerAction(QWebPage* self, int action, bool checked);
void QWebPage_setDevicePixelRatio(QWebPage* self, double ratio);
double QWebPage_devicePixelRatio(const QWebPage* self);
void QWebPage_resetDevicePixelRatio(QWebPage* self);
QSize* QWebPage_viewportSize(const QWebPage* self);
void QWebPage_setViewportSize(const QWebPage* self, QSize* size);
QWebPage__ViewportAttributes* QWebPage_viewportAttributesForSize(const QWebPage* self, QSize* availableSize);
QSize* QWebPage_preferredContentsSize(const QWebPage* self);
void QWebPage_setPreferredContentsSize(const QWebPage* self, QSize* size);
void QWebPage_setActualVisibleContentRect(const QWebPage* self, QRect* rect);
bool QWebPage_event(QWebPage* self, QEvent* param1);
bool QWebPage_focusNextPrevChild(QWebPage* self, bool next);
QVariant* QWebPage_inputMethodQuery(const QWebPage* self, int property);
bool QWebPage_findText_subString(QWebPage* self, struct seaqt_string subString);
void QWebPage_setForwardUnsupportedContent(QWebPage* self, bool forward);
bool QWebPage_forwardUnsupportedContent(const QWebPage* self);
void QWebPage_setLinkDelegationPolicy(QWebPage* self, int policy);
int QWebPage_linkDelegationPolicy(const QWebPage* self);
void QWebPage_setPalette(QWebPage* self, QPalette* palette);
QPalette* QWebPage_palette(const QWebPage* self);
void QWebPage_setContentEditable(QWebPage* self, bool editable);
bool QWebPage_isContentEditable(const QWebPage* self);
bool QWebPage_swallowContextMenuEvent(QWebPage* self, QContextMenuEvent* event);
void QWebPage_updatePositionDependentActions(QWebPage* self, QPoint* pos);
QMenu* QWebPage_createStandardContextMenu(QWebPage* self);
void QWebPage_setFeaturePermission(QWebPage* self, QWebFrame* frame, int feature, int policy);
struct seaqt_array /* of struct seaqt_string */  QWebPage_supportedContentTypes(const QWebPage* self);
bool QWebPage_supportsContentType(const QWebPage* self, struct seaqt_string mimeType);
bool QWebPage_extension(QWebPage* self, int extension, QWebPage__ExtensionOption* option, QWebPage__ExtensionReturn* output);
bool QWebPage_supportsExtension(const QWebPage* self, int extension);
bool QWebPage_shouldInterruptJavaScript(QWebPage* self);
void QWebPage_loadStarted(QWebPage* self);
void QWebPage_connect_loadStarted(QWebPage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebPage_loadProgress(QWebPage* self, int progress);
void QWebPage_connect_loadProgress(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, int), void (*release)(intptr_t));
void QWebPage_loadFinished(QWebPage* self, bool ok);
void QWebPage_connect_loadFinished(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebPage_linkHovered(QWebPage* self, struct seaqt_string link, struct seaqt_string title, struct seaqt_string textContent);
void QWebPage_connect_linkHovered(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, struct seaqt_string, struct seaqt_string, struct seaqt_string), void (*release)(intptr_t));
void QWebPage_statusBarMessage(QWebPage* self, struct seaqt_string text);
void QWebPage_connect_statusBarMessage(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, struct seaqt_string), void (*release)(intptr_t));
void QWebPage_selectionChanged(QWebPage* self);
void QWebPage_connect_selectionChanged(QWebPage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebPage_frameCreated(QWebPage* self, QWebFrame* frame);
void QWebPage_connect_frameCreated(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*), void (*release)(intptr_t));
void QWebPage_geometryChangeRequested(QWebPage* self, QRect* geom);
void QWebPage_connect_geometryChangeRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QRect*), void (*release)(intptr_t));
void QWebPage_repaintRequested(QWebPage* self, QRect* dirtyRect);
void QWebPage_connect_repaintRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QRect*), void (*release)(intptr_t));
void QWebPage_scrollRequested(QWebPage* self, int dx, int dy, QRect* scrollViewRect);
void QWebPage_connect_scrollRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, int, int, QRect*), void (*release)(intptr_t));
void QWebPage_windowCloseRequested(QWebPage* self);
void QWebPage_connect_windowCloseRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebPage_printRequested(QWebPage* self, QWebFrame* frame);
void QWebPage_connect_printRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*), void (*release)(intptr_t));
void QWebPage_linkClicked(QWebPage* self, QUrl* url);
void QWebPage_connect_linkClicked(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*), void (*release)(intptr_t));
void QWebPage_toolBarVisibilityChangeRequested(QWebPage* self, bool visible);
void QWebPage_connect_toolBarVisibilityChangeRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebPage_statusBarVisibilityChangeRequested(QWebPage* self, bool visible);
void QWebPage_connect_statusBarVisibilityChangeRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebPage_menuBarVisibilityChangeRequested(QWebPage* self, bool visible);
void QWebPage_connect_menuBarVisibilityChangeRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebPage_unsupportedContent(QWebPage* self, QNetworkReply* reply);
void QWebPage_connect_unsupportedContent(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QNetworkReply*), void (*release)(intptr_t));
void QWebPage_downloadRequested(QWebPage* self, QNetworkRequest* request);
void QWebPage_connect_downloadRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QNetworkRequest*), void (*release)(intptr_t));
void QWebPage_focusedElementChanged(QWebPage* self, QWebElement* element);
void QWebPage_connect_focusedElementChanged(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebElement*), void (*release)(intptr_t));
void QWebPage_microFocusChanged(QWebPage* self);
void QWebPage_connect_microFocusChanged(QWebPage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebPage_contentsChanged(QWebPage* self);
void QWebPage_connect_contentsChanged(QWebPage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebPage_databaseQuotaExceeded(QWebPage* self, QWebFrame* frame, struct seaqt_string databaseName);
void QWebPage_connect_databaseQuotaExceeded(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*, struct seaqt_string), void (*release)(intptr_t));
void QWebPage_applicationCacheQuotaExceeded(QWebPage* self, QWebSecurityOrigin* origin, unsigned long long defaultOriginQuota, unsigned long long totalSpaceNeeded);
void QWebPage_connect_applicationCacheQuotaExceeded(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebSecurityOrigin*, unsigned long long, unsigned long long), void (*release)(intptr_t));
void QWebPage_saveFrameStateRequested(QWebPage* self, QWebFrame* frame, QWebHistoryItem* item);
void QWebPage_connect_saveFrameStateRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*, QWebHistoryItem*), void (*release)(intptr_t));
void QWebPage_restoreFrameStateRequested(QWebPage* self, QWebFrame* frame);
void QWebPage_connect_restoreFrameStateRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*), void (*release)(intptr_t));
void QWebPage_viewportChangeRequested(QWebPage* self);
void QWebPage_connect_viewportChangeRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebPage_featurePermissionRequested(QWebPage* self, QWebFrame* frame, int feature);
void QWebPage_connect_featurePermissionRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*, int), void (*release)(intptr_t));
void QWebPage_featurePermissionRequestCanceled(QWebPage* self, QWebFrame* frame, int feature);
void QWebPage_connect_featurePermissionRequestCanceled(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFrame*, int), void (*release)(intptr_t));
void QWebPage_fullScreenRequested(QWebPage* self, QWebFullScreenRequest* fullScreenRequest);
void QWebPage_connect_fullScreenRequested(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, QWebFullScreenRequest*), void (*release)(intptr_t));
void QWebPage_consoleMessageReceived(QWebPage* self, int source, int level, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
void QWebPage_connect_consoleMessageReceived(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, int, int, struct seaqt_string, int, struct seaqt_string), void (*release)(intptr_t));
void QWebPage_recentlyAudibleChanged(QWebPage* self, bool recentlyAudible);
void QWebPage_connect_recentlyAudibleChanged(QWebPage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
QWebPage* QWebPage_createWindow(QWebPage* self, int type);
QObject* QWebPage_createPlugin(QWebPage* self, struct seaqt_string classid, QUrl* url, struct seaqt_array /* of struct seaqt_string */  paramNames, struct seaqt_array /* of struct seaqt_string */  paramValues);
bool QWebPage_acceptNavigationRequest(QWebPage* self, QWebFrame* frame, QNetworkRequest* request, int type);
struct seaqt_string QWebPage_chooseFile(QWebPage* self, QWebFrame* originatingFrame, struct seaqt_string oldFile);
void QWebPage_javaScriptAlert(QWebPage* self, QWebFrame* originatingFrame, struct seaqt_string msg);
bool QWebPage_javaScriptConfirm(QWebPage* self, QWebFrame* originatingFrame, struct seaqt_string msg);
void QWebPage_javaScriptConsoleMessage(QWebPage* self, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
struct seaqt_string QWebPage_userAgentForUrl(const QWebPage* self, QUrl* url);
struct seaqt_string QWebPage_tr_s_c(const char* s, const char* c);
struct seaqt_string QWebPage_tr_s_c_n(const char* s, const char* c, int n);
struct seaqt_string QWebPage_trUtf8_s_c(const char* s, const char* c);
struct seaqt_string QWebPage_trUtf8_s_c_n(const char* s, const char* c, int n);
bool QWebPage_findText_subString_options(QWebPage* self, struct seaqt_string subString, int options);

QMetaObject* QWebPage_virtualbase_metaObject(const VirtualQWebPage* self);
void* QWebPage_virtualbase_metacast(VirtualQWebPage* self, const char* param1);
int QWebPage_virtualbase_metacall(VirtualQWebPage* self, int param1, int param2, void** param3);
void QWebPage_virtualbase_triggerAction(VirtualQWebPage* self, int action, bool checked);
bool QWebPage_virtualbase_event(VirtualQWebPage* self, QEvent* param1);
bool QWebPage_virtualbase_extension(VirtualQWebPage* self, int extension, QWebPage__ExtensionOption* option, QWebPage__ExtensionReturn* output);
bool QWebPage_virtualbase_supportsExtension(const VirtualQWebPage* self, int extension);
bool QWebPage_virtualbase_shouldInterruptJavaScript(VirtualQWebPage* self);
QWebPage* QWebPage_virtualbase_createWindow(VirtualQWebPage* self, int type);
QObject* QWebPage_virtualbase_createPlugin(VirtualQWebPage* self, struct seaqt_string classid, QUrl* url, struct seaqt_array /* of struct seaqt_string */  paramNames, struct seaqt_array /* of struct seaqt_string */  paramValues);
bool QWebPage_virtualbase_acceptNavigationRequest(VirtualQWebPage* self, QWebFrame* frame, QNetworkRequest* request, int type);
struct seaqt_string QWebPage_virtualbase_chooseFile(VirtualQWebPage* self, QWebFrame* originatingFrame, struct seaqt_string oldFile);
void QWebPage_virtualbase_javaScriptAlert(VirtualQWebPage* self, QWebFrame* originatingFrame, struct seaqt_string msg);
bool QWebPage_virtualbase_javaScriptConfirm(VirtualQWebPage* self, QWebFrame* originatingFrame, struct seaqt_string msg);
void QWebPage_virtualbase_javaScriptConsoleMessage(VirtualQWebPage* self, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
struct seaqt_string QWebPage_virtualbase_userAgentForUrl(const VirtualQWebPage* self, QUrl* url);
bool QWebPage_virtualbase_eventFilter(VirtualQWebPage* self, QObject* watched, QEvent* event);
void QWebPage_virtualbase_timerEvent(VirtualQWebPage* self, QTimerEvent* event);
void QWebPage_virtualbase_childEvent(VirtualQWebPage* self, QChildEvent* event);
void QWebPage_virtualbase_customEvent(VirtualQWebPage* self, QEvent* event);
void QWebPage_virtualbase_connectNotify(VirtualQWebPage* self, QMetaMethod* signal);
void QWebPage_virtualbase_disconnectNotify(VirtualQWebPage* self, QMetaMethod* signal);

QObject* QWebPage_protectedbase_sender(const VirtualQWebPage* self);
int QWebPage_protectedbase_senderSignalIndex(const VirtualQWebPage* self);
int QWebPage_protectedbase_receivers(const VirtualQWebPage* self, const char* signal);
bool QWebPage_protectedbase_isSignalConnected(const VirtualQWebPage* self, QMetaMethod* signal);

const QMetaObject* QWebPage_staticMetaObject();
void QWebPage_delete(QWebPage* self);

QWebPage__ViewportAttributes* QWebPage__ViewportAttributes_new();
QWebPage__ViewportAttributes* QWebPage__ViewportAttributes_new_from(QWebPage__ViewportAttributes* from);

void QWebPage__ViewportAttributes_operatorAssign(QWebPage__ViewportAttributes* self, QWebPage__ViewportAttributes* from);
double QWebPage__ViewportAttributes_initialScaleFactor(const QWebPage__ViewportAttributes* self);
double QWebPage__ViewportAttributes_minimumScaleFactor(const QWebPage__ViewportAttributes* self);
double QWebPage__ViewportAttributes_maximumScaleFactor(const QWebPage__ViewportAttributes* self);
double QWebPage__ViewportAttributes_devicePixelRatio(const QWebPage__ViewportAttributes* self);
bool QWebPage__ViewportAttributes_isUserScalable(const QWebPage__ViewportAttributes* self);
bool QWebPage__ViewportAttributes_isValid(const QWebPage__ViewportAttributes* self);
QSizeF* QWebPage__ViewportAttributes_size(const QWebPage__ViewportAttributes* self);

void QWebPage__ViewportAttributes_delete(QWebPage__ViewportAttributes* self);

QWebPage__ExtensionOption* QWebPage__ExtensionOption_new(QWebPage__ExtensionOption* from);

void QWebPage__ExtensionOption_operatorAssign(QWebPage__ExtensionOption* self, QWebPage__ExtensionOption* from);

void QWebPage__ExtensionOption_delete(QWebPage__ExtensionOption* self);

QWebPage__ExtensionReturn* QWebPage__ExtensionReturn_new_from(QWebPage__ExtensionReturn* from);
QWebPage__ExtensionReturn* QWebPage__ExtensionReturn_new();

void QWebPage__ExtensionReturn_operatorAssign(QWebPage__ExtensionReturn* self, QWebPage__ExtensionReturn* from);

void QWebPage__ExtensionReturn_delete(QWebPage__ExtensionReturn* self);

QWebPage__ChooseMultipleFilesExtensionOption* QWebPage__ChooseMultipleFilesExtensionOption_new();

void QWebPage__ChooseMultipleFilesExtensionOption_virtbase(QWebPage__ChooseMultipleFilesExtensionOption* src, QWebPage__ExtensionOption** outptr_QWebPage__ExtensionOption);
QWebFrame* QWebPage__ChooseMultipleFilesExtensionOption_parentFrame(const QWebPage__ChooseMultipleFilesExtensionOption* self);
void QWebPage__ChooseMultipleFilesExtensionOption_setParentFrame(QWebPage__ChooseMultipleFilesExtensionOption* self, QWebFrame* parentFrame);
struct seaqt_array /* of struct seaqt_string */  QWebPage__ChooseMultipleFilesExtensionOption_suggestedFileNames(const QWebPage__ChooseMultipleFilesExtensionOption* self);
void QWebPage__ChooseMultipleFilesExtensionOption_setSuggestedFileNames(QWebPage__ChooseMultipleFilesExtensionOption* self, struct seaqt_array /* of struct seaqt_string */  suggestedFileNames);

void QWebPage__ChooseMultipleFilesExtensionOption_delete(QWebPage__ChooseMultipleFilesExtensionOption* self);

QWebPage__ChooseMultipleFilesExtensionReturn* QWebPage__ChooseMultipleFilesExtensionReturn_new();

void QWebPage__ChooseMultipleFilesExtensionReturn_virtbase(QWebPage__ChooseMultipleFilesExtensionReturn* src, QWebPage__ExtensionReturn** outptr_QWebPage__ExtensionReturn);
struct seaqt_array /* of struct seaqt_string */  QWebPage__ChooseMultipleFilesExtensionReturn_fileNames(const QWebPage__ChooseMultipleFilesExtensionReturn* self);
void QWebPage__ChooseMultipleFilesExtensionReturn_setFileNames(QWebPage__ChooseMultipleFilesExtensionReturn* self, struct seaqt_array /* of struct seaqt_string */  fileNames);

void QWebPage__ChooseMultipleFilesExtensionReturn_delete(QWebPage__ChooseMultipleFilesExtensionReturn* self);

QWebPage__ErrorPageExtensionOption* QWebPage__ErrorPageExtensionOption_new_from(QWebPage__ErrorPageExtensionOption* from);
QWebPage__ErrorPageExtensionOption* QWebPage__ErrorPageExtensionOption_new();

void QWebPage__ErrorPageExtensionOption_virtbase(QWebPage__ErrorPageExtensionOption* src, QWebPage__ExtensionOption** outptr_QWebPage__ExtensionOption);
QUrl* QWebPage__ErrorPageExtensionOption_url(const QWebPage__ErrorPageExtensionOption* self);
void QWebPage__ErrorPageExtensionOption_setUrl(QWebPage__ErrorPageExtensionOption* self, QUrl* url);
QWebFrame* QWebPage__ErrorPageExtensionOption_frame(const QWebPage__ErrorPageExtensionOption* self);
void QWebPage__ErrorPageExtensionOption_setFrame(QWebPage__ErrorPageExtensionOption* self, QWebFrame* frame);
int QWebPage__ErrorPageExtensionOption_domain(const QWebPage__ErrorPageExtensionOption* self);
void QWebPage__ErrorPageExtensionOption_setDomain(QWebPage__ErrorPageExtensionOption* self, int domain);
int QWebPage__ErrorPageExtensionOption_error(const QWebPage__ErrorPageExtensionOption* self);
void QWebPage__ErrorPageExtensionOption_setError(QWebPage__ErrorPageExtensionOption* self, int error);
struct seaqt_string QWebPage__ErrorPageExtensionOption_errorString(const QWebPage__ErrorPageExtensionOption* self);
void QWebPage__ErrorPageExtensionOption_setErrorString(QWebPage__ErrorPageExtensionOption* self, struct seaqt_string errorString);
void QWebPage__ErrorPageExtensionOption_operatorAssign(QWebPage__ErrorPageExtensionOption* self, QWebPage__ErrorPageExtensionOption* from);

void QWebPage__ErrorPageExtensionOption_delete(QWebPage__ErrorPageExtensionOption* self);

QWebPage__ErrorPageExtensionReturn* QWebPage__ErrorPageExtensionReturn_new();
QWebPage__ErrorPageExtensionReturn* QWebPage__ErrorPageExtensionReturn_new_from(QWebPage__ErrorPageExtensionReturn* from);

void QWebPage__ErrorPageExtensionReturn_virtbase(QWebPage__ErrorPageExtensionReturn* src, QWebPage__ExtensionReturn** outptr_QWebPage__ExtensionReturn);
struct seaqt_string QWebPage__ErrorPageExtensionReturn_contentType(const QWebPage__ErrorPageExtensionReturn* self);
void QWebPage__ErrorPageExtensionReturn_setContentType(QWebPage__ErrorPageExtensionReturn* self, struct seaqt_string contentType);
struct seaqt_string QWebPage__ErrorPageExtensionReturn_encoding(const QWebPage__ErrorPageExtensionReturn* self);
void QWebPage__ErrorPageExtensionReturn_setEncoding(QWebPage__ErrorPageExtensionReturn* self, struct seaqt_string encoding);
QUrl* QWebPage__ErrorPageExtensionReturn_baseUrl(const QWebPage__ErrorPageExtensionReturn* self);
void QWebPage__ErrorPageExtensionReturn_setBaseUrl(QWebPage__ErrorPageExtensionReturn* self, QUrl* baseUrl);
struct seaqt_string QWebPage__ErrorPageExtensionReturn_content(const QWebPage__ErrorPageExtensionReturn* self);
void QWebPage__ErrorPageExtensionReturn_setContent(QWebPage__ErrorPageExtensionReturn* self, struct seaqt_string content);
void QWebPage__ErrorPageExtensionReturn_operatorAssign(QWebPage__ErrorPageExtensionReturn* self, QWebPage__ErrorPageExtensionReturn* from);

void QWebPage__ErrorPageExtensionReturn_delete(QWebPage__ErrorPageExtensionReturn* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
