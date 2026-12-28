// Mouse driver, cursor management, wheel precision, and mouse state snapshots.
module allegro5::mouse;

import allegro5::display;
import allegro5::events;
import allegro5::graphics;

typedef MouseCursor = void*;

faultdef INSTALL_FAILED,
         CREATE_CURSOR_FAILED;

const usz MAX_EXTRA_AXES = 4;

constset MouseButton : int
{
    LEFT   = 1,
    RIGHT  = 2,
    MIDDLE = 3,
}

constset SystemMouseCursor : int
{
    NONE        = 0,
    DEFAULT     = 1,
    ARROW       = 2,
    BUSY        = 3,
    QUESTION    = 4,
    EDIT        = 5,
    MOVE        = 6,
    RESIZE_N    = 7,
    RESIZE_W    = 8,
    RESIZE_S    = 9,
    RESIZE_E    = 10,
    RESIZE_NW   = 11,
    RESIZE_SW   = 12,
    RESIZE_SE   = 13,
    RESIZE_NE   = 14,
    PROGRESS    = 15,
    PRECISION   = 16,
    LINK        = 17,
    ALT_SELECT  = 18,
    UNAVAILABLE = 19,
}

struct MouseState
{
    int x;
    int y;
    int z;
    int w;
    int[MAX_EXTRA_AXES] more_axes;
    int buttons;
    float pressure;
    void* display;
}

extern fn bool al_is_mouse_installed() @cname("al_is_mouse_installed");
extern fn bool al_install_mouse() @cname("al_install_mouse");
extern fn void al_uninstall_mouse() @cname("al_uninstall_mouse");
extern fn uint al_get_mouse_num_buttons() @cname("al_get_mouse_num_buttons");
extern fn uint al_get_mouse_num_axes() @cname("al_get_mouse_num_axes");
extern fn bool al_set_mouse_xy(Display display, int x, int y) @cname("al_set_mouse_xy");
extern fn bool al_set_mouse_z(int z) @cname("al_set_mouse_z");
extern fn bool al_set_mouse_w(int w) @cname("al_set_mouse_w");
extern fn bool al_set_mouse_axis(int axis, int value) @cname("al_set_mouse_axis");
extern fn void al_get_mouse_state(MouseState* ret_state) @cname("al_get_mouse_state");
extern fn bool al_mouse_button_down(MouseState* state, int button) @cname("al_mouse_button_down");
extern fn int al_get_mouse_state_axis(MouseState* state, int axis) @cname("al_get_mouse_state_axis");
extern fn bool al_can_get_mouse_cursor_position() @cname("al_can_get_mouse_cursor_position");
extern fn bool al_get_mouse_cursor_position(int* ret_x, int* ret_y) @cname("al_get_mouse_cursor_position");
extern fn bool al_grab_mouse(Display display) @cname("al_grab_mouse");
extern fn bool al_ungrab_mouse() @cname("al_ungrab_mouse");
extern fn void al_set_mouse_wheel_precision(int precision) @cname("al_set_mouse_wheel_precision");
extern fn int al_get_mouse_wheel_precision() @cname("al_get_mouse_wheel_precision");
extern fn EventSource al_get_mouse_event_source() @cname("al_get_mouse_event_source");

// Mouse cursor API
extern fn MouseCursor al_create_mouse_cursor(Bitmap sprite, int xfocus, int yfocus) @cname("al_create_mouse_cursor");
extern fn void al_destroy_mouse_cursor(MouseCursor cursor) @cname("al_destroy_mouse_cursor");
extern fn bool al_set_mouse_cursor(Display display, MouseCursor cursor) @cname("al_set_mouse_cursor");
extern fn bool al_set_system_mouse_cursor(Display display, int cursor_id) @cname("al_set_system_mouse_cursor");
extern fn bool al_show_mouse_cursor(Display display) @cname("al_show_mouse_cursor");
extern fn bool al_hide_mouse_cursor(Display display) @cname("al_hide_mouse_cursor");

fn void? install()
{
    if (!al_install_mouse()) return INSTALL_FAILED~;
}

fn void uninstall() => al_uninstall_mouse();
fn bool is_installed() => al_is_mouse_installed();
fn uint num_buttons() => al_get_mouse_num_buttons();
fn uint num_axes() => al_get_mouse_num_axes();
fn bool set_xy(Display display, int x, int y) => al_set_mouse_xy(display, x, y);
fn bool set_z(int z) => al_set_mouse_z(z);
fn bool set_w(int w) => al_set_mouse_w(w);
fn bool set_axis(int axis, int value) => al_set_mouse_axis(axis, value);
fn bool can_get_cursor_position() => al_can_get_mouse_cursor_position();
fn bool get_cursor_position(int* x, int* y) => al_get_mouse_cursor_position(x, y);
fn bool grab(Display display) => al_grab_mouse(display);
fn bool ungrab() => al_ungrab_mouse();
fn void set_wheel_precision(int precision) => al_set_mouse_wheel_precision(precision);
fn int get_wheel_precision() => al_get_mouse_wheel_precision();
fn EventSource event_source() => al_get_mouse_event_source();

fn MouseState get_state()
{
    MouseState s;
    al_get_mouse_state(&s);
    return s;
}

fn bool MouseState.button_down(MouseState* self, int button) => al_mouse_button_down(self, button);
fn int MouseState.axis(MouseState* self, int axis) => al_get_mouse_state_axis(self, axis);

fn MouseCursor? create_cursor(Bitmap sprite, int xfocus, int yfocus)
{
    MouseCursor c = al_create_mouse_cursor(sprite, xfocus, yfocus);
    if ((void*)c == null) return CREATE_CURSOR_FAILED~;
    return c;
}

fn void MouseCursor.destroy(self) => al_destroy_mouse_cursor(self);
fn bool set_cursor(Display display, MouseCursor cursor) => al_set_mouse_cursor(display, cursor);
fn bool set_system_cursor(Display display, SystemMouseCursor cursor_id) => al_set_system_mouse_cursor(display, (int)cursor_id);
fn bool show_cursor(Display display) => al_show_mouse_cursor(display);
fn bool hide_cursor(Display display) => al_hide_mouse_cursor(display);
