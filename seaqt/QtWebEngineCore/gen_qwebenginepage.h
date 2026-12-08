#pragma once
#ifndef SEAQT_QTWEBENGINECORE_GEN_QWEBENGINEPAGE_H
#define SEAQT_QTWEBENGINECORE_GEN_QWEBENGINEPAGE_H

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
class QAuthenticator;
class QChildEvent;
class QColor;
class QEvent;
class QIcon;
class QMetaMethod;
class QMetaObject;
class QObject;
class QPageLayout;
class QPageRanges;
class QPointF;
class QRect;
class QSizeF;
class QTimerEvent;
class QUrl;
class QWebChannel;
class QWebEngineCertificateError;
class QWebEngineClientCertificateSelection;
class QWebEngineDesktopMediaRequest;
class QWebEngineFileSystemAccessRequest;
class QWebEngineFindTextResult;
class QWebEngineFrame;
class QWebEngineFullScreenRequest;
class QWebEngineHistory;
class QWebEngineHttpRequest;
class QWebEngineLoadingInfo;
class QWebEngineNavigationRequest;
class QWebEngineNewWindowRequest;
class QWebEnginePage;
class QWebEnginePermission;
class QWebEngineProfile;
class QWebEngineRegisterProtocolHandlerRequest;
class QWebEngineScriptCollection;
class QWebEngineSettings;
class QWebEngineUrlRequestInterceptor;
class QWebEngineWebAuthUxRequest;
#else
typedef struct QAction QAction;
typedef struct QAuthenticator QAuthenticator;
typedef struct QChildEvent QChildEvent;
typedef struct QColor QColor;
typedef struct QEvent QEvent;
typedef struct QIcon QIcon;
typedef struct QMetaMethod QMetaMethod;
typedef struct QMetaObject QMetaObject;
typedef struct QObject QObject;
typedef struct QPageLayout QPageLayout;
typedef struct QPageRanges QPageRanges;
typedef struct QPointF QPointF;
typedef struct QRect QRect;
typedef struct QSizeF QSizeF;
typedef struct QTimerEvent QTimerEvent;
typedef struct QUrl QUrl;
typedef struct QWebChannel QWebChannel;
typedef struct QWebEngineCertificateError QWebEngineCertificateError;
typedef struct QWebEngineClientCertificateSelection QWebEngineClientCertificateSelection;
typedef struct QWebEngineDesktopMediaRequest QWebEngineDesktopMediaRequest;
typedef struct QWebEngineFileSystemAccessRequest QWebEngineFileSystemAccessRequest;
typedef struct QWebEngineFindTextResult QWebEngineFindTextResult;
typedef struct QWebEngineFrame QWebEngineFrame;
typedef struct QWebEngineFullScreenRequest QWebEngineFullScreenRequest;
typedef struct QWebEngineHistory QWebEngineHistory;
typedef struct QWebEngineHttpRequest QWebEngineHttpRequest;
typedef struct QWebEngineLoadingInfo QWebEngineLoadingInfo;
typedef struct QWebEngineNavigationRequest QWebEngineNavigationRequest;
typedef struct QWebEngineNewWindowRequest QWebEngineNewWindowRequest;
typedef struct QWebEnginePage QWebEnginePage;
typedef struct QWebEnginePermission QWebEnginePermission;
typedef struct QWebEngineProfile QWebEngineProfile;
typedef struct QWebEngineRegisterProtocolHandlerRequest QWebEngineRegisterProtocolHandlerRequest;
typedef struct QWebEngineScriptCollection QWebEngineScriptCollection;
typedef struct QWebEngineSettings QWebEngineSettings;
typedef struct QWebEngineUrlRequestInterceptor QWebEngineUrlRequestInterceptor;
typedef struct QWebEngineWebAuthUxRequest QWebEngineWebAuthUxRequest;
#endif

typedef struct VirtualQWebEnginePage VirtualQWebEnginePage;
typedef struct QWebEnginePage_VTable{
	void (*destructor)(VirtualQWebEnginePage* self);
	QMetaObject* (*metaObject)(const VirtualQWebEnginePage* self);
	void* (*metacast)(VirtualQWebEnginePage* self, const char* param1);
	int (*metacall)(VirtualQWebEnginePage* self, int param1, int param2, void** param3);
	void (*triggerAction)(VirtualQWebEnginePage* self, int action, bool checked);
	bool (*event)(VirtualQWebEnginePage* self, QEvent* param1);
	QWebEnginePage* (*createWindow)(VirtualQWebEnginePage* self, int type);
	struct seaqt_array /* of struct seaqt_string */  (*chooseFiles)(VirtualQWebEnginePage* self, int mode, struct seaqt_array /* of struct seaqt_string */  oldFiles, struct seaqt_array /* of struct seaqt_string */  acceptedMimeTypes);
	void (*javaScriptAlert)(VirtualQWebEnginePage* self, QUrl* securityOrigin, struct seaqt_string msg);
	bool (*javaScriptConfirm)(VirtualQWebEnginePage* self, QUrl* securityOrigin, struct seaqt_string msg);
	void (*javaScriptConsoleMessage)(VirtualQWebEnginePage* self, int level, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
	bool (*acceptNavigationRequest)(VirtualQWebEnginePage* self, QUrl* url, int type, bool isMainFrame);
	bool (*eventFilter)(VirtualQWebEnginePage* self, QObject* watched, QEvent* event);
	void (*timerEvent)(VirtualQWebEnginePage* self, QTimerEvent* event);
	void (*childEvent)(VirtualQWebEnginePage* self, QChildEvent* event);
	void (*customEvent)(VirtualQWebEnginePage* self, QEvent* event);
	void (*connectNotify)(VirtualQWebEnginePage* self, QMetaMethod* signal);
	void (*disconnectNotify)(VirtualQWebEnginePage* self, QMetaMethod* signal);
}QWebEnginePage_VTable;

void* QWebEnginePage_vdata(VirtualQWebEnginePage* self);
VirtualQWebEnginePage* vdata_QWebEnginePage(void* vdata);

VirtualQWebEnginePage* QWebEnginePage_new(const QWebEnginePage_VTable* vtbl, size_t vdata);
VirtualQWebEnginePage* QWebEnginePage_new_profile(const QWebEnginePage_VTable* vtbl, size_t vdata, QWebEngineProfile* profile);
VirtualQWebEnginePage* QWebEnginePage_new_parent(const QWebEnginePage_VTable* vtbl, size_t vdata, QObject* parent);
VirtualQWebEnginePage* QWebEnginePage_new_profile_parent(const QWebEnginePage_VTable* vtbl, size_t vdata, QWebEngineProfile* profile, QObject* parent);

void QWebEnginePage_virtbase(QWebEnginePage* src, QObject** outptr_QObject);
QMetaObject* QWebEnginePage_metaObject(const QWebEnginePage* self);
void* QWebEnginePage_metacast(QWebEnginePage* self, const char* param1);
int QWebEnginePage_metacall(QWebEnginePage* self, int param1, int param2, void** param3);
struct seaqt_string QWebEnginePage_tr_s(const char* s);
QWebEngineHistory* QWebEnginePage_history(const QWebEnginePage* self);
bool QWebEnginePage_hasSelection(const QWebEnginePage* self);
struct seaqt_string QWebEnginePage_selectedText(const QWebEnginePage* self);
QWebEngineProfile* QWebEnginePage_profile(const QWebEnginePage* self);
QAction* QWebEnginePage_action(const QWebEnginePage* self, int action);
void QWebEnginePage_triggerAction(QWebEnginePage* self, int action, bool checked);
void QWebEnginePage_replaceMisspelledWord(QWebEnginePage* self, struct seaqt_string replacement);
bool QWebEnginePage_event(QWebEnginePage* self, QEvent* param1);
void QWebEnginePage_findText_subString(QWebEnginePage* self, struct seaqt_string subString);
bool QWebEnginePage_isLoading(const QWebEnginePage* self);
void QWebEnginePage_load_url(QWebEnginePage* self, QUrl* url);
void QWebEnginePage_load_request(QWebEnginePage* self, QWebEngineHttpRequest* request);
void QWebEnginePage_download_url(QWebEnginePage* self, QUrl* url);
void QWebEnginePage_setHtml_html(QWebEnginePage* self, struct seaqt_string html);
void QWebEnginePage_setContent_data(QWebEnginePage* self, struct seaqt_string data);
struct seaqt_string QWebEnginePage_title(const QWebEnginePage* self);
void QWebEnginePage_setUrl(QWebEnginePage* self, QUrl* url);
QUrl* QWebEnginePage_url(const QWebEnginePage* self);
QUrl* QWebEnginePage_requestedUrl(const QWebEnginePage* self);
QUrl* QWebEnginePage_iconUrl(const QWebEnginePage* self);
QIcon* QWebEnginePage_icon(const QWebEnginePage* self);
double QWebEnginePage_zoomFactor(const QWebEnginePage* self);
void QWebEnginePage_setZoomFactor(QWebEnginePage* self, double factor);
QPointF* QWebEnginePage_scrollPosition(const QWebEnginePage* self);
QSizeF* QWebEnginePage_contentsSize(const QWebEnginePage* self);
void QWebEnginePage_runJavaScript_QString(QWebEnginePage* self, struct seaqt_string scriptSource);
QWebEngineScriptCollection* QWebEnginePage_scripts(QWebEnginePage* self);
QWebEngineSettings* QWebEnginePage_settings(const QWebEnginePage* self);
QWebChannel* QWebEnginePage_webChannel(const QWebEnginePage* self);
void QWebEnginePage_setWebChannel_QWebChannel(QWebEnginePage* self, QWebChannel* param1);
QColor* QWebEnginePage_backgroundColor(const QWebEnginePage* self);
void QWebEnginePage_setBackgroundColor(QWebEnginePage* self, QColor* color);
void QWebEnginePage_save_filePath(const QWebEnginePage* self, struct seaqt_string filePath);
bool QWebEnginePage_isAudioMuted(const QWebEnginePage* self);
void QWebEnginePage_setAudioMuted(QWebEnginePage* self, bool muted);
bool QWebEnginePage_recentlyAudible(const QWebEnginePage* self);
long long QWebEnginePage_renderProcessPid(const QWebEnginePage* self);
void QWebEnginePage_printToPdf_QString(QWebEnginePage* self, struct seaqt_string filePath);
void QWebEnginePage_setInspectedPage(QWebEnginePage* self, QWebEnginePage* page);
QWebEnginePage* QWebEnginePage_inspectedPage(const QWebEnginePage* self);
void QWebEnginePage_setDevToolsPage(QWebEnginePage* self, QWebEnginePage* page);
QWebEnginePage* QWebEnginePage_devToolsPage(const QWebEnginePage* self);
struct seaqt_string QWebEnginePage_devToolsId(const QWebEnginePage* self);
void QWebEnginePage_setUrlRequestInterceptor(QWebEnginePage* self, QWebEngineUrlRequestInterceptor* interceptor);
int QWebEnginePage_lifecycleState(const QWebEnginePage* self);
void QWebEnginePage_setLifecycleState(QWebEnginePage* self, int state);
int QWebEnginePage_recommendedState(const QWebEnginePage* self);
bool QWebEnginePage_isVisible(const QWebEnginePage* self);
void QWebEnginePage_setVisible(QWebEnginePage* self, bool visible);
QWebEngineFrame* QWebEnginePage_mainFrame(QWebEnginePage* self);
void QWebEnginePage_acceptAsNewWindow(QWebEnginePage* self, QWebEngineNewWindowRequest* request);
void QWebEnginePage_loadStarted(QWebEnginePage* self);
void QWebEnginePage_connect_loadStarted(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebEnginePage_loadProgress(QWebEnginePage* self, int progress);
void QWebEnginePage_connect_loadProgress(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, int), void (*release)(intptr_t));
void QWebEnginePage_loadFinished(QWebEnginePage* self, bool ok);
void QWebEnginePage_connect_loadFinished(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebEnginePage_loadingChanged(QWebEnginePage* self, QWebEngineLoadingInfo* loadingInfo);
void QWebEnginePage_connect_loadingChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineLoadingInfo*), void (*release)(intptr_t));
void QWebEnginePage_linkHovered(QWebEnginePage* self, struct seaqt_string url);
void QWebEnginePage_connect_linkHovered(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, struct seaqt_string), void (*release)(intptr_t));
void QWebEnginePage_selectionChanged(QWebEnginePage* self);
void QWebEnginePage_connect_selectionChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebEnginePage_geometryChangeRequested(QWebEnginePage* self, QRect* geom);
void QWebEnginePage_connect_geometryChangeRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QRect*), void (*release)(intptr_t));
void QWebEnginePage_windowCloseRequested(QWebEnginePage* self);
void QWebEnginePage_connect_windowCloseRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebEnginePage_featurePermissionRequested(QWebEnginePage* self, QUrl* securityOrigin, int feature);
void QWebEnginePage_connect_featurePermissionRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*, int), void (*release)(intptr_t));
void QWebEnginePage_featurePermissionRequestCanceled(QWebEnginePage* self, QUrl* securityOrigin, int feature);
void QWebEnginePage_connect_featurePermissionRequestCanceled(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*, int), void (*release)(intptr_t));
void QWebEnginePage_fullScreenRequested(QWebEnginePage* self, QWebEngineFullScreenRequest* fullScreenRequest);
void QWebEnginePage_connect_fullScreenRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineFullScreenRequest*), void (*release)(intptr_t));
void QWebEnginePage_permissionRequested(QWebEnginePage* self, QWebEnginePermission* permissionRequest);
void QWebEnginePage_connect_permissionRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEnginePermission*), void (*release)(intptr_t));
void QWebEnginePage_registerProtocolHandlerRequested(QWebEnginePage* self, QWebEngineRegisterProtocolHandlerRequest* request);
void QWebEnginePage_connect_registerProtocolHandlerRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineRegisterProtocolHandlerRequest*), void (*release)(intptr_t));
void QWebEnginePage_fileSystemAccessRequested(QWebEnginePage* self, QWebEngineFileSystemAccessRequest* request);
void QWebEnginePage_connect_fileSystemAccessRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineFileSystemAccessRequest*), void (*release)(intptr_t));
void QWebEnginePage_selectClientCertificate(QWebEnginePage* self, QWebEngineClientCertificateSelection* clientCertSelection);
void QWebEnginePage_connect_selectClientCertificate(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineClientCertificateSelection*), void (*release)(intptr_t));
void QWebEnginePage_authenticationRequired(QWebEnginePage* self, QUrl* requestUrl, QAuthenticator* authenticator);
void QWebEnginePage_connect_authenticationRequired(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*, QAuthenticator*), void (*release)(intptr_t));
void QWebEnginePage_proxyAuthenticationRequired(QWebEnginePage* self, QUrl* requestUrl, QAuthenticator* authenticator, struct seaqt_string proxyHost);
void QWebEnginePage_connect_proxyAuthenticationRequired(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*, QAuthenticator*, struct seaqt_string), void (*release)(intptr_t));
void QWebEnginePage_renderProcessTerminated(QWebEnginePage* self, int terminationStatus, int exitCode);
void QWebEnginePage_connect_renderProcessTerminated(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, int, int), void (*release)(intptr_t));
void QWebEnginePage_desktopMediaRequested(QWebEnginePage* self, QWebEngineDesktopMediaRequest* request);
void QWebEnginePage_connect_desktopMediaRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineDesktopMediaRequest*), void (*release)(intptr_t));
void QWebEnginePage_certificateError(QWebEnginePage* self, QWebEngineCertificateError* certificateError);
void QWebEnginePage_connect_certificateError(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineCertificateError*), void (*release)(intptr_t));
void QWebEnginePage_navigationRequested(QWebEnginePage* self, QWebEngineNavigationRequest* request);
void QWebEnginePage_connect_navigationRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineNavigationRequest*), void (*release)(intptr_t));
void QWebEnginePage_newWindowRequested(QWebEnginePage* self, QWebEngineNewWindowRequest* request);
void QWebEnginePage_connect_newWindowRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineNewWindowRequest*), void (*release)(intptr_t));
void QWebEnginePage_titleChanged(QWebEnginePage* self, struct seaqt_string title);
void QWebEnginePage_connect_titleChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, struct seaqt_string), void (*release)(intptr_t));
void QWebEnginePage_urlChanged(QWebEnginePage* self, QUrl* url);
void QWebEnginePage_connect_urlChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*), void (*release)(intptr_t));
void QWebEnginePage_iconUrlChanged(QWebEnginePage* self, QUrl* url);
void QWebEnginePage_connect_iconUrlChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QUrl*), void (*release)(intptr_t));
void QWebEnginePage_iconChanged(QWebEnginePage* self, QIcon* icon);
void QWebEnginePage_connect_iconChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QIcon*), void (*release)(intptr_t));
void QWebEnginePage_zoomFactorChanged(QWebEnginePage* self, double factor);
void QWebEnginePage_connect_zoomFactorChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, double), void (*release)(intptr_t));
void QWebEnginePage_scrollPositionChanged(QWebEnginePage* self, QPointF* position);
void QWebEnginePage_connect_scrollPositionChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QPointF*), void (*release)(intptr_t));
void QWebEnginePage_contentsSizeChanged(QWebEnginePage* self, QSizeF* size);
void QWebEnginePage_connect_contentsSizeChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QSizeF*), void (*release)(intptr_t));
void QWebEnginePage_audioMutedChanged(QWebEnginePage* self, bool muted);
void QWebEnginePage_connect_audioMutedChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebEnginePage_recentlyAudibleChanged(QWebEnginePage* self, bool recentlyAudible);
void QWebEnginePage_connect_recentlyAudibleChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebEnginePage_renderProcessPidChanged(QWebEnginePage* self, long long pid);
void QWebEnginePage_connect_renderProcessPidChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, long long), void (*release)(intptr_t));
void QWebEnginePage_pdfPrintingFinished(QWebEnginePage* self, struct seaqt_string filePath, bool success);
void QWebEnginePage_connect_pdfPrintingFinished(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, struct seaqt_string, bool), void (*release)(intptr_t));
void QWebEnginePage_printRequested(QWebEnginePage* self);
void QWebEnginePage_connect_printRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebEnginePage_printRequestedByFrame(QWebEnginePage* self, QWebEngineFrame* frame);
void QWebEnginePage_connect_printRequestedByFrame(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineFrame*), void (*release)(intptr_t));
void QWebEnginePage_visibleChanged(QWebEnginePage* self, bool visible);
void QWebEnginePage_connect_visibleChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, bool), void (*release)(intptr_t));
void QWebEnginePage_lifecycleStateChanged(QWebEnginePage* self, int state);
void QWebEnginePage_connect_lifecycleStateChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, int), void (*release)(intptr_t));
void QWebEnginePage_recommendedStateChanged(QWebEnginePage* self, int state);
void QWebEnginePage_connect_recommendedStateChanged(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, int), void (*release)(intptr_t));
void QWebEnginePage_findTextFinished(QWebEnginePage* self, QWebEngineFindTextResult* result);
void QWebEnginePage_connect_findTextFinished(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineFindTextResult*), void (*release)(intptr_t));
void QWebEnginePage__q_aboutToDelete(QWebEnginePage* self);
void QWebEnginePage_connect__q_aboutToDelete(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t), void (*release)(intptr_t));
void QWebEnginePage_webAuthUxRequested(QWebEnginePage* self, QWebEngineWebAuthUxRequest* request);
void QWebEnginePage_connect_webAuthUxRequested(QWebEnginePage* self, intptr_t slot, void (*callback)(intptr_t, QWebEngineWebAuthUxRequest*), void (*release)(intptr_t));
QWebEnginePage* QWebEnginePage_createWindow(QWebEnginePage* self, int type);
struct seaqt_array /* of struct seaqt_string */  QWebEnginePage_chooseFiles(QWebEnginePage* self, int mode, struct seaqt_array /* of struct seaqt_string */  oldFiles, struct seaqt_array /* of struct seaqt_string */  acceptedMimeTypes);
void QWebEnginePage_javaScriptAlert(QWebEnginePage* self, QUrl* securityOrigin, struct seaqt_string msg);
bool QWebEnginePage_javaScriptConfirm(QWebEnginePage* self, QUrl* securityOrigin, struct seaqt_string msg);
void QWebEnginePage_javaScriptConsoleMessage(QWebEnginePage* self, int level, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
bool QWebEnginePage_acceptNavigationRequest(QWebEnginePage* self, QUrl* url, int type, bool isMainFrame);
struct seaqt_string QWebEnginePage_tr_s_c(const char* s, const char* c);
struct seaqt_string QWebEnginePage_tr_s_c_n(const char* s, const char* c, int n);
void QWebEnginePage_findText_subString_options(QWebEnginePage* self, struct seaqt_string subString, int options);
void QWebEnginePage_download_url_filename(QWebEnginePage* self, QUrl* url, struct seaqt_string filename);
void QWebEnginePage_setHtml_html_baseUrl(QWebEnginePage* self, struct seaqt_string html, QUrl* baseUrl);
void QWebEnginePage_setContent_data_mimeType(QWebEnginePage* self, struct seaqt_string data, struct seaqt_string mimeType);
void QWebEnginePage_setContent_data_mimeType_baseUrl(QWebEnginePage* self, struct seaqt_string data, struct seaqt_string mimeType, QUrl* baseUrl);
void QWebEnginePage_runJavaScript_QString_quint32(QWebEnginePage* self, struct seaqt_string scriptSource, unsigned int worldId);
void QWebEnginePage_setWebChannel_QWebChannel_quint32(QWebEnginePage* self, QWebChannel* param1, unsigned int worldId);
void QWebEnginePage_save_filePath_format(const QWebEnginePage* self, struct seaqt_string filePath, int format);
void QWebEnginePage_printToPdf_QString_QPageLayout(QWebEnginePage* self, struct seaqt_string filePath, QPageLayout* layout);
void QWebEnginePage_printToPdf_QString_QPageLayout_QPageRanges(QWebEnginePage* self, struct seaqt_string filePath, QPageLayout* layout, QPageRanges* ranges);

QMetaObject* QWebEnginePage_virtualbase_metaObject(const VirtualQWebEnginePage* self);
void* QWebEnginePage_virtualbase_metacast(VirtualQWebEnginePage* self, const char* param1);
int QWebEnginePage_virtualbase_metacall(VirtualQWebEnginePage* self, int param1, int param2, void** param3);
void QWebEnginePage_virtualbase_triggerAction(VirtualQWebEnginePage* self, int action, bool checked);
bool QWebEnginePage_virtualbase_event(VirtualQWebEnginePage* self, QEvent* param1);
QWebEnginePage* QWebEnginePage_virtualbase_createWindow(VirtualQWebEnginePage* self, int type);
struct seaqt_array /* of struct seaqt_string */  QWebEnginePage_virtualbase_chooseFiles(VirtualQWebEnginePage* self, int mode, struct seaqt_array /* of struct seaqt_string */  oldFiles, struct seaqt_array /* of struct seaqt_string */  acceptedMimeTypes);
void QWebEnginePage_virtualbase_javaScriptAlert(VirtualQWebEnginePage* self, QUrl* securityOrigin, struct seaqt_string msg);
bool QWebEnginePage_virtualbase_javaScriptConfirm(VirtualQWebEnginePage* self, QUrl* securityOrigin, struct seaqt_string msg);
void QWebEnginePage_virtualbase_javaScriptConsoleMessage(VirtualQWebEnginePage* self, int level, struct seaqt_string message, int lineNumber, struct seaqt_string sourceID);
bool QWebEnginePage_virtualbase_acceptNavigationRequest(VirtualQWebEnginePage* self, QUrl* url, int type, bool isMainFrame);
bool QWebEnginePage_virtualbase_eventFilter(VirtualQWebEnginePage* self, QObject* watched, QEvent* event);
void QWebEnginePage_virtualbase_timerEvent(VirtualQWebEnginePage* self, QTimerEvent* event);
void QWebEnginePage_virtualbase_childEvent(VirtualQWebEnginePage* self, QChildEvent* event);
void QWebEnginePage_virtualbase_customEvent(VirtualQWebEnginePage* self, QEvent* event);
void QWebEnginePage_virtualbase_connectNotify(VirtualQWebEnginePage* self, QMetaMethod* signal);
void QWebEnginePage_virtualbase_disconnectNotify(VirtualQWebEnginePage* self, QMetaMethod* signal);

QObject* QWebEnginePage_protectedbase_sender(const VirtualQWebEnginePage* self);
int QWebEnginePage_protectedbase_senderSignalIndex(const VirtualQWebEnginePage* self);
int QWebEnginePage_protectedbase_receivers(const VirtualQWebEnginePage* self, const char* signal);
bool QWebEnginePage_protectedbase_isSignalConnected(const VirtualQWebEnginePage* self, QMetaMethod* signal);

const QMetaObject* QWebEnginePage_staticMetaObject();
void QWebEnginePage_delete(QWebEnginePage* self);

#ifdef __cplusplus
} /* extern C */
#endif

#endif
