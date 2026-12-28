// Color value type, pixel formats, and allegro_color addon color-space conversions.
module allegro5::color;

struct Color
{
    float r;
    float g;
    float b;
    float a;
}

constset PixelFormat : int
{
    ANY                  = 0,
    ANY_NO_ALPHA         = 1,
    ANY_WITH_ALPHA       = 2,
    ANY_15_NO_ALPHA      = 3,
    ANY_16_NO_ALPHA      = 4,
    ANY_16_WITH_ALPHA    = 5,
    ANY_24_NO_ALPHA      = 6,
    ANY_32_NO_ALPHA      = 7,
    ANY_32_WITH_ALPHA    = 8,
    ARGB_8888            = 9,
    RGBA_8888            = 10,
    ARGB_4444            = 11,
    RGB_888              = 12,
    RGB_565              = 13,
    RGB_555              = 14,
    RGBA_5551            = 15,
    ARGB_1555            = 16,
    ABGR_8888            = 17,
    XBGR_8888            = 18,
    BGR_888              = 19,
    BGR_565              = 20,
    BGR_555              = 21,
    RGBX_8888            = 22,
    XRGB_8888            = 23,
    ABGR_F32             = 24,
    ABGR_8888_LE         = 25,
    RGBA_4444            = 26,
    SINGLE_CHANNEL_8     = 27,
    COMPRESSED_RGBA_DXT1 = 28,
    COMPRESSED_RGBA_DXT3 = 29,
    COMPRESSED_RGBA_DXT5 = 30,
    NUM_PIXEL_FORMATS    = 31,
}

// Core mapping/unmapping
extern fn Color al_map_rgb(char r, char g, char b) @cname("al_map_rgb");
extern fn Color al_map_rgba(char r, char g, char b, char a) @cname("al_map_rgba");
extern fn Color al_map_rgb_f(float r, float g, float b) @cname("al_map_rgb_f");
extern fn Color al_map_rgba_f(float r, float g, float b, float a) @cname("al_map_rgba_f");
extern fn Color al_premul_rgba(char r, char g, char b, char a) @cname("al_premul_rgba");
extern fn Color al_premul_rgba_f(float r, float g, float b, float a) @cname("al_premul_rgba_f");

extern fn void al_unmap_rgb(Color color, char* r, char* g, char* b) @cname("al_unmap_rgb");
extern fn void al_unmap_rgba(Color color, char* r, char* g, char* b, char* a) @cname("al_unmap_rgba");
extern fn void al_unmap_rgb_f(Color color, float* r, float* g, float* b) @cname("al_unmap_rgb_f");
extern fn void al_unmap_rgba_f(Color color, float* r, float* g, float* b, float* a) @cname("al_unmap_rgba_f");

extern fn int al_get_pixel_size(int format) @cname("al_get_pixel_size");
extern fn int al_get_pixel_format_bits(int format) @cname("al_get_pixel_format_bits");
extern fn int al_get_pixel_block_size(int format) @cname("al_get_pixel_block_size");
extern fn int al_get_pixel_block_width(int format) @cname("al_get_pixel_block_width");
extern fn int al_get_pixel_block_height(int format) @cname("al_get_pixel_block_height");

// allegro_color addon
extern fn uint al_get_allegro_color_version() @cname("al_get_allegro_color_version");
extern fn void al_color_hsv_to_rgb(float hue, float saturation, float value, float* red, float* green, float* blue) @cname("al_color_hsv_to_rgb");
extern fn void al_color_rgb_to_hsl(float red, float green, float blue, float* hue, float* saturation, float* lightness) @cname("al_color_rgb_to_hsl");
extern fn void al_color_rgb_to_hsv(float red, float green, float blue, float* hue, float* saturation, float* value) @cname("al_color_rgb_to_hsv");
extern fn void al_color_hsl_to_rgb(float hue, float saturation, float lightness, float* red, float* green, float* blue) @cname("al_color_hsl_to_rgb");
extern fn bool al_color_name_to_rgb(ZString name, float* r, float* g, float* b) @cname("al_color_name_to_rgb");
extern fn ZString al_color_rgb_to_name(float r, float g, float b) @cname("al_color_rgb_to_name");
extern fn void al_color_cmyk_to_rgb(float cyan, float magenta, float yellow, float key, float* red, float* green, float* blue) @cname("al_color_cmyk_to_rgb");
extern fn void al_color_rgb_to_cmyk(float red, float green, float blue, float* cyan, float* magenta, float* yellow, float* key) @cname("al_color_rgb_to_cmyk");
extern fn void al_color_yuv_to_rgb(float y, float u, float v, float* red, float* green, float* blue) @cname("al_color_yuv_to_rgb");
extern fn void al_color_rgb_to_yuv(float red, float green, float blue, float* y, float* u, float* v) @cname("al_color_rgb_to_yuv");
extern fn void al_color_rgb_to_html(float red, float green, float blue, char* string) @cname("al_color_rgb_to_html");
extern fn bool al_color_html_to_rgb(ZString string, float* red, float* green, float* blue) @cname("al_color_html_to_rgb");
extern fn Color al_color_yuv(float y, float u, float v) @cname("al_color_yuv");
extern fn Color al_color_cmyk(float c, float m, float y, float k) @cname("al_color_cmyk");
extern fn Color al_color_hsl(float h, float s, float l) @cname("al_color_hsl");
extern fn Color al_color_hsv(float h, float s, float v) @cname("al_color_hsv");
extern fn Color al_color_name(ZString name) @cname("al_color_name");
extern fn Color al_color_html(ZString string) @cname("al_color_html");
extern fn Color al_color_oklab(float l, float a, float b) @cname("al_color_oklab");
extern fn Color al_color_linear(float r, float g, float b) @cname("al_color_linear");
extern fn Color al_color_xyy(float x, float y, float y2) @cname("al_color_xyy");
extern fn Color al_color_xyz(float x, float y, float z) @cname("al_color_xyz");
extern fn Color al_color_lab(float l, float a, float b) @cname("al_color_lab");
extern fn Color al_color_lch(float l, float c, float h) @cname("al_color_lch");
extern fn float al_color_distance_ciede2000(Color c1, Color c2) @cname("al_color_distance_ciede2000");
extern fn bool al_is_color_valid(Color color) @cname("al_is_color_valid");

// Named constants
const Color WHITE       = { 1.0f, 1.0f, 1.0f, 1.0f };
const Color BLACK       = { 0.0f, 0.0f, 0.0f, 1.0f };
const Color TRANSPARENT = { 0.0f, 0.0f, 0.0f, 0.0f };
const Color RED         = { 1.0f, 0.0f, 0.0f, 1.0f };
const Color GREEN       = { 0.0f, 1.0f, 0.0f, 1.0f };
const Color BLUE        = { 0.0f, 0.0f, 1.0f, 1.0f };
const Color YELLOW      = { 1.0f, 1.0f, 0.0f, 1.0f };
const Color CYAN        = { 0.0f, 1.0f, 1.0f, 1.0f };
const Color MAGENTA     = { 1.0f, 0.0f, 1.0f, 1.0f };

// Idiomatic constructors & methods
fn Color rgb(char r, char g, char b) => { (float)r / 255.0f, (float)g / 255.0f, (float)b / 255.0f, 1.0f };
fn Color rgba(char r, char g, char b, char a) => { (float)r / 255.0f, (float)g / 255.0f, (float)b / 255.0f, (float)a / 255.0f };
fn Color rgb_f(float r, float g, float b) => { r, g, b, 1.0f };
fn Color rgba_f(float r, float g, float b, float a) => { r, g, b, a };
fn Color premul_rgba(char r, char g, char b, char a) => al_premul_rgba(r, g, b, a);
fn Color premul_rgba_f(float r, float g, float b, float a) => al_premul_rgba_f(r, g, b, a);

fn Color from_hsv(float h, float s, float v) => al_color_hsv(h, s, v);
fn Color from_hsl(float h, float s, float l) => al_color_hsl(h, s, l);
fn Color from_cmyk(float c, float m, float y, float k) => al_color_cmyk(c, m, y, k);
fn Color from_yuv(float y, float u, float v) => al_color_yuv(y, u, v);
fn Color from_name(ZString name) => al_color_name(name);
fn Color from_html(ZString html) => al_color_html(html);
fn Color from_oklab(float l, float a, float b) => al_color_oklab(l, a, b);
fn Color from_linear(float r, float g, float b) => al_color_linear(r, g, b);

fn void Color.unmap_rgb(self, char* r, char* g, char* b) => al_unmap_rgb(self, r, g, b);
fn void Color.unmap_rgba(self, char* r, char* g, char* b, char* a) => al_unmap_rgba(self, r, g, b, a);
fn void Color.unmap_rgb_f(self, float* r, float* g, float* b) => al_unmap_rgb_f(self, r, g, b);
fn void Color.unmap_rgba_f(self, float* r, float* g, float* b, float* a) => al_unmap_rgba_f(self, r, g, b, a);
fn float Color.distance_ciede2000(self, Color other) => al_color_distance_ciede2000(self, other);
fn bool Color.is_valid(self) => al_is_color_valid(self);

fn int pixel_size(PixelFormat fmt) => al_get_pixel_size((int)fmt);
fn int pixel_format_bits(PixelFormat fmt) => al_get_pixel_format_bits((int)fmt);
fn int pixel_block_size(PixelFormat fmt) => al_get_pixel_block_size((int)fmt);
fn int pixel_block_width(PixelFormat fmt) => al_get_pixel_block_width((int)fmt);
fn int pixel_block_height(PixelFormat fmt) => al_get_pixel_block_height((int)fmt);
fn uint addon_version() => al_get_allegro_color_version();
