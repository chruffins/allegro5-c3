// Event types, event structures, event sources, and event queues.
module allegro5::events;

import allegro5::time;

typedef EventQueue = void*;
typedef EventSource = void*;

faultdef CREATE_FAILED;

constset EventType : uint
{
    JOYSTICK_AXIS          = 1,
    JOYSTICK_BUTTON_DOWN   = 2,
    JOYSTICK_BUTTON_UP     = 3,
    JOYSTICK_CONFIGURATION = 4,

    KEY_DOWN               = 10,
    KEY_CHAR               = 11,
    KEY_UP                 = 12,

    MOUSE_AXES             = 20,
    MOUSE_BUTTON_DOWN      = 21,
    MOUSE_BUTTON_UP        = 22,
    MOUSE_ENTER_DISPLAY    = 23,
    MOUSE_LEAVE_DISPLAY    = 24,
    MOUSE_WARPED           = 25,

    TIMER                  = 30,

    DISPLAY_EXPOSE         = 40,
    DISPLAY_RESIZE         = 41,
    DISPLAY_CLOSE          = 42,
    DISPLAY_LOST           = 43,
    DISPLAY_FOUND          = 44,
    DISPLAY_SWITCH_IN      = 45,
    DISPLAY_SWITCH_OUT     = 46,
    DISPLAY_ORIENTATION    = 47,
    DISPLAY_HALT_DRAWING   = 48,
    DISPLAY_RESUME_DRAWING = 49,

    TOUCH_BEGIN            = 50,
    TOUCH_END              = 51,
    TOUCH_MOVE             = 52,
    TOUCH_CANCEL           = 53,

    DISPLAY_CONNECTED      = 60,
    DISPLAY_DISCONNECTED   = 61,

    DROP                   = 62,
}

/// Inline storage for user-owned event sources (`ALLEGRO_EVENT_SOURCE`).
struct UserEventSource
{
    int[32] pad;
}

struct AnyEvent
{
    uint type;
    void* source;
    double timestamp;
}

struct DisplayEvent
{
    uint type;
    void* source;
    double timestamp;
    int x;
    int y;
    int width;
    int height;
    int orientation;
}

struct JoystickEvent
{
    uint type;
    void* source;
    double timestamp;
    void* id;
    int stick;
    int axis;
    float pos;
    int button;
}

struct KeyboardEvent
{
    uint type;
    void* source;
    double timestamp;
    void* display;
    int keycode;
    int unichar;
    uint modifiers;
    bool repeat;
}

struct MouseEvent
{
    uint type;
    void* source;
    double timestamp;
    void* display;
    int x;
    int y;
    int z;
    int w;
    int dx;
    int dy;
    int dz;
    int dw;
    uint button;
    float pressure;
}

struct TimerEvent
{
    uint type;
    void* source;
    double timestamp;
    long count;
    double error;
}

struct TouchEvent
{
    uint type;
    void* source;
    double timestamp;
    void* display;
    int id;
    float x;
    float y;
    float dx;
    float dy;
    bool primary;
}

struct UserEvent
{
    uint type;
    void* source;
    double timestamp;
    void* descr;
    iptr data1;
    iptr data2;
    iptr data3;
    iptr data4;
}

struct DropEvent
{
    uint type;
    void* source;
    double timestamp;
    int x;
    int y;
    int row;
    bool is_file;
    ZString text;
    bool is_complete;
}

union Event
{
    uint type;
    AnyEvent any_event;
    DisplayEvent display;
    JoystickEvent joystick;
    KeyboardEvent keyboard;
    MouseEvent mouse;
    TimerEvent timer;
    TouchEvent touch;
    UserEvent user;
    DropEvent drop;
}

alias UserEventDtor = fn void(UserEvent* event);

extern fn void al_init_user_event_source(EventSource src) @cname("al_init_user_event_source");
extern fn void al_destroy_user_event_source(EventSource src) @cname("al_destroy_user_event_source");
extern fn bool al_emit_user_event(EventSource src, Event* event, UserEventDtor dtor) @cname("al_emit_user_event");
extern fn void al_unref_user_event(UserEvent* event) @cname("al_unref_user_event");
extern fn void al_set_event_source_data(EventSource src, iptr data) @cname("al_set_event_source_data");
extern fn iptr al_get_event_source_data(EventSource src) @cname("al_get_event_source_data");

extern fn EventQueue al_create_event_queue() @cname("al_create_event_queue");
extern fn void al_destroy_event_queue(EventQueue queue) @cname("al_destroy_event_queue");
extern fn bool al_is_event_source_registered(EventQueue queue, EventSource source) @cname("al_is_event_source_registered");
extern fn void al_register_event_source(EventQueue queue, EventSource source) @cname("al_register_event_source");
extern fn void al_unregister_event_source(EventQueue queue, EventSource source) @cname("al_unregister_event_source");
extern fn void al_pause_event_queue(EventQueue queue, bool pause) @cname("al_pause_event_queue");
extern fn bool al_is_event_queue_paused(EventQueue queue) @cname("al_is_event_queue_paused");
extern fn bool al_is_event_queue_empty(EventQueue queue) @cname("al_is_event_queue_empty");
extern fn bool al_get_next_event(EventQueue queue, Event* ret_event) @cname("al_get_next_event");
extern fn bool al_peek_next_event(EventQueue queue, Event* ret_event) @cname("al_peek_next_event");
extern fn bool al_drop_next_event(EventQueue queue) @cname("al_drop_next_event");
extern fn void al_flush_event_queue(EventQueue queue) @cname("al_flush_event_queue");
extern fn void al_wait_for_event(EventQueue queue, Event* ret_event) @cname("al_wait_for_event");
extern fn bool al_wait_for_event_timed(EventQueue queue, Event* ret_event, float secs) @cname("al_wait_for_event_timed");
extern fn bool al_wait_for_event_until(EventQueue queue, Event* ret_event, Timeout* timeout) @cname("al_wait_for_event_until");

fn bool is_user_event_type(uint t) @inline => t >= 512;

fn uint make_event_type(char a, char b, char c, char d) @inline
{
    return ((uint)a << 24) | ((uint)b << 16) | ((uint)c << 8) | (uint)d;
}

fn EventType Event.event_type(self) @inline => (EventType)self.type;

fn EventQueue? create_queue()
{
    EventQueue q = al_create_event_queue();
    if ((void*)q == null) return CREATE_FAILED~;
    return q;
}

fn void EventQueue.destroy(self) => al_destroy_event_queue(self);
fn bool EventQueue.is_registered(self, EventSource src) => al_is_event_source_registered(self, src);
fn void EventQueue.register(self, EventSource src) => al_register_event_source(self, src);
fn void EventQueue.unregister(self, EventSource src) => al_unregister_event_source(self, src);
fn void EventQueue.pause(self, bool p) => al_pause_event_queue(self, p);
fn bool EventQueue.is_paused(self) => al_is_event_queue_paused(self);
fn bool EventQueue.is_empty(self) => al_is_event_queue_empty(self);
fn bool EventQueue.get_next(self, Event* out) => al_get_next_event(self, out);
fn bool EventQueue.peek_next(self, Event* out) => al_peek_next_event(self, out);
fn bool EventQueue.drop_next(self) => al_drop_next_event(self);
fn void EventQueue.flush(self) => al_flush_event_queue(self);
fn void EventQueue.wait(self, Event* out) => al_wait_for_event(self, out);
fn bool EventQueue.wait_timed(self, Event* out, float secs) => al_wait_for_event_timed(self, out, secs);
fn bool EventQueue.wait_until(self, Event* out, Timeout* timeout) => al_wait_for_event_until(self, out, timeout);

fn EventSource UserEventSource.as_source(UserEventSource* self) => (EventSource)self;
fn void UserEventSource.init(UserEventSource* self) => al_init_user_event_source((EventSource)self);
fn void UserEventSource.destroy(UserEventSource* self) => al_destroy_user_event_source((EventSource)self);
fn bool UserEventSource.emit(UserEventSource* self, Event* event, UserEventDtor dtor = null) => al_emit_user_event((EventSource)self, event, dtor);
fn void UserEventSource.set_data(UserEventSource* self, iptr data) => al_set_event_source_data((EventSource)self, data);
fn iptr UserEventSource.get_data(UserEventSource* self) => al_get_event_source_data((EventSource)self);
fn void UserEvent.unref(UserEvent* self) => al_unref_user_event(self);
