// Bitmaps, drawing, clipping, locking, blending, and image I/O.
module allegro5::graphics;

import allegro5::color;

typedef Bitmap = void*;

faultdef CREATE_FAILED,
         LOAD_FAILED,
         LOCK_FAILED,
         SAVE_FAILED;

constset LockMode : int
{
    READWRITE  = 0,
    READONLY   = 1,
    WRITEONLY  = 2,
}

constset BlendMode : int
{
    ZERO                = 0,
    ONE                 = 1,
    ALPHA               = 2,
    INVERSE_ALPHA       = 3,
    SRC_COLOR           = 4,
    DEST_COLOR          = 5,
    INVERSE_SRC_COLOR   = 6,
    INVERSE_DEST_COLOR  = 7,
    CONST_COLOR         = 8,
    INVERSE_CONST_COLOR = 9,
}

constset BlendOp : int
{
    ADD            = 0,
    SRC_MINUS_DEST = 1,
    DEST_MINUS_SRC = 2,
}

constset RenderState : int
{
    ALPHA_TEST       = 0x0010,
    WRITE_MASK       = 0x0011,
    DEPTH_TEST       = 0x0012,
    DEPTH_FUNCTION   = 0x0013,
    ALPHA_FUNCTION   = 0x0014,
    ALPHA_TEST_VALUE = 0x0015,
}

struct LockedRegion
{
    void* data;
    int format;
    int pitch;
    int pixel_size;
}

// Creation / destruction / properties
extern fn void al_set_new_bitmap_format(int format) @cname("al_set_new_bitmap_format");
extern fn void al_set_new_bitmap_flags(int flags) @cname("al_set_new_bitmap_flags");
extern fn int al_get_new_bitmap_format() @cname("al_get_new_bitmap_format");
extern fn int al_get_new_bitmap_flags() @cname("al_get_new_bitmap_flags");
extern fn void al_add_new_bitmap_flag(int flag) @cname("al_add_new_bitmap_flag");

extern fn Bitmap al_create_bitmap(int w, int h) @cname("al_create_bitmap");
extern fn void al_destroy_bitmap(Bitmap bitmap) @cname("al_destroy_bitmap");
extern fn int al_get_bitmap_width(Bitmap bitmap) @cname("al_get_bitmap_width");
extern fn int al_get_bitmap_height(Bitmap bitmap) @cname("al_get_bitmap_height");
extern fn int al_get_bitmap_format(Bitmap bitmap) @cname("al_get_bitmap_format");
extern fn int al_get_bitmap_flags(Bitmap bitmap) @cname("al_get_bitmap_flags");

extern fn Bitmap al_create_sub_bitmap(Bitmap parent, int x, int y, int w, int h) @cname("al_create_sub_bitmap");
extern fn bool al_is_sub_bitmap(Bitmap bitmap) @cname("al_is_sub_bitmap");
extern fn Bitmap al_get_parent_bitmap(Bitmap bitmap) @cname("al_get_parent_bitmap");
extern fn int al_get_bitmap_x(Bitmap bitmap) @cname("al_get_bitmap_x");
extern fn int al_get_bitmap_y(Bitmap bitmap) @cname("al_get_bitmap_y");
extern fn void al_reparent_bitmap(Bitmap bitmap, Bitmap parent, int x, int y, int w, int h) @cname("al_reparent_bitmap");
extern fn Bitmap al_clone_bitmap(Bitmap bitmap) @cname("al_clone_bitmap");
extern fn void al_convert_bitmap(Bitmap bitmap) @cname("al_convert_bitmap");
extern fn void al_convert_memory_bitmaps() @cname("al_convert_memory_bitmaps");
extern fn void al_convert_mask_to_alpha(Bitmap bitmap, Color mask_color) @cname("al_convert_mask_to_alpha");

// Target & clearing
extern fn void al_set_target_bitmap(Bitmap bitmap) @cname("al_set_target_bitmap");
extern fn Bitmap al_get_target_bitmap() @cname("al_get_target_bitmap");
extern fn void al_clear_to_color(Color color) @cname("al_clear_to_color");
extern fn void al_clear_depth_buffer(float z) @cname("al_clear_depth_buffer");
extern fn void al_draw_pixel(float x, float y, Color color) @cname("al_draw_pixel");
extern fn void al_put_pixel(int x, int y, Color color) @cname("al_put_pixel");
extern fn void al_put_blended_pixel(int x, int y, Color color) @cname("al_put_blended_pixel");
extern fn Color al_get_pixel(Bitmap bitmap, int x, int y) @cname("al_get_pixel");

// Drawing
extern fn void al_draw_bitmap(Bitmap bitmap, float dx, float dy, int flags) @cname("al_draw_bitmap");
extern fn void al_draw_bitmap_region(Bitmap bitmap, float sx, float sy, float sw, float sh, float dx, float dy, int flags) @cname("al_draw_bitmap_region");
extern fn void al_draw_scaled_bitmap(Bitmap bitmap, float sx, float sy, float sw, float sh, float dx, float dy, float dw, float dh, int flags) @cname("al_draw_scaled_bitmap");
extern fn void al_draw_rotated_bitmap(Bitmap bitmap, float cx, float cy, float dx, float dy, float angle, int flags) @cname("al_draw_rotated_bitmap");
extern fn void al_draw_scaled_rotated_bitmap(Bitmap bitmap, float cx, float cy, float dx, float dy, float xscale, float yscale, float angle, int flags) @cname("al_draw_scaled_rotated_bitmap");
extern fn void al_draw_tinted_bitmap(Bitmap bitmap, Color tint, float dx, float dy, int flags) @cname("al_draw_tinted_bitmap");
extern fn void al_draw_tinted_bitmap_region(Bitmap bitmap, Color tint, float sx, float sy, float sw, float sh, float dx, float dy, int flags) @cname("al_draw_tinted_bitmap_region");
extern fn void al_draw_tinted_scaled_bitmap(Bitmap bitmap, Color tint, float sx, float sy, float sw, float sh, float dx, float dy, float dw, float dh, int flags) @cname("al_draw_tinted_scaled_bitmap");
extern fn void al_draw_tinted_rotated_bitmap(Bitmap bitmap, Color tint, float cx, float cy, float dx, float dy, float angle, int flags) @cname("al_draw_tinted_rotated_bitmap");
extern fn void al_draw_tinted_scaled_rotated_bitmap(Bitmap bitmap, Color tint, float cx, float cy, float dx, float dy, float xscale, float yscale, float angle, int flags) @cname("al_draw_tinted_scaled_rotated_bitmap");
extern fn void al_draw_tinted_scaled_rotated_bitmap_region(Bitmap bitmap, float sx, float sy, float sw, float sh, Color tint, float cx, float cy, float dx, float dy, float xscale, float yscale, float angle, int flags) @cname("al_draw_tinted_scaled_rotated_bitmap_region");

// Clipping
extern fn void al_set_clipping_rectangle(int x, int y, int width, int height) @cname("al_set_clipping_rectangle");
extern fn void al_reset_clipping_rectangle() @cname("al_reset_clipping_rectangle");
extern fn void al_get_clipping_rectangle(int* x, int* y, int* w, int* h) @cname("al_get_clipping_rectangle");

// Locking
extern fn LockedRegion* al_lock_bitmap(Bitmap bitmap, int format, int flags) @cname("al_lock_bitmap");
extern fn LockedRegion* al_lock_bitmap_region(Bitmap bitmap, int x, int y, int width, int height, int format, int flags) @cname("al_lock_bitmap_region");
extern fn void al_unlock_bitmap(Bitmap bitmap) @cname("al_unlock_bitmap");
extern fn bool al_is_bitmap_locked(Bitmap bitmap) @cname("al_is_bitmap_locked");

// Blending & render state
extern fn void al_set_blender(int op, int source, int dest) @cname("al_set_blender");
extern fn void al_set_blend_color(Color color) @cname("al_set_blend_color");
extern fn void al_get_blender(int* op, int* source, int* dest) @cname("al_get_blender");
extern fn Color al_get_blend_color() @cname("al_get_blend_color");
extern fn void al_set_separate_blender(int op, int source, int dest, int alpha_op, int alpha_source, int alpha_dest) @cname("al_set_separate_blender");
extern fn void al_get_separate_blender(int* op, int* source, int* dest, int* alpha_op, int* alpha_src, int* alpha_dest) @cname("al_get_separate_blender");
extern fn void al_set_render_state(int state, int value) @cname("al_set_render_state");

// Bitmap I/O
extern fn Bitmap al_load_bitmap(ZString filename) @cname("al_load_bitmap");
extern fn Bitmap al_load_bitmap_flags(ZString filename, int flags) @cname("al_load_bitmap_flags");
extern fn bool al_save_bitmap(ZString filename, Bitmap bitmap) @cname("al_save_bitmap");

// Idiomatic API
fn void set_new_bitmap_format(PixelFormat fmt) => al_set_new_bitmap_format((int)fmt);
fn void set_new_bitmap_flags(int flags) => al_set_new_bitmap_flags(flags);
fn PixelFormat get_new_bitmap_format() => (PixelFormat)al_get_new_bitmap_format();
fn int get_new_bitmap_flags() => al_get_new_bitmap_flags();
fn void add_new_bitmap_flag(int flag) => al_add_new_bitmap_flag(flag);

fn Bitmap? create_bitmap(int w, int h)
{
    Bitmap b = al_create_bitmap(w, h);
    if ((void*)b == null) return CREATE_FAILED~;
    return b;
}

fn Bitmap? load_bitmap(ZString filename)
{
    Bitmap b = al_load_bitmap(filename);
    if ((void*)b == null) return LOAD_FAILED~;
    return b;
}

fn Bitmap? load_bitmap_flags(ZString filename, int flags)
{
    Bitmap b = al_load_bitmap_flags(filename, flags);
    if ((void*)b == null) return LOAD_FAILED~;
    return b;
}

fn void clear_to_color(Color color) => al_clear_to_color(color);
fn void clear_depth_buffer(float z) => al_clear_depth_buffer(z);
fn void draw_pixel(float x, float y, Color color) => al_draw_pixel(x, y, color);
fn void put_pixel(int x, int y, Color color) => al_put_pixel(x, y, color);
fn void put_blended_pixel(int x, int y, Color color) => al_put_blended_pixel(x, y, color);
fn Bitmap target_bitmap() => al_get_target_bitmap();
fn void set_clipping_rectangle(int x, int y, int w, int h) => al_set_clipping_rectangle(x, y, w, h);
fn void reset_clipping_rectangle() => al_reset_clipping_rectangle();
fn void get_clipping_rectangle(int* x, int* y, int* w, int* h) => al_get_clipping_rectangle(x, y, w, h);
fn void set_blender(BlendOp op, BlendMode src, BlendMode dst) => al_set_blender((int)op, (int)src, (int)dst);
fn void set_blend_color(Color color) => al_set_blend_color(color);
fn Color get_blend_color() => al_get_blend_color();
fn void set_render_state(RenderState state, int value) => al_set_render_state((int)state, value);
fn void convert_memory_bitmaps() => al_convert_memory_bitmaps();

fn void Bitmap.destroy(self) => al_destroy_bitmap(self);
fn int Bitmap.width(self) => al_get_bitmap_width(self);
fn int Bitmap.height(self) => al_get_bitmap_height(self);
fn PixelFormat Bitmap.format(self) => (PixelFormat)al_get_bitmap_format(self);
fn int Bitmap.flags(self) => al_get_bitmap_flags(self);
fn void Bitmap.set_as_target(self) => al_set_target_bitmap(self);
fn Color Bitmap.get_pixel(self, int x, int y) => al_get_pixel(self, x, y);
fn void Bitmap.convert_mask_to_alpha(self, Color mask) => al_convert_mask_to_alpha(self, mask);
fn Bitmap Bitmap.create_sub(self, int x, int y, int w, int h) => al_create_sub_bitmap(self, x, y, w, h);
fn bool Bitmap.is_sub(self) => al_is_sub_bitmap(self);
fn Bitmap Bitmap.parent(self) => al_get_parent_bitmap(self);
fn int Bitmap.x(self) => al_get_bitmap_x(self);
fn int Bitmap.y(self) => al_get_bitmap_y(self);
fn void Bitmap.reparent(self, Bitmap parent, int x, int y, int w, int h) => al_reparent_bitmap(self, parent, x, y, w, h);
fn Bitmap Bitmap.clone(self) => al_clone_bitmap(self);
fn void Bitmap.convert(self) => al_convert_bitmap(self);
fn bool Bitmap.is_locked(self) => al_is_bitmap_locked(self);
fn void Bitmap.unlock(self) => al_unlock_bitmap(self);
fn LockedRegion*? Bitmap.lock(self, PixelFormat fmt, LockMode mode)
{
    LockedRegion* r = al_lock_bitmap(self, (int)fmt, (int)mode);
    if (r == null) return LOCK_FAILED~;
    return r;
}
fn LockedRegion*? Bitmap.lock_region(self, int x, int y, int w, int h, PixelFormat fmt, LockMode mode)
{
    LockedRegion* r = al_lock_bitmap_region(self, x, y, w, h, (int)fmt, (int)mode);
    if (r == null) return LOCK_FAILED~;
    return r;
}
fn void? Bitmap.save(self, ZString filename)
{
    if (!al_save_bitmap(filename, self)) return SAVE_FAILED~;
}

fn void Bitmap.draw(self, float dx, float dy, int flags = 0) => al_draw_bitmap(self, dx, dy, flags);
fn void Bitmap.draw_region(self, float sx, float sy, float sw, float sh, float dx, float dy, int flags = 0) => al_draw_bitmap_region(self, sx, sy, sw, sh, dx, dy, flags);
fn void Bitmap.draw_scaled(self, float sx, float sy, float sw, float sh, float dx, float dy, float dw, float dh, int flags = 0) => al_draw_scaled_bitmap(self, sx, sy, sw, sh, dx, dy, dw, dh, flags);
fn void Bitmap.draw_rotated(self, float cx, float cy, float dx, float dy, float angle, int flags = 0) => al_draw_rotated_bitmap(self, cx, cy, dx, dy, angle, flags);
fn void Bitmap.draw_scaled_rotated(self, float cx, float cy, float dx, float dy, float xs, float ys, float angle, int flags = 0) => al_draw_scaled_rotated_bitmap(self, cx, cy, dx, dy, xs, ys, angle, flags);
fn void Bitmap.draw_tinted(self, Color tint, float dx, float dy, int flags = 0) => al_draw_tinted_bitmap(self, tint, dx, dy, flags);
fn void Bitmap.draw_tinted_region(self, Color tint, float sx, float sy, float sw, float sh, float dx, float dy, int flags = 0) => al_draw_tinted_bitmap_region(self, tint, sx, sy, sw, sh, dx, dy, flags);
fn void Bitmap.draw_tinted_scaled(self, Color tint, float sx, float sy, float sw, float sh, float dx, float dy, float dw, float dh, int flags = 0) => al_draw_tinted_scaled_bitmap(self, tint, sx, sy, sw, sh, dx, dy, dw, dh, flags);
fn void Bitmap.draw_tinted_rotated(self, Color tint, float cx, float cy, float dx, float dy, float angle, int flags = 0) => al_draw_tinted_rotated_bitmap(self, tint, cx, cy, dx, dy, angle, flags);
fn void Bitmap.draw_tinted_scaled_rotated(self, Color tint, float cx, float cy, float dx, float dy, float xs, float ys, float angle, int flags = 0) => al_draw_tinted_scaled_rotated_bitmap(self, tint, cx, cy, dx, dy, xs, ys, angle, flags);

module allegro5::graphics::bitmap_flags;

const int MEMORY_BITMAP       = 0x0001;
const int NO_PRESERVE_TEXTURE = 0x0008;
const int MIN_LINEAR          = 0x0040;
const int MAG_LINEAR          = 0x0080;
const int MIPMAP              = 0x0100;
const int VIDEO_BITMAP        = 0x0400;
const int CONVERT_BITMAP      = 0x1000;

module allegro5::graphics::draw_flags;

const int FLIP_NONE       = 0x00000;
const int FLIP_HORIZONTAL = 0x00001;
const int FLIP_VERTICAL   = 0x00002;

module allegro5::graphics::loader_flags;

const int KEEP_BITMAP_FORMAT     = 0x0002;
const int NO_PREMULTIPLIED_ALPHA = 0x0200;
const int KEEP_INDEX             = 0x0800;
