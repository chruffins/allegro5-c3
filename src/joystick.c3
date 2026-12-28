// Joystick / gamepad driver and state snapshots.
module allegro5::joystick;

import allegro5::events;

typedef Joystick = void*;

faultdef INSTALL_FAILED,
         NOT_FOUND;

const usz MAX_STICKS = 16;
const usz MAX_AXES   = 3;
const usz MAX_BUTTONS = 32;

const int JOYFLAG_DIGITAL  = 0x01;
const int JOYFLAG_ANALOGUE = 0x02;

struct JoystickStickState
{
    float[MAX_AXES] axis;
}

struct JoystickState
{
    JoystickStickState[MAX_STICKS] stick;
    int[MAX_BUTTONS] button;
}

extern fn bool al_install_joystick() @cname("al_install_joystick");
extern fn void al_uninstall_joystick() @cname("al_uninstall_joystick");
extern fn bool al_is_joystick_installed() @cname("al_is_joystick_installed");
extern fn bool al_reconfigure_joysticks() @cname("al_reconfigure_joysticks");
extern fn int al_get_num_joysticks() @cname("al_get_num_joysticks");
extern fn Joystick al_get_joystick(int joyn) @cname("al_get_joystick");
extern fn void al_release_joystick(Joystick joy) @cname("al_release_joystick");
extern fn bool al_get_joystick_active(Joystick joy) @cname("al_get_joystick_active");
extern fn ZString al_get_joystick_name(Joystick joy) @cname("al_get_joystick_name");
extern fn int al_get_joystick_num_sticks(Joystick joy) @cname("al_get_joystick_num_sticks");
extern fn int al_get_joystick_stick_flags(Joystick joy, int stick) @cname("al_get_joystick_stick_flags");
extern fn ZString al_get_joystick_stick_name(Joystick joy, int stick) @cname("al_get_joystick_stick_name");
extern fn int al_get_joystick_num_axes(Joystick joy, int stick) @cname("al_get_joystick_num_axes");
extern fn ZString al_get_joystick_axis_name(Joystick joy, int stick, int axis) @cname("al_get_joystick_axis_name");
extern fn int al_get_joystick_num_buttons(Joystick joy) @cname("al_get_joystick_num_buttons");
extern fn ZString al_get_joystick_button_name(Joystick joy, int buttonn) @cname("al_get_joystick_button_name");
extern fn void al_get_joystick_state(Joystick joy, JoystickState* ret_state) @cname("al_get_joystick_state");
extern fn EventSource al_get_joystick_event_source() @cname("al_get_joystick_event_source");

fn void? install()
{
    if (!al_install_joystick()) return INSTALL_FAILED~;
}

fn void uninstall() => al_uninstall_joystick();
fn bool is_installed() => al_is_joystick_installed();
fn bool reconfigure() => al_reconfigure_joysticks();
fn int count() => al_get_num_joysticks();
fn EventSource event_source() => al_get_joystick_event_source();

fn Joystick? get(int index)
{
    Joystick j = al_get_joystick(index);
    if ((void*)j == null) return NOT_FOUND~;
    return j;
}

fn void Joystick.release(self) => al_release_joystick(self);
fn bool Joystick.is_active(self) => al_get_joystick_active(self);
fn ZString Joystick.name(self) => al_get_joystick_name(self);
fn int Joystick.num_sticks(self) => al_get_joystick_num_sticks(self);
fn int Joystick.stick_flags(self, int stick) => al_get_joystick_stick_flags(self, stick);
fn ZString Joystick.stick_name(self, int stick) => al_get_joystick_stick_name(self, stick);
fn int Joystick.num_axes(self, int stick) => al_get_joystick_num_axes(self, stick);
fn ZString Joystick.axis_name(self, int stick, int axis) => al_get_joystick_axis_name(self, stick, axis);
fn int Joystick.num_buttons(self) => al_get_joystick_num_buttons(self);
fn ZString Joystick.button_name(self, int buttonn) => al_get_joystick_button_name(self, buttonn);

fn JoystickState Joystick.state(self)
{
    JoystickState s;
    al_get_joystick_state(self, &s);
    return s;
}
