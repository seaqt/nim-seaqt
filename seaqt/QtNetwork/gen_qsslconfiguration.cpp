#include <QByteArray>
#include <QList>
#include <QSslCertificate>
#include <QSslCipher>
#include <QSslConfiguration>
#include <QSslDiffieHellmanParameters>
#include <QSslEllipticCurve>
#include <QSslKey>
#include <QSslKeyingMaterial>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QVariant>
#include <qsslconfiguration.h>
#include "gen_qsslconfiguration.h"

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

QSslConfiguration* QSslConfiguration_new() {
	return new (std::nothrow) QSslConfiguration();
}

QSslConfiguration* QSslConfiguration_new_from(QSslConfiguration* from) {
	return new (std::nothrow) QSslConfiguration(*from);
}

void QSslConfiguration_operatorAssign(QSslConfiguration* self, QSslConfiguration* from) {
	self->operator=(*from);
}

void QSslConfiguration_swap(QSslConfiguration* self, QSslConfiguration* other) {
	self->swap(*other);
}

bool QSslConfiguration_operatorEqual(const QSslConfiguration* self, QSslConfiguration* other) {
	return (*self == *other);
}

bool QSslConfiguration_operatorNotEqual(const QSslConfiguration* self, QSslConfiguration* other) {
	return (*self != *other);
}

bool QSslConfiguration_isNull(const QSslConfiguration* self) {
	return self->isNull();
}

int QSslConfiguration_protocol(const QSslConfiguration* self) {
	QSsl::SslProtocol _ret = self->protocol();
	return static_cast<int>(_ret);
}

void QSslConfiguration_setProtocol(QSslConfiguration* self, int protocol) {
	self->setProtocol(static_cast<QSsl::SslProtocol>(protocol));
}

int QSslConfiguration_peerVerifyMode(const QSslConfiguration* self) {
	QSslSocket::PeerVerifyMode _ret = self->peerVerifyMode();
	return static_cast<int>(_ret);
}

void QSslConfiguration_setPeerVerifyMode(QSslConfiguration* self, int mode) {
	self->setPeerVerifyMode(static_cast<QSslSocket::PeerVerifyMode>(mode));
}

int QSslConfiguration_peerVerifyDepth(const QSslConfiguration* self) {
	return self->peerVerifyDepth();
}

void QSslConfiguration_setPeerVerifyDepth(QSslConfiguration* self, int depth) {
	self->setPeerVerifyDepth(static_cast<int>(depth));
}

struct seaqt_array /* of QSslCertificate* */  QSslConfiguration_localCertificateChain(const QSslConfiguration* self) {
	QList<QSslCertificate> _ret = self->localCertificateChain();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCertificate** _arr = static_cast<QSslCertificate**>(malloc(sizeof(QSslCertificate*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCertificate(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QSslConfiguration_setLocalCertificateChain(QSslConfiguration* self, struct seaqt_array /* of QSslCertificate* */  localChain) {
	QList<QSslCertificate> localChain_QList;
	localChain_QList.reserve(localChain.len);
	QSslCertificate** localChain_arr = static_cast<QSslCertificate**>(localChain.data);
	for(size_t i = 0; i < localChain.len; ++i) {
		localChain_QList.push_back(*(localChain_arr[i]));
	}
	self->setLocalCertificateChain(localChain_QList);
}

QSslCertificate* QSslConfiguration_localCertificate(const QSslConfiguration* self) {
	return new QSslCertificate(self->localCertificate());
}

void QSslConfiguration_setLocalCertificate(QSslConfiguration* self, QSslCertificate* certificate) {
	self->setLocalCertificate(*certificate);
}

QSslCertificate* QSslConfiguration_peerCertificate(const QSslConfiguration* self) {
	return new QSslCertificate(self->peerCertificate());
}

struct seaqt_array /* of QSslCertificate* */  QSslConfiguration_peerCertificateChain(const QSslConfiguration* self) {
	QList<QSslCertificate> _ret = self->peerCertificateChain();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCertificate** _arr = static_cast<QSslCertificate**>(malloc(sizeof(QSslCertificate*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCertificate(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QSslCipher* QSslConfiguration_sessionCipher(const QSslConfiguration* self) {
	return new QSslCipher(self->sessionCipher());
}

int QSslConfiguration_sessionProtocol(const QSslConfiguration* self) {
	QSsl::SslProtocol _ret = self->sessionProtocol();
	return static_cast<int>(_ret);
}

QSslKey* QSslConfiguration_privateKey(const QSslConfiguration* self) {
	return new QSslKey(self->privateKey());
}

void QSslConfiguration_setPrivateKey(QSslConfiguration* self, QSslKey* key) {
	self->setPrivateKey(*key);
}

struct seaqt_array /* of QSslCipher* */  QSslConfiguration_ciphers(const QSslConfiguration* self) {
	QList<QSslCipher> _ret = self->ciphers();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCipher** _arr = static_cast<QSslCipher**>(malloc(sizeof(QSslCipher*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCipher(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QSslConfiguration_setCiphers_QListOfQSslCipher(QSslConfiguration* self, struct seaqt_array /* of QSslCipher* */  ciphers) {
	QList<QSslCipher> ciphers_QList;
	ciphers_QList.reserve(ciphers.len);
	QSslCipher** ciphers_arr = static_cast<QSslCipher**>(ciphers.data);
	for(size_t i = 0; i < ciphers.len; ++i) {
		ciphers_QList.push_back(*(ciphers_arr[i]));
	}
	self->setCiphers(ciphers_QList);
}

void QSslConfiguration_setCiphers_QString(QSslConfiguration* self, struct seaqt_string ciphers) {
	QString ciphers_QString = QString::fromUtf8(ciphers.data, ciphers.len);
	self->setCiphers(ciphers_QString);
}

struct seaqt_array /* of QSslCipher* */  QSslConfiguration_supportedCiphers() {
	QList<QSslCipher> _ret = QSslConfiguration::supportedCiphers();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCipher** _arr = static_cast<QSslCipher**>(malloc(sizeof(QSslCipher*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCipher(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_array /* of QSslCertificate* */  QSslConfiguration_caCertificates(const QSslConfiguration* self) {
	QList<QSslCertificate> _ret = self->caCertificates();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCertificate** _arr = static_cast<QSslCertificate**>(malloc(sizeof(QSslCertificate*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCertificate(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QSslConfiguration_setCaCertificates(QSslConfiguration* self, struct seaqt_array /* of QSslCertificate* */  certificates) {
	QList<QSslCertificate> certificates_QList;
	certificates_QList.reserve(certificates.len);
	QSslCertificate** certificates_arr = static_cast<QSslCertificate**>(certificates.data);
	for(size_t i = 0; i < certificates.len; ++i) {
		certificates_QList.push_back(*(certificates_arr[i]));
	}
	self->setCaCertificates(certificates_QList);
}

bool QSslConfiguration_addCaCertificates_path(QSslConfiguration* self, struct seaqt_string path) {
	QString path_QString = QString::fromUtf8(path.data, path.len);
	return self->addCaCertificates(path_QString);
}

void QSslConfiguration_addCaCertificate(QSslConfiguration* self, QSslCertificate* certificate) {
	self->addCaCertificate(*certificate);
}

void QSslConfiguration_addCaCertificates_certificates(QSslConfiguration* self, struct seaqt_array /* of QSslCertificate* */  certificates) {
	QList<QSslCertificate> certificates_QList;
	certificates_QList.reserve(certificates.len);
	QSslCertificate** certificates_arr = static_cast<QSslCertificate**>(certificates.data);
	for(size_t i = 0; i < certificates.len; ++i) {
		certificates_QList.push_back(*(certificates_arr[i]));
	}
	self->addCaCertificates(certificates_QList);
}

struct seaqt_array /* of QSslCertificate* */  QSslConfiguration_systemCaCertificates() {
	QList<QSslCertificate> _ret = QSslConfiguration::systemCaCertificates();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslCertificate** _arr = static_cast<QSslCertificate**>(malloc(sizeof(QSslCertificate*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslCertificate(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QSslConfiguration_setSslOption(QSslConfiguration* self, int option, bool on) {
	self->setSslOption(static_cast<QSsl::SslOption>(option), on);
}

bool QSslConfiguration_testSslOption(const QSslConfiguration* self, int option) {
	return self->testSslOption(static_cast<QSsl::SslOption>(option));
}

struct seaqt_string QSslConfiguration_sessionTicket(const QSslConfiguration* self) {
	QByteArray _qb = self->sessionTicket();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

void QSslConfiguration_setSessionTicket(QSslConfiguration* self, struct seaqt_string sessionTicket) {
	QByteArray sessionTicket_QByteArray(sessionTicket.data, sessionTicket.len);
	self->setSessionTicket(sessionTicket_QByteArray);
}

int QSslConfiguration_sessionTicketLifeTimeHint(const QSslConfiguration* self) {
	return self->sessionTicketLifeTimeHint();
}

QSslKey* QSslConfiguration_ephemeralServerKey(const QSslConfiguration* self) {
	return new QSslKey(self->ephemeralServerKey());
}

struct seaqt_array /* of QSslEllipticCurve* */  QSslConfiguration_ellipticCurves(const QSslConfiguration* self) {
	QList<QSslEllipticCurve> _ret = self->ellipticCurves();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslEllipticCurve** _arr = static_cast<QSslEllipticCurve**>(malloc(sizeof(QSslEllipticCurve*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslEllipticCurve(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QSslConfiguration_setEllipticCurves(QSslConfiguration* self, struct seaqt_array /* of QSslEllipticCurve* */  curves) {
	QList<QSslEllipticCurve> curves_QList;
	curves_QList.reserve(curves.len);
	QSslEllipticCurve** curves_arr = static_cast<QSslEllipticCurve**>(curves.data);
	for(size_t i = 0; i < curves.len; ++i) {
		curves_QList.push_back(*(curves_arr[i]));
	}
	self->setEllipticCurves(curves_QList);
}

struct seaqt_array /* of QSslEllipticCurve* */  QSslConfiguration_supportedEllipticCurves() {
	QList<QSslEllipticCurve> _ret = QSslConfiguration::supportedEllipticCurves();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslEllipticCurve** _arr = static_cast<QSslEllipticCurve**>(malloc(sizeof(QSslEllipticCurve*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslEllipticCurve(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_string QSslConfiguration_preSharedKeyIdentityHint(const QSslConfiguration* self) {
	QByteArray _qb = self->preSharedKeyIdentityHint();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

void QSslConfiguration_setPreSharedKeyIdentityHint(QSslConfiguration* self, struct seaqt_string hint) {
	QByteArray hint_QByteArray(hint.data, hint.len);
	self->setPreSharedKeyIdentityHint(hint_QByteArray);
}

QSslDiffieHellmanParameters* QSslConfiguration_diffieHellmanParameters(const QSslConfiguration* self) {
	return new QSslDiffieHellmanParameters(self->diffieHellmanParameters());
}

void QSslConfiguration_setDiffieHellmanParameters(QSslConfiguration* self, QSslDiffieHellmanParameters* dhparams) {
	self->setDiffieHellmanParameters(*dhparams);
}

void QSslConfiguration_setBackendConfigurationOption(QSslConfiguration* self, struct seaqt_string name, QVariant* value) {
	QByteArray name_QByteArray(name.data, name.len);
	self->setBackendConfigurationOption(name_QByteArray, *value);
}

void QSslConfiguration_setBackendConfiguration(QSslConfiguration* self) {
	self->setBackendConfiguration();
}

QSslConfiguration* QSslConfiguration_defaultConfiguration() {
	return new QSslConfiguration(QSslConfiguration::defaultConfiguration());
}

void QSslConfiguration_setDefaultConfiguration(QSslConfiguration* configuration) {
	QSslConfiguration::setDefaultConfiguration(*configuration);
}

bool QSslConfiguration_dtlsCookieVerificationEnabled(const QSslConfiguration* self) {
#if QT_CONFIG(dtls)
	return self->dtlsCookieVerificationEnabled();
#else
	bool _ret_unavailable;
	return _ret_unavailable;
#endif
}

void QSslConfiguration_setDtlsCookieVerificationEnabled(QSslConfiguration* self, bool enable) {
#if QT_CONFIG(dtls)
	self->setDtlsCookieVerificationEnabled(enable);
#else
	return;
#endif
}

QSslConfiguration* QSslConfiguration_defaultDtlsConfiguration() {
#if QT_CONFIG(dtls)
	return new QSslConfiguration(QSslConfiguration::defaultDtlsConfiguration());
#else
	QSslConfiguration* _ret_unavailable;
	return _ret_unavailable;
#endif
}

void QSslConfiguration_setDefaultDtlsConfiguration(QSslConfiguration* configuration) {
#if QT_CONFIG(dtls)
	QSslConfiguration::setDefaultDtlsConfiguration(*configuration);
#else
	return;
#endif
}

bool QSslConfiguration_handshakeMustInterruptOnError(const QSslConfiguration* self) {
	return self->handshakeMustInterruptOnError();
}

void QSslConfiguration_setHandshakeMustInterruptOnError(QSslConfiguration* self, bool interrupt) {
	self->setHandshakeMustInterruptOnError(interrupt);
}

bool QSslConfiguration_missingCertificateIsFatal(const QSslConfiguration* self) {
	return self->missingCertificateIsFatal();
}

void QSslConfiguration_setMissingCertificateIsFatal(QSslConfiguration* self, bool cannotRecover) {
	self->setMissingCertificateIsFatal(cannotRecover);
}

void QSslConfiguration_setOcspStaplingEnabled(QSslConfiguration* self, bool enable) {
	self->setOcspStaplingEnabled(enable);
}

bool QSslConfiguration_ocspStaplingEnabled(const QSslConfiguration* self) {
	return self->ocspStaplingEnabled();
}

void QSslConfiguration_setAllowedNextProtocols(QSslConfiguration* self, struct seaqt_array /* of struct seaqt_string */  protocols) {
	QList<QByteArray> protocols_QList;
	protocols_QList.reserve(protocols.len);
	struct seaqt_string* protocols_arr = static_cast<struct seaqt_string*>(protocols.data);
	for(size_t i = 0; i < protocols.len; ++i) {
		QByteArray protocols_arr_i_QByteArray(protocols_arr[i].data, protocols_arr[i].len);
		protocols_QList.push_back(protocols_arr_i_QByteArray);
	}
	self->setAllowedNextProtocols(protocols_QList);
}

struct seaqt_array /* of struct seaqt_string */  QSslConfiguration_allowedNextProtocols(const QSslConfiguration* self) {
	QList<QByteArray> _ret = self->allowedNextProtocols();
	// Convert QList<> from C++ memory to manually-managed C memory
	struct seaqt_string* _arr = static_cast<struct seaqt_string*>(malloc(sizeof(struct seaqt_string) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		QByteArray _lv_qb = _ret[i];
		struct seaqt_string _lv_ms;
		_lv_ms.len = _lv_qb.length();
		_lv_ms.data = static_cast<char*>(malloc(_lv_ms.len));
		memcpy(_lv_ms.data, _lv_qb.data(), _lv_ms.len);
		_arr[i] = _lv_ms;
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_string QSslConfiguration_nextNegotiatedProtocol(const QSslConfiguration* self) {
	QByteArray _qb = self->nextNegotiatedProtocol();
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

int QSslConfiguration_nextProtocolNegotiationStatus(const QSslConfiguration* self) {
	QSslConfiguration::NextProtocolNegotiationStatus _ret = self->nextProtocolNegotiationStatus();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of QSslKeyingMaterial* */  QSslConfiguration_takeKeyingMaterial(QSslConfiguration* self) {
	QList<QSslKeyingMaterial> _ret = self->takeKeyingMaterial();
	// Convert QList<> from C++ memory to manually-managed C memory
	QSslKeyingMaterial** _arr = static_cast<QSslKeyingMaterial**>(malloc(sizeof(QSslKeyingMaterial*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QSslKeyingMaterial(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QSslConfiguration_setKeyingMaterial(QSslConfiguration* self, struct seaqt_array /* of QSslKeyingMaterial* */  keyMaterial) {
	QList<QSslKeyingMaterial> keyMaterial_QList;
	keyMaterial_QList.reserve(keyMaterial.len);
	QSslKeyingMaterial** keyMaterial_arr = static_cast<QSslKeyingMaterial**>(keyMaterial.data);
	for(size_t i = 0; i < keyMaterial.len; ++i) {
		keyMaterial_QList.push_back(*(keyMaterial_arr[i]));
	}
	self->setKeyingMaterial(keyMaterial_QList);
}

bool QSslConfiguration_addCaCertificates_path_format(QSslConfiguration* self, struct seaqt_string path, int format) {
	QString path_QString = QString::fromUtf8(path.data, path.len);
	return self->addCaCertificates(path_QString, static_cast<QSsl::EncodingFormat>(format));
}

bool QSslConfiguration_addCaCertificates_path_format_syntax(QSslConfiguration* self, struct seaqt_string path, int format, int syntax) {
	QString path_QString = QString::fromUtf8(path.data, path.len);
	return self->addCaCertificates(path_QString, static_cast<QSsl::EncodingFormat>(format), static_cast<QSslCertificate::PatternSyntax>(syntax));
}

void QSslConfiguration_delete(QSslConfiguration* self) {
	delete self;
}

