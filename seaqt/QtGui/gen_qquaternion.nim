import ./qtgui_pkg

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


import ./gen_qquaternion_types
export gen_qquaternion_types

import
  ../QtCore/gen_qvariant_types,
  ./gen_qvectornd_types
export
  gen_qvariant_types,
  gen_qvectornd_types

type cQQuaternion*{.exportc: "QQuaternion", incompleteStruct.} = object
type cQQuaternionAxis*{.exportc: "QQuaternion__Axis", incompleteStruct.} = object
type cQQuaternionAxes*{.exportc: "QQuaternion__Axes", incompleteStruct.} = object

proc fcQQuaternion_isNull(self: pointer): bool {.importc: "QQuaternion_isNull".}
proc fcQQuaternion_isIdentity(self: pointer): bool {.importc: "QQuaternion_isIdentity".}
proc fcQQuaternion_vector(self: pointer): pointer {.importc: "QQuaternion_vector".}
proc fcQQuaternion_setVectorVector(self: pointer, vector: pointer): void {.importc: "QQuaternion_setVector_vector".}
proc fcQQuaternion_setVectorXYZ(self: pointer, x: float32, y: float32, z: float32): void {.importc: "QQuaternion_setVector_x_y_z".}
proc fcQQuaternion_x(self: pointer): float32 {.importc: "QQuaternion_x".}
proc fcQQuaternion_y(self: pointer): float32 {.importc: "QQuaternion_y".}
proc fcQQuaternion_z(self: pointer): float32 {.importc: "QQuaternion_z".}
proc fcQQuaternion_scalar(self: pointer): float32 {.importc: "QQuaternion_scalar".}
proc fcQQuaternion_setX(self: pointer, x: float32): void {.importc: "QQuaternion_setX".}
proc fcQQuaternion_setY(self: pointer, y: float32): void {.importc: "QQuaternion_setY".}
proc fcQQuaternion_setZ(self: pointer, z: float32): void {.importc: "QQuaternion_setZ".}
proc fcQQuaternion_setScalar(self: pointer, scalar: float32): void {.importc: "QQuaternion_setScalar".}
proc fcQQuaternion_dotProduct(q1: pointer, q2: pointer): float32 {.importc: "QQuaternion_dotProduct".}
proc fcQQuaternion_length(self: pointer): float32 {.importc: "QQuaternion_length".}
proc fcQQuaternion_lengthSquared(self: pointer): float32 {.importc: "QQuaternion_lengthSquared".}
proc fcQQuaternion_normalized(self: pointer): pointer {.importc: "QQuaternion_normalized".}
proc fcQQuaternion_normalize(self: pointer): void {.importc: "QQuaternion_normalize".}
proc fcQQuaternion_inverted(self: pointer): pointer {.importc: "QQuaternion_inverted".}
proc fcQQuaternion_conjugated(self: pointer): pointer {.importc: "QQuaternion_conjugated".}
proc fcQQuaternion_rotatedVector(self: pointer, vector: pointer): pointer {.importc: "QQuaternion_rotatedVector".}
proc fcQQuaternion_operatorPlusAssign(self: pointer, quaternion: pointer): pointer {.importc: "QQuaternion_operatorPlusAssign".}
proc fcQQuaternion_operatorMinusAssign(self: pointer, quaternion: pointer): pointer {.importc: "QQuaternion_operatorMinusAssign".}
proc fcQQuaternion_operatorMultiplyAssignFactor(self: pointer, factor: float32): pointer {.importc: "QQuaternion_operatorMultiplyAssign_factor".}
proc fcQQuaternion_operatorMultiplyAssignQuaternion(self: pointer, quaternion: pointer): pointer {.importc: "QQuaternion_operatorMultiplyAssign_quaternion".}
proc fcQQuaternion_operatorDivideAssign(self: pointer, divisor: float32): pointer {.importc: "QQuaternion_operatorDivideAssign".}
proc fcQQuaternion_toVector4D(self: pointer): pointer {.importc: "QQuaternion_toVector4D".}
proc fcQQuaternion_ToQVariant(self: pointer): pointer {.importc: "QQuaternion_ToQVariant".}
proc fcQQuaternion_getAxisAndAngleAxisAngle(self: pointer, axis: pointer, angle: ptr float32): void {.importc: "QQuaternion_getAxisAndAngle_axis_angle".}
proc fcQQuaternion_fromAxisAndAngleAxisAngle(axis: pointer, angle: float32): pointer {.importc: "QQuaternion_fromAxisAndAngle_axis_angle".}
proc fcQQuaternion_getAxisAndAngleXYZAngle(self: pointer, x: ptr float32, y: ptr float32, z: ptr float32, angle: ptr float32): void {.importc: "QQuaternion_getAxisAndAngle_x_y_z_angle".}
proc fcQQuaternion_fromAxisAndAngleXYZAngle(x: float32, y: float32, z: float32, angle: float32): pointer {.importc: "QQuaternion_fromAxisAndAngle_x_y_z_angle".}
proc fcQQuaternion_toEulerAngles(self: pointer): pointer {.importc: "QQuaternion_toEulerAngles".}
proc fcQQuaternion_getEulerAngles(self: pointer, pitch: ptr float32, yaw: ptr float32, roll: ptr float32): void {.importc: "QQuaternion_getEulerAngles".}
proc fcQQuaternion_fromEulerAnglesPitchYawRoll(pitch: float32, yaw: float32, roll: float32): pointer {.importc: "QQuaternion_fromEulerAngles_pitch_yaw_roll".}
proc fcQQuaternion_toAxes(self: pointer): pointer {.importc: "QQuaternion_toAxes".}
proc fcQQuaternion_fromAxesAxes(axes: pointer): pointer {.importc: "QQuaternion_fromAxes_axes".}
proc fcQQuaternion_getAxes(self: pointer, xAxis: pointer, yAxis: pointer, zAxis: pointer): void {.importc: "QQuaternion_getAxes".}
proc fcQQuaternion_fromAxesXAxisYAxisZAxis(xAxis: pointer, yAxis: pointer, zAxis: pointer): pointer {.importc: "QQuaternion_fromAxes_xAxis_yAxis_zAxis".}
proc fcQQuaternion_fromDirection(direction: pointer, up: pointer): pointer {.importc: "QQuaternion_fromDirection".}
proc fcQQuaternion_rotationTo(fromVal: pointer, to: pointer): pointer {.importc: "QQuaternion_rotationTo".}
proc fcQQuaternion_slerp(q1: pointer, q2: pointer, t: float32): pointer {.importc: "QQuaternion_slerp".}
proc fcQQuaternion_nlerp(q1: pointer, q2: pointer, t: float32): pointer {.importc: "QQuaternion_nlerp".}
proc fcQQuaternion_operatorAssign(self: pointer, fromVal: pointer): void {.importc: "QQuaternion_operatorAssign".}
proc fcQQuaternion_new(): ptr cQQuaternion {.importc: "QQuaternion_new".}
proc fcQQuaternion_new2(param1: cint): ptr cQQuaternion {.importc: "QQuaternion_new_Qt_Initialization".}
proc fcQQuaternion_new3(scalar: float32, xpos: float32, ypos: float32, zpos: float32): ptr cQQuaternion {.importc: "QQuaternion_new_float_float_float_float".}
proc fcQQuaternion_new4(scalar: float32, vector: pointer): ptr cQQuaternion {.importc: "QQuaternion_new_float_QVector3D".}
proc fcQQuaternion_new5(vector: pointer): ptr cQQuaternion {.importc: "QQuaternion_new_QVector4D".}
proc fcQQuaternion_new6(fromVal: pointer): ptr cQQuaternion {.importc: "QQuaternion_new_QQuaternion".}
proc fcQQuaternion_delete(self: pointer) {.importc: "QQuaternion_delete".}
proc fcQQuaternionAxis_x(self: pointer): float32 {.importc: "QQuaternion__Axis_x".}
proc fcQQuaternionAxis_setX(self: pointer, x: float32): void {.importc: "QQuaternion__Axis_setX".}
proc fcQQuaternionAxis_y(self: pointer): float32 {.importc: "QQuaternion__Axis_y".}
proc fcQQuaternionAxis_setY(self: pointer, y: float32): void {.importc: "QQuaternion__Axis_setY".}
proc fcQQuaternionAxis_z(self: pointer): float32 {.importc: "QQuaternion__Axis_z".}
proc fcQQuaternionAxis_setZ(self: pointer, z: float32): void {.importc: "QQuaternion__Axis_setZ".}
proc fcQQuaternionAxis_fromVector3D(v: pointer): pointer {.importc: "QQuaternion__Axis_fromVector3D".}
proc fcQQuaternionAxis_toVector3D(self: pointer): pointer {.importc: "QQuaternion__Axis_toVector3D".}
proc fcQQuaternionAxis_delete(self: pointer) {.importc: "QQuaternion__Axis_delete".}
proc fcQQuaternionAxes_x(self: pointer): pointer {.importc: "QQuaternion__Axes_x".}
proc fcQQuaternionAxes_setX(self: pointer, x: pointer): void {.importc: "QQuaternion__Axes_setX".}
proc fcQQuaternionAxes_y(self: pointer): pointer {.importc: "QQuaternion__Axes_y".}
proc fcQQuaternionAxes_setY(self: pointer, y: pointer): void {.importc: "QQuaternion__Axes_setY".}
proc fcQQuaternionAxes_z(self: pointer): pointer {.importc: "QQuaternion__Axes_z".}
proc fcQQuaternionAxes_setZ(self: pointer, z: pointer): void {.importc: "QQuaternion__Axes_setZ".}
proc fcQQuaternionAxes_delete(self: pointer) {.importc: "QQuaternion__Axes_delete".}

proc isNull*(self: gen_qquaternion_types.QQuaternion): bool =
  fcQQuaternion_isNull(self.h)

proc isIdentity*(self: gen_qquaternion_types.QQuaternion): bool =
  fcQQuaternion_isIdentity(self.h)

proc vector*(self: gen_qquaternion_types.QQuaternion): gen_qvectornd_types.QVector3D =
  gen_qvectornd_types.QVector3D(h: fcQQuaternion_vector(self.h))

proc setVector*(self: gen_qquaternion_types.QQuaternion, vector: gen_qvectornd_types.QVector3D): void =
  fcQQuaternion_setVectorVector(self.h, vector.h)

proc setVector*(self: gen_qquaternion_types.QQuaternion, x: float32, y: float32, z: float32): void =
  fcQQuaternion_setVectorXYZ(self.h, x, y, z)

proc x*(self: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_x(self.h)

proc y*(self: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_y(self.h)

proc z*(self: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_z(self.h)

proc scalar*(self: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_scalar(self.h)

proc setX*(self: gen_qquaternion_types.QQuaternion, x: float32): void =
  fcQQuaternion_setX(self.h, x)

proc setY*(self: gen_qquaternion_types.QQuaternion, y: float32): void =
  fcQQuaternion_setY(self.h, y)

proc setZ*(self: gen_qquaternion_types.QQuaternion, z: float32): void =
  fcQQuaternion_setZ(self.h, z)

proc setScalar*(self: gen_qquaternion_types.QQuaternion, scalar: float32): void =
  fcQQuaternion_setScalar(self.h, scalar)

proc dotProduct*(_: type gen_qquaternion_types.QQuaternion, q1: gen_qquaternion_types.QQuaternion, q2: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_dotProduct(q1.h, q2.h)

proc length*(self: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_length(self.h)

proc lengthSquared*(self: gen_qquaternion_types.QQuaternion): float32 =
  fcQQuaternion_lengthSquared(self.h)

proc normalized*(self: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_normalized(self.h))

proc normalize*(self: gen_qquaternion_types.QQuaternion): void =
  fcQQuaternion_normalize(self.h)

proc inverted*(self: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_inverted(self.h))

proc conjugated*(self: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_conjugated(self.h))

proc rotatedVector*(self: gen_qquaternion_types.QQuaternion, vector: gen_qvectornd_types.QVector3D): gen_qvectornd_types.QVector3D =
  gen_qvectornd_types.QVector3D(h: fcQQuaternion_rotatedVector(self.h, vector.h))

proc operatorPlusAssign*(self: gen_qquaternion_types.QQuaternion, quaternion: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_operatorPlusAssign(self.h, quaternion.h))

proc operatorMinusAssign*(self: gen_qquaternion_types.QQuaternion, quaternion: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_operatorMinusAssign(self.h, quaternion.h))

proc operatorMultiplyAssign*(self: gen_qquaternion_types.QQuaternion, factor: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_operatorMultiplyAssignFactor(self.h, factor))

proc operatorMultiplyAssign*(self: gen_qquaternion_types.QQuaternion, quaternion: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_operatorMultiplyAssignQuaternion(self.h, quaternion.h))

proc operatorDivideAssign*(self: gen_qquaternion_types.QQuaternion, divisor: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_operatorDivideAssign(self.h, divisor))

proc toVector4D*(self: gen_qquaternion_types.QQuaternion): gen_qvectornd_types.QVector4D =
  gen_qvectornd_types.QVector4D(h: fcQQuaternion_toVector4D(self.h))

proc ToQVariant*(self: gen_qquaternion_types.QQuaternion): gen_qvariant_types.QVariant =
  gen_qvariant_types.QVariant(h: fcQQuaternion_ToQVariant(self.h))

proc getAxisAndAngle*(self: gen_qquaternion_types.QQuaternion, axis: gen_qvectornd_types.QVector3D, angle: ptr float32): void =
  fcQQuaternion_getAxisAndAngleAxisAngle(self.h, axis.h, angle)

proc fromAxisAndAngle*(_: type gen_qquaternion_types.QQuaternion, axis: gen_qvectornd_types.QVector3D, angle: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_fromAxisAndAngleAxisAngle(axis.h, angle))

proc getAxisAndAngle*(self: gen_qquaternion_types.QQuaternion, x: ptr float32, y: ptr float32, z: ptr float32, angle: ptr float32): void =
  fcQQuaternion_getAxisAndAngleXYZAngle(self.h, x, y, z, angle)

proc fromAxisAndAngle*(_: type gen_qquaternion_types.QQuaternion, x: float32, y: float32, z: float32, angle: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_fromAxisAndAngleXYZAngle(x, y, z, angle))

proc toEulerAngles*(self: gen_qquaternion_types.QQuaternion): gen_qvectornd_types.QVector3D =
  gen_qvectornd_types.QVector3D(h: fcQQuaternion_toEulerAngles(self.h))

proc getEulerAngles*(self: gen_qquaternion_types.QQuaternion, pitch: ptr float32, yaw: ptr float32, roll: ptr float32): void =
  fcQQuaternion_getEulerAngles(self.h, pitch, yaw, roll)

proc fromEulerAngles*(_: type gen_qquaternion_types.QQuaternion, pitch: float32, yaw: float32, roll: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_fromEulerAnglesPitchYawRoll(pitch, yaw, roll))

proc toAxes*(self: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternionAxes =
  gen_qquaternion_types.QQuaternionAxes(h: fcQQuaternion_toAxes(self.h))

proc fromAxes*(_: type gen_qquaternion_types.QQuaternion, axes: gen_qquaternion_types.QQuaternionAxes): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_fromAxesAxes(axes.h))

proc getAxes*(self: gen_qquaternion_types.QQuaternion, xAxis: gen_qvectornd_types.QVector3D, yAxis: gen_qvectornd_types.QVector3D, zAxis: gen_qvectornd_types.QVector3D): void =
  fcQQuaternion_getAxes(self.h, xAxis.h, yAxis.h, zAxis.h)

proc fromAxes*(_: type gen_qquaternion_types.QQuaternion, xAxis: gen_qvectornd_types.QVector3D, yAxis: gen_qvectornd_types.QVector3D, zAxis: gen_qvectornd_types.QVector3D): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_fromAxesXAxisYAxisZAxis(xAxis.h, yAxis.h, zAxis.h))

proc fromDirection*(_: type gen_qquaternion_types.QQuaternion, direction: gen_qvectornd_types.QVector3D, up: gen_qvectornd_types.QVector3D): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_fromDirection(direction.h, up.h))

proc rotationTo*(_: type gen_qquaternion_types.QQuaternion, fromVal: gen_qvectornd_types.QVector3D, to: gen_qvectornd_types.QVector3D): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_rotationTo(fromVal.h, to.h))

proc slerp*(_: type gen_qquaternion_types.QQuaternion, q1: gen_qquaternion_types.QQuaternion, q2: gen_qquaternion_types.QQuaternion, t: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_slerp(q1.h, q2.h, t))

proc nlerp*(_: type gen_qquaternion_types.QQuaternion, q1: gen_qquaternion_types.QQuaternion, q2: gen_qquaternion_types.QQuaternion, t: float32): gen_qquaternion_types.QQuaternion =
  gen_qquaternion_types.QQuaternion(h: fcQQuaternion_nlerp(q1.h, q2.h, t))

proc operatorAssign*(self: gen_qquaternion_types.QQuaternion, fromVal: gen_qquaternion_types.QQuaternion): void =
  fcQQuaternion_operatorAssign(self.h, fromVal.h)

proc create*(T: type gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  let tmp = gen_qquaternion_types.QQuaternion(h: fcQQuaternion_new())
  tmp
proc create*(T: type gen_qquaternion_types.QQuaternion,
    param1: cint): gen_qquaternion_types.QQuaternion =
  let tmp = gen_qquaternion_types.QQuaternion(h: fcQQuaternion_new2(cint(param1)))
  tmp
proc create*(T: type gen_qquaternion_types.QQuaternion,
    scalar: float32, xpos: float32, ypos: float32, zpos: float32): gen_qquaternion_types.QQuaternion =
  let tmp = gen_qquaternion_types.QQuaternion(h: fcQQuaternion_new3(scalar, xpos, ypos, zpos))
  tmp
proc create*(T: type gen_qquaternion_types.QQuaternion,
    scalar: float32, vector: gen_qvectornd_types.QVector3D): gen_qquaternion_types.QQuaternion =
  let tmp = gen_qquaternion_types.QQuaternion(h: fcQQuaternion_new4(scalar, vector.h))
  tmp
proc create*(T: type gen_qquaternion_types.QQuaternion,
    vector: gen_qvectornd_types.QVector4D): gen_qquaternion_types.QQuaternion =
  let tmp = gen_qquaternion_types.QQuaternion(h: fcQQuaternion_new5(vector.h))
  tmp
proc create*(T: type gen_qquaternion_types.QQuaternion,
    fromVal: gen_qquaternion_types.QQuaternion): gen_qquaternion_types.QQuaternion =
  let tmp = gen_qquaternion_types.QQuaternion(h: fcQQuaternion_new6(fromVal.h))
  tmp
proc delete*(self: gen_qquaternion_types.QQuaternion) =
  fcQQuaternion_delete(self.h)
proc x*(self: gen_qquaternion_types.QQuaternionAxis): float32 =
  fcQQuaternionAxis_x(self.h)

proc setX*(self: gen_qquaternion_types.QQuaternionAxis, x: float32): void =
  fcQQuaternionAxis_setX(self.h, x)

proc y*(self: gen_qquaternion_types.QQuaternionAxis): float32 =
  fcQQuaternionAxis_y(self.h)

proc setY*(self: gen_qquaternion_types.QQuaternionAxis, y: float32): void =
  fcQQuaternionAxis_setY(self.h, y)

proc z*(self: gen_qquaternion_types.QQuaternionAxis): float32 =
  fcQQuaternionAxis_z(self.h)

proc setZ*(self: gen_qquaternion_types.QQuaternionAxis, z: float32): void =
  fcQQuaternionAxis_setZ(self.h, z)

proc fromVector3D*(_: type gen_qquaternion_types.QQuaternionAxis, v: gen_qvectornd_types.QVector3D): gen_qquaternion_types.QQuaternionAxis =
  gen_qquaternion_types.QQuaternionAxis(h: fcQQuaternionAxis_fromVector3D(v.h))

proc toVector3D*(self: gen_qquaternion_types.QQuaternionAxis): gen_qvectornd_types.QVector3D =
  gen_qvectornd_types.QVector3D(h: fcQQuaternionAxis_toVector3D(self.h))

proc delete*(self: gen_qquaternion_types.QQuaternionAxis) =
  fcQQuaternionAxis_delete(self.h)
proc x*(self: gen_qquaternion_types.QQuaternionAxes): gen_qquaternion_types.QQuaternionAxis =
  gen_qquaternion_types.QQuaternionAxis(h: fcQQuaternionAxes_x(self.h))

proc setX*(self: gen_qquaternion_types.QQuaternionAxes, x: gen_qquaternion_types.QQuaternionAxis): void =
  fcQQuaternionAxes_setX(self.h, x.h)

proc y*(self: gen_qquaternion_types.QQuaternionAxes): gen_qquaternion_types.QQuaternionAxis =
  gen_qquaternion_types.QQuaternionAxis(h: fcQQuaternionAxes_y(self.h))

proc setY*(self: gen_qquaternion_types.QQuaternionAxes, y: gen_qquaternion_types.QQuaternionAxis): void =
  fcQQuaternionAxes_setY(self.h, y.h)

proc z*(self: gen_qquaternion_types.QQuaternionAxes): gen_qquaternion_types.QQuaternionAxis =
  gen_qquaternion_types.QQuaternionAxis(h: fcQQuaternionAxes_z(self.h))

proc setZ*(self: gen_qquaternion_types.QQuaternionAxes, z: gen_qquaternion_types.QQuaternionAxis): void =
  fcQQuaternionAxes_setZ(self.h, z.h)

proc delete*(self: gen_qquaternion_types.QQuaternionAxes) =
  fcQQuaternionAxes_delete(self.h)
