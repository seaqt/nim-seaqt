#include <QAbstractSocket>
#include <QChildEvent>
#include <QEvent>
#include <QHostAddress>
#include <QIODevice>
#include <QIODeviceBase>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTcpSocket>
#include <QTimerEvent>
#include <QVariant>
#include <qtcpsocket.h>
#include "gen_qtcpsocket.h"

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

class VirtualQTcpSocket final : public QTcpSocket {
	const QTcpSocket_VTable* vtbl;
public:
	friend void* QTcpSocket_vdata(VirtualQTcpSocket* self);
	friend VirtualQTcpSocket* vdata_QTcpSocket(void* vdata);

	VirtualQTcpSocket(const QTcpSocket_VTable* vtbl): QTcpSocket(), vtbl(vtbl) {}
	VirtualQTcpSocket(const QTcpSocket_VTable* vtbl, QObject* parent): QTcpSocket(parent), vtbl(vtbl) {}

	virtual ~VirtualQTcpSocket() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QTcpSocket::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QTcpSocket_virtualbase_metaObject(const VirtualQTcpSocket* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QTcpSocket::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QTcpSocket_virtualbase_metacast(VirtualQTcpSocket* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QTcpSocket::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QTcpSocket_virtualbase_metacall(VirtualQTcpSocket* self, int param1, int param2, void** param3);

	virtual void resume() override {
		if (vtbl->resume == 0) {
			QTcpSocket::resume();
			return;
		}

		vtbl->resume(this);
	}

	friend void QTcpSocket_virtualbase_resume(VirtualQTcpSocket* self);

	virtual bool bind(const QHostAddress& address, quint16 port, QAbstractSocket::BindMode mode) override {
		if (vtbl->bind_address_port_mode == 0) {
			return QTcpSocket::bind(address, port, mode);
		}

		const QHostAddress& address_ret = address;
		// Cast returned reference into pointer
		QHostAddress* sigval1 = const_cast<QHostAddress*>(&address_ret);
		quint16 port_ret = port;
		unsigned short sigval2 = static_cast<unsigned short>(port_ret);
		QAbstractSocket::BindMode mode_ret = mode;
		int sigval3 = static_cast<int>(mode_ret);
		bool callback_return_value = vtbl->bind_address_port_mode(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_bind_address_port_mode(VirtualQTcpSocket* self, QHostAddress* address, unsigned short port, int mode);

	virtual void connectToHost(const QString& hostName, quint16 port, QIODeviceBase::OpenMode mode, QAbstractSocket::NetworkLayerProtocol protocol) override {
		if (vtbl->connectToHost_hostName_port_mode_protocol == 0) {
			QTcpSocket::connectToHost(hostName, port, mode, protocol);
			return;
		}

		const QString hostName_ret = hostName;
		// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
		QByteArray hostName_b = hostName_ret.toUtf8();
		struct seaqt_string hostName_ms;
		hostName_ms.len = hostName_b.length();
		hostName_ms.data = static_cast<char*>(malloc(hostName_ms.len));
		memcpy(hostName_ms.data, hostName_b.data(), hostName_ms.len);
		struct seaqt_string sigval1 = hostName_ms;
		quint16 port_ret = port;
		unsigned short sigval2 = static_cast<unsigned short>(port_ret);
		QIODeviceBase::OpenMode mode_ret = mode;
		int sigval3 = static_cast<int>(mode_ret);
		QAbstractSocket::NetworkLayerProtocol protocol_ret = protocol;
		int sigval4 = static_cast<int>(protocol_ret);
		vtbl->connectToHost_hostName_port_mode_protocol(this, sigval1, sigval2, sigval3, sigval4);
	}

	friend void QTcpSocket_virtualbase_connectToHost_hostName_port_mode_protocol(VirtualQTcpSocket* self, struct seaqt_string hostName, unsigned short port, int mode, int protocol);

	virtual void disconnectFromHost() override {
		if (vtbl->disconnectFromHost == 0) {
			QTcpSocket::disconnectFromHost();
			return;
		}

		vtbl->disconnectFromHost(this);
	}

	friend void QTcpSocket_virtualbase_disconnectFromHost(VirtualQTcpSocket* self);

	virtual qint64 bytesAvailable() const override {
		if (vtbl->bytesAvailable == 0) {
			return QTcpSocket::bytesAvailable();
		}

		long long callback_return_value = vtbl->bytesAvailable(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_bytesAvailable(const VirtualQTcpSocket* self);

	virtual qint64 bytesToWrite() const override {
		if (vtbl->bytesToWrite == 0) {
			return QTcpSocket::bytesToWrite();
		}

		long long callback_return_value = vtbl->bytesToWrite(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_bytesToWrite(const VirtualQTcpSocket* self);

	virtual void setReadBufferSize(qint64 size) override {
		if (vtbl->setReadBufferSize == 0) {
			QTcpSocket::setReadBufferSize(size);
			return;
		}

		qint64 size_ret = size;
		long long sigval1 = static_cast<long long>(size_ret);
		vtbl->setReadBufferSize(this, sigval1);
	}

	friend void QTcpSocket_virtualbase_setReadBufferSize(VirtualQTcpSocket* self, long long size);

	virtual qintptr socketDescriptor() const override {
		if (vtbl->socketDescriptor == 0) {
			return QTcpSocket::socketDescriptor();
		}

		intptr_t callback_return_value = vtbl->socketDescriptor(this);
		return (qintptr)(callback_return_value);
	}

	friend intptr_t QTcpSocket_virtualbase_socketDescriptor(const VirtualQTcpSocket* self);

	virtual bool setSocketDescriptor(qintptr socketDescriptor, QAbstractSocket::SocketState state, QIODeviceBase::OpenMode openMode) override {
		if (vtbl->setSocketDescriptor == 0) {
			return QTcpSocket::setSocketDescriptor(socketDescriptor, state, openMode);
		}

		qintptr socketDescriptor_ret = socketDescriptor;
		intptr_t sigval1 = (intptr_t)(socketDescriptor_ret);
		QAbstractSocket::SocketState state_ret = state;
		int sigval2 = static_cast<int>(state_ret);
		QIODeviceBase::OpenMode openMode_ret = openMode;
		int sigval3 = static_cast<int>(openMode_ret);
		bool callback_return_value = vtbl->setSocketDescriptor(this, sigval1, sigval2, sigval3);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_setSocketDescriptor(VirtualQTcpSocket* self, intptr_t socketDescriptor, int state, int openMode);

	virtual void setSocketOption(QAbstractSocket::SocketOption option, const QVariant& value) override {
		if (vtbl->setSocketOption == 0) {
			QTcpSocket::setSocketOption(option, value);
			return;
		}

		QAbstractSocket::SocketOption option_ret = option;
		int sigval1 = static_cast<int>(option_ret);
		const QVariant& value_ret = value;
		// Cast returned reference into pointer
		QVariant* sigval2 = const_cast<QVariant*>(&value_ret);
		vtbl->setSocketOption(this, sigval1, sigval2);
	}

	friend void QTcpSocket_virtualbase_setSocketOption(VirtualQTcpSocket* self, int option, QVariant* value);

	virtual QVariant socketOption(QAbstractSocket::SocketOption option) override {
		if (vtbl->socketOption == 0) {
			return QTcpSocket::socketOption(option);
		}

		QAbstractSocket::SocketOption option_ret = option;
		int sigval1 = static_cast<int>(option_ret);
		QVariant* callback_return_value = vtbl->socketOption(this, sigval1);
		auto callback_return_value_Value = std::move(*callback_return_value);
		delete callback_return_value;
		return callback_return_value_Value;
	}

	friend QVariant* QTcpSocket_virtualbase_socketOption(VirtualQTcpSocket* self, int option);

	virtual void close() override {
		if (vtbl->close == 0) {
			QTcpSocket::close();
			return;
		}

		vtbl->close(this);
	}

	friend void QTcpSocket_virtualbase_close(VirtualQTcpSocket* self);

	virtual bool isSequential() const override {
		if (vtbl->isSequential == 0) {
			return QTcpSocket::isSequential();
		}

		bool callback_return_value = vtbl->isSequential(this);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_isSequential(const VirtualQTcpSocket* self);

	virtual bool waitForConnected(int msecs) override {
		if (vtbl->waitForConnected == 0) {
			return QTcpSocket::waitForConnected(msecs);
		}

		int sigval1 = msecs;
		bool callback_return_value = vtbl->waitForConnected(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_waitForConnected(VirtualQTcpSocket* self, int msecs);

	virtual bool waitForReadyRead(int msecs) override {
		if (vtbl->waitForReadyRead == 0) {
			return QTcpSocket::waitForReadyRead(msecs);
		}

		int sigval1 = msecs;
		bool callback_return_value = vtbl->waitForReadyRead(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_waitForReadyRead(VirtualQTcpSocket* self, int msecs);

	virtual bool waitForBytesWritten(int msecs) override {
		if (vtbl->waitForBytesWritten == 0) {
			return QTcpSocket::waitForBytesWritten(msecs);
		}

		int sigval1 = msecs;
		bool callback_return_value = vtbl->waitForBytesWritten(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_waitForBytesWritten(VirtualQTcpSocket* self, int msecs);

	virtual bool waitForDisconnected(int msecs) override {
		if (vtbl->waitForDisconnected == 0) {
			return QTcpSocket::waitForDisconnected(msecs);
		}

		int sigval1 = msecs;
		bool callback_return_value = vtbl->waitForDisconnected(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_waitForDisconnected(VirtualQTcpSocket* self, int msecs);

	virtual qint64 readData(char* data, qint64 maxlen) override {
		if (vtbl->readData == 0) {
			return QTcpSocket::readData(data, maxlen);
		}

		char* sigval1 = data;
		qint64 maxlen_ret = maxlen;
		long long sigval2 = static_cast<long long>(maxlen_ret);
		long long callback_return_value = vtbl->readData(this, sigval1, sigval2);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_readData(VirtualQTcpSocket* self, char* data, long long maxlen);

	virtual qint64 readLineData(char* data, qint64 maxlen) override {
		if (vtbl->readLineData == 0) {
			return QTcpSocket::readLineData(data, maxlen);
		}

		char* sigval1 = data;
		qint64 maxlen_ret = maxlen;
		long long sigval2 = static_cast<long long>(maxlen_ret);
		long long callback_return_value = vtbl->readLineData(this, sigval1, sigval2);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_readLineData(VirtualQTcpSocket* self, char* data, long long maxlen);

	virtual qint64 skipData(qint64 maxSize) override {
		if (vtbl->skipData == 0) {
			return QTcpSocket::skipData(maxSize);
		}

		qint64 maxSize_ret = maxSize;
		long long sigval1 = static_cast<long long>(maxSize_ret);
		long long callback_return_value = vtbl->skipData(this, sigval1);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_skipData(VirtualQTcpSocket* self, long long maxSize);

	virtual qint64 writeData(const char* data, qint64 len) override {
		if (vtbl->writeData == 0) {
			return QTcpSocket::writeData(data, len);
		}

		const char* sigval1 = (const char*) data;
		qint64 len_ret = len;
		long long sigval2 = static_cast<long long>(len_ret);
		long long callback_return_value = vtbl->writeData(this, sigval1, sigval2);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_writeData(VirtualQTcpSocket* self, const char* data, long long len);

	virtual bool open(QIODeviceBase::OpenMode mode) override {
		if (vtbl->open == 0) {
			return QTcpSocket::open(mode);
		}

		QIODeviceBase::OpenMode mode_ret = mode;
		int sigval1 = static_cast<int>(mode_ret);
		bool callback_return_value = vtbl->open(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_open(VirtualQTcpSocket* self, int mode);

	virtual qint64 pos() const override {
		if (vtbl->pos == 0) {
			return QTcpSocket::pos();
		}

		long long callback_return_value = vtbl->pos(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_pos(const VirtualQTcpSocket* self);

	virtual qint64 size() const override {
		if (vtbl->size == 0) {
			return QTcpSocket::size();
		}

		long long callback_return_value = vtbl->size(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QTcpSocket_virtualbase_size(const VirtualQTcpSocket* self);

	virtual bool seek(qint64 pos) override {
		if (vtbl->seek == 0) {
			return QTcpSocket::seek(pos);
		}

		qint64 pos_ret = pos;
		long long sigval1 = static_cast<long long>(pos_ret);
		bool callback_return_value = vtbl->seek(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_seek(VirtualQTcpSocket* self, long long pos);

	virtual bool atEnd() const override {
		if (vtbl->atEnd == 0) {
			return QTcpSocket::atEnd();
		}

		bool callback_return_value = vtbl->atEnd(this);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_atEnd(const VirtualQTcpSocket* self);

	virtual bool reset() override {
		if (vtbl->reset == 0) {
			return QTcpSocket::reset();
		}

		bool callback_return_value = vtbl->reset(this);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_reset(VirtualQTcpSocket* self);

	virtual bool canReadLine() const override {
		if (vtbl->canReadLine == 0) {
			return QTcpSocket::canReadLine();
		}

		bool callback_return_value = vtbl->canReadLine(this);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_canReadLine(const VirtualQTcpSocket* self);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QTcpSocket::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_event(VirtualQTcpSocket* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QTcpSocket::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QTcpSocket_virtualbase_eventFilter(VirtualQTcpSocket* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QTcpSocket::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QTcpSocket_virtualbase_timerEvent(VirtualQTcpSocket* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QTcpSocket::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QTcpSocket_virtualbase_childEvent(VirtualQTcpSocket* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QTcpSocket::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QTcpSocket_virtualbase_customEvent(VirtualQTcpSocket* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QTcpSocket::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QTcpSocket_virtualbase_connectNotify(VirtualQTcpSocket* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QTcpSocket::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QTcpSocket_virtualbase_disconnectNotify(VirtualQTcpSocket* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend void QTcpSocket_protectedbase_setSocketState(VirtualQTcpSocket* self, int state);
	friend void QTcpSocket_protectedbase_setSocketError(VirtualQTcpSocket* self, int socketError);
	friend void QTcpSocket_protectedbase_setLocalPort(VirtualQTcpSocket* self, unsigned short port);
	friend void QTcpSocket_protectedbase_setLocalAddress(VirtualQTcpSocket* self, QHostAddress* address);
	friend void QTcpSocket_protectedbase_setPeerPort(VirtualQTcpSocket* self, unsigned short port);
	friend void QTcpSocket_protectedbase_setPeerAddress(VirtualQTcpSocket* self, QHostAddress* address);
	friend void QTcpSocket_protectedbase_setPeerName(VirtualQTcpSocket* self, struct seaqt_string name);
	friend void QTcpSocket_protectedbase_setOpenMode(VirtualQTcpSocket* self, int openMode);
	friend void QTcpSocket_protectedbase_setErrorString(VirtualQTcpSocket* self, struct seaqt_string errorString);
	friend QObject* QTcpSocket_protectedbase_sender(const VirtualQTcpSocket* self);
	friend int QTcpSocket_protectedbase_senderSignalIndex(const VirtualQTcpSocket* self);
	friend int QTcpSocket_protectedbase_receivers(const VirtualQTcpSocket* self, const char* signal);
	friend bool QTcpSocket_protectedbase_isSignalConnected(const VirtualQTcpSocket* self, QMetaMethod* signal);
};

VirtualQTcpSocket* QTcpSocket_new(const QTcpSocket_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQTcpSocket>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQTcpSocket(vtbl) : nullptr;
}

VirtualQTcpSocket* QTcpSocket_new_parent(const QTcpSocket_VTable* vtbl, size_t vdata, QObject* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQTcpSocket>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQTcpSocket(vtbl, parent) : nullptr;
}

void QTcpSocket_virtbase(QTcpSocket* src, QAbstractSocket** outptr_QAbstractSocket) {
	*outptr_QAbstractSocket = static_cast<QAbstractSocket*>(src);
}

QMetaObject* QTcpSocket_metaObject(const QTcpSocket* self) {
	return (QMetaObject*) self->metaObject();
}

void* QTcpSocket_metacast(QTcpSocket* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QTcpSocket_metacall(QTcpSocket* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QTcpSocket_tr_s(const char* s) {
	QString _ret = QTcpSocket::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QTcpSocket_bind_addr(QTcpSocket* self, int addr) {
	return self->bind(static_cast<QHostAddress::SpecialAddress>(addr));
}

struct seaqt_string QTcpSocket_tr_s_c(const char* s, const char* c) {
	QString _ret = QTcpSocket::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QTcpSocket_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QTcpSocket::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QTcpSocket_bind_addr_port(QTcpSocket* self, int addr, unsigned short port) {
	return self->bind(static_cast<QHostAddress::SpecialAddress>(addr), static_cast<quint16>(port));
}

bool QTcpSocket_bind_addr_port_mode(QTcpSocket* self, int addr, unsigned short port, int mode) {
	return self->bind(static_cast<QHostAddress::SpecialAddress>(addr), static_cast<quint16>(port), static_cast<QAbstractSocket::BindMode>(mode));
}

const QMetaObject* QTcpSocket_staticMetaObject() { return &QTcpSocket::staticMetaObject; }
void* QTcpSocket_vdata(VirtualQTcpSocket* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQTcpSocket>()); }
VirtualQTcpSocket* vdata_QTcpSocket(void* vdata) { return reinterpret_cast<VirtualQTcpSocket*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQTcpSocket>()); }

QMetaObject* QTcpSocket_virtualbase_metaObject(const VirtualQTcpSocket* self) {

	return (QMetaObject*) self->QTcpSocket::metaObject();
}

void* QTcpSocket_virtualbase_metacast(VirtualQTcpSocket* self, const char* param1) {

	return self->QTcpSocket::qt_metacast(param1);
}

int QTcpSocket_virtualbase_metacall(VirtualQTcpSocket* self, int param1, int param2, void** param3) {

	return self->QTcpSocket::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

void QTcpSocket_virtualbase_resume(VirtualQTcpSocket* self) {

	self->QTcpSocket::resume();
}

bool QTcpSocket_virtualbase_bind_address_port_mode(VirtualQTcpSocket* self, QHostAddress* address, unsigned short port, int mode) {

	return self->QTcpSocket::bind(*address, static_cast<quint16>(port), static_cast<VirtualQTcpSocket::BindMode>(mode));
}

void QTcpSocket_virtualbase_connectToHost_hostName_port_mode_protocol(VirtualQTcpSocket* self, struct seaqt_string hostName, unsigned short port, int mode, int protocol) {
	QString hostName_QString = QString::fromUtf8(hostName.data, hostName.len);

	self->QTcpSocket::connectToHost(hostName_QString, static_cast<quint16>(port), static_cast<VirtualQTcpSocket::OpenMode>(mode), static_cast<VirtualQTcpSocket::NetworkLayerProtocol>(protocol));
}

void QTcpSocket_virtualbase_disconnectFromHost(VirtualQTcpSocket* self) {

	self->QTcpSocket::disconnectFromHost();
}

long long QTcpSocket_virtualbase_bytesAvailable(const VirtualQTcpSocket* self) {

	qint64 _ret = self->QTcpSocket::bytesAvailable();
	return static_cast<long long>(_ret);
}

long long QTcpSocket_virtualbase_bytesToWrite(const VirtualQTcpSocket* self) {

	qint64 _ret = self->QTcpSocket::bytesToWrite();
	return static_cast<long long>(_ret);
}

void QTcpSocket_virtualbase_setReadBufferSize(VirtualQTcpSocket* self, long long size) {

	self->QTcpSocket::setReadBufferSize(static_cast<qint64>(size));
}

intptr_t QTcpSocket_virtualbase_socketDescriptor(const VirtualQTcpSocket* self) {

	qintptr _ret = self->QTcpSocket::socketDescriptor();
	return (intptr_t)(_ret);
}

bool QTcpSocket_virtualbase_setSocketDescriptor(VirtualQTcpSocket* self, intptr_t socketDescriptor, int state, int openMode) {

	return self->QTcpSocket::setSocketDescriptor((qintptr)(socketDescriptor), static_cast<VirtualQTcpSocket::SocketState>(state), static_cast<VirtualQTcpSocket::OpenMode>(openMode));
}

void QTcpSocket_virtualbase_setSocketOption(VirtualQTcpSocket* self, int option, QVariant* value) {

	self->QTcpSocket::setSocketOption(static_cast<VirtualQTcpSocket::SocketOption>(option), *value);
}

QVariant* QTcpSocket_virtualbase_socketOption(VirtualQTcpSocket* self, int option) {

	return new QVariant(self->QTcpSocket::socketOption(static_cast<VirtualQTcpSocket::SocketOption>(option)));
}

void QTcpSocket_virtualbase_close(VirtualQTcpSocket* self) {

	self->QTcpSocket::close();
}

bool QTcpSocket_virtualbase_isSequential(const VirtualQTcpSocket* self) {

	return self->QTcpSocket::isSequential();
}

bool QTcpSocket_virtualbase_waitForConnected(VirtualQTcpSocket* self, int msecs) {

	return self->QTcpSocket::waitForConnected(static_cast<int>(msecs));
}

bool QTcpSocket_virtualbase_waitForReadyRead(VirtualQTcpSocket* self, int msecs) {

	return self->QTcpSocket::waitForReadyRead(static_cast<int>(msecs));
}

bool QTcpSocket_virtualbase_waitForBytesWritten(VirtualQTcpSocket* self, int msecs) {

	return self->QTcpSocket::waitForBytesWritten(static_cast<int>(msecs));
}

bool QTcpSocket_virtualbase_waitForDisconnected(VirtualQTcpSocket* self, int msecs) {

	return self->QTcpSocket::waitForDisconnected(static_cast<int>(msecs));
}

long long QTcpSocket_virtualbase_readData(VirtualQTcpSocket* self, char* data, long long maxlen) {

	qint64 _ret = self->QTcpSocket::readData(data, static_cast<qint64>(maxlen));
	return static_cast<long long>(_ret);
}

long long QTcpSocket_virtualbase_readLineData(VirtualQTcpSocket* self, char* data, long long maxlen) {

	qint64 _ret = self->QTcpSocket::readLineData(data, static_cast<qint64>(maxlen));
	return static_cast<long long>(_ret);
}

long long QTcpSocket_virtualbase_skipData(VirtualQTcpSocket* self, long long maxSize) {

	qint64 _ret = self->QTcpSocket::skipData(static_cast<qint64>(maxSize));
	return static_cast<long long>(_ret);
}

long long QTcpSocket_virtualbase_writeData(VirtualQTcpSocket* self, const char* data, long long len) {

	qint64 _ret = self->QTcpSocket::writeData(data, static_cast<qint64>(len));
	return static_cast<long long>(_ret);
}

bool QTcpSocket_virtualbase_open(VirtualQTcpSocket* self, int mode) {

	return self->QTcpSocket::open(static_cast<VirtualQTcpSocket::OpenMode>(mode));
}

long long QTcpSocket_virtualbase_pos(const VirtualQTcpSocket* self) {

	qint64 _ret = self->QTcpSocket::pos();
	return static_cast<long long>(_ret);
}

long long QTcpSocket_virtualbase_size(const VirtualQTcpSocket* self) {

	qint64 _ret = self->QTcpSocket::size();
	return static_cast<long long>(_ret);
}

bool QTcpSocket_virtualbase_seek(VirtualQTcpSocket* self, long long pos) {

	return self->QTcpSocket::seek(static_cast<qint64>(pos));
}

bool QTcpSocket_virtualbase_atEnd(const VirtualQTcpSocket* self) {

	return self->QTcpSocket::atEnd();
}

bool QTcpSocket_virtualbase_reset(VirtualQTcpSocket* self) {

	return self->QTcpSocket::reset();
}

bool QTcpSocket_virtualbase_canReadLine(const VirtualQTcpSocket* self) {

	return self->QTcpSocket::canReadLine();
}

bool QTcpSocket_virtualbase_event(VirtualQTcpSocket* self, QEvent* event) {

	return self->QTcpSocket::event(event);
}

bool QTcpSocket_virtualbase_eventFilter(VirtualQTcpSocket* self, QObject* watched, QEvent* event) {

	return self->QTcpSocket::eventFilter(watched, event);
}

void QTcpSocket_virtualbase_timerEvent(VirtualQTcpSocket* self, QTimerEvent* event) {

	self->QTcpSocket::timerEvent(event);
}

void QTcpSocket_virtualbase_childEvent(VirtualQTcpSocket* self, QChildEvent* event) {

	self->QTcpSocket::childEvent(event);
}

void QTcpSocket_virtualbase_customEvent(VirtualQTcpSocket* self, QEvent* event) {

	self->QTcpSocket::customEvent(event);
}

void QTcpSocket_virtualbase_connectNotify(VirtualQTcpSocket* self, QMetaMethod* signal) {

	self->QTcpSocket::connectNotify(*signal);
}

void QTcpSocket_virtualbase_disconnectNotify(VirtualQTcpSocket* self, QMetaMethod* signal) {

	self->QTcpSocket::disconnectNotify(*signal);
}

void QTcpSocket_protectedbase_setSocketState(VirtualQTcpSocket* self, int state) {
	self->QTcpSocket::setSocketState(static_cast<VirtualQTcpSocket::SocketState>(state));
}

void QTcpSocket_protectedbase_setSocketError(VirtualQTcpSocket* self, int socketError) {
	self->QTcpSocket::setSocketError(static_cast<VirtualQTcpSocket::SocketError>(socketError));
}

void QTcpSocket_protectedbase_setLocalPort(VirtualQTcpSocket* self, unsigned short port) {
	self->QTcpSocket::setLocalPort(static_cast<quint16>(port));
}

void QTcpSocket_protectedbase_setLocalAddress(VirtualQTcpSocket* self, QHostAddress* address) {
	self->QTcpSocket::setLocalAddress(*address);
}

void QTcpSocket_protectedbase_setPeerPort(VirtualQTcpSocket* self, unsigned short port) {
	self->QTcpSocket::setPeerPort(static_cast<quint16>(port));
}

void QTcpSocket_protectedbase_setPeerAddress(VirtualQTcpSocket* self, QHostAddress* address) {
	self->QTcpSocket::setPeerAddress(*address);
}

void QTcpSocket_protectedbase_setPeerName(VirtualQTcpSocket* self, struct seaqt_string name) {
		QString name_QString = QString::fromUtf8(name.data, name.len);
	self->QTcpSocket::setPeerName(name_QString);
}

void QTcpSocket_protectedbase_setOpenMode(VirtualQTcpSocket* self, int openMode) {
	self->QTcpSocket::setOpenMode(static_cast<VirtualQTcpSocket::OpenMode>(openMode));
}

void QTcpSocket_protectedbase_setErrorString(VirtualQTcpSocket* self, struct seaqt_string errorString) {
		QString errorString_QString = QString::fromUtf8(errorString.data, errorString.len);
	self->QTcpSocket::setErrorString(errorString_QString);
}

QObject* QTcpSocket_protectedbase_sender(const VirtualQTcpSocket* self) {
	return self->QTcpSocket::sender();
}

int QTcpSocket_protectedbase_senderSignalIndex(const VirtualQTcpSocket* self) {
	return self->QTcpSocket::senderSignalIndex();
}

int QTcpSocket_protectedbase_receivers(const VirtualQTcpSocket* self, const char* signal) {
	return self->QTcpSocket::receivers(signal);
}

bool QTcpSocket_protectedbase_isSignalConnected(const VirtualQTcpSocket* self, QMetaMethod* signal) {
	return self->QTcpSocket::isSignalConnected(*signal);
}

void QTcpSocket_delete(QTcpSocket* self) {
	delete self;
}

