#include <QByteArray>
#include <QChildEvent>
#include <QEvent>
#include <QFile>
#include <QFileDevice>
#include <QIODevice>
#include <QMetaMethod>
#include <QMetaObject>
#include <QObject>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTimerEvent>
#include <qfile.h>
#include "gen_qfile.h"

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

class VirtualQFile final : public QFile {
	const QFile_VTable* vtbl;
public:
	friend void* QFile_vdata(VirtualQFile* self);
	friend VirtualQFile* vdata_QFile(void* vdata);

	VirtualQFile(const QFile_VTable* vtbl): QFile(), vtbl(vtbl) {}
	VirtualQFile(const QFile_VTable* vtbl, const QString& name): QFile(name), vtbl(vtbl) {}
	VirtualQFile(const QFile_VTable* vtbl, QObject* parent): QFile(parent), vtbl(vtbl) {}
	VirtualQFile(const QFile_VTable* vtbl, const QString& name, QObject* parent): QFile(name, parent), vtbl(vtbl) {}

	virtual ~VirtualQFile() override { if(vtbl->destructor) vtbl->destructor(this); }

	void operator delete(void* p) { ::operator delete(p); }
	virtual const QMetaObject* metaObject() const override {
		if (vtbl->metaObject == 0) {
			return QFile::metaObject();
		}

		QMetaObject* callback_return_value = vtbl->metaObject(this);
		return callback_return_value;
	}

	friend QMetaObject* QFile_virtualbase_metaObject(const VirtualQFile* self);

	virtual void* qt_metacast(const char* param1) override {
		if (vtbl->metacast == 0) {
			return QFile::qt_metacast(param1);
		}

		const char* sigval1 = (const char*) param1;
		void* callback_return_value = vtbl->metacast(this, sigval1);
		return callback_return_value;
	}

	friend void* QFile_virtualbase_metacast(VirtualQFile* self, const char* param1);

	virtual int qt_metacall(QMetaObject::Call param1, int param2, void** param3) override {
		if (vtbl->metacall == 0) {
			return QFile::qt_metacall(param1, param2, param3);
		}

		QMetaObject::Call param1_ret = param1;
		int sigval1 = static_cast<int>(param1_ret);
		int sigval2 = param2;
		void** sigval3 = param3;
		int callback_return_value = vtbl->metacall(this, sigval1, sigval2, sigval3);
		return static_cast<int>(callback_return_value);
	}

	friend int QFile_virtualbase_metacall(VirtualQFile* self, int param1, int param2, void** param3);

	virtual QString fileName() const override {
		if (vtbl->fileName == 0) {
			return QFile::fileName();
		}

		struct seaqt_string callback_return_value = vtbl->fileName(this);
		QString callback_return_value_QString = QString::fromUtf8(callback_return_value.data, callback_return_value.len);
		free(callback_return_value.data);
		return callback_return_value_QString;
	}

	friend struct seaqt_string QFile_virtualbase_fileName(const VirtualQFile* self);

	virtual bool open(QIODevice::OpenMode flags) override {
		if (vtbl->open_flags == 0) {
			return QFile::open(flags);
		}

		QIODevice::OpenMode flags_ret = flags;
		int sigval1 = static_cast<int>(flags_ret);
		bool callback_return_value = vtbl->open_flags(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_open_flags(VirtualQFile* self, int flags);

	virtual qint64 size() const override {
		if (vtbl->size == 0) {
			return QFile::size();
		}

		long long callback_return_value = vtbl->size(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_size(const VirtualQFile* self);

	virtual bool resize(qint64 sz) override {
		if (vtbl->resize_sz == 0) {
			return QFile::resize(sz);
		}

		qint64 sz_ret = sz;
		long long sigval1 = static_cast<long long>(sz_ret);
		bool callback_return_value = vtbl->resize_sz(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_resize_sz(VirtualQFile* self, long long sz);

	virtual QFileDevice::Permissions permissions() const override {
		if (vtbl->permissions == 0) {
			return QFile::permissions();
		}

		int callback_return_value = vtbl->permissions(this);
		return static_cast<QFileDevice::Permissions>(callback_return_value);
	}

	friend int QFile_virtualbase_permissions(const VirtualQFile* self);

	virtual bool setPermissions(QFileDevice::Permissions permissionSpec) override {
		if (vtbl->setPermissions_permissionSpec == 0) {
			return QFile::setPermissions(permissionSpec);
		}

		QFileDevice::Permissions permissionSpec_ret = permissionSpec;
		int sigval1 = static_cast<int>(permissionSpec_ret);
		bool callback_return_value = vtbl->setPermissions_permissionSpec(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_setPermissions_permissionSpec(VirtualQFile* self, int permissionSpec);

	virtual void close() override {
		if (vtbl->close == 0) {
			QFile::close();
			return;
		}

		vtbl->close(this);
	}

	friend void QFile_virtualbase_close(VirtualQFile* self);

	virtual bool isSequential() const override {
		if (vtbl->isSequential == 0) {
			return QFile::isSequential();
		}

		bool callback_return_value = vtbl->isSequential(this);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_isSequential(const VirtualQFile* self);

	virtual qint64 pos() const override {
		if (vtbl->pos == 0) {
			return QFile::pos();
		}

		long long callback_return_value = vtbl->pos(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_pos(const VirtualQFile* self);

	virtual bool seek(qint64 offset) override {
		if (vtbl->seek == 0) {
			return QFile::seek(offset);
		}

		qint64 offset_ret = offset;
		long long sigval1 = static_cast<long long>(offset_ret);
		bool callback_return_value = vtbl->seek(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_seek(VirtualQFile* self, long long offset);

	virtual bool atEnd() const override {
		if (vtbl->atEnd == 0) {
			return QFile::atEnd();
		}

		bool callback_return_value = vtbl->atEnd(this);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_atEnd(const VirtualQFile* self);

	virtual qint64 readData(char* data, qint64 maxlen) override {
		if (vtbl->readData == 0) {
			return QFile::readData(data, maxlen);
		}

		char* sigval1 = data;
		qint64 maxlen_ret = maxlen;
		long long sigval2 = static_cast<long long>(maxlen_ret);
		long long callback_return_value = vtbl->readData(this, sigval1, sigval2);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_readData(VirtualQFile* self, char* data, long long maxlen);

	virtual qint64 writeData(const char* data, qint64 len) override {
		if (vtbl->writeData == 0) {
			return QFile::writeData(data, len);
		}

		const char* sigval1 = (const char*) data;
		qint64 len_ret = len;
		long long sigval2 = static_cast<long long>(len_ret);
		long long callback_return_value = vtbl->writeData(this, sigval1, sigval2);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_writeData(VirtualQFile* self, const char* data, long long len);

	virtual qint64 readLineData(char* data, qint64 maxlen) override {
		if (vtbl->readLineData == 0) {
			return QFile::readLineData(data, maxlen);
		}

		char* sigval1 = data;
		qint64 maxlen_ret = maxlen;
		long long sigval2 = static_cast<long long>(maxlen_ret);
		long long callback_return_value = vtbl->readLineData(this, sigval1, sigval2);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_readLineData(VirtualQFile* self, char* data, long long maxlen);

	virtual bool reset() override {
		if (vtbl->reset == 0) {
			return QFile::reset();
		}

		bool callback_return_value = vtbl->reset(this);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_reset(VirtualQFile* self);

	virtual qint64 bytesAvailable() const override {
		if (vtbl->bytesAvailable == 0) {
			return QFile::bytesAvailable();
		}

		long long callback_return_value = vtbl->bytesAvailable(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_bytesAvailable(const VirtualQFile* self);

	virtual qint64 bytesToWrite() const override {
		if (vtbl->bytesToWrite == 0) {
			return QFile::bytesToWrite();
		}

		long long callback_return_value = vtbl->bytesToWrite(this);
		return static_cast<qint64>(callback_return_value);
	}

	friend long long QFile_virtualbase_bytesToWrite(const VirtualQFile* self);

	virtual bool canReadLine() const override {
		if (vtbl->canReadLine == 0) {
			return QFile::canReadLine();
		}

		bool callback_return_value = vtbl->canReadLine(this);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_canReadLine(const VirtualQFile* self);

	virtual bool waitForReadyRead(int msecs) override {
		if (vtbl->waitForReadyRead == 0) {
			return QFile::waitForReadyRead(msecs);
		}

		int sigval1 = msecs;
		bool callback_return_value = vtbl->waitForReadyRead(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_waitForReadyRead(VirtualQFile* self, int msecs);

	virtual bool waitForBytesWritten(int msecs) override {
		if (vtbl->waitForBytesWritten == 0) {
			return QFile::waitForBytesWritten(msecs);
		}

		int sigval1 = msecs;
		bool callback_return_value = vtbl->waitForBytesWritten(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_waitForBytesWritten(VirtualQFile* self, int msecs);

	virtual bool event(QEvent* event) override {
		if (vtbl->event == 0) {
			return QFile::event(event);
		}

		QEvent* sigval1 = event;
		bool callback_return_value = vtbl->event(this, sigval1);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_event(VirtualQFile* self, QEvent* event);

	virtual bool eventFilter(QObject* watched, QEvent* event) override {
		if (vtbl->eventFilter == 0) {
			return QFile::eventFilter(watched, event);
		}

		QObject* sigval1 = watched;
		QEvent* sigval2 = event;
		bool callback_return_value = vtbl->eventFilter(this, sigval1, sigval2);
		return callback_return_value;
	}

	friend bool QFile_virtualbase_eventFilter(VirtualQFile* self, QObject* watched, QEvent* event);

	virtual void timerEvent(QTimerEvent* event) override {
		if (vtbl->timerEvent == 0) {
			QFile::timerEvent(event);
			return;
		}

		QTimerEvent* sigval1 = event;
		vtbl->timerEvent(this, sigval1);
	}

	friend void QFile_virtualbase_timerEvent(VirtualQFile* self, QTimerEvent* event);

	virtual void childEvent(QChildEvent* event) override {
		if (vtbl->childEvent == 0) {
			QFile::childEvent(event);
			return;
		}

		QChildEvent* sigval1 = event;
		vtbl->childEvent(this, sigval1);
	}

	friend void QFile_virtualbase_childEvent(VirtualQFile* self, QChildEvent* event);

	virtual void customEvent(QEvent* event) override {
		if (vtbl->customEvent == 0) {
			QFile::customEvent(event);
			return;
		}

		QEvent* sigval1 = event;
		vtbl->customEvent(this, sigval1);
	}

	friend void QFile_virtualbase_customEvent(VirtualQFile* self, QEvent* event);

	virtual void connectNotify(const QMetaMethod& signal) override {
		if (vtbl->connectNotify == 0) {
			QFile::connectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->connectNotify(this, sigval1);
	}

	friend void QFile_virtualbase_connectNotify(VirtualQFile* self, QMetaMethod* signal);

	virtual void disconnectNotify(const QMetaMethod& signal) override {
		if (vtbl->disconnectNotify == 0) {
			QFile::disconnectNotify(signal);
			return;
		}

		const QMetaMethod& signal_ret = signal;
		// Cast returned reference into pointer
		QMetaMethod* sigval1 = const_cast<QMetaMethod*>(&signal_ret);
		vtbl->disconnectNotify(this, sigval1);
	}

	friend void QFile_virtualbase_disconnectNotify(VirtualQFile* self, QMetaMethod* signal);

	// Wrappers to allow calling protected methods:
	friend void QFile_protectedbase_setOpenMode(VirtualQFile* self, int openMode);
	friend void QFile_protectedbase_setErrorString(VirtualQFile* self, struct seaqt_string errorString);
	friend QObject* QFile_protectedbase_sender(const VirtualQFile* self);
	friend int QFile_protectedbase_senderSignalIndex(const VirtualQFile* self);
	friend int QFile_protectedbase_receivers(const VirtualQFile* self, const char* signal);
	friend bool QFile_protectedbase_isSignalConnected(const VirtualQFile* self, QMetaMethod* signal);
};

VirtualQFile* QFile_new(const QFile_VTable* vtbl, size_t vdata) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQFile>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQFile(vtbl) : nullptr;
}

VirtualQFile* QFile_new_name(const QFile_VTable* vtbl, size_t vdata, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQFile>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQFile(vtbl, name_QString) : nullptr;
}

VirtualQFile* QFile_new_parent(const QFile_VTable* vtbl, size_t vdata, QObject* parent) {
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQFile>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQFile(vtbl, parent) : nullptr;
}

VirtualQFile* QFile_new_name_parent(const QFile_VTable* vtbl, size_t vdata, struct seaqt_string name, QObject* parent) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	void* _mem_ = ::operator new(seaqt_aligned_sizeof<VirtualQFile>() + vdata, std::nothrow);
	return _mem_ ? new (_mem_)VirtualQFile(vtbl, name_QString, parent) : nullptr;
}

void QFile_virtbase(QFile* src, QFileDevice** outptr_QFileDevice) {
	*outptr_QFileDevice = static_cast<QFileDevice*>(src);
}

QMetaObject* QFile_metaObject(const QFile* self) {
	return (QMetaObject*) self->metaObject();
}

void* QFile_metacast(QFile* self, const char* param1) {
	return self->qt_metacast(param1);
}

int QFile_metacall(QFile* self, int param1, int param2, void** param3) {
	return self->qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QFile_tr_s(const char* s) {
	QString _ret = QFile::tr(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_trUtf8_s(const char* s) {
	QString _ret = QFile::trUtf8(s);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_fileName(const QFile* self) {
	QString _ret = self->fileName();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QFile_setFileName(QFile* self, struct seaqt_string name) {
	QString name_QString = QString::fromUtf8(name.data, name.len);
	self->setFileName(name_QString);
}

struct seaqt_string QFile_encodeName(struct seaqt_string fileName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	QByteArray _qb = QFile::encodeName(fileName_QString);
	struct seaqt_string _ms;
	_ms.len = _qb.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _qb.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_decodeName_QByteArray(struct seaqt_string localFileName) {
	QByteArray localFileName_QByteArray(localFileName.data, localFileName.len);
	QString _ret = QFile::decodeName(localFileName_QByteArray);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_decodeName_char(const char* localFileName) {
	QString _ret = QFile::decodeName(localFileName);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QFile_exists(const QFile* self) {
	return self->exists();
}

bool QFile_exists_fileName(struct seaqt_string fileName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	return QFile::exists(fileName_QString);
}

struct seaqt_string QFile_readLink(const QFile* self) {
	QString _ret = self->readLink();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_readLink_fileName(struct seaqt_string fileName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	QString _ret = QFile::readLink(fileName_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_symLinkTarget(const QFile* self) {
	QString _ret = self->symLinkTarget();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_symLinkTarget_fileName(struct seaqt_string fileName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	QString _ret = QFile::symLinkTarget(fileName_QString);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QFile_remove(QFile* self) {
	return self->remove();
}

bool QFile_remove_fileName(struct seaqt_string fileName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	return QFile::remove(fileName_QString);
}

bool QFile_moveToTrash(QFile* self) {
	return self->moveToTrash();
}

bool QFile_moveToTrash_fileName(struct seaqt_string fileName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	return QFile::moveToTrash(fileName_QString);
}

bool QFile_rename_newName(QFile* self, struct seaqt_string newName) {
	QString newName_QString = QString::fromUtf8(newName.data, newName.len);
	return self->rename(newName_QString);
}

bool QFile_rename_oldName_newName(struct seaqt_string oldName, struct seaqt_string newName) {
	QString oldName_QString = QString::fromUtf8(oldName.data, oldName.len);
	QString newName_QString = QString::fromUtf8(newName.data, newName.len);
	return QFile::rename(oldName_QString, newName_QString);
}

bool QFile_link_newName(QFile* self, struct seaqt_string newName) {
	QString newName_QString = QString::fromUtf8(newName.data, newName.len);
	return self->link(newName_QString);
}

bool QFile_link_oldname_newName(struct seaqt_string oldname, struct seaqt_string newName) {
	QString oldname_QString = QString::fromUtf8(oldname.data, oldname.len);
	QString newName_QString = QString::fromUtf8(newName.data, newName.len);
	return QFile::link(oldname_QString, newName_QString);
}

bool QFile_copy_newName(QFile* self, struct seaqt_string newName) {
	QString newName_QString = QString::fromUtf8(newName.data, newName.len);
	return self->copy(newName_QString);
}

bool QFile_copy_fileName_newName(struct seaqt_string fileName, struct seaqt_string newName) {
	QString fileName_QString = QString::fromUtf8(fileName.data, fileName.len);
	QString newName_QString = QString::fromUtf8(newName.data, newName.len);
	return QFile::copy(fileName_QString, newName_QString);
}

bool QFile_open_flags(QFile* self, int flags) {
	return self->open(static_cast<QIODevice::OpenMode>(flags));
}

bool QFile_open_fd_ioFlags(QFile* self, int fd, int ioFlags) {
	return self->open(static_cast<int>(fd), static_cast<QIODevice::OpenMode>(ioFlags));
}

long long QFile_size(const QFile* self) {
	qint64 _ret = self->size();
	return static_cast<long long>(_ret);
}

bool QFile_resize_sz(QFile* self, long long sz) {
	return self->resize(static_cast<qint64>(sz));
}

bool QFile_resize_filename_sz(struct seaqt_string filename, long long sz) {
	QString filename_QString = QString::fromUtf8(filename.data, filename.len);
	return QFile::resize(filename_QString, static_cast<qint64>(sz));
}

int QFile_permissions(const QFile* self) {
	QFileDevice::Permissions _ret = self->permissions();
	return static_cast<int>(_ret);
}

int QFile_permissions_filename(struct seaqt_string filename) {
	QString filename_QString = QString::fromUtf8(filename.data, filename.len);
	QFileDevice::Permissions _ret = QFile::permissions(filename_QString);
	return static_cast<int>(_ret);
}

bool QFile_setPermissions_permissionSpec(QFile* self, int permissionSpec) {
	return self->setPermissions(static_cast<QFileDevice::Permissions>(permissionSpec));
}

bool QFile_setPermissions_filename_permissionSpec(struct seaqt_string filename, int permissionSpec) {
	QString filename_QString = QString::fromUtf8(filename.data, filename.len);
	return QFile::setPermissions(filename_QString, static_cast<QFileDevice::Permissions>(permissionSpec));
}

struct seaqt_string QFile_tr_s_c(const char* s, const char* c) {
	QString _ret = QFile::tr(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_tr_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QFile::tr(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_trUtf8_s_c(const char* s, const char* c) {
	QString _ret = QFile::trUtf8(s, c);
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QFile_trUtf8_s_c_n(const char* s, const char* c, int n) {
	QString _ret = QFile::trUtf8(s, c, static_cast<int>(n));
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QFile_open_fd_ioFlags_handleFlags(QFile* self, int fd, int ioFlags, int handleFlags) {
	return self->open(static_cast<int>(fd), static_cast<QIODevice::OpenMode>(ioFlags), static_cast<QFileDevice::FileHandleFlags>(handleFlags));
}

const QMetaObject* QFile_staticMetaObject() { return &QFile::staticMetaObject; }
void* QFile_vdata(VirtualQFile* self) { return reinterpret_cast<void*>(reinterpret_cast<char*>(self) + seaqt_aligned_sizeof<VirtualQFile>()); }
VirtualQFile* vdata_QFile(void* vdata) { return reinterpret_cast<VirtualQFile*>(reinterpret_cast<char*>(vdata) - seaqt_aligned_sizeof<VirtualQFile>()); }

QMetaObject* QFile_virtualbase_metaObject(const VirtualQFile* self) {

	return (QMetaObject*) self->QFile::metaObject();
}

void* QFile_virtualbase_metacast(VirtualQFile* self, const char* param1) {

	return self->QFile::qt_metacast(param1);
}

int QFile_virtualbase_metacall(VirtualQFile* self, int param1, int param2, void** param3) {

	return self->QFile::qt_metacall(static_cast<QMetaObject::Call>(param1), static_cast<int>(param2), param3);
}

struct seaqt_string QFile_virtualbase_fileName(const VirtualQFile* self) {

	QString _ret = self->QFile::fileName();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QFile_virtualbase_open_flags(VirtualQFile* self, int flags) {

	return self->QFile::open(static_cast<VirtualQFile::OpenMode>(flags));
}

long long QFile_virtualbase_size(const VirtualQFile* self) {

	qint64 _ret = self->QFile::size();
	return static_cast<long long>(_ret);
}

bool QFile_virtualbase_resize_sz(VirtualQFile* self, long long sz) {

	return self->QFile::resize(static_cast<qint64>(sz));
}

int QFile_virtualbase_permissions(const VirtualQFile* self) {

	VirtualQFile::Permissions _ret = self->QFile::permissions();
	return static_cast<int>(_ret);
}

bool QFile_virtualbase_setPermissions_permissionSpec(VirtualQFile* self, int permissionSpec) {

	return self->QFile::setPermissions(static_cast<VirtualQFile::Permissions>(permissionSpec));
}

void QFile_virtualbase_close(VirtualQFile* self) {

	self->QFile::close();
}

bool QFile_virtualbase_isSequential(const VirtualQFile* self) {

	return self->QFile::isSequential();
}

long long QFile_virtualbase_pos(const VirtualQFile* self) {

	qint64 _ret = self->QFile::pos();
	return static_cast<long long>(_ret);
}

bool QFile_virtualbase_seek(VirtualQFile* self, long long offset) {

	return self->QFile::seek(static_cast<qint64>(offset));
}

bool QFile_virtualbase_atEnd(const VirtualQFile* self) {

	return self->QFile::atEnd();
}

long long QFile_virtualbase_readData(VirtualQFile* self, char* data, long long maxlen) {

	qint64 _ret = self->QFile::readData(data, static_cast<qint64>(maxlen));
	return static_cast<long long>(_ret);
}

long long QFile_virtualbase_writeData(VirtualQFile* self, const char* data, long long len) {

	qint64 _ret = self->QFile::writeData(data, static_cast<qint64>(len));
	return static_cast<long long>(_ret);
}

long long QFile_virtualbase_readLineData(VirtualQFile* self, char* data, long long maxlen) {

	qint64 _ret = self->QFile::readLineData(data, static_cast<qint64>(maxlen));
	return static_cast<long long>(_ret);
}

bool QFile_virtualbase_reset(VirtualQFile* self) {

	return self->QFile::reset();
}

long long QFile_virtualbase_bytesAvailable(const VirtualQFile* self) {

	qint64 _ret = self->QFile::bytesAvailable();
	return static_cast<long long>(_ret);
}

long long QFile_virtualbase_bytesToWrite(const VirtualQFile* self) {

	qint64 _ret = self->QFile::bytesToWrite();
	return static_cast<long long>(_ret);
}

bool QFile_virtualbase_canReadLine(const VirtualQFile* self) {

	return self->QFile::canReadLine();
}

bool QFile_virtualbase_waitForReadyRead(VirtualQFile* self, int msecs) {

	return self->QFile::waitForReadyRead(static_cast<int>(msecs));
}

bool QFile_virtualbase_waitForBytesWritten(VirtualQFile* self, int msecs) {

	return self->QFile::waitForBytesWritten(static_cast<int>(msecs));
}

bool QFile_virtualbase_event(VirtualQFile* self, QEvent* event) {

	return self->QFile::event(event);
}

bool QFile_virtualbase_eventFilter(VirtualQFile* self, QObject* watched, QEvent* event) {

	return self->QFile::eventFilter(watched, event);
}

void QFile_virtualbase_timerEvent(VirtualQFile* self, QTimerEvent* event) {

	self->QFile::timerEvent(event);
}

void QFile_virtualbase_childEvent(VirtualQFile* self, QChildEvent* event) {

	self->QFile::childEvent(event);
}

void QFile_virtualbase_customEvent(VirtualQFile* self, QEvent* event) {

	self->QFile::customEvent(event);
}

void QFile_virtualbase_connectNotify(VirtualQFile* self, QMetaMethod* signal) {

	self->QFile::connectNotify(*signal);
}

void QFile_virtualbase_disconnectNotify(VirtualQFile* self, QMetaMethod* signal) {

	self->QFile::disconnectNotify(*signal);
}

void QFile_protectedbase_setOpenMode(VirtualQFile* self, int openMode) {
	self->QFile::setOpenMode(static_cast<VirtualQFile::OpenMode>(openMode));
}

void QFile_protectedbase_setErrorString(VirtualQFile* self, struct seaqt_string errorString) {
		QString errorString_QString = QString::fromUtf8(errorString.data, errorString.len);
	self->QFile::setErrorString(errorString_QString);
}

QObject* QFile_protectedbase_sender(const VirtualQFile* self) {
	return self->QFile::sender();
}

int QFile_protectedbase_senderSignalIndex(const VirtualQFile* self) {
	return self->QFile::senderSignalIndex();
}

int QFile_protectedbase_receivers(const VirtualQFile* self, const char* signal) {
	return self->QFile::receivers(signal);
}

bool QFile_protectedbase_isSignalConnected(const VirtualQFile* self, QMetaMethod* signal) {
	return self->QFile::isSignalConnected(*signal);
}

void QFile_delete(QFile* self) {
	delete self;
}

