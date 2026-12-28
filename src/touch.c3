// Multi-touch input driver and state snapshots.
module allegro5::touch;

import allegro5::events;

faultdef INSTALL_FAILED;

const usz MAX_TOUCHES = 16;

struct TouchState
{
    int id;
    float x;
    float y;
    float dx;
    float dy;
    bool primary;
    void* display;
}

struct TouchInputState
{
    TouchState[MAX_TOUCHES] touches;
}

extern fn bool al_is_touch_input_installed() @cname("al_is_touch_input_installed");
extern fn bool al_install_touch_input() @cname("al_install_touch_input");
extern fn void al_uninstall_touch_input() @cname("al_uninstall_touch_input");
extern fn void al_get_touch_input_state(TouchInputState* ret_state) @cname("al_get_touch_input_state");
extern fn EventSource al_get_touch_input_event_source() @cname("al_get_touch_input_event_source");

fn void? install()
{
    if (!al_install_touch_input()) return INSTALL_FAILED~;
}

fn void uninstall() => al_uninstall_touch_input();
fn bool is_installed() => al_is_touch_input_installed();
fn EventSource event_source() => al_get_touch_input_event_source();

fn TouchInputState get_state()
{
    TouchInputState s;
    al_get_touch_input_state(&s);
    return s;
}
