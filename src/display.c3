// Display/window creation, flags, options, display modes, and clipboard.
module allegro5::display;

import allegro5::color;
import allegro5::events;
import allegro5::graphics;
import allegro5::memory;

typedef Display = void*;

faultdef CREATE_FAILED,
         NO_MODE,
         CLIPBOARD_EMPTY;

const usz NEW_WINDOW_TITLE_MAX_SIZE = 255;

constset DisplayOption : int
{
    RED_SIZE                = 0,
    GREEN_SIZE              = 1,
    BLUE_SIZE               = 2,
    ALPHA_SIZE              = 3,
    RED_SHIFT               = 4,
    GREEN_SHIFT             = 5,
    BLUE_SHIFT              = 6,
    ALPHA_SHIFT             = 7,
    ACC_RED_SIZE            = 8,
    ACC_GREEN_SIZE          = 9,
    ACC_BLUE_SIZE           = 10,
    ACC_ALPHA_SIZE          = 11,
    STEREO                  = 12,
    AUX_BUFFERS             = 13,
    COLOR_SIZE              = 14,
    DEPTH_SIZE              = 15,
    STENCIL_SIZE            = 16,
    SAMPLE_BUFFERS          = 17,
    SAMPLES                 = 18,
    RENDER_METHOD           = 19,
    FLOAT_COLOR             = 20,
    FLOAT_DEPTH             = 21,
    SINGLE_BUFFER           = 22,
    SWAP_METHOD             = 23,
    COMPATIBLE_DISPLAY      = 24,
    UPDATE_DISPLAY_REGION   = 25,
    VSYNC                   = 26,
    MAX_BITMAP_SIZE         = 27,
    SUPPORT_NPOT_BITMAP     = 28,
    CAN_DRAW_INTO_BITMAP    = 29,
    SUPPORT_SEPARATE_ALPHA  = 30,
    AUTO_CONVERT_BITMAPS    = 31,
    SUPPORTED_ORIENTATIONS  = 32,
    OPENGL_MAJOR_VERSION    = 33,
    OPENGL_MINOR_VERSION    = 34,
    DEFAULT_SHADER_PLATFORM = 35,
}

constset OptionImportance : int
{
    DONTCARE = 0,
    REQUIRE  = 1,
    SUGGEST  = 2,
}

constset DisplayOrientation : int
{
    UNKNOWN   = 0,
    DEG_0     = 1,
    DEG_90    = 2,
    DEG_180   = 4,
    DEG_270   = 8,
    PORTRAIT  = 5,
    LANDSCAPE = 10,
    ALL       = 15,
    FACE_UP   = 16,
    FACE_DOWN = 32,
}

struct DisplayMode
{
    int width;
    int height;
    int format;
    int refresh_rate;
}

extern fn void al_set_new_display_refresh_rate(int refresh_rate) @cname("al_set_new_display_refresh_rate");
extern fn void al_set_new_display_flags(int flags) @cname("al_set_new_display_flags");
extern fn int al_get_new_display_refresh_rate() @cname("al_get_new_display_refresh_rate");
extern fn int al_get_new_display_flags() @cname("al_get_new_display_flags");
extern fn void al_set_new_window_title(ZString title) @cname("al_set_new_window_title");
extern fn ZString al_get_new_window_title() @cname("al_get_new_window_title");

extern fn int al_get_num_display_modes() @cname("al_get_num_display_modes");
extern fn DisplayMode* al_get_display_mode(int index, DisplayMode* mode) @cname("al_get_display_mode");

extern fn Display al_create_display(int w, int h) @cname("al_create_display");
extern fn void al_destroy_display(Display display) @cname("al_destroy_display");
extern fn Display al_get_current_display() @cname("al_get_current_display");

extern fn int al_get_display_width(Display display) @cname("al_get_display_width");
extern fn int al_get_display_height(Display display) @cname("al_get_display_height");
extern fn int al_get_display_format(Display display) @cname("al_get_display_format");
extern fn int al_get_display_refresh_rate(Display display) @cname("al_get_display_refresh_rate");
extern fn int al_get_display_flags(Display display) @cname("al_get_display_flags");
extern fn int al_get_display_orientation(Display display) @cname("al_get_display_orientation");
extern fn bool al_set_display_flag(Display display, int flag, bool onoff) @cname("al_set_display_flag");

extern fn void al_set_target_bitmap(Bitmap bitmap) @cname("al_set_target_bitmap");
extern fn void al_set_target_backbuffer(Display display) @cname("al_set_target_backbuffer");
extern fn Bitmap al_get_backbuffer(Display display) @cname("al_get_backbuffer");
extern fn Bitmap al_get_target_bitmap() @cname("al_get_target_bitmap");

extern fn bool al_acknowledge_resize(Display display) @cname("al_acknowledge_resize");
extern fn bool al_resize_display(Display display, int width, int height) @cname("al_resize_display");
extern fn void al_flip_display() @cname("al_flip_display");
extern fn void al_update_display_region(int x, int y, int width, int height) @cname("al_update_display_region");
extern fn bool al_is_compatible_bitmap(Bitmap bitmap) @cname("al_is_compatible_bitmap");
extern fn bool al_wait_for_vsync() @cname("al_wait_for_vsync");

extern fn EventSource al_get_display_event_source(Display display) @cname("al_get_display_event_source");

extern fn void al_set_display_icon(Display display, Bitmap icon) @cname("al_set_display_icon");
extern fn void al_set_display_icons(Display display, int num_icons, Bitmap* icons) @cname("al_set_display_icons");

extern fn int al_get_new_display_adapter() @cname("al_get_new_display_adapter");
extern fn void al_set_new_display_adapter(int adapter) @cname("al_set_new_display_adapter");
extern fn int al_get_display_adapter(Display display) @cname("al_get_display_adapter");
extern fn void al_set_new_window_position(int x, int y) @cname("al_set_new_window_position");
extern fn void al_get_new_window_position(int* x, int* y) @cname("al_get_new_window_position");
extern fn void al_set_window_position(Display display, int x, int y) @cname("al_set_window_position");
extern fn void al_get_window_position(Display display, int* x, int* y) @cname("al_get_window_position");
extern fn bool al_set_window_constraints(Display display, int min_w, int min_h, int max_w, int max_h) @cname("al_set_window_constraints");
extern fn bool al_get_window_constraints(Display display, int* min_w, int* min_h, int* max_w, int* max_h) @cname("al_get_window_constraints");
extern fn void al_apply_window_constraints(Display display, bool onoff) @cname("al_apply_window_constraints");
extern fn void al_set_window_title(Display display, ZString title) @cname("al_set_window_title");

extern fn void al_set_new_display_option(int option, int value, int importance) @cname("al_set_new_display_option");
extern fn int al_get_new_display_option(int option, int* importance) @cname("al_get_new_display_option");
extern fn void al_reset_new_display_options() @cname("al_reset_new_display_options");
extern fn void al_set_display_option(Display display, int option, int value) @cname("al_set_display_option");
extern fn int al_get_display_option(Display display, int option) @cname("al_get_display_option");

extern fn void al_hold_bitmap_drawing(bool hold) @cname("al_hold_bitmap_drawing");
extern fn bool al_is_bitmap_drawing_held() @cname("al_is_bitmap_drawing_held");

extern fn void al_acknowledge_drawing_halt(Display display) @cname("al_acknowledge_drawing_halt");
extern fn void al_acknowledge_drawing_resume(Display display) @cname("al_acknowledge_drawing_resume");

// Clipboard
extern fn ZString al_get_clipboard_text(Display display) @cname("al_get_clipboard_text");
extern fn bool al_set_clipboard_text(Display display, ZString text) @cname("al_set_clipboard_text");
extern fn bool al_clipboard_has_text(Display display) @cname("al_clipboard_has_text");

// Idiomatic API
fn void set_new_refresh_rate(int rate) => al_set_new_display_refresh_rate(rate);
fn void set_new_flags(int f) => al_set_new_display_flags(f);
fn int get_new_refresh_rate() => al_get_new_display_refresh_rate();
fn int get_new_flags() => al_get_new_display_flags();
fn void set_new_window_title(ZString title) => al_set_new_window_title(title);
fn ZString get_new_window_title() => al_get_new_window_title();
fn void set_new_adapter(int adapter) => al_set_new_display_adapter(adapter);
fn int get_new_adapter() => al_get_new_display_adapter();
fn void set_new_window_position(int x, int y) => al_set_new_window_position(x, y);
fn void get_new_window_position(int* x, int* y) => al_get_new_window_position(x, y);
fn void set_new_option(DisplayOption opt, int value, OptionImportance imp) => al_set_new_display_option((int)opt, value, (int)imp);
fn int get_new_option(DisplayOption opt, int* importance = null) => al_get_new_display_option((int)opt, importance);
fn void reset_new_options() => al_reset_new_display_options();

fn int num_modes() => al_get_num_display_modes();
fn DisplayMode? mode_at(int index)
{
    DisplayMode m;
    if (al_get_display_mode(index, &m) == null) return NO_MODE~;
    return m;
}

fn Display? create(int width, int height)
{
    Display d = al_create_display(width, height);
    if ((void*)d == null) return CREATE_FAILED~;
    return d;
}

fn Display current() => al_get_current_display();
fn void flip() => al_flip_display();
fn bool wait_for_vsync() => al_wait_for_vsync();
fn void update_region(int x, int y, int width, int height) => al_update_display_region(x, y, width, height);
fn void hold_bitmap_drawing(bool hold) => al_hold_bitmap_drawing(hold);
fn bool is_bitmap_drawing_held() => al_is_bitmap_drawing_held();

fn void Display.destroy(self) => al_destroy_display(self);
fn int Display.width(self) => al_get_display_width(self);
fn int Display.height(self) => al_get_display_height(self);
fn int Display.format(self) => al_get_display_format(self);
fn int Display.refresh_rate(self) => al_get_display_refresh_rate(self);
fn int Display.flags(self) => al_get_display_flags(self);
fn DisplayOrientation Display.orientation(self) => (DisplayOrientation)al_get_display_orientation(self);
fn bool Display.set_flag(self, int flag, bool onoff) => al_set_display_flag(self, flag, onoff);
fn Bitmap Display.backbuffer(self) => al_get_backbuffer(self);
fn void Display.set_target_backbuffer(self) => al_set_target_backbuffer(self);
fn bool Display.acknowledge_resize(self) => al_acknowledge_resize(self);
fn bool Display.resize(self, int width, int height) => al_resize_display(self, width, height);
fn EventSource Display.event_source(self) => al_get_display_event_source(self);
fn void Display.set_icon(self, Bitmap icon) => al_set_display_icon(self, icon);
fn void Display.set_icons(self, Bitmap[] icons) => al_set_display_icons(self, (int)icons.len, icons.ptr);
fn int Display.adapter(self) => al_get_display_adapter(self);
fn void Display.set_window_position(self, int x, int y) => al_set_window_position(self, x, y);
fn void Display.get_window_position(self, int* x, int* y) => al_get_window_position(self, x, y);
fn bool Display.set_window_constraints(self, int min_w, int min_h, int max_w, int max_h) => al_set_window_constraints(self, min_w, min_h, max_w, max_h);
fn bool Display.get_window_constraints(self, int* min_w, int* min_h, int* max_w, int* max_h) => al_get_window_constraints(self, min_w, min_h, max_w, max_h);
fn void Display.apply_window_constraints(self, bool onoff) => al_apply_window_constraints(self, onoff);
fn void Display.set_window_title(self, ZString title) => al_set_window_title(self, title);
fn void Display.set_option(self, DisplayOption opt, int value) => al_set_display_option(self, (int)opt, value);
fn int Display.get_option(self, DisplayOption opt) => al_get_display_option(self, (int)opt);
fn void Display.acknowledge_drawing_halt(self) => al_acknowledge_drawing_halt(self);
fn void Display.acknowledge_drawing_resume(self) => al_acknowledge_drawing_resume(self);
fn bool Display.clipboard_has_text(self) => al_clipboard_has_text(self);
fn bool Display.set_clipboard_text(self, ZString text) => al_set_clipboard_text(self, text);
fn String? Display.clipboard_text(self, Allocator allocator)
{
    ZString raw = al_get_clipboard_text(self);
    if (raw == null) return CLIPBOARD_EMPTY~;
    defer memory::free((void*)raw);
    return raw.str_view().copy(allocator);
}

module allegro5::display::flags;

const int WINDOWED                  = 1 << 0;
const int FULLSCREEN                = 1 << 1;
const int OPENGL                    = 1 << 2;
const int DIRECT3D_INTERNAL         = 1 << 3;
const int RESIZABLE                 = 1 << 4;
const int FRAMELESS                 = 1 << 5;
const int NOFRAME                   = FRAMELESS;
const int GENERATE_EXPOSE_EVENTS    = 1 << 6;
const int OPENGL_3_0                = 1 << 7;
const int OPENGL_FORWARD_COMPATIBLE = 1 << 8;
const int FULLSCREEN_WINDOW         = 1 << 9;
const int MINIMIZED                 = 1 << 10;
const int PROGRAMMABLE_PIPELINE     = 1 << 11;
const int GTK_TOPLEVEL_INTERNAL     = 1 << 12;
const int MAXIMIZED                 = 1 << 13;
const int OPENGL_ES_PROFILE         = 1 << 14;
