// 4x4 affine and projective transformation matrices.
module allegro5::transform;

struct Transform
{
    float[4][4] m;
}

extern fn void al_use_transform(Transform* trans) @cname("al_use_transform");
extern fn void al_use_projection_transform(Transform* trans) @cname("al_use_projection_transform");
extern fn void al_copy_transform(Transform* dest, Transform* src) @cname("al_copy_transform");
extern fn void al_identity_transform(Transform* trans) @cname("al_identity_transform");
extern fn void al_build_transform(Transform* trans, float x, float y, float sx, float sy, float theta) @cname("al_build_transform");
extern fn void al_build_camera_transform(Transform* trans,
    float position_x, float position_y, float position_z,
    float look_x, float look_y, float look_z,
    float up_x, float up_y, float up_z) @cname("al_build_camera_transform");
extern fn void al_translate_transform(Transform* trans, float x, float y) @cname("al_translate_transform");
extern fn void al_translate_transform_3d(Transform* trans, float x, float y, float z) @cname("al_translate_transform_3d");
extern fn void al_rotate_transform(Transform* trans, float theta) @cname("al_rotate_transform");
extern fn void al_rotate_transform_3d(Transform* trans, float x, float y, float z, float angle) @cname("al_rotate_transform_3d");
extern fn void al_scale_transform(Transform* trans, float sx, float sy) @cname("al_scale_transform");
extern fn void al_scale_transform_3d(Transform* trans, float sx, float sy, float scale_z) @cname("al_scale_transform_3d");
extern fn void al_transform_coordinates(Transform* trans, float* x, float* y) @cname("al_transform_coordinates");
extern fn void al_transform_coordinates_3d(Transform* trans, float* x, float* y, float* z) @cname("al_transform_coordinates_3d");
extern fn void al_transform_coordinates_4d(Transform* trans, float* x, float* y, float* z, float* w) @cname("al_transform_coordinates_4d");
extern fn void al_transform_coordinates_3d_projective(Transform* trans, float* x, float* y, float* z) @cname("al_transform_coordinates_3d_projective");
extern fn void al_compose_transform(Transform* trans, Transform* other) @cname("al_compose_transform");
extern fn Transform* al_get_current_transform() @cname("al_get_current_transform");
extern fn Transform* al_get_current_inverse_transform() @cname("al_get_current_inverse_transform");
extern fn Transform* al_get_current_projection_transform() @cname("al_get_current_projection_transform");
extern fn void al_invert_transform(Transform* trans) @cname("al_invert_transform");
extern fn void al_transpose_transform(Transform* trans) @cname("al_transpose_transform");
extern fn int al_check_inverse(Transform* trans, float tol) @cname("al_check_inverse");
extern fn void al_orthographic_transform(Transform* trans, float left, float top, float n, float right, float bottom, float f) @cname("al_orthographic_transform");
extern fn void al_perspective_transform(Transform* trans, float left, float top, float n, float right, float bottom, float f) @cname("al_perspective_transform");
extern fn void al_horizontal_shear_transform(Transform* trans, float theta) @cname("al_horizontal_shear_transform");
extern fn void al_vertical_shear_transform(Transform* trans, float theta) @cname("al_vertical_shear_transform");

fn Transform identity()
{
    Transform t;
    al_identity_transform(&t);
    return t;
}

fn Transform build(float x, float y, float sx, float sy, float theta)
{
    Transform t;
    al_build_transform(&t, x, y, sx, sy, theta);
    return t;
}

fn Transform* current() => al_get_current_transform();
fn Transform* current_inverse() => al_get_current_inverse_transform();
fn Transform* current_projection() => al_get_current_projection_transform();

fn void Transform.use(Transform* self) => al_use_transform(self);
fn void Transform.use_projection(Transform* self) => al_use_projection_transform(self);
fn void Transform.set_identity(Transform* self) => al_identity_transform(self);
fn void Transform.copy_from(Transform* self, Transform* src) => al_copy_transform(self, src);
fn void Transform.translate(Transform* self, float x, float y) => al_translate_transform(self, x, y);
fn void Transform.translate_3d(Transform* self, float x, float y, float z) => al_translate_transform_3d(self, x, y, z);
fn void Transform.rotate(Transform* self, float theta) => al_rotate_transform(self, theta);
fn void Transform.rotate_3d(Transform* self, float x, float y, float z, float angle) => al_rotate_transform_3d(self, x, y, z, angle);
fn void Transform.scale(Transform* self, float sx, float sy) => al_scale_transform(self, sx, sy);
fn void Transform.scale_3d(Transform* self, float sx, float sy, float scale_z) => al_scale_transform_3d(self, sx, sy, scale_z);
fn void Transform.compose(Transform* self, Transform* other) => al_compose_transform(self, other);
fn void Transform.invert(Transform* self) => al_invert_transform(self);
fn void Transform.transpose(Transform* self) => al_transpose_transform(self);
fn bool Transform.check_inverse(Transform* self, float tol) => al_check_inverse(self, tol) != 0;
fn void Transform.orthographic(Transform* self, float left, float top, float n, float right, float bottom, float f) => al_orthographic_transform(self, left, top, n, right, bottom, f);
fn void Transform.perspective(Transform* self, float left, float top, float n, float right, float bottom, float f) => al_perspective_transform(self, left, top, n, right, bottom, f);
fn void Transform.horizontal_shear(Transform* self, float theta) => al_horizontal_shear_transform(self, theta);
fn void Transform.vertical_shear(Transform* self, float theta) => al_vertical_shear_transform(self, theta);
fn void Transform.camera(Transform* self, float px, float py, float pz, float lx, float ly, float lz, float ux, float uy, float uz) => al_build_camera_transform(self, px, py, pz, lx, ly, lz, ux, uy, uz);
fn void Transform.transform_point(Transform* self, float* x, float* y) => al_transform_coordinates(self, x, y);
fn void Transform.transform_point_3d(Transform* self, float* x, float* y, float* z) => al_transform_coordinates_3d(self, x, y, z);
fn void Transform.transform_point_4d(Transform* self, float* x, float* y, float* z, float* w) => al_transform_coordinates_4d(self, x, y, z, w);
fn void Transform.transform_point_3d_projective(Transform* self, float* x, float* y, float* z) => al_transform_coordinates_3d_projective(self, x, y, z);
