#include <QByteArray>
#include <QMap>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QUrl>
#include <QVector>
#include <QWebEngineHttpRequest>
#include <qwebenginehttprequest.h>
#include "gen_qwebenginehttprequest.h"

#ifndef SEAQT_ALIGNED_SIZEOF
#define SEAQT_ALIGNED_SIZEOF 1
#include <cstddef>
#include <new>
template<typename T>
static constexpr std::size_t seaqt_aligned_sizeof() {
	constexpr auto alignment = sizeof(std::max_align_t);
	return (sizeof(T) + alignment - 1) & ~(alignment - 1);
}
#endif

QWebEngineHttpRequest* QWebEngineHttpRequest_new() {
	return new (std::nothrow) QWebEngineHttpRequest();
}

QWebEngineHttpRequest* QWebEngineHttpRequest_new_from(QWebEngineHttpRequest* from) {
	return new (std::nothrow) QWebEngineHttpRequest(*from);
}

QWebEngineHttpRequest* QWebEngineHttpRequest_new_url(QUrl* url) {
	return new (std::nothrow) QWebEngineHttpRequest(*url);
}

QWebEngineHttpRequest* QWebEngineHttpRequest_new_url_method(QUrl* url, int* method) {
	return new (std::nothrow) QWebEngineHttpRequest(*url, (const QWebEngineHttpRequest::Method&)(*method));
}

void QWebEngineHttpRequest_operatorAssign(QWebEngineHttpRequest* self, QWebEngineHttpRequest* from) {
	self->operator=(*from);
}

QWebEngineHttpRequest* QWebEngineHttpRequest_postRequest(QUrl* url, struct seaqt_map /* of struct seaqt_string to struct seaqt_string */  postData) {
	QMap<QString, QString> postData_QMap;
	struct seaqt_string* postData_karr = static_cast<struct seaqt_string*>(postData.keys);
	struct seaqt_string* postData_varr = static_cast<struct seaqt_string*>(postData.values);
	for(size_t i = 0; i < postData.len; ++i) {
		QString postData_karr_i_QString = QString::fromUtf8(postData_karr[i].data, postData_karr[i].len);
		QString postData_varr_i_QString = QString::fromUtf8(postData_varr[i].data, postData_varr[i].len);
		postData_QMap[postData_karr_i_QString] = postData_varr_i_QString;
	}
	return new QWebEngineHttpRequest(QWebEngineHttpRequest::postRequest(*url, postData_QMap));
}

void QWebEngineHttpRequest_swap(QWebEngineHttpRequest* self, QWebEngineHttpRequest* other) {
	self->swap(*other);
}

bool QWebEngineHttpRequest_operatorEqual(const QWebEngineHttpRequest* self, QWebEngineHttpRequest* other) {
	return (*self == *other);
}

bool QWebEngineHttpRequest_operatorNotEqual(const QWebEngineHttpRequest* self, QWebEngineHttpRequest* other) {
	return (*self != *other);
}

int QWebEngineHttpRequest_method(const QWebEngineHttpRequest* self) {
	QWebEngineHttpRequest::Method _ret = self->method();
	return static_cast<int>(_ret);
}

void QWebEngineHttpRequest_setMethod(QWebEngineHttpRequest* self, int method) {
	self->setMethod(static_cast<QWebEngineHttpRequest::Method>(method));
}

QUrl* QWebEngineHttpRequest_url(const QWebEngineHttpRequest* self) {
	return new QUrl(self->url());
}

void QWebEngineHttpRequest_setUrl(QWebEngineHttpRequest* self, QUrl* url) {
	self->setUrl(*url);
}

struct seaqt_string QWebEngineHttpRequest_postData(const QWebEngineHttpRequest* self) {
	QByteArray _qb = self->postData();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

void QWebEngineHttpRequest_setPostData(QWebEngineHttpRequest* self, struct seaqt_string postData) {
	QByteArray postData_QByteArray(postData.data, postData.len);
	self->setPostData(postData_QByteArray);
}

bool QWebEngineHttpRequest_hasHeader(const QWebEngineHttpRequest* self, struct seaqt_string headerName) {
	QByteArray headerName_QByteArray(headerName.data, headerName.len);
	return self->hasHeader(headerName_QByteArray);
}

struct seaqt_array /* of struct seaqt_string */  QWebEngineHttpRequest_headers(const QWebEngineHttpRequest* self) {
	QVector<QByteArray> _ret = self->headers();
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_string* _arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QByteArray _vv_qb = _ret[i];
		struct seaqt_string _vv_ms;
		_vv_ms.len = _vv_qb.length();
		_vv_ms.data = static_cast<char*>(malloc(_vv_ms.len));
		memcpy(_vv_ms.data, _vv_qb.data(), _vv_ms.len);
		_arr[i] = _vv_ms;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_string QWebEngineHttpRequest_header(const QWebEngineHttpRequest* self, struct seaqt_string headerName) {
	QByteArray headerName_QByteArray(headerName.data, headerName.len);
	QByteArray _qb = self->header(headerName_QByteArray);
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

void QWebEngineHttpRequest_setHeader(QWebEngineHttpRequest* self, struct seaqt_string headerName, struct seaqt_string value) {
	QByteArray headerName_QByteArray(headerName.data, headerName.len);
	QByteArray value_QByteArray(value.data, value.len);
	self->setHeader(headerName_QByteArray, value_QByteArray);
}

void QWebEngineHttpRequest_unsetHeader(QWebEngineHttpRequest* self, struct seaqt_string headerName) {
	QByteArray headerName_QByteArray(headerName.data, headerName.len);
	self->unsetHeader(headerName_QByteArray);
}

void QWebEngineHttpRequest_delete(QWebEngineHttpRequest* self) {
	delete self;
}

