#include <QActionEvent>
#include <QApplicationStateChangeEvent>
#include <QCloseEvent>
#include <QContextMenuEvent>
#include <QDragEnterEvent>
#include <QDragLeaveEvent>
#include <QDragMoveEvent>
#include <QDropEvent>
#include <QEnterEvent>
#include <QEvent>
#include <QExposeEvent>
#include <QFile>
#include <QFileOpenEvent>
#include <QFocusEvent>
#include <QHelpEvent>
#include <QHideEvent>
#include <QHoverEvent>
#include <QIconDragEvent>
#include <QInputEvent>
#include <QInputMethodEvent>
#define WORKAROUND_INNER_CLASS_DEFINITION_QInputMethodEvent__Attribute
#include <QInputMethodQueryEvent>
#include <QKeyEvent>
#include <QKeySequence>
#include <QList>
#include <QMetaObject>
#include <QMimeData>
#include <QMouseEvent>
#include <QMoveEvent>
#include <QNativeGestureEvent>
#include <QObject>
#include <QPaintEvent>
#include <QPoint>
#include <QPointF>
#include <QPointingDeviceUniqueId>
#include <QRect>
#include <QRectF>
#include <QRegion>
#include <QResizeEvent>
#include <QScreen>
#include <QScreenOrientationChangeEvent>
#include <QScrollEvent>
#include <QScrollPrepareEvent>
#include <QShortcutEvent>
#include <QShowEvent>
#include <QSize>
#include <QSizeF>
#include <QStatusTipEvent>
#include <QString>
#include <QByteArray>
#include <cstring>
#include <QTabletEvent>
#include <QToolBarChangeEvent>
#include <QTouchDevice>
#include <QTouchEvent>
#define WORKAROUND_INNER_CLASS_DEFINITION_QTouchEvent__TouchPoint
#include <QUrl>
#include <QVariant>
#include <QVector>
#include <QVector2D>
#include <QWhatsThisClickedEvent>
#include <QWheelEvent>
#include <QWindow>
#include <QWindowStateChangeEvent>
#include <qevent.h>
#include "gen_qevent.h"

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

QInputEvent* QInputEvent_new_type(int type) {
	return new (std::nothrow) QInputEvent(static_cast<QEvent::Type>(type));
}

QInputEvent* QInputEvent_new_from(QInputEvent* from) {
	return new (std::nothrow) QInputEvent(*from);
}

QInputEvent* QInputEvent_new_type_modifiers(int type, int modifiers) {
	return new (std::nothrow) QInputEvent(static_cast<QEvent::Type>(type), static_cast<Qt::KeyboardModifiers>(modifiers));
}

void QInputEvent_virtbase(QInputEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

int QInputEvent_modifiers(const QInputEvent* self) {
	Qt::KeyboardModifiers _ret = self->modifiers();
	return static_cast<int>(_ret);
}

void QInputEvent_setModifiers(QInputEvent* self, int amodifiers) {
	self->setModifiers(static_cast<Qt::KeyboardModifiers>(amodifiers));
}

unsigned long QInputEvent_timestamp(const QInputEvent* self) {
	ulong _ret = self->timestamp();
	return static_cast<unsigned long>(_ret);
}

void QInputEvent_setTimestamp(QInputEvent* self, unsigned long atimestamp) {
	self->setTimestamp(static_cast<ulong>(atimestamp));
}

void QInputEvent_operatorAssign(QInputEvent* self, QInputEvent* from) {
	self->operator=(*from);
}

void QInputEvent_delete(QInputEvent* self) {
	delete self;
}

QEnterEvent* QEnterEvent_new_localPos_windowPos_screenPos(QPointF* localPos, QPointF* windowPos, QPointF* screenPos) {
	return new (std::nothrow) QEnterEvent(*localPos, *windowPos, *screenPos);
}

QEnterEvent* QEnterEvent_new_from(QEnterEvent* from) {
	return new (std::nothrow) QEnterEvent(*from);
}

void QEnterEvent_virtbase(QEnterEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QPoint* QEnterEvent_pos(const QEnterEvent* self) {
	return new QPoint(self->pos());
}

QPoint* QEnterEvent_globalPos(const QEnterEvent* self) {
	return new QPoint(self->globalPos());
}

int QEnterEvent_x(const QEnterEvent* self) {
	return self->x();
}

int QEnterEvent_y(const QEnterEvent* self) {
	return self->y();
}

int QEnterEvent_globalX(const QEnterEvent* self) {
	return self->globalX();
}

int QEnterEvent_globalY(const QEnterEvent* self) {
	return self->globalY();
}

QPointF* QEnterEvent_localPos(const QEnterEvent* self) {
	const QPointF& _ret = self->localPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QEnterEvent_windowPos(const QEnterEvent* self) {
	const QPointF& _ret = self->windowPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QEnterEvent_screenPos(const QEnterEvent* self) {
	const QPointF& _ret = self->screenPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

void QEnterEvent_operatorAssign(QEnterEvent* self, QEnterEvent* from) {
	self->operator=(*from);
}

void QEnterEvent_delete(QEnterEvent* self) {
	delete self;
}

QMouseEvent* QMouseEvent_new_type_localPos_button_buttons_modifiers(int type, QPointF* localPos, int button, int buttons, int modifiers) {
	return new (std::nothrow) QMouseEvent(static_cast<QEvent::Type>(type), *localPos, static_cast<Qt::MouseButton>(button), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QMouseEvent* QMouseEvent_new_type_localPos_screenPos_button_buttons_modifiers(int type, QPointF* localPos, QPointF* screenPos, int button, int buttons, int modifiers) {
	return new (std::nothrow) QMouseEvent(static_cast<QEvent::Type>(type), *localPos, *screenPos, static_cast<Qt::MouseButton>(button), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QMouseEvent* QMouseEvent_new_type_localPos_windowPos_screenPos_button_buttons_modifiers(int type, QPointF* localPos, QPointF* windowPos, QPointF* screenPos, int button, int buttons, int modifiers) {
	return new (std::nothrow) QMouseEvent(static_cast<QEvent::Type>(type), *localPos, *windowPos, *screenPos, static_cast<Qt::MouseButton>(button), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QMouseEvent* QMouseEvent_new_type_localPos_windowPos_screenPos_button_buttons_modifiers_source(int type, QPointF* localPos, QPointF* windowPos, QPointF* screenPos, int button, int buttons, int modifiers, int source) {
	return new (std::nothrow) QMouseEvent(static_cast<QEvent::Type>(type), *localPos, *windowPos, *screenPos, static_cast<Qt::MouseButton>(button), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::MouseEventSource>(source));
}

QMouseEvent* QMouseEvent_new_from(QMouseEvent* from) {
	return new (std::nothrow) QMouseEvent(*from);
}

void QMouseEvent_virtbase(QMouseEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

QPoint* QMouseEvent_pos(const QMouseEvent* self) {
	return new QPoint(self->pos());
}

QPoint* QMouseEvent_globalPos(const QMouseEvent* self) {
	return new QPoint(self->globalPos());
}

int QMouseEvent_x(const QMouseEvent* self) {
	return self->x();
}

int QMouseEvent_y(const QMouseEvent* self) {
	return self->y();
}

int QMouseEvent_globalX(const QMouseEvent* self) {
	return self->globalX();
}

int QMouseEvent_globalY(const QMouseEvent* self) {
	return self->globalY();
}

QPointF* QMouseEvent_localPos(const QMouseEvent* self) {
	const QPointF& _ret = self->localPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QMouseEvent_windowPos(const QMouseEvent* self) {
	const QPointF& _ret = self->windowPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QMouseEvent_screenPos(const QMouseEvent* self) {
	const QPointF& _ret = self->screenPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

int QMouseEvent_button(const QMouseEvent* self) {
	Qt::MouseButton _ret = self->button();
	return static_cast<int>(_ret);
}

int QMouseEvent_buttons(const QMouseEvent* self) {
	Qt::MouseButtons _ret = self->buttons();
	return static_cast<int>(_ret);
}

void QMouseEvent_setLocalPos(QMouseEvent* self, QPointF* localPosition) {
	self->setLocalPos(*localPosition);
}

int QMouseEvent_source(const QMouseEvent* self) {
	Qt::MouseEventSource _ret = self->source();
	return static_cast<int>(_ret);
}

int QMouseEvent_flags(const QMouseEvent* self) {
	Qt::MouseEventFlags _ret = self->flags();
	return static_cast<int>(_ret);
}

void QMouseEvent_operatorAssign(QMouseEvent* self, QMouseEvent* from) {
	self->operator=(*from);
}

void QMouseEvent_delete(QMouseEvent* self) {
	delete self;
}

QHoverEvent* QHoverEvent_new_type_pos_oldPos(int type, QPointF* pos, QPointF* oldPos) {
	return new (std::nothrow) QHoverEvent(static_cast<QEvent::Type>(type), *pos, *oldPos);
}

QHoverEvent* QHoverEvent_new_from(QHoverEvent* from) {
	return new (std::nothrow) QHoverEvent(*from);
}

QHoverEvent* QHoverEvent_new_type_pos_oldPos_modifiers(int type, QPointF* pos, QPointF* oldPos, int modifiers) {
	return new (std::nothrow) QHoverEvent(static_cast<QEvent::Type>(type), *pos, *oldPos, static_cast<Qt::KeyboardModifiers>(modifiers));
}

void QHoverEvent_virtbase(QHoverEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

QPoint* QHoverEvent_pos(const QHoverEvent* self) {
	return new QPoint(self->pos());
}

QPoint* QHoverEvent_oldPos(const QHoverEvent* self) {
	return new QPoint(self->oldPos());
}

QPointF* QHoverEvent_posF(const QHoverEvent* self) {
	const QPointF& _ret = self->posF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QHoverEvent_oldPosF(const QHoverEvent* self) {
	const QPointF& _ret = self->oldPosF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

void QHoverEvent_operatorAssign(QHoverEvent* self, QHoverEvent* from) {
	self->operator=(*from);
}

void QHoverEvent_delete(QHoverEvent* self) {
	delete self;
}

QWheelEvent* QWheelEvent_new_pos_delta_buttons_modifiers(QPointF* pos, int delta, int buttons, int modifiers) {
	return new (std::nothrow) QWheelEvent(*pos, static_cast<int>(delta), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_delta_buttons_modifiers(QPointF* pos, QPointF* globalPos, int delta, int buttons, int modifiers) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, static_cast<int>(delta), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_pixelDelta_angleDelta_qt4Delta_qt4Orientation_buttons_modifiers(QPointF* pos, QPointF* globalPos, QPoint* pixelDelta, QPoint* angleDelta, int qt4Delta, int qt4Orientation, int buttons, int modifiers) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, *pixelDelta, *angleDelta, static_cast<int>(qt4Delta), static_cast<Qt::Orientation>(qt4Orientation), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_pixelDelta_angleDelta_qt4Delta_qt4Orientation_buttons_modifiers_phase(QPointF* pos, QPointF* globalPos, QPoint* pixelDelta, QPoint* angleDelta, int qt4Delta, int qt4Orientation, int buttons, int modifiers, int phase) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, *pixelDelta, *angleDelta, static_cast<int>(qt4Delta), static_cast<Qt::Orientation>(qt4Orientation), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::ScrollPhase>(phase));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_pixelDelta_angleDelta_qt4Delta_qt4Orientation_buttons_modifiers_phase_source(QPointF* pos, QPointF* globalPos, QPoint* pixelDelta, QPoint* angleDelta, int qt4Delta, int qt4Orientation, int buttons, int modifiers, int phase, int source) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, *pixelDelta, *angleDelta, static_cast<int>(qt4Delta), static_cast<Qt::Orientation>(qt4Orientation), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::ScrollPhase>(phase), static_cast<Qt::MouseEventSource>(source));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_pixelDelta_angleDelta_qt4Delta_qt4Orientation_buttons_modifiers_phase_source_inverted(QPointF* pos, QPointF* globalPos, QPoint* pixelDelta, QPoint* angleDelta, int qt4Delta, int qt4Orientation, int buttons, int modifiers, int phase, int source, bool inverted) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, *pixelDelta, *angleDelta, static_cast<int>(qt4Delta), static_cast<Qt::Orientation>(qt4Orientation), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::ScrollPhase>(phase), static_cast<Qt::MouseEventSource>(source), inverted);
}

QWheelEvent* QWheelEvent_new_pos_globalPos_pixelDelta_angleDelta_buttons_modifiers_phase_inverted(QPointF* pos, QPointF* globalPos, QPoint* pixelDelta, QPoint* angleDelta, int buttons, int modifiers, int phase, bool inverted) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, *pixelDelta, *angleDelta, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::ScrollPhase>(phase), inverted);
}

QWheelEvent* QWheelEvent_new_from(QWheelEvent* from) {
	return new (std::nothrow) QWheelEvent(*from);
}

QWheelEvent* QWheelEvent_new_pos_delta_buttons_modifiers_orient(QPointF* pos, int delta, int buttons, int modifiers, int orient) {
	return new (std::nothrow) QWheelEvent(*pos, static_cast<int>(delta), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::Orientation>(orient));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_delta_buttons_modifiers_orient(QPointF* pos, QPointF* globalPos, int delta, int buttons, int modifiers, int orient) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, static_cast<int>(delta), static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::Orientation>(orient));
}

QWheelEvent* QWheelEvent_new_pos_globalPos_pixelDelta_angleDelta_buttons_modifiers_phase_inverted_source(QPointF* pos, QPointF* globalPos, QPoint* pixelDelta, QPoint* angleDelta, int buttons, int modifiers, int phase, bool inverted, int source) {
	return new (std::nothrow) QWheelEvent(*pos, *globalPos, *pixelDelta, *angleDelta, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::ScrollPhase>(phase), inverted, static_cast<Qt::MouseEventSource>(source));
}

void QWheelEvent_virtbase(QWheelEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

QPoint* QWheelEvent_pixelDelta(const QWheelEvent* self) {
	return new QPoint(self->pixelDelta());
}

QPoint* QWheelEvent_angleDelta(const QWheelEvent* self) {
	return new QPoint(self->angleDelta());
}

int QWheelEvent_delta(const QWheelEvent* self) {
	return self->delta();
}

int QWheelEvent_orientation(const QWheelEvent* self) {
	Qt::Orientation _ret = self->orientation();
	return static_cast<int>(_ret);
}

QPoint* QWheelEvent_pos(const QWheelEvent* self) {
	return new QPoint(self->pos());
}

QPoint* QWheelEvent_globalPos(const QWheelEvent* self) {
	return new QPoint(self->globalPos());
}

int QWheelEvent_x(const QWheelEvent* self) {
	return self->x();
}

int QWheelEvent_y(const QWheelEvent* self) {
	return self->y();
}

int QWheelEvent_globalX(const QWheelEvent* self) {
	return self->globalX();
}

int QWheelEvent_globalY(const QWheelEvent* self) {
	return self->globalY();
}

QPointF* QWheelEvent_posF(const QWheelEvent* self) {
	const QPointF& _ret = self->posF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QWheelEvent_globalPosF(const QWheelEvent* self) {
	const QPointF& _ret = self->globalPosF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QWheelEvent_position(const QWheelEvent* self) {
	return new QPointF(self->position());
}

QPointF* QWheelEvent_globalPosition(const QWheelEvent* self) {
	return new QPointF(self->globalPosition());
}

int QWheelEvent_buttons(const QWheelEvent* self) {
	Qt::MouseButtons _ret = self->buttons();
	return static_cast<int>(_ret);
}

int QWheelEvent_phase(const QWheelEvent* self) {
	Qt::ScrollPhase _ret = self->phase();
	return static_cast<int>(_ret);
}

bool QWheelEvent_inverted(const QWheelEvent* self) {
	return self->inverted();
}

int QWheelEvent_source(const QWheelEvent* self) {
	Qt::MouseEventSource _ret = self->source();
	return static_cast<int>(_ret);
}

void QWheelEvent_operatorAssign(QWheelEvent* self, QWheelEvent* from) {
	self->operator=(*from);
}

void QWheelEvent_delete(QWheelEvent* self) {
	delete self;
}

QTabletEvent* QTabletEvent_new_t_pos_globalPos_device_pointerType_pressure_xTilt_yTilt_tangentialPressure_rotation_z_keyState_uniqueID(int t, QPointF* pos, QPointF* globalPos, int device, int pointerType, double pressure, int xTilt, int yTilt, double tangentialPressure, double rotation, int z, int keyState, long long uniqueID) {
	return new (std::nothrow) QTabletEvent(static_cast<QEvent::Type>(t), *pos, *globalPos, static_cast<int>(device), static_cast<int>(pointerType), static_cast<qreal>(pressure), static_cast<int>(xTilt), static_cast<int>(yTilt), static_cast<qreal>(tangentialPressure), static_cast<qreal>(rotation), static_cast<int>(z), static_cast<Qt::KeyboardModifiers>(keyState), static_cast<qint64>(uniqueID));
}

QTabletEvent* QTabletEvent_new_t_pos_globalPos_device_pointerType_pressure_xTilt_yTilt_tangentialPressure_rotation_z_keyState_uniqueID_button_buttons(int t, QPointF* pos, QPointF* globalPos, int device, int pointerType, double pressure, int xTilt, int yTilt, double tangentialPressure, double rotation, int z, int keyState, long long uniqueID, int button, int buttons) {
	return new (std::nothrow) QTabletEvent(static_cast<QEvent::Type>(t), *pos, *globalPos, static_cast<int>(device), static_cast<int>(pointerType), static_cast<qreal>(pressure), static_cast<int>(xTilt), static_cast<int>(yTilt), static_cast<qreal>(tangentialPressure), static_cast<qreal>(rotation), static_cast<int>(z), static_cast<Qt::KeyboardModifiers>(keyState), static_cast<qint64>(uniqueID), static_cast<Qt::MouseButton>(button), static_cast<Qt::MouseButtons>(buttons));
}

QTabletEvent* QTabletEvent_new_from(QTabletEvent* from) {
	return new (std::nothrow) QTabletEvent(*from);
}

void QTabletEvent_virtbase(QTabletEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

QPoint* QTabletEvent_pos(const QTabletEvent* self) {
	return new QPoint(self->pos());
}

QPoint* QTabletEvent_globalPos(const QTabletEvent* self) {
	return new QPoint(self->globalPos());
}

QPointF* QTabletEvent_posF(const QTabletEvent* self) {
	const QPointF& _ret = self->posF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QTabletEvent_globalPosF(const QTabletEvent* self) {
	const QPointF& _ret = self->globalPosF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

int QTabletEvent_x(const QTabletEvent* self) {
	return self->x();
}

int QTabletEvent_y(const QTabletEvent* self) {
	return self->y();
}

int QTabletEvent_globalX(const QTabletEvent* self) {
	return self->globalX();
}

int QTabletEvent_globalY(const QTabletEvent* self) {
	return self->globalY();
}

double QTabletEvent_hiResGlobalX(const QTabletEvent* self) {
	qreal _ret = self->hiResGlobalX();
	return static_cast<double>(_ret);
}

double QTabletEvent_hiResGlobalY(const QTabletEvent* self) {
	qreal _ret = self->hiResGlobalY();
	return static_cast<double>(_ret);
}

int QTabletEvent_device(const QTabletEvent* self) {
	QTabletEvent::TabletDevice _ret = self->device();
	return static_cast<int>(_ret);
}

int QTabletEvent_deviceType(const QTabletEvent* self) {
	QTabletEvent::TabletDevice _ret = self->deviceType();
	return static_cast<int>(_ret);
}

int QTabletEvent_pointerType(const QTabletEvent* self) {
	QTabletEvent::PointerType _ret = self->pointerType();
	return static_cast<int>(_ret);
}

long long QTabletEvent_uniqueId(const QTabletEvent* self) {
	qint64 _ret = self->uniqueId();
	return static_cast<long long>(_ret);
}

double QTabletEvent_pressure(const QTabletEvent* self) {
	qreal _ret = self->pressure();
	return static_cast<double>(_ret);
}

int QTabletEvent_z(const QTabletEvent* self) {
	return self->z();
}

double QTabletEvent_tangentialPressure(const QTabletEvent* self) {
	qreal _ret = self->tangentialPressure();
	return static_cast<double>(_ret);
}

double QTabletEvent_rotation(const QTabletEvent* self) {
	qreal _ret = self->rotation();
	return static_cast<double>(_ret);
}

int QTabletEvent_xTilt(const QTabletEvent* self) {
	return self->xTilt();
}

int QTabletEvent_yTilt(const QTabletEvent* self) {
	return self->yTilt();
}

int QTabletEvent_button(const QTabletEvent* self) {
	Qt::MouseButton _ret = self->button();
	return static_cast<int>(_ret);
}

int QTabletEvent_buttons(const QTabletEvent* self) {
	Qt::MouseButtons _ret = self->buttons();
	return static_cast<int>(_ret);
}

void QTabletEvent_operatorAssign(QTabletEvent* self, QTabletEvent* from) {
	self->operator=(*from);
}

const QMetaObject* QTabletEvent_staticMetaObject() { return &QTabletEvent::staticMetaObject; }
void QTabletEvent_delete(QTabletEvent* self) {
	delete self;
}

QNativeGestureEvent* QNativeGestureEvent_new_type_localPos_windowPos_screenPos_value_sequenceId_intArgument(int type, QPointF* localPos, QPointF* windowPos, QPointF* screenPos, double value, unsigned long sequenceId, unsigned long long intArgument) {
	return new (std::nothrow) QNativeGestureEvent(static_cast<Qt::NativeGestureType>(type), *localPos, *windowPos, *screenPos, static_cast<qreal>(value), static_cast<ulong>(sequenceId), static_cast<quint64>(intArgument));
}

QNativeGestureEvent* QNativeGestureEvent_new_type_dev_localPos_windowPos_screenPos_value_sequenceId_intArgument(int type, QTouchDevice* dev, QPointF* localPos, QPointF* windowPos, QPointF* screenPos, double value, unsigned long sequenceId, unsigned long long intArgument) {
	return new (std::nothrow) QNativeGestureEvent(static_cast<Qt::NativeGestureType>(type), dev, *localPos, *windowPos, *screenPos, static_cast<qreal>(value), static_cast<ulong>(sequenceId), static_cast<quint64>(intArgument));
}

QNativeGestureEvent* QNativeGestureEvent_new_from(QNativeGestureEvent* from) {
	return new (std::nothrow) QNativeGestureEvent(*from);
}

void QNativeGestureEvent_virtbase(QNativeGestureEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

int QNativeGestureEvent_gestureType(const QNativeGestureEvent* self) {
	Qt::NativeGestureType _ret = self->gestureType();
	return static_cast<int>(_ret);
}

double QNativeGestureEvent_value(const QNativeGestureEvent* self) {
	qreal _ret = self->value();
	return static_cast<double>(_ret);
}

QPoint* QNativeGestureEvent_pos(const QNativeGestureEvent* self) {
	return new QPoint(self->pos());
}

QPoint* QNativeGestureEvent_globalPos(const QNativeGestureEvent* self) {
	return new QPoint(self->globalPos());
}

QPointF* QNativeGestureEvent_localPos(const QNativeGestureEvent* self) {
	const QPointF& _ret = self->localPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QNativeGestureEvent_windowPos(const QNativeGestureEvent* self) {
	const QPointF& _ret = self->windowPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QPointF* QNativeGestureEvent_screenPos(const QNativeGestureEvent* self) {
	const QPointF& _ret = self->screenPos();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

QTouchDevice* QNativeGestureEvent_device(const QNativeGestureEvent* self) {
	return (QTouchDevice*) self->device();
}

void QNativeGestureEvent_operatorAssign(QNativeGestureEvent* self, QNativeGestureEvent* from) {
	self->operator=(*from);
}

void QNativeGestureEvent_delete(QNativeGestureEvent* self) {
	delete self;
}

QKeyEvent* QKeyEvent_new_type_key_modifiers(int type, int key, int modifiers) {
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_nativeScanCode_nativeVirtualKey_nativeModifiers(int type, int key, int modifiers, unsigned int nativeScanCode, unsigned int nativeVirtualKey, unsigned int nativeModifiers) {
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<quint32>(nativeScanCode), static_cast<quint32>(nativeVirtualKey), static_cast<quint32>(nativeModifiers));
}

QKeyEvent* QKeyEvent_new_from(QKeyEvent* from) {
	return new (std::nothrow) QKeyEvent(*from);
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_text(int type, int key, int modifiers, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), text_QString);
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_text_autorep(int type, int key, int modifiers, struct seaqt_string text, bool autorep) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), text_QString, autorep);
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_text_autorep_count(int type, int key, int modifiers, struct seaqt_string text, bool autorep, unsigned short count) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), text_QString, autorep, static_cast<ushort>(count));
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_nativeScanCode_nativeVirtualKey_nativeModifiers_text(int type, int key, int modifiers, unsigned int nativeScanCode, unsigned int nativeVirtualKey, unsigned int nativeModifiers, struct seaqt_string text) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<quint32>(nativeScanCode), static_cast<quint32>(nativeVirtualKey), static_cast<quint32>(nativeModifiers), text_QString);
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_nativeScanCode_nativeVirtualKey_nativeModifiers_text_autorep(int type, int key, int modifiers, unsigned int nativeScanCode, unsigned int nativeVirtualKey, unsigned int nativeModifiers, struct seaqt_string text, bool autorep) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<quint32>(nativeScanCode), static_cast<quint32>(nativeVirtualKey), static_cast<quint32>(nativeModifiers), text_QString, autorep);
}

QKeyEvent* QKeyEvent_new_type_key_modifiers_nativeScanCode_nativeVirtualKey_nativeModifiers_text_autorep_count(int type, int key, int modifiers, unsigned int nativeScanCode, unsigned int nativeVirtualKey, unsigned int nativeModifiers, struct seaqt_string text, bool autorep, unsigned short count) {
	QString text_QString = QString::fromUtf8(text.data, text.len);
	return new (std::nothrow) QKeyEvent(static_cast<QEvent::Type>(type), static_cast<int>(key), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<quint32>(nativeScanCode), static_cast<quint32>(nativeVirtualKey), static_cast<quint32>(nativeModifiers), text_QString, autorep, static_cast<ushort>(count));
}

void QKeyEvent_virtbase(QKeyEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

int QKeyEvent_key(const QKeyEvent* self) {
	return self->key();
}

bool QKeyEvent_matches(const QKeyEvent* self, int key) {
	return self->matches(static_cast<QKeySequence::StandardKey>(key));
}

int QKeyEvent_modifiers(const QKeyEvent* self) {
	Qt::KeyboardModifiers _ret = self->modifiers();
	return static_cast<int>(_ret);
}

struct seaqt_string QKeyEvent_text(const QKeyEvent* self) {
	QString _ret = self->text();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

bool QKeyEvent_isAutoRepeat(const QKeyEvent* self) {
	return self->isAutoRepeat();
}

int QKeyEvent_count(const QKeyEvent* self) {
	return self->count();
}

unsigned int QKeyEvent_nativeScanCode(const QKeyEvent* self) {
	quint32 _ret = self->nativeScanCode();
	return static_cast<unsigned int>(_ret);
}

unsigned int QKeyEvent_nativeVirtualKey(const QKeyEvent* self) {
	quint32 _ret = self->nativeVirtualKey();
	return static_cast<unsigned int>(_ret);
}

unsigned int QKeyEvent_nativeModifiers(const QKeyEvent* self) {
	quint32 _ret = self->nativeModifiers();
	return static_cast<unsigned int>(_ret);
}

void QKeyEvent_operatorAssign(QKeyEvent* self, QKeyEvent* from) {
	self->operator=(*from);
}

void QKeyEvent_delete(QKeyEvent* self) {
	delete self;
}

QFocusEvent* QFocusEvent_new_type(int type) {
	return new (std::nothrow) QFocusEvent(static_cast<QEvent::Type>(type));
}

QFocusEvent* QFocusEvent_new_from(QFocusEvent* from) {
	return new (std::nothrow) QFocusEvent(*from);
}

QFocusEvent* QFocusEvent_new_type_reason(int type, int reason) {
	return new (std::nothrow) QFocusEvent(static_cast<QEvent::Type>(type), static_cast<Qt::FocusReason>(reason));
}

void QFocusEvent_virtbase(QFocusEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

bool QFocusEvent_gotFocus(const QFocusEvent* self) {
	return self->gotFocus();
}

bool QFocusEvent_lostFocus(const QFocusEvent* self) {
	return self->lostFocus();
}

int QFocusEvent_reason(const QFocusEvent* self) {
	Qt::FocusReason _ret = self->reason();
	return static_cast<int>(_ret);
}

void QFocusEvent_operatorAssign(QFocusEvent* self, QFocusEvent* from) {
	self->operator=(*from);
}

void QFocusEvent_delete(QFocusEvent* self) {
	delete self;
}

QPaintEvent* QPaintEvent_new_paintRegion(QRegion* paintRegion) {
	return new (std::nothrow) QPaintEvent(*paintRegion);
}

QPaintEvent* QPaintEvent_new_paintRect(QRect* paintRect) {
	return new (std::nothrow) QPaintEvent(*paintRect);
}

QPaintEvent* QPaintEvent_new_from(QPaintEvent* from) {
	return new (std::nothrow) QPaintEvent(*from);
}

void QPaintEvent_virtbase(QPaintEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QRect* QPaintEvent_rect(const QPaintEvent* self) {
	const QRect& _ret = self->rect();
	// Cast returned reference into pointer
	return const_cast<QRect*>(&_ret);
}

QRegion* QPaintEvent_region(const QPaintEvent* self) {
	const QRegion& _ret = self->region();
	// Cast returned reference into pointer
	return const_cast<QRegion*>(&_ret);
}

void QPaintEvent_operatorAssign(QPaintEvent* self, QPaintEvent* from) {
	self->operator=(*from);
}

void QPaintEvent_delete(QPaintEvent* self) {
	delete self;
}

QMoveEvent* QMoveEvent_new_pos_oldPos(QPoint* pos, QPoint* oldPos) {
	return new (std::nothrow) QMoveEvent(*pos, *oldPos);
}

QMoveEvent* QMoveEvent_new_from(QMoveEvent* from) {
	return new (std::nothrow) QMoveEvent(*from);
}

void QMoveEvent_virtbase(QMoveEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QPoint* QMoveEvent_pos(const QMoveEvent* self) {
	const QPoint& _ret = self->pos();
	// Cast returned reference into pointer
	return const_cast<QPoint*>(&_ret);
}

QPoint* QMoveEvent_oldPos(const QMoveEvent* self) {
	const QPoint& _ret = self->oldPos();
	// Cast returned reference into pointer
	return const_cast<QPoint*>(&_ret);
}

void QMoveEvent_operatorAssign(QMoveEvent* self, QMoveEvent* from) {
	self->operator=(*from);
}

void QMoveEvent_delete(QMoveEvent* self) {
	delete self;
}

QExposeEvent* QExposeEvent_new_rgn(QRegion* rgn) {
	return new (std::nothrow) QExposeEvent(*rgn);
}

QExposeEvent* QExposeEvent_new_from(QExposeEvent* from) {
	return new (std::nothrow) QExposeEvent(*from);
}

void QExposeEvent_virtbase(QExposeEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QRegion* QExposeEvent_region(const QExposeEvent* self) {
	const QRegion& _ret = self->region();
	// Cast returned reference into pointer
	return const_cast<QRegion*>(&_ret);
}

void QExposeEvent_operatorAssign(QExposeEvent* self, QExposeEvent* from) {
	self->operator=(*from);
}

void QExposeEvent_delete(QExposeEvent* self) {
	delete self;
}

QPlatformSurfaceEvent* QPlatformSurfaceEvent_new_surfaceEventType(int surfaceEventType) {
	return new (std::nothrow) QPlatformSurfaceEvent(static_cast<QPlatformSurfaceEvent::SurfaceEventType>(surfaceEventType));
}

QPlatformSurfaceEvent* QPlatformSurfaceEvent_new_from(QPlatformSurfaceEvent* from) {
	return new (std::nothrow) QPlatformSurfaceEvent(*from);
}

void QPlatformSurfaceEvent_virtbase(QPlatformSurfaceEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

int QPlatformSurfaceEvent_surfaceEventType(const QPlatformSurfaceEvent* self) {
	QPlatformSurfaceEvent::SurfaceEventType _ret = self->surfaceEventType();
	return static_cast<int>(_ret);
}

void QPlatformSurfaceEvent_operatorAssign(QPlatformSurfaceEvent* self, QPlatformSurfaceEvent* from) {
	self->operator=(*from);
}

void QPlatformSurfaceEvent_delete(QPlatformSurfaceEvent* self) {
	delete self;
}

QResizeEvent* QResizeEvent_new_size_oldSize(QSize* size, QSize* oldSize) {
	return new (std::nothrow) QResizeEvent(*size, *oldSize);
}

QResizeEvent* QResizeEvent_new_from(QResizeEvent* from) {
	return new (std::nothrow) QResizeEvent(*from);
}

void QResizeEvent_virtbase(QResizeEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QSize* QResizeEvent_size(const QResizeEvent* self) {
	const QSize& _ret = self->size();
	// Cast returned reference into pointer
	return const_cast<QSize*>(&_ret);
}

QSize* QResizeEvent_oldSize(const QResizeEvent* self) {
	const QSize& _ret = self->oldSize();
	// Cast returned reference into pointer
	return const_cast<QSize*>(&_ret);
}

void QResizeEvent_operatorAssign(QResizeEvent* self, QResizeEvent* from) {
	self->operator=(*from);
}

void QResizeEvent_delete(QResizeEvent* self) {
	delete self;
}

QCloseEvent* QCloseEvent_new() {
	return new (std::nothrow) QCloseEvent();
}

QCloseEvent* QCloseEvent_new_from(QCloseEvent* from) {
	return new (std::nothrow) QCloseEvent(*from);
}

void QCloseEvent_virtbase(QCloseEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QCloseEvent_operatorAssign(QCloseEvent* self, QCloseEvent* from) {
	self->operator=(*from);
}

void QCloseEvent_delete(QCloseEvent* self) {
	delete self;
}

QIconDragEvent* QIconDragEvent_new() {
	return new (std::nothrow) QIconDragEvent();
}

QIconDragEvent* QIconDragEvent_new_from(QIconDragEvent* from) {
	return new (std::nothrow) QIconDragEvent(*from);
}

void QIconDragEvent_virtbase(QIconDragEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QIconDragEvent_operatorAssign(QIconDragEvent* self, QIconDragEvent* from) {
	self->operator=(*from);
}

void QIconDragEvent_delete(QIconDragEvent* self) {
	delete self;
}

QShowEvent* QShowEvent_new() {
	return new (std::nothrow) QShowEvent();
}

QShowEvent* QShowEvent_new_from(QShowEvent* from) {
	return new (std::nothrow) QShowEvent(*from);
}

void QShowEvent_virtbase(QShowEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QShowEvent_operatorAssign(QShowEvent* self, QShowEvent* from) {
	self->operator=(*from);
}

void QShowEvent_delete(QShowEvent* self) {
	delete self;
}

QHideEvent* QHideEvent_new() {
	return new (std::nothrow) QHideEvent();
}

QHideEvent* QHideEvent_new_from(QHideEvent* from) {
	return new (std::nothrow) QHideEvent(*from);
}

void QHideEvent_virtbase(QHideEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QHideEvent_operatorAssign(QHideEvent* self, QHideEvent* from) {
	self->operator=(*from);
}

void QHideEvent_delete(QHideEvent* self) {
	delete self;
}

QContextMenuEvent* QContextMenuEvent_new_reason_pos_globalPos_modifiers(int reason, QPoint* pos, QPoint* globalPos, int modifiers) {
	return new (std::nothrow) QContextMenuEvent(static_cast<QContextMenuEvent::Reason>(reason), *pos, *globalPos, static_cast<Qt::KeyboardModifiers>(modifiers));
}

QContextMenuEvent* QContextMenuEvent_new_reason_pos_globalPos(int reason, QPoint* pos, QPoint* globalPos) {
	return new (std::nothrow) QContextMenuEvent(static_cast<QContextMenuEvent::Reason>(reason), *pos, *globalPos);
}

QContextMenuEvent* QContextMenuEvent_new_reason_pos(int reason, QPoint* pos) {
	return new (std::nothrow) QContextMenuEvent(static_cast<QContextMenuEvent::Reason>(reason), *pos);
}

QContextMenuEvent* QContextMenuEvent_new_from(QContextMenuEvent* from) {
	return new (std::nothrow) QContextMenuEvent(*from);
}

void QContextMenuEvent_virtbase(QContextMenuEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

int QContextMenuEvent_x(const QContextMenuEvent* self) {
	return self->x();
}

int QContextMenuEvent_y(const QContextMenuEvent* self) {
	return self->y();
}

int QContextMenuEvent_globalX(const QContextMenuEvent* self) {
	return self->globalX();
}

int QContextMenuEvent_globalY(const QContextMenuEvent* self) {
	return self->globalY();
}

QPoint* QContextMenuEvent_pos(const QContextMenuEvent* self) {
	const QPoint& _ret = self->pos();
	// Cast returned reference into pointer
	return const_cast<QPoint*>(&_ret);
}

QPoint* QContextMenuEvent_globalPos(const QContextMenuEvent* self) {
	const QPoint& _ret = self->globalPos();
	// Cast returned reference into pointer
	return const_cast<QPoint*>(&_ret);
}

int QContextMenuEvent_reason(const QContextMenuEvent* self) {
	QContextMenuEvent::Reason _ret = self->reason();
	return static_cast<int>(_ret);
}

void QContextMenuEvent_operatorAssign(QContextMenuEvent* self, QContextMenuEvent* from) {
	self->operator=(*from);
}

void QContextMenuEvent_delete(QContextMenuEvent* self) {
	delete self;
}

QInputMethodEvent* QInputMethodEvent_new() {
	return new (std::nothrow) QInputMethodEvent();
}

QInputMethodEvent* QInputMethodEvent_new_preeditText_attributes(struct seaqt_string preeditText, struct seaqt_array /* of QInputMethodEvent__Attribute* */  attributes) {
	QString preeditText_QString = QString::fromUtf8(preeditText.data, preeditText.len);
	QList<QInputMethodEvent::Attribute> attributes_QList;
	attributes_QList.reserve(attributes.len);
	QInputMethodEvent__Attribute** attributes_arr = static_cast<QInputMethodEvent__Attribute**>(attributes.data);
	for(size_t i = 0; i < attributes.len; ++i) {
		attributes_QList.push_back(*(attributes_arr[i]));
	}
	return new (std::nothrow) QInputMethodEvent(preeditText_QString, attributes_QList);
}

QInputMethodEvent* QInputMethodEvent_new_from(QInputMethodEvent* from) {
	return new (std::nothrow) QInputMethodEvent(*from);
}

void QInputMethodEvent_virtbase(QInputMethodEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QInputMethodEvent_setCommitString_commitString(QInputMethodEvent* self, struct seaqt_string commitString) {
	QString commitString_QString = QString::fromUtf8(commitString.data, commitString.len);
	self->setCommitString(commitString_QString);
}

struct seaqt_array /* of QInputMethodEvent__Attribute* */  QInputMethodEvent_attributes(const QInputMethodEvent* self) {
	const QList<QInputMethodEvent::Attribute>& _ret = self->attributes();
	// Convert QList<> from C++ memory to manually-managed C memory
	QInputMethodEvent__Attribute** _arr = static_cast<QInputMethodEvent__Attribute**>(malloc(sizeof(QInputMethodEvent__Attribute*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QInputMethodEvent::Attribute(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

struct seaqt_string QInputMethodEvent_preeditString(const QInputMethodEvent* self) {
	const QString _ret = self->preeditString();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

struct seaqt_string QInputMethodEvent_commitString(const QInputMethodEvent* self) {
	const QString _ret = self->commitString();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

int QInputMethodEvent_replacementStart(const QInputMethodEvent* self) {
	return self->replacementStart();
}

int QInputMethodEvent_replacementLength(const QInputMethodEvent* self) {
	return self->replacementLength();
}

void QInputMethodEvent_operatorAssign(QInputMethodEvent* self, QInputMethodEvent* from) {
	self->operator=(*from);
}

void QInputMethodEvent_setCommitString_commitString_replaceFrom(QInputMethodEvent* self, struct seaqt_string commitString, int replaceFrom) {
	QString commitString_QString = QString::fromUtf8(commitString.data, commitString.len);
	self->setCommitString(commitString_QString, static_cast<int>(replaceFrom));
}

void QInputMethodEvent_setCommitString_commitString_replaceFrom_replaceLength(QInputMethodEvent* self, struct seaqt_string commitString, int replaceFrom, int replaceLength) {
	QString commitString_QString = QString::fromUtf8(commitString.data, commitString.len);
	self->setCommitString(commitString_QString, static_cast<int>(replaceFrom), static_cast<int>(replaceLength));
}

void QInputMethodEvent_delete(QInputMethodEvent* self) {
	delete self;
}

QInputMethodQueryEvent* QInputMethodQueryEvent_new_queries(int queries) {
	return new (std::nothrow) QInputMethodQueryEvent(static_cast<Qt::InputMethodQueries>(queries));
}

QInputMethodQueryEvent* QInputMethodQueryEvent_new_from(QInputMethodQueryEvent* from) {
	return new (std::nothrow) QInputMethodQueryEvent(*from);
}

void QInputMethodQueryEvent_virtbase(QInputMethodQueryEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

int QInputMethodQueryEvent_queries(const QInputMethodQueryEvent* self) {
	Qt::InputMethodQueries _ret = self->queries();
	return static_cast<int>(_ret);
}

void QInputMethodQueryEvent_setValue(QInputMethodQueryEvent* self, int query, QVariant* value) {
	self->setValue(static_cast<Qt::InputMethodQuery>(query), *value);
}

QVariant* QInputMethodQueryEvent_value(const QInputMethodQueryEvent* self, int query) {
	return new QVariant(self->value(static_cast<Qt::InputMethodQuery>(query)));
}

void QInputMethodQueryEvent_operatorAssign(QInputMethodQueryEvent* self, QInputMethodQueryEvent* from) {
	self->operator=(*from);
}

void QInputMethodQueryEvent_delete(QInputMethodQueryEvent* self) {
	delete self;
}

QDropEvent* QDropEvent_new_pos_actions_data_buttons_modifiers(QPointF* pos, int actions, QMimeData* data, int buttons, int modifiers) {
	return new (std::nothrow) QDropEvent(*pos, static_cast<Qt::DropActions>(actions), data, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QDropEvent* QDropEvent_new_from(QDropEvent* from) {
	return new (std::nothrow) QDropEvent(*from);
}

QDropEvent* QDropEvent_new_pos_actions_data_buttons_modifiers_type(QPointF* pos, int actions, QMimeData* data, int buttons, int modifiers, int type) {
	return new (std::nothrow) QDropEvent(*pos, static_cast<Qt::DropActions>(actions), data, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<QEvent::Type>(type));
}

void QDropEvent_virtbase(QDropEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QPoint* QDropEvent_pos(const QDropEvent* self) {
	return new QPoint(self->pos());
}

QPointF* QDropEvent_posF(const QDropEvent* self) {
	const QPointF& _ret = self->posF();
	// Cast returned reference into pointer
	return const_cast<QPointF*>(&_ret);
}

int QDropEvent_mouseButtons(const QDropEvent* self) {
	Qt::MouseButtons _ret = self->mouseButtons();
	return static_cast<int>(_ret);
}

int QDropEvent_keyboardModifiers(const QDropEvent* self) {
	Qt::KeyboardModifiers _ret = self->keyboardModifiers();
	return static_cast<int>(_ret);
}

int QDropEvent_possibleActions(const QDropEvent* self) {
	Qt::DropActions _ret = self->possibleActions();
	return static_cast<int>(_ret);
}

int QDropEvent_proposedAction(const QDropEvent* self) {
	Qt::DropAction _ret = self->proposedAction();
	return static_cast<int>(_ret);
}

void QDropEvent_acceptProposedAction(QDropEvent* self) {
	self->acceptProposedAction();
}

int QDropEvent_dropAction(const QDropEvent* self) {
	Qt::DropAction _ret = self->dropAction();
	return static_cast<int>(_ret);
}

void QDropEvent_setDropAction(QDropEvent* self, int action) {
	self->setDropAction(static_cast<Qt::DropAction>(action));
}

QObject* QDropEvent_source(const QDropEvent* self) {
	return self->source();
}

QMimeData* QDropEvent_mimeData(const QDropEvent* self) {
	return (QMimeData*) self->mimeData();
}

void QDropEvent_operatorAssign(QDropEvent* self, QDropEvent* from) {
	self->operator=(*from);
}

void QDropEvent_delete(QDropEvent* self) {
	delete self;
}

QDragMoveEvent* QDragMoveEvent_new_pos_actions_data_buttons_modifiers(QPoint* pos, int actions, QMimeData* data, int buttons, int modifiers) {
	return new (std::nothrow) QDragMoveEvent(*pos, static_cast<Qt::DropActions>(actions), data, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QDragMoveEvent* QDragMoveEvent_new_from(QDragMoveEvent* from) {
	return new (std::nothrow) QDragMoveEvent(*from);
}

QDragMoveEvent* QDragMoveEvent_new_pos_actions_data_buttons_modifiers_type(QPoint* pos, int actions, QMimeData* data, int buttons, int modifiers, int type) {
	return new (std::nothrow) QDragMoveEvent(*pos, static_cast<Qt::DropActions>(actions), data, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<QEvent::Type>(type));
}

void QDragMoveEvent_virtbase(QDragMoveEvent* src, QDropEvent** outptr_QDropEvent) {
	*outptr_QDropEvent = static_cast<QDropEvent*>(src);
}

QRect* QDragMoveEvent_answerRect(const QDragMoveEvent* self) {
	return new QRect(self->answerRect());
}

void QDragMoveEvent_accept(QDragMoveEvent* self) {
	self->accept();
}

void QDragMoveEvent_ignore(QDragMoveEvent* self) {
	self->ignore();
}

void QDragMoveEvent_accept_r(QDragMoveEvent* self, QRect* r) {
	self->accept(*r);
}

void QDragMoveEvent_ignore_r(QDragMoveEvent* self, QRect* r) {
	self->ignore(*r);
}

void QDragMoveEvent_operatorAssign(QDragMoveEvent* self, QDragMoveEvent* from) {
	self->operator=(*from);
}

void QDragMoveEvent_delete(QDragMoveEvent* self) {
	delete self;
}

QDragEnterEvent* QDragEnterEvent_new_pos_actions_data_buttons_modifiers(QPoint* pos, int actions, QMimeData* data, int buttons, int modifiers) {
	return new (std::nothrow) QDragEnterEvent(*pos, static_cast<Qt::DropActions>(actions), data, static_cast<Qt::MouseButtons>(buttons), static_cast<Qt::KeyboardModifiers>(modifiers));
}

QDragEnterEvent* QDragEnterEvent_new_from(QDragEnterEvent* from) {
	return new (std::nothrow) QDragEnterEvent(*from);
}

void QDragEnterEvent_virtbase(QDragEnterEvent* src, QDragMoveEvent** outptr_QDragMoveEvent) {
	*outptr_QDragMoveEvent = static_cast<QDragMoveEvent*>(src);
}

void QDragEnterEvent_operatorAssign(QDragEnterEvent* self, QDragEnterEvent* from) {
	self->operator=(*from);
}

void QDragEnterEvent_delete(QDragEnterEvent* self) {
	delete self;
}

QDragLeaveEvent* QDragLeaveEvent_new() {
	return new (std::nothrow) QDragLeaveEvent();
}

QDragLeaveEvent* QDragLeaveEvent_new_from(QDragLeaveEvent* from) {
	return new (std::nothrow) QDragLeaveEvent(*from);
}

void QDragLeaveEvent_virtbase(QDragLeaveEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QDragLeaveEvent_operatorAssign(QDragLeaveEvent* self, QDragLeaveEvent* from) {
	self->operator=(*from);
}

void QDragLeaveEvent_delete(QDragLeaveEvent* self) {
	delete self;
}

QHelpEvent* QHelpEvent_new_type_pos_globalPos(int type, QPoint* pos, QPoint* globalPos) {
	return new (std::nothrow) QHelpEvent(static_cast<QEvent::Type>(type), *pos, *globalPos);
}

QHelpEvent* QHelpEvent_new_from(QHelpEvent* from) {
	return new (std::nothrow) QHelpEvent(*from);
}

void QHelpEvent_virtbase(QHelpEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

int QHelpEvent_x(const QHelpEvent* self) {
	return self->x();
}

int QHelpEvent_y(const QHelpEvent* self) {
	return self->y();
}

int QHelpEvent_globalX(const QHelpEvent* self) {
	return self->globalX();
}

int QHelpEvent_globalY(const QHelpEvent* self) {
	return self->globalY();
}

QPoint* QHelpEvent_pos(const QHelpEvent* self) {
	const QPoint& _ret = self->pos();
	// Cast returned reference into pointer
	return const_cast<QPoint*>(&_ret);
}

QPoint* QHelpEvent_globalPos(const QHelpEvent* self) {
	const QPoint& _ret = self->globalPos();
	// Cast returned reference into pointer
	return const_cast<QPoint*>(&_ret);
}

void QHelpEvent_operatorAssign(QHelpEvent* self, QHelpEvent* from) {
	self->operator=(*from);
}

void QHelpEvent_delete(QHelpEvent* self) {
	delete self;
}

QStatusTipEvent* QStatusTipEvent_new_tip(struct seaqt_string tip) {
	QString tip_QString = QString::fromUtf8(tip.data, tip.len);
	return new (std::nothrow) QStatusTipEvent(tip_QString);
}

QStatusTipEvent* QStatusTipEvent_new_from(QStatusTipEvent* from) {
	return new (std::nothrow) QStatusTipEvent(*from);
}

void QStatusTipEvent_virtbase(QStatusTipEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

struct seaqt_string QStatusTipEvent_tip(const QStatusTipEvent* self) {
	QString _ret = self->tip();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QStatusTipEvent_operatorAssign(QStatusTipEvent* self, QStatusTipEvent* from) {
	self->operator=(*from);
}

void QStatusTipEvent_delete(QStatusTipEvent* self) {
	delete self;
}

QWhatsThisClickedEvent* QWhatsThisClickedEvent_new_href(struct seaqt_string href) {
	QString href_QString = QString::fromUtf8(href.data, href.len);
	return new (std::nothrow) QWhatsThisClickedEvent(href_QString);
}

QWhatsThisClickedEvent* QWhatsThisClickedEvent_new_from(QWhatsThisClickedEvent* from) {
	return new (std::nothrow) QWhatsThisClickedEvent(*from);
}

void QWhatsThisClickedEvent_virtbase(QWhatsThisClickedEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

struct seaqt_string QWhatsThisClickedEvent_href(const QWhatsThisClickedEvent* self) {
	QString _ret = self->href();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

void QWhatsThisClickedEvent_operatorAssign(QWhatsThisClickedEvent* self, QWhatsThisClickedEvent* from) {
	self->operator=(*from);
}

void QWhatsThisClickedEvent_delete(QWhatsThisClickedEvent* self) {
	delete self;
}

QActionEvent* QActionEvent_new(QActionEvent* from) {
	return new (std::nothrow) QActionEvent(*from);
}

void QActionEvent_virtbase(QActionEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

void QActionEvent_operatorAssign(QActionEvent* self, QActionEvent* from) {
	self->operator=(*from);
}

void QActionEvent_delete(QActionEvent* self) {
	delete self;
}

QFileOpenEvent* QFileOpenEvent_new_file(struct seaqt_string file) {
	QString file_QString = QString::fromUtf8(file.data, file.len);
	return new (std::nothrow) QFileOpenEvent(file_QString);
}

QFileOpenEvent* QFileOpenEvent_new_url(QUrl* url) {
	return new (std::nothrow) QFileOpenEvent(*url);
}

QFileOpenEvent* QFileOpenEvent_new_from(QFileOpenEvent* from) {
	return new (std::nothrow) QFileOpenEvent(*from);
}

void QFileOpenEvent_virtbase(QFileOpenEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

struct seaqt_string QFileOpenEvent_file(const QFileOpenEvent* self) {
	QString _ret = self->file();
	// Convert QString from UTF-16 in C++ RAII memory to UTF-8 in manually-managed C memory
	QByteArray _b = _ret.toUtf8();
	struct seaqt_string _ms;
	_ms.len = _b.length();
	_ms.data = static_cast<char*>(malloc(_ms.len));
	memcpy(_ms.data, _b.data(), _ms.len);
	return _ms;
}

QUrl* QFileOpenEvent_url(const QFileOpenEvent* self) {
	return new QUrl(self->url());
}

bool QFileOpenEvent_openFile(const QFileOpenEvent* self, QFile* file, int flags) {
	return self->openFile(*file, static_cast<QIODevice::OpenMode>(flags));
}

void QFileOpenEvent_operatorAssign(QFileOpenEvent* self, QFileOpenEvent* from) {
	self->operator=(*from);
}

void QFileOpenEvent_delete(QFileOpenEvent* self) {
	delete self;
}

QToolBarChangeEvent* QToolBarChangeEvent_new_t(bool t) {
	return new (std::nothrow) QToolBarChangeEvent(t);
}

QToolBarChangeEvent* QToolBarChangeEvent_new_from(QToolBarChangeEvent* from) {
	return new (std::nothrow) QToolBarChangeEvent(*from);
}

void QToolBarChangeEvent_virtbase(QToolBarChangeEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

bool QToolBarChangeEvent_toggle(const QToolBarChangeEvent* self) {
	return self->toggle();
}

void QToolBarChangeEvent_operatorAssign(QToolBarChangeEvent* self, QToolBarChangeEvent* from) {
	self->operator=(*from);
}

void QToolBarChangeEvent_delete(QToolBarChangeEvent* self) {
	delete self;
}

QShortcutEvent* QShortcutEvent_new_key_id(QKeySequence* key, int id) {
	return new (std::nothrow) QShortcutEvent(*key, static_cast<int>(id));
}

QShortcutEvent* QShortcutEvent_new_from(QShortcutEvent* from) {
	return new (std::nothrow) QShortcutEvent(*from);
}

QShortcutEvent* QShortcutEvent_new_key_id_ambiguous(QKeySequence* key, int id, bool ambiguous) {
	return new (std::nothrow) QShortcutEvent(*key, static_cast<int>(id), ambiguous);
}

void QShortcutEvent_virtbase(QShortcutEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QKeySequence* QShortcutEvent_key(const QShortcutEvent* self) {
	const QKeySequence& _ret = self->key();
	// Cast returned reference into pointer
	return const_cast<QKeySequence*>(&_ret);
}

int QShortcutEvent_shortcutId(const QShortcutEvent* self) {
	return self->shortcutId();
}

bool QShortcutEvent_isAmbiguous(const QShortcutEvent* self) {
	return self->isAmbiguous();
}

void QShortcutEvent_operatorAssign(QShortcutEvent* self, QShortcutEvent* from) {
	self->operator=(*from);
}

void QShortcutEvent_delete(QShortcutEvent* self) {
	delete self;
}

QWindowStateChangeEvent* QWindowStateChangeEvent_new_aOldState(int aOldState) {
	return new (std::nothrow) QWindowStateChangeEvent(static_cast<Qt::WindowStates>(aOldState));
}

QWindowStateChangeEvent* QWindowStateChangeEvent_new_from(QWindowStateChangeEvent* from) {
	return new (std::nothrow) QWindowStateChangeEvent(*from);
}

QWindowStateChangeEvent* QWindowStateChangeEvent_new_aOldState_isOverride(int aOldState, bool isOverride) {
	return new (std::nothrow) QWindowStateChangeEvent(static_cast<Qt::WindowStates>(aOldState), isOverride);
}

void QWindowStateChangeEvent_virtbase(QWindowStateChangeEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

int QWindowStateChangeEvent_oldState(const QWindowStateChangeEvent* self) {
	Qt::WindowStates _ret = self->oldState();
	return static_cast<int>(_ret);
}

bool QWindowStateChangeEvent_isOverride(const QWindowStateChangeEvent* self) {
	return self->isOverride();
}

void QWindowStateChangeEvent_operatorAssign(QWindowStateChangeEvent* self, QWindowStateChangeEvent* from) {
	self->operator=(*from);
}

void QWindowStateChangeEvent_delete(QWindowStateChangeEvent* self) {
	delete self;
}

QPointingDeviceUniqueId* QPointingDeviceUniqueId_new() {
	return new (std::nothrow) QPointingDeviceUniqueId();
}

QPointingDeviceUniqueId* QPointingDeviceUniqueId_new_from(QPointingDeviceUniqueId* from) {
	return new (std::nothrow) QPointingDeviceUniqueId(*from);
}

QPointingDeviceUniqueId* QPointingDeviceUniqueId_fromNumericId(long long id) {
	return new QPointingDeviceUniqueId(QPointingDeviceUniqueId::fromNumericId(static_cast<qint64>(id)));
}

bool QPointingDeviceUniqueId_isValid(const QPointingDeviceUniqueId* self) {
	return self->isValid();
}

long long QPointingDeviceUniqueId_numericId(const QPointingDeviceUniqueId* self) {
	qint64 _ret = self->numericId();
	return static_cast<long long>(_ret);
}

const QMetaObject* QPointingDeviceUniqueId_staticMetaObject() { return &QPointingDeviceUniqueId::staticMetaObject; }
void QPointingDeviceUniqueId_delete(QPointingDeviceUniqueId* self) {
	delete self;
}

QTouchEvent* QTouchEvent_new_eventType(int eventType) {
	return new (std::nothrow) QTouchEvent(static_cast<QEvent::Type>(eventType));
}

QTouchEvent* QTouchEvent_new_from(QTouchEvent* from) {
	return new (std::nothrow) QTouchEvent(*from);
}

QTouchEvent* QTouchEvent_new_eventType_device(int eventType, QTouchDevice* device) {
	return new (std::nothrow) QTouchEvent(static_cast<QEvent::Type>(eventType), device);
}

QTouchEvent* QTouchEvent_new_eventType_device_modifiers(int eventType, QTouchDevice* device, int modifiers) {
	return new (std::nothrow) QTouchEvent(static_cast<QEvent::Type>(eventType), device, static_cast<Qt::KeyboardModifiers>(modifiers));
}

QTouchEvent* QTouchEvent_new_eventType_device_modifiers_touchPointStates(int eventType, QTouchDevice* device, int modifiers, int touchPointStates) {
	return new (std::nothrow) QTouchEvent(static_cast<QEvent::Type>(eventType), device, static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::TouchPointStates>(touchPointStates));
}

QTouchEvent* QTouchEvent_new_eventType_device_modifiers_touchPointStates_touchPoints(int eventType, QTouchDevice* device, int modifiers, int touchPointStates, struct seaqt_array /* of QTouchEvent__TouchPoint* */  touchPoints) {
	QList<QTouchEvent::TouchPoint> touchPoints_QList;
	touchPoints_QList.reserve(touchPoints.len);
	QTouchEvent__TouchPoint** touchPoints_arr = static_cast<QTouchEvent__TouchPoint**>(touchPoints.data);
	for(size_t i = 0; i < touchPoints.len; ++i) {
		touchPoints_QList.push_back(*(touchPoints_arr[i]));
	}
	return new (std::nothrow) QTouchEvent(static_cast<QEvent::Type>(eventType), device, static_cast<Qt::KeyboardModifiers>(modifiers), static_cast<Qt::TouchPointStates>(touchPointStates), touchPoints_QList);
}

void QTouchEvent_virtbase(QTouchEvent* src, QInputEvent** outptr_QInputEvent) {
	*outptr_QInputEvent = static_cast<QInputEvent*>(src);
}

QWindow* QTouchEvent_window(const QTouchEvent* self) {
	return self->window();
}

QObject* QTouchEvent_target(const QTouchEvent* self) {
	return self->target();
}

int QTouchEvent_touchPointStates(const QTouchEvent* self) {
	Qt::TouchPointStates _ret = self->touchPointStates();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of QTouchEvent__TouchPoint* */  QTouchEvent_touchPoints(const QTouchEvent* self) {
	const QList<QTouchEvent::TouchPoint>& _ret = self->touchPoints();
	// Convert QList<> from C++ memory to manually-managed C memory
	QTouchEvent__TouchPoint** _arr = static_cast<QTouchEvent__TouchPoint**>(malloc(sizeof(QTouchEvent__TouchPoint*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QTouchEvent::TouchPoint(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

QTouchDevice* QTouchEvent_device(const QTouchEvent* self) {
	return self->device();
}

void QTouchEvent_setWindow(QTouchEvent* self, QWindow* awindow) {
	self->setWindow(awindow);
}

void QTouchEvent_setTarget(QTouchEvent* self, QObject* atarget) {
	self->setTarget(atarget);
}

void QTouchEvent_setTouchPointStates(QTouchEvent* self, int aTouchPointStates) {
	self->setTouchPointStates(static_cast<Qt::TouchPointStates>(aTouchPointStates));
}

void QTouchEvent_setTouchPoints(QTouchEvent* self, struct seaqt_array /* of QTouchEvent__TouchPoint* */  atouchPoints) {
	QList<QTouchEvent::TouchPoint> atouchPoints_QList;
	atouchPoints_QList.reserve(atouchPoints.len);
	QTouchEvent__TouchPoint** atouchPoints_arr = static_cast<QTouchEvent__TouchPoint**>(atouchPoints.data);
	for(size_t i = 0; i < atouchPoints.len; ++i) {
		atouchPoints_QList.push_back(*(atouchPoints_arr[i]));
	}
	self->setTouchPoints(atouchPoints_QList);
}

void QTouchEvent_setDevice(QTouchEvent* self, QTouchDevice* adevice) {
	self->setDevice(adevice);
}

void QTouchEvent_operatorAssign(QTouchEvent* self, QTouchEvent* from) {
	self->operator=(*from);
}

void QTouchEvent_delete(QTouchEvent* self) {
	delete self;
}

QScrollPrepareEvent* QScrollPrepareEvent_new_startPos(QPointF* startPos) {
	return new (std::nothrow) QScrollPrepareEvent(*startPos);
}

QScrollPrepareEvent* QScrollPrepareEvent_new_from(QScrollPrepareEvent* from) {
	return new (std::nothrow) QScrollPrepareEvent(*from);
}

void QScrollPrepareEvent_virtbase(QScrollPrepareEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QPointF* QScrollPrepareEvent_startPos(const QScrollPrepareEvent* self) {
	return new QPointF(self->startPos());
}

QSizeF* QScrollPrepareEvent_viewportSize(const QScrollPrepareEvent* self) {
	return new QSizeF(self->viewportSize());
}

QRectF* QScrollPrepareEvent_contentPosRange(const QScrollPrepareEvent* self) {
	return new QRectF(self->contentPosRange());
}

QPointF* QScrollPrepareEvent_contentPos(const QScrollPrepareEvent* self) {
	return new QPointF(self->contentPos());
}

void QScrollPrepareEvent_setViewportSize(QScrollPrepareEvent* self, QSizeF* size) {
	self->setViewportSize(*size);
}

void QScrollPrepareEvent_setContentPosRange(QScrollPrepareEvent* self, QRectF* rect) {
	self->setContentPosRange(*rect);
}

void QScrollPrepareEvent_setContentPos(QScrollPrepareEvent* self, QPointF* pos) {
	self->setContentPos(*pos);
}

void QScrollPrepareEvent_operatorAssign(QScrollPrepareEvent* self, QScrollPrepareEvent* from) {
	self->operator=(*from);
}

void QScrollPrepareEvent_delete(QScrollPrepareEvent* self) {
	delete self;
}

QScrollEvent* QScrollEvent_new_contentPos_overshoot_scrollState(QPointF* contentPos, QPointF* overshoot, int scrollState) {
	return new (std::nothrow) QScrollEvent(*contentPos, *overshoot, static_cast<QScrollEvent::ScrollState>(scrollState));
}

QScrollEvent* QScrollEvent_new_from(QScrollEvent* from) {
	return new (std::nothrow) QScrollEvent(*from);
}

void QScrollEvent_virtbase(QScrollEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QPointF* QScrollEvent_contentPos(const QScrollEvent* self) {
	return new QPointF(self->contentPos());
}

QPointF* QScrollEvent_overshootDistance(const QScrollEvent* self) {
	return new QPointF(self->overshootDistance());
}

int QScrollEvent_scrollState(const QScrollEvent* self) {
	QScrollEvent::ScrollState _ret = self->scrollState();
	return static_cast<int>(_ret);
}

void QScrollEvent_operatorAssign(QScrollEvent* self, QScrollEvent* from) {
	self->operator=(*from);
}

void QScrollEvent_delete(QScrollEvent* self) {
	delete self;
}

QScreenOrientationChangeEvent* QScreenOrientationChangeEvent_new_screen_orientation(QScreen* screen, int orientation) {
	return new (std::nothrow) QScreenOrientationChangeEvent(screen, static_cast<Qt::ScreenOrientation>(orientation));
}

QScreenOrientationChangeEvent* QScreenOrientationChangeEvent_new_from(QScreenOrientationChangeEvent* from) {
	return new (std::nothrow) QScreenOrientationChangeEvent(*from);
}

void QScreenOrientationChangeEvent_virtbase(QScreenOrientationChangeEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

QScreen* QScreenOrientationChangeEvent_screen(const QScreenOrientationChangeEvent* self) {
	return self->screen();
}

int QScreenOrientationChangeEvent_orientation(const QScreenOrientationChangeEvent* self) {
	Qt::ScreenOrientation _ret = self->orientation();
	return static_cast<int>(_ret);
}

void QScreenOrientationChangeEvent_operatorAssign(QScreenOrientationChangeEvent* self, QScreenOrientationChangeEvent* from) {
	self->operator=(*from);
}

void QScreenOrientationChangeEvent_delete(QScreenOrientationChangeEvent* self) {
	delete self;
}

QApplicationStateChangeEvent* QApplicationStateChangeEvent_new_state(int state) {
	return new (std::nothrow) QApplicationStateChangeEvent(static_cast<Qt::ApplicationState>(state));
}

QApplicationStateChangeEvent* QApplicationStateChangeEvent_new_from(QApplicationStateChangeEvent* from) {
	return new (std::nothrow) QApplicationStateChangeEvent(*from);
}

void QApplicationStateChangeEvent_virtbase(QApplicationStateChangeEvent* src, QEvent** outptr_QEvent) {
	*outptr_QEvent = static_cast<QEvent*>(src);
}

int QApplicationStateChangeEvent_applicationState(const QApplicationStateChangeEvent* self) {
	Qt::ApplicationState _ret = self->applicationState();
	return static_cast<int>(_ret);
}

void QApplicationStateChangeEvent_operatorAssign(QApplicationStateChangeEvent* self, QApplicationStateChangeEvent* from) {
	self->operator=(*from);
}

void QApplicationStateChangeEvent_delete(QApplicationStateChangeEvent* self) {
	delete self;
}

QInputMethodEvent__Attribute* QInputMethodEvent__Attribute_new_typ_s_l_val(int typ, int s, int l, QVariant* val) {
	return new (std::nothrow) QInputMethodEvent__Attribute(static_cast<QInputMethodEvent::AttributeType>(typ), static_cast<int>(s), static_cast<int>(l), *val);
}

QInputMethodEvent__Attribute* QInputMethodEvent__Attribute_new_typ_s_l(int typ, int s, int l) {
	return new (std::nothrow) QInputMethodEvent__Attribute(static_cast<QInputMethodEvent::AttributeType>(typ), static_cast<int>(s), static_cast<int>(l));
}

QInputMethodEvent__Attribute* QInputMethodEvent__Attribute_new_from(QInputMethodEvent__Attribute* from) {
	return new (std::nothrow) QInputMethodEvent__Attribute(*from);
}

int QInputMethodEvent__Attribute_type(const QInputMethodEvent__Attribute* self) {
	QInputMethodEvent::AttributeType type_ret = self->type;
	return static_cast<int>(type_ret);
}

void QInputMethodEvent__Attribute_setType(QInputMethodEvent__Attribute* self, int type) {
	self->type = static_cast<QInputMethodEvent::AttributeType>(type);
}

int QInputMethodEvent__Attribute_start(const QInputMethodEvent__Attribute* self) {
	return self->start;
}

void QInputMethodEvent__Attribute_setStart(QInputMethodEvent__Attribute* self, int start) {
	self->start = static_cast<int>(start);
}

int QInputMethodEvent__Attribute_length(const QInputMethodEvent__Attribute* self) {
	return self->length;
}

void QInputMethodEvent__Attribute_setLength(QInputMethodEvent__Attribute* self, int length) {
	self->length = static_cast<int>(length);
}

QVariant* QInputMethodEvent__Attribute_value(const QInputMethodEvent__Attribute* self) {
	return new QVariant(self->value);
}

void QInputMethodEvent__Attribute_setValue(QInputMethodEvent__Attribute* self, QVariant* value) {
	self->value = *value;
}

void QInputMethodEvent__Attribute_operatorAssign(QInputMethodEvent__Attribute* self, QInputMethodEvent__Attribute* from) {
	self->operator=(*from);
}

void QInputMethodEvent__Attribute_delete(QInputMethodEvent__Attribute* self) {
	delete self;
}

QTouchEvent__TouchPoint* QTouchEvent__TouchPoint_new() {
	return new (std::nothrow) QTouchEvent__TouchPoint();
}

QTouchEvent__TouchPoint* QTouchEvent__TouchPoint_new_from(QTouchEvent__TouchPoint* from) {
	return new (std::nothrow) QTouchEvent__TouchPoint(*from);
}

QTouchEvent__TouchPoint* QTouchEvent__TouchPoint_new_id(int id) {
	return new (std::nothrow) QTouchEvent__TouchPoint(static_cast<int>(id));
}

void QTouchEvent__TouchPoint_operatorAssign(QTouchEvent__TouchPoint* self, QTouchEvent__TouchPoint* from) {
	self->operator=(*from);
}

void QTouchEvent__TouchPoint_swap(QTouchEvent__TouchPoint* self, QTouchEvent__TouchPoint* other) {
	self->swap(*other);
}

int QTouchEvent__TouchPoint_id(const QTouchEvent__TouchPoint* self) {
	return self->id();
}

QPointingDeviceUniqueId* QTouchEvent__TouchPoint_uniqueId(const QTouchEvent__TouchPoint* self) {
	return new QPointingDeviceUniqueId(self->uniqueId());
}

int QTouchEvent__TouchPoint_state(const QTouchEvent__TouchPoint* self) {
	Qt::TouchPointState _ret = self->state();
	return static_cast<int>(_ret);
}

QPointF* QTouchEvent__TouchPoint_pos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->pos());
}

QPointF* QTouchEvent__TouchPoint_startPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->startPos());
}

QPointF* QTouchEvent__TouchPoint_lastPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->lastPos());
}

QPointF* QTouchEvent__TouchPoint_scenePos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->scenePos());
}

QPointF* QTouchEvent__TouchPoint_startScenePos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->startScenePos());
}

QPointF* QTouchEvent__TouchPoint_lastScenePos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->lastScenePos());
}

QPointF* QTouchEvent__TouchPoint_screenPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->screenPos());
}

QPointF* QTouchEvent__TouchPoint_startScreenPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->startScreenPos());
}

QPointF* QTouchEvent__TouchPoint_lastScreenPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->lastScreenPos());
}

QPointF* QTouchEvent__TouchPoint_normalizedPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->normalizedPos());
}

QPointF* QTouchEvent__TouchPoint_startNormalizedPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->startNormalizedPos());
}

QPointF* QTouchEvent__TouchPoint_lastNormalizedPos(const QTouchEvent__TouchPoint* self) {
	return new QPointF(self->lastNormalizedPos());
}

QRectF* QTouchEvent__TouchPoint_rect(const QTouchEvent__TouchPoint* self) {
	return new QRectF(self->rect());
}

QRectF* QTouchEvent__TouchPoint_sceneRect(const QTouchEvent__TouchPoint* self) {
	return new QRectF(self->sceneRect());
}

QRectF* QTouchEvent__TouchPoint_screenRect(const QTouchEvent__TouchPoint* self) {
	return new QRectF(self->screenRect());
}

void QTouchEvent__TouchPoint_setRect(QTouchEvent__TouchPoint* self, QRectF* rect) {
	self->setRect(*rect);
}

void QTouchEvent__TouchPoint_setSceneRect(QTouchEvent__TouchPoint* self, QRectF* sceneRect) {
	self->setSceneRect(*sceneRect);
}

void QTouchEvent__TouchPoint_setScreenRect(QTouchEvent__TouchPoint* self, QRectF* screenRect) {
	self->setScreenRect(*screenRect);
}

double QTouchEvent__TouchPoint_pressure(const QTouchEvent__TouchPoint* self) {
	qreal _ret = self->pressure();
	return static_cast<double>(_ret);
}

double QTouchEvent__TouchPoint_rotation(const QTouchEvent__TouchPoint* self) {
	qreal _ret = self->rotation();
	return static_cast<double>(_ret);
}

QSizeF* QTouchEvent__TouchPoint_ellipseDiameters(const QTouchEvent__TouchPoint* self) {
	return new QSizeF(self->ellipseDiameters());
}

QVector2D* QTouchEvent__TouchPoint_velocity(const QTouchEvent__TouchPoint* self) {
	return new QVector2D(self->velocity());
}

int QTouchEvent__TouchPoint_flags(const QTouchEvent__TouchPoint* self) {
	QTouchEvent::TouchPoint::InfoFlags _ret = self->flags();
	return static_cast<int>(_ret);
}

struct seaqt_array /* of QPointF* */  QTouchEvent__TouchPoint_rawScreenPositions(const QTouchEvent__TouchPoint* self) {
	QVector<QPointF> _ret = self->rawScreenPositions();
	// Convert QList<> from C++ memory to manually-managed C memory
	QPointF** _arr = static_cast<QPointF**>(malloc(sizeof(QPointF*) * _ret.length()));
	for (size_t i = 0, e = _ret.length(); i < e; ++i) {
		_arr[i] = new QPointF(_ret[i]);
	}
	struct seaqt_array _out;
	_out.len = _ret.length();
	_out.data = static_cast<void*>(_arr);
	return _out;
}

void QTouchEvent__TouchPoint_setId(QTouchEvent__TouchPoint* self, int id) {
	self->setId(static_cast<int>(id));
}

void QTouchEvent__TouchPoint_setUniqueId(QTouchEvent__TouchPoint* self, long long uid) {
	self->setUniqueId(static_cast<qint64>(uid));
}

void QTouchEvent__TouchPoint_setState(QTouchEvent__TouchPoint* self, int state) {
	self->setState(static_cast<Qt::TouchPointStates>(state));
}

void QTouchEvent__TouchPoint_setPos(QTouchEvent__TouchPoint* self, QPointF* pos) {
	self->setPos(*pos);
}

void QTouchEvent__TouchPoint_setScenePos(QTouchEvent__TouchPoint* self, QPointF* scenePos) {
	self->setScenePos(*scenePos);
}

void QTouchEvent__TouchPoint_setScreenPos(QTouchEvent__TouchPoint* self, QPointF* screenPos) {
	self->setScreenPos(*screenPos);
}

void QTouchEvent__TouchPoint_setNormalizedPos(QTouchEvent__TouchPoint* self, QPointF* normalizedPos) {
	self->setNormalizedPos(*normalizedPos);
}

void QTouchEvent__TouchPoint_setStartPos(QTouchEvent__TouchPoint* self, QPointF* startPos) {
	self->setStartPos(*startPos);
}

void QTouchEvent__TouchPoint_setStartScenePos(QTouchEvent__TouchPoint* self, QPointF* startScenePos) {
	self->setStartScenePos(*startScenePos);
}

void QTouchEvent__TouchPoint_setStartScreenPos(QTouchEvent__TouchPoint* self, QPointF* startScreenPos) {
	self->setStartScreenPos(*startScreenPos);
}

void QTouchEvent__TouchPoint_setStartNormalizedPos(QTouchEvent__TouchPoint* self, QPointF* startNormalizedPos) {
	self->setStartNormalizedPos(*startNormalizedPos);
}

void QTouchEvent__TouchPoint_setLastPos(QTouchEvent__TouchPoint* self, QPointF* lastPos) {
	self->setLastPos(*lastPos);
}

void QTouchEvent__TouchPoint_setLastScenePos(QTouchEvent__TouchPoint* self, QPointF* lastScenePos) {
	self->setLastScenePos(*lastScenePos);
}

void QTouchEvent__TouchPoint_setLastScreenPos(QTouchEvent__TouchPoint* self, QPointF* lastScreenPos) {
	self->setLastScreenPos(*lastScreenPos);
}

void QTouchEvent__TouchPoint_setLastNormalizedPos(QTouchEvent__TouchPoint* self, QPointF* lastNormalizedPos) {
	self->setLastNormalizedPos(*lastNormalizedPos);
}

void QTouchEvent__TouchPoint_setPressure(QTouchEvent__TouchPoint* self, double pressure) {
	self->setPressure(static_cast<qreal>(pressure));
}

void QTouchEvent__TouchPoint_setRotation(QTouchEvent__TouchPoint* self, double angle) {
	self->setRotation(static_cast<qreal>(angle));
}

void QTouchEvent__TouchPoint_setEllipseDiameters(QTouchEvent__TouchPoint* self, QSizeF* dia) {
	self->setEllipseDiameters(*dia);
}

void QTouchEvent__TouchPoint_setVelocity(QTouchEvent__TouchPoint* self, QVector2D* v) {
	self->setVelocity(*v);
}

void QTouchEvent__TouchPoint_setFlags(QTouchEvent__TouchPoint* self, int flags) {
	self->setFlags(static_cast<QTouchEvent::TouchPoint::InfoFlags>(flags));
}

void QTouchEvent__TouchPoint_setRawScreenPositions(QTouchEvent__TouchPoint* self, struct seaqt_array /* of QPointF* */  positions) {
	QVector<QPointF> positions_QList;
	positions_QList.reserve(positions.len);
	QPointF** positions_arr = static_cast<QPointF**>(positions.data);
	for(size_t i = 0; i < positions.len; ++i) {
		positions_QList.push_back(*(positions_arr[i]));
	}
	self->setRawScreenPositions(positions_QList);
}

void QTouchEvent__TouchPoint_delete(QTouchEvent__TouchPoint* self) {
	delete self;
}

