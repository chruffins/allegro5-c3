// Native dialog addon: file choosers, message boxes, and text logs.
module allegro5::dialog;

import allegro5::display;
import allegro5::events;

typedef FileChooser = void*;
typedef TextLog = void*;

faultdef INIT_FAILED,
         CREATE_FAILED;

const uint EVENT_NATIVE_DIALOG_CLOSE = 600;

extern fn bool al_init_native_dialog_addon() @cname("al_init_native_dialog_addon");
extern fn bool al_is_native_dialog_addon_initialized() @cname("al_is_native_dialog_addon_initialized");
extern fn void al_shutdown_native_dialog_addon() @cname("al_shutdown_native_dialog_addon");
extern fn uint al_get_allegro_native_dialog_version() @cname("al_get_allegro_native_dialog_version");

extern fn FileChooser al_create_native_file_dialog(ZString initial_path, ZString title, ZString patterns, int mode) @cname("al_create_native_file_dialog");
extern fn bool al_show_native_file_dialog(Display display, FileChooser dialog) @cname("al_show_native_file_dialog");
extern fn int al_get_native_file_dialog_count(FileChooser dialog) @cname("al_get_native_file_dialog_count");
extern fn ZString al_get_native_file_dialog_path(FileChooser dialog, usz index) @cname("al_get_native_file_dialog_path");
extern fn void al_destroy_native_file_dialog(FileChooser dialog) @cname("al_destroy_native_file_dialog");

extern fn int al_show_native_message_box(Display display, ZString title, ZString heading, ZString text, ZString buttons, int flags) @cname("al_show_native_message_box");

extern fn TextLog al_open_native_text_log(ZString title, int flags) @cname("al_open_native_text_log");
extern fn void al_close_native_text_log(TextLog textlog) @cname("al_close_native_text_log");
extern fn void al_append_native_text_log(TextLog textlog, ZString format, ...) @cname("al_append_native_text_log");
extern fn EventSource al_get_native_text_log_event_source(TextLog textlog) @cname("al_get_native_text_log_event_source");

fn void? init()
{
    if (!al_init_native_dialog_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_native_dialog_addon_initialized();
fn void shutdown() => al_shutdown_native_dialog_addon();
fn uint addon_version() => al_get_allegro_native_dialog_version();

fn int message_box(Display display, ZString title, ZString heading, ZString text, ZString buttons = null, int flags = 0)
{
    return al_show_native_message_box(display, title, heading, text, buttons, flags);
}

fn FileChooser? create_file_chooser(ZString initial_path, ZString title, ZString patterns, int mode = 0)
{
    FileChooser fc = al_create_native_file_dialog(initial_path, title, patterns, mode);
    if ((void*)fc == null) return CREATE_FAILED~;
    return fc;
}

fn bool FileChooser.show(self, Display display = (Display)null) => al_show_native_file_dialog(display, self);
fn int FileChooser.count(self) => al_get_native_file_dialog_count(self);
fn ZString FileChooser.path(self, usz index) => al_get_native_file_dialog_path(self, index);
fn void FileChooser.destroy(self) => al_destroy_native_file_dialog(self);

fn TextLog? open_text_log(ZString title, int flags = 0)
{
    TextLog tl = al_open_native_text_log(title, flags);
    if ((void*)tl == null) return CREATE_FAILED~;
    return tl;
}

fn void TextLog.close(self) => al_close_native_text_log(self);
fn EventSource TextLog.event_source(self) => al_get_native_text_log_event_source(self);

module allegro5::dialog::filechooser_flags;

const int FILE_MUST_EXIST = 1;
const int SAVE            = 2;
const int FOLDER          = 4;
const int PICTURES        = 8;
const int SHOW_HIDDEN     = 16;
const int MULTIPLE        = 32;

module allegro5::dialog::messagebox_flags;

const int WARN      = 1 << 0;
const int ERROR     = 1 << 1;
const int OK_CANCEL = 1 << 2;
const int YES_NO    = 1 << 3;
const int QUESTION  = 1 << 4;

module allegro5::dialog::textlog_flags;

const int NO_CLOSE  = 1 << 0;
const int MONOSPACE = 1 << 1;
