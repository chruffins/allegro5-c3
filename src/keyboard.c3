// Keyboard driver, keycodes, modifiers, and keyboard state snapshots.
module allegro5::keyboard;

import allegro5::events;

faultdef INSTALL_FAILED;

const int KEY_MAX = 227;
const usz KEY_STATE_WORDS = (KEY_MAX + 31) / 32;

constset KeyCode : int
{
    A             = 1,
    B             = 2,
    C             = 3,
    D             = 4,
    E             = 5,
    F             = 6,
    G             = 7,
    H             = 8,
    I             = 9,
    J             = 10,
    K             = 11,
    L             = 12,
    M             = 13,
    N             = 14,
    O             = 15,
    P             = 16,
    Q             = 17,
    R             = 18,
    S             = 19,
    T             = 20,
    U             = 21,
    V             = 22,
    W             = 23,
    X             = 24,
    Y             = 25,
    Z             = 26,

    NUM_0         = 27,
    NUM_1         = 28,
    NUM_2         = 29,
    NUM_3         = 30,
    NUM_4         = 31,
    NUM_5         = 32,
    NUM_6         = 33,
    NUM_7         = 34,
    NUM_8         = 35,
    NUM_9         = 36,

    PAD_0         = 37,
    PAD_1         = 38,
    PAD_2         = 39,
    PAD_3         = 40,
    PAD_4         = 41,
    PAD_5         = 42,
    PAD_6         = 43,
    PAD_7         = 44,
    PAD_8         = 45,
    PAD_9         = 46,

    F1            = 47,
    F2            = 48,
    F3            = 49,
    F4            = 50,
    F5            = 51,
    F6            = 52,
    F7            = 53,
    F8            = 54,
    F9            = 55,
    F10           = 56,
    F11           = 57,
    F12           = 58,

    ESCAPE        = 59,
    TILDE         = 60,
    MINUS         = 61,
    EQUALS        = 62,
    BACKSPACE     = 63,
    TAB           = 64,
    OPENBRACE     = 65,
    CLOSEBRACE    = 66,
    ENTER         = 67,
    SEMICOLON     = 68,
    QUOTE         = 69,
    BACKSLASH     = 70,
    BACKSLASH2    = 71,
    COMMA         = 72,
    FULLSTOP      = 73,
    SLASH         = 74,
    SPACE         = 75,

    INSERT        = 76,
    DELETE        = 77,
    HOME          = 78,
    END           = 79,
    PGUP          = 80,
    PGDN          = 81,
    LEFT          = 82,
    RIGHT         = 83,
    UP            = 84,
    DOWN          = 85,

    PAD_SLASH     = 86,
    PAD_ASTERISK  = 87,
    PAD_MINUS     = 88,
    PAD_PLUS      = 89,
    PAD_DELETE    = 90,
    PAD_ENTER     = 91,

    PRINTSCREEN   = 92,
    PAUSE         = 93,

    ABNT_C1       = 94,
    YEN           = 95,
    KANA          = 96,
    CONVERT       = 97,
    NOCONVERT     = 98,
    AT            = 99,
    CIRCUMFLEX    = 100,
    COLON2        = 101,
    KANJI         = 102,

    PAD_EQUALS    = 103,
    BACKQUOTE     = 104,
    SEMICOLON2    = 105,
    COMMAND       = 106,

    BACK          = 107,
    VOLUME_UP     = 108,
    VOLUME_DOWN   = 109,

    SEARCH        = 110,
    DPAD_CENTER   = 111,
    BUTTON_X      = 112,
    BUTTON_Y      = 113,
    DPAD_UP       = 114,
    DPAD_DOWN     = 115,
    DPAD_LEFT     = 116,
    DPAD_RIGHT    = 117,
    SELECT        = 118,
    START         = 119,
    BUTTON_L1     = 120,
    BUTTON_R1     = 121,
    BUTTON_L2     = 122,
    BUTTON_R2     = 123,
    BUTTON_A      = 124,
    BUTTON_B      = 125,
    THUMBL        = 126,
    THUMBR        = 127,

    UNKNOWN       = 128,

    LSHIFT        = 215,
    RSHIFT        = 216,
    LCTRL         = 217,
    RCTRL         = 218,
    ALT           = 219,
    ALTGR         = 220,
    LWIN          = 221,
    RWIN          = 222,
    MENU          = 223,
    SCROLLLOCK    = 224,
    NUMLOCK       = 225,
    CAPSLOCK      = 226,
}

struct KeyboardState
{
    void* display;
    uint[KEY_STATE_WORDS] key_down_internal;
}

extern fn bool al_is_keyboard_installed() @cname("al_is_keyboard_installed");
extern fn bool al_install_keyboard() @cname("al_install_keyboard");
extern fn void al_uninstall_keyboard() @cname("al_uninstall_keyboard");
extern fn bool al_can_set_keyboard_leds() @cname("al_can_set_keyboard_leds");
extern fn bool al_set_keyboard_leds(int leds) @cname("al_set_keyboard_leds");
extern fn ZString al_keycode_to_name(int keycode) @cname("al_keycode_to_name");
extern fn void al_get_keyboard_state(KeyboardState* ret_state) @cname("al_get_keyboard_state");
extern fn bool al_key_down(KeyboardState* state, int keycode) @cname("al_key_down");
extern fn EventSource al_get_keyboard_event_source() @cname("al_get_keyboard_event_source");

fn void? install()
{
    if (!al_install_keyboard()) return INSTALL_FAILED~;
}

fn void uninstall() => al_uninstall_keyboard();
fn bool is_installed() => al_is_keyboard_installed();
fn bool can_set_leds() => al_can_set_keyboard_leds();
fn bool set_leds(int leds) => al_set_keyboard_leds(leds);
fn ZString keycode_name(KeyCode key) => al_keycode_to_name((int)key);
fn EventSource event_source() => al_get_keyboard_event_source();

fn KeyboardState get_state()
{
    KeyboardState s;
    al_get_keyboard_state(&s);
    return s;
}

fn bool KeyboardState.is_down(KeyboardState* self, KeyCode key) => al_key_down(self, (int)key);

module allegro5::keyboard::mod;

const uint SHIFT      = 0x00001;
const uint CTRL       = 0x00002;
const uint ALT        = 0x00004;
const uint LWIN       = 0x00008;
const uint RWIN       = 0x00010;
const uint MENU       = 0x00020;
const uint ALTGR      = 0x00040;
const uint COMMAND    = 0x00080;
const uint SCROLLLOCK = 0x00100;
const uint NUMLOCK    = 0x00200;
const uint CAPSLOCK   = 0x00400;
const uint INALTSEQ   = 0x00800;
const uint ACCENT1    = 0x01000;
const uint ACCENT2    = 0x02000;
const uint ACCENT3    = 0x04000;
const uint ACCENT4    = 0x08000;
