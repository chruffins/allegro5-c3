// System initialization, lifecycle, app metadata, standard paths, and version helpers.
module allegro5::system;

import std::core::string;
import allegro5::config;
import allegro5::path;
import allegro5::memory;

const int VERSION = 5;
const int SUB_VERSION = 2;
const int WIP_VERSION = 11;
const int RELEASE_NUMBER = 4;
const int VERSION_INT = (VERSION << 24) | (SUB_VERSION << 16) | (WIP_VERSION << 8) | RELEASE_NUMBER;

const double PI = 3.14159265358979323846;

typedef System = void*;

faultdef INIT_FAILED,
         NO_CURRENT_DIRECTORY;

constset SystemId : int
{
    UNKNOWN      = 0,
    XGLX         = ('X' << 24) | ('G' << 16) | ('L' << 8) | 'X',
    WINDOWS      = ('W' << 24) | ('I' << 16) | ('N' << 8) | 'D',
    MACOSX       = ('O' << 24) | ('S' << 16) | ('X' << 8) | ' ',
    ANDROID      = ('A' << 24) | ('N' << 16) | ('D' << 8) | 'R',
    IPHONE       = ('I' << 24) | ('P' << 16) | ('H' << 8) | 'O',
    GP2XWIZ      = ('W' << 24) | ('I' << 16) | ('Z' << 8) | ' ',
    RASPBERRYPI  = ('R' << 24) | ('A' << 16) | ('S' << 8) | 'P',
    SDL          = ('S' << 24) | ('D' << 16) | ('L' << 8) | '2',
}

constset StandardPathId : int
{
    RESOURCES      = 0,
    TEMP           = 1,
    USER_DATA      = 2,
    USER_HOME      = 3,
    USER_SETTINGS  = 4,
    USER_DOCUMENTS = 5,
    EXENAME        = 6,
    LAST           = 7,
}

alias AtExitCb = fn void();
alias AtExitRegistrar = fn int(AtExitCb cb);

extern fn bool al_install_system(int version, AtExitRegistrar atexit_ptr) @cname("al_install_system");
extern fn void al_uninstall_system() @cname("al_uninstall_system");
extern fn bool al_is_system_installed() @cname("al_is_system_installed");
extern fn System al_get_system_driver() @cname("al_get_system_driver");
extern fn Config al_get_system_config() @cname("al_get_system_config");
extern fn SystemId al_get_system_id() @cname("al_get_system_id");
extern fn uint al_get_allegro_version() @cname("al_get_allegro_version");

extern fn Path al_get_standard_path(int id) @cname("al_get_standard_path");
extern fn void al_set_exe_name(ZString path) @cname("al_set_exe_name");
extern fn void al_set_org_name(ZString org_name) @cname("al_set_org_name");
extern fn void al_set_app_name(ZString app_name) @cname("al_set_app_name");
extern fn ZString al_get_org_name() @cname("al_get_org_name");
extern fn ZString al_get_app_name() @cname("al_get_app_name");
extern fn bool al_inhibit_screensaver(bool inhibit) @cname("al_inhibit_screensaver");

extern fn ZString al_get_current_directory() @cname("al_get_current_directory");
extern fn bool al_change_directory(ZString path) @cname("al_change_directory");

/// Construct a 4-character Allegro ID (equivalent to AL_ID macro).
fn uint al_id(char a, char b, char c, char d) @inline
{
    return ((uint)a << 24) | ((uint)b << 16) | ((uint)c << 8) | (uint)d;
}

/// Initialize the Allegro system using the loaded runtime library version (5.2.x compatible).
fn void? init()
{
    uint runtime_ver = al_get_allegro_version();
    if (!al_install_system((int)runtime_ver, null)) return INIT_FAILED~;
}

/// Initialize the Allegro system with a custom atexit registration callback.
fn void? init_with_atexit(AtExitRegistrar atexit_ptr)
{
    uint runtime_ver = al_get_allegro_version();
    if (!al_install_system((int)runtime_ver, atexit_ptr)) return INIT_FAILED~;
}

fn void uninstall() => al_uninstall_system();
fn bool is_installed() => al_is_system_installed();
fn System driver() => al_get_system_driver();
fn Config config() => al_get_system_config();
fn SystemId id() => al_get_system_id();
fn uint version() => al_get_allegro_version();

/// Format a packed Allegro version integer into a caller-provided buffer (e.g. "5.2.11 r4").
fn String version_to_string(uint v, char[] buf)
{
    uint major = (v >> 24) & 0xff;
    uint sub   = (v >> 16) & 0xff;
    uint wip   = (v >> 8)  & 0xff;
    uint rel   = v & 0xff;
    String? res = string::bformat(buf, "%d.%d.%d r%d", major, sub, wip, rel);
    return res ?? "";
}

fn Path? standard_path(StandardPathId path_id)
{
    Path p = al_get_standard_path((int)path_id);
    if ((void*)p == null) return INIT_FAILED~;
    return p;
}

fn void set_app_name(ZString name) => al_set_app_name(name);
fn void set_org_name(ZString name) => al_set_org_name(name);
fn void set_exe_name(ZString path) => al_set_exe_name(path);
fn ZString app_name() => al_get_app_name();
fn ZString org_name() => al_get_org_name();
fn bool inhibit_screensaver(bool inhibit) => al_inhibit_screensaver(inhibit);

/// Get the current working directory copied onto the provided allocator.
fn String? current_directory(Allocator allocator)
{
    ZString raw = al_get_current_directory();
    if (raw == null) return NO_CURRENT_DIRECTORY~;
    defer memory::free((void*)raw);
    return raw.str_view().copy(allocator);
}

fn bool change_directory(ZString path) => al_change_directory(path);
