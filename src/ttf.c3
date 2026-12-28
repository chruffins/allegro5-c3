// TrueType font (TTF) addon.
module allegro5::ttf;

import allegro5::font;

faultdef INIT_FAILED,
         LOAD_FAILED;

extern fn bool al_init_ttf_addon() @cname("al_init_ttf_addon");
extern fn bool al_is_ttf_addon_initialized() @cname("al_is_ttf_addon_initialized");
extern fn void al_shutdown_ttf_addon() @cname("al_shutdown_ttf_addon");
extern fn uint al_get_allegro_ttf_version() @cname("al_get_allegro_ttf_version");
extern fn Font al_load_ttf_font(ZString filename, int size, int flags) @cname("al_load_ttf_font");
extern fn Font al_load_ttf_font_stretch(ZString filename, int w, int h, int flags) @cname("al_load_ttf_font_stretch");

fn void? init()
{
    if (!al_init_ttf_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_ttf_addon_initialized();
fn void shutdown() => al_shutdown_ttf_addon();
fn uint addon_version() => al_get_allegro_ttf_version();

fn Font? load(ZString filename, int size, int flags = 0)
{
    Font f = al_load_ttf_font(filename, size, flags);
    if ((void*)f == null) return LOAD_FAILED~;
    return f;
}

fn Font? load_stretch(ZString filename, int w, int h, int flags = 0)
{
    Font f = al_load_ttf_font_stretch(filename, w, h, flags);
    if ((void*)f == null) return LOAD_FAILED~;
    return f;
}

module allegro5::ttf::flags;

const int NO_KERNING  = 1;
const int MONOCHROME  = 2;
const int NO_AUTOHINT = 4;
