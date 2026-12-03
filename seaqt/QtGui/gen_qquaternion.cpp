#include <QQuaternion>
#define WORKAROUND_INNER_CLASS_DEFINITION_QQuaternion__Axes
#define WORKAROUND_INNER_CLASS_DEFINITION_QQuaternion__Axis
#include <QVariant>
#include <QVector3D>
#include <QVector4D>
#include <qquaternion.h>
#include "gen_qquaternion.h"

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

QQuaternion* QQuaternion_new() {
	return new (std::nothrow) QQuaternion();
}

QQuaternion* QQuaternion_new_Qt_Initialization(int param1) {
	return new (std::nothrow) QQuaternion(static_cast<Qt::Initialization>(param1));
}

QQuaternion* QQuaternion_new_float_float_float_float(float scalar, float xpos, float ypos, float zpos) {
	return new (std::nothrow) QQuaternion(static_cast<float>(scalar), static_cast<float>(xpos), static_cast<float>(ypos), static_cast<float>(zpos));
}

QQuaternion* QQuaternion_new_float_QVector3D(float scalar, QVector3D* vector) {
	return new (std::nothrow) QQuaternion(static_cast<float>(scalar), *vector);
}

QQuaternion* QQuaternion_new_QVector4D(QVector4D* vector) {
	return new (std::nothrow) QQuaternion(*vector);
}

QQuaternion* QQuaternion_new_QQuaternion(QQuaternion* from) {
	return new (std::nothrow) QQuaternion(*from);
}

bool QQuaternion_isNull(const QQuaternion* self) {
	return self->isNull();
}

bool QQuaternion_isIdentity(const QQuaternion* self) {
	return self->isIdentity();
}

QVector3D* QQuaternion_vector(const QQuaternion* self) {
	return new QVector3D(self->vector());
}

void QQuaternion_setVector_vector(QQuaternion* self, QVector3D* vector) {
	self->setVector(*vector);
}

void QQuaternion_setVector_x_y_z(QQuaternion* self, float x, float y, float z) {
	self->setVector(static_cast<float>(x), static_cast<float>(y), static_cast<float>(z));
}

float QQuaternion_x(const QQuaternion* self) {
	return self->x();
}

float QQuaternion_y(const QQuaternion* self) {
	return self->y();
}

float QQuaternion_z(const QQuaternion* self) {
	return self->z();
}

float QQuaternion_scalar(const QQuaternion* self) {
	return self->scalar();
}

void QQuaternion_setX(QQuaternion* self, float x) {
	self->setX(static_cast<float>(x));
}

void QQuaternion_setY(QQuaternion* self, float y) {
	self->setY(static_cast<float>(y));
}

void QQuaternion_setZ(QQuaternion* self, float z) {
	self->setZ(static_cast<float>(z));
}

void QQuaternion_setScalar(QQuaternion* self, float scalar) {
	self->setScalar(static_cast<float>(scalar));
}

float QQuaternion_dotProduct(QQuaternion* q1, QQuaternion* q2) {
	return QQuaternion::dotProduct(*q1, *q2);
}

float QQuaternion_length(const QQuaternion* self) {
	return self->length();
}

float QQuaternion_lengthSquared(const QQuaternion* self) {
	return self->lengthSquared();
}

QQuaternion* QQuaternion_normalized(const QQuaternion* self) {
	return new QQuaternion(self->normalized());
}

void QQuaternion_normalize(QQuaternion* self) {
	self->normalize();
}

QQuaternion* QQuaternion_inverted(const QQuaternion* self) {
	return new QQuaternion(self->inverted());
}

QQuaternion* QQuaternion_conjugated(const QQuaternion* self) {
	return new QQuaternion(self->conjugated());
}

QVector3D* QQuaternion_rotatedVector(const QQuaternion* self, QVector3D* vector) {
	return new QVector3D(self->rotatedVector(*vector));
}

QQuaternion* QQuaternion_operatorPlusAssign(QQuaternion* self, QQuaternion* quaternion) {
	QQuaternion& _ret = self->operator+=(*quaternion);
	// Cast returned reference into pointer
	return &_ret;
}

QQuaternion* QQuaternion_operatorMinusAssign(QQuaternion* self, QQuaternion* quaternion) {
	QQuaternion& _ret = self->operator-=(*quaternion);
	// Cast returned reference into pointer
	return &_ret;
}

QQuaternion* QQuaternion_operatorMultiplyAssign_factor(QQuaternion* self, float factor) {
	QQuaternion& _ret = self->operator*=(static_cast<float>(factor));
	// Cast returned reference into pointer
	return &_ret;
}

QQuaternion* QQuaternion_operatorMultiplyAssign_quaternion(QQuaternion* self, QQuaternion* quaternion) {
	QQuaternion& _ret = self->operator*=(*quaternion);
	// Cast returned reference into pointer
	return &_ret;
}

QQuaternion* QQuaternion_operatorDivideAssign(QQuaternion* self, float divisor) {
	QQuaternion& _ret = self->operator/=(static_cast<float>(divisor));
	// Cast returned reference into pointer
	return &_ret;
}

QVector4D* QQuaternion_toVector4D(const QQuaternion* self) {
	return new QVector4D(self->toVector4D());
}

QVariant* QQuaternion_ToQVariant(const QQuaternion* self) {
	return new QVariant(self->operator QVariant());
}

void QQuaternion_getAxisAndAngle_axis_angle(const QQuaternion* self, QVector3D* axis, float* angle) {
	self->getAxisAndAngle(axis, static_cast<float*>(angle));
}

QQuaternion* QQuaternion_fromAxisAndAngle_axis_angle(QVector3D* axis, float angle) {
	return new QQuaternion(QQuaternion::fromAxisAndAngle(*axis, static_cast<float>(angle)));
}

void QQuaternion_getAxisAndAngle_x_y_z_angle(const QQuaternion* self, float* x, float* y, float* z, float* angle) {
	self->getAxisAndAngle(static_cast<float*>(x), static_cast<float*>(y), static_cast<float*>(z), static_cast<float*>(angle));
}

QQuaternion* QQuaternion_fromAxisAndAngle_x_y_z_angle(float x, float y, float z, float angle) {
	return new QQuaternion(QQuaternion::fromAxisAndAngle(static_cast<float>(x), static_cast<float>(y), static_cast<float>(z), static_cast<float>(angle)));
}

QVector3D* QQuaternion_toEulerAngles(const QQuaternion* self) {
	return new QVector3D(self->toEulerAngles());
}

void QQuaternion_getEulerAngles(const QQuaternion* self, float* pitch, float* yaw, float* roll) {
	self->getEulerAngles(static_cast<float*>(pitch), static_cast<float*>(yaw), static_cast<float*>(roll));
}

QQuaternion* QQuaternion_fromEulerAngles_pitch_yaw_roll(float pitch, float yaw, float roll) {
	return new QQuaternion(QQuaternion::fromEulerAngles(static_cast<float>(pitch), static_cast<float>(yaw), static_cast<float>(roll)));
}

QQuaternion__Axes* QQuaternion_toAxes(const QQuaternion* self) {
	return new QQuaternion::Axes(self->toAxes());
}

QQuaternion* QQuaternion_fromAxes_axes(QQuaternion__Axes* axes) {
	return new QQuaternion(QQuaternion::fromAxes(*axes));
}

void QQuaternion_getAxes(const QQuaternion* self, QVector3D* xAxis, QVector3D* yAxis, QVector3D* zAxis) {
	self->getAxes(xAxis, yAxis, zAxis);
}

QQuaternion* QQuaternion_fromAxes_xAxis_yAxis_zAxis(QVector3D* xAxis, QVector3D* yAxis, QVector3D* zAxis) {
	return new QQuaternion(QQuaternion::fromAxes(*xAxis, *yAxis, *zAxis));
}

QQuaternion* QQuaternion_fromDirection(QVector3D* direction, QVector3D* up) {
	return new QQuaternion(QQuaternion::fromDirection(*direction, *up));
}

QQuaternion* QQuaternion_rotationTo(QVector3D* from, QVector3D* to) {
	return new QQuaternion(QQuaternion::rotationTo(*from, *to));
}

QQuaternion* QQuaternion_slerp(QQuaternion* q1, QQuaternion* q2, float t) {
	return new QQuaternion(QQuaternion::slerp(*q1, *q2, static_cast<float>(t)));
}

QQuaternion* QQuaternion_nlerp(QQuaternion* q1, QQuaternion* q2, float t) {
	return new QQuaternion(QQuaternion::nlerp(*q1, *q2, static_cast<float>(t)));
}

void QQuaternion_operatorAssign(QQuaternion* self, QQuaternion* from) {
	self->operator=(*from);
}

void QQuaternion_delete(QQuaternion* self) {
	delete self;
}

float QQuaternion__Axis_x(const QQuaternion__Axis* self) {
	return self->x;
}

void QQuaternion__Axis_setX(QQuaternion__Axis* self, float x) {
	self->x = static_cast<float>(x);
}

float QQuaternion__Axis_y(const QQuaternion__Axis* self) {
	return self->y;
}

void QQuaternion__Axis_setY(QQuaternion__Axis* self, float y) {
	self->y = static_cast<float>(y);
}

float QQuaternion__Axis_z(const QQuaternion__Axis* self) {
	return self->z;
}

void QQuaternion__Axis_setZ(QQuaternion__Axis* self, float z) {
	self->z = static_cast<float>(z);
}

QQuaternion__Axis* QQuaternion__Axis_fromVector3D(QVector3D* v) {
	return new QQuaternion::Axis(QQuaternion::Axis::fromVector3D(*v));
}

QVector3D* QQuaternion__Axis_toVector3D(const QQuaternion__Axis* self) {
	return new QVector3D(self->toVector3D());
}

void QQuaternion__Axis_delete(QQuaternion__Axis* self) {
	delete self;
}

QQuaternion__Axis* QQuaternion__Axes_x(const QQuaternion__Axes* self) {
	return new QQuaternion::Axis(self->x);
}

void QQuaternion__Axes_setX(QQuaternion__Axes* self, QQuaternion__Axis* x) {
	self->x = *x;
}

QQuaternion__Axis* QQuaternion__Axes_y(const QQuaternion__Axes* self) {
	return new QQuaternion::Axis(self->y);
}

void QQuaternion__Axes_setY(QQuaternion__Axes* self, QQuaternion__Axis* y) {
	self->y = *y;
}

QQuaternion__Axis* QQuaternion__Axes_z(const QQuaternion__Axes* self) {
	return new QQuaternion::Axis(self->z);
}

void QQuaternion__Axes_setZ(QQuaternion__Axes* self, QQuaternion__Axis* z) {
	self->z = *z;
}

void QQuaternion__Axes_delete(QQuaternion__Axes* self) {
	delete self;
}

