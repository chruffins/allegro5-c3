// Font addon: bitmap fonts, built-in font, text measurement, and drawing.
module allegro5::font;

import allegro5::color;
import allegro5::graphics;

typedef Font = void*;

faultdef INIT_FAILED,
         LOAD_FAILED;

extern fn bool al_init_font_addon() @cname("al_init_font_addon");
extern fn bool al_is_font_addon_initialized() @cname("al_is_font_addon_initialized");
extern fn void al_shutdown_font_addon() @cname("al_shutdown_font_addon");
extern fn uint al_get_allegro_font_version() @cname("al_get_allegro_font_version");

extern fn Font al_create_builtin_font() @cname("al_create_builtin_font");
extern fn Font al_load_font(ZString filename, int size, int flags) @cname("al_load_font");
extern fn Font al_load_bitmap_font(ZString filename) @cname("al_load_bitmap_font");
extern fn Font al_grab_font_from_bitmap(Bitmap bmp, int n, int* ranges) @cname("al_grab_font_from_bitmap");
extern fn void al_destroy_font(Font font) @cname("al_destroy_font");

extern fn int al_get_font_line_height(Font font) @cname("al_get_font_line_height");
extern fn int al_get_font_ascent(Font font) @cname("al_get_font_ascent");
extern fn int al_get_font_descent(Font font) @cname("al_get_font_descent");
extern fn int al_get_text_width(Font font, ZString str) @cname("al_get_text_width");
extern fn void al_get_text_dimensions(Font font, ZString text, int* bbx, int* bby, int* bbw, int* bbh) @cname("al_get_text_dimensions");

extern fn void al_draw_text(Font font, Color color, float x, float y, int flags, ZString text) @cname("al_draw_text");
extern fn void al_draw_justified_text(Font font, Color color, float x1, float x2, float y, float diff, int flags, ZString text) @cname("al_draw_justified_text");
extern fn void al_draw_multiline_text(Font font, Color color, float x, float y, float max_width, float line_height, int flags, ZString text) @cname("al_draw_multiline_text");
extern fn void al_draw_glyph(Font font, Color color, float x, float y, int codepoint) @cname("al_draw_glyph");
extern fn int al_get_glyph_width(Font font, int codepoint) @cname("al_get_glyph_width");
extern fn int al_get_glyph_advance(Font font, int codepoint1, int codepoint2) @cname("al_get_glyph_advance");
extern fn void al_set_fallback_font(Font font, Font fallback) @cname("al_set_fallback_font");
extern fn Font al_get_fallback_font(Font font) @cname("al_get_fallback_font");

fn void? init()
{
    if (!al_init_font_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_font_addon_initialized();
fn void shutdown() => al_shutdown_font_addon();
fn uint addon_version() => al_get_allegro_font_version();

fn Font? create_builtin()
{
    Font f = al_create_builtin_font();
    if ((void*)f == null) return LOAD_FAILED~;
    return f;
}

fn Font? load(ZString filename, int size, int flags = 0)
{
    Font f = al_load_font(filename, size, flags);
    if ((void*)f == null) return LOAD_FAILED~;
    return f;
}

fn Font? load_bitmap(ZString filename)
{
    Font f = al_load_bitmap_font(filename);
    if ((void*)f == null) return LOAD_FAILED~;
    return f;
}

fn void Font.destroy(self) => al_destroy_font(self);
fn int Font.line_height(self) => al_get_font_line_height(self);
fn int Font.ascent(self) => al_get_font_ascent(self);
fn int Font.descent(self) => al_get_font_descent(self);
fn int Font.text_width(self, ZString text) => al_get_text_width(self, text);
fn void Font.text_dimensions(self, ZString text, int* bbx, int* bby, int* bbw, int* bbh) => al_get_text_dimensions(self, text, bbx, bby, bbw, bbh);
fn void Font.draw_text(self, Color color, float x, float y, int flags, ZString text) => al_draw_text(self, color, x, y, flags, text);
fn void Font.draw_justified_text(self, Color color, float x1, float x2, float y, float diff, int flags, ZString text) => al_draw_justified_text(self, color, x1, x2, y, diff, flags, text);
fn void Font.draw_multiline_text(self, Color color, float x, float y, float max_width, float line_height, int flags, ZString text) => al_draw_multiline_text(self, color, x, y, max_width, line_height, flags, text);
fn void Font.draw_glyph(self, Color color, float x, float y, int codepoint) => al_draw_glyph(self, color, x, y, codepoint);
fn int Font.glyph_width(self, int codepoint) => al_get_glyph_width(self, codepoint);
fn int Font.glyph_advance(self, int cp1, int cp2) => al_get_glyph_advance(self, cp1, cp2);
fn void Font.set_fallback(self, Font fallback) => al_set_fallback_font(self, fallback);
fn Font Font.fallback(self) => al_get_fallback_font(self);

module allegro5::font::align;

const int LEFT      = 0;
const int CENTRE    = 1;
const int CENTER    = 1;
const int RIGHT     = 2;
const int INTEGER   = 4;
