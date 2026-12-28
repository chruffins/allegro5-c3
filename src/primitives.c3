// Primitives addon: geometric shapes, polylines, polygons, and vertex/index buffers.
module allegro5::primitives;

import allegro5::color;
import allegro5::graphics;

typedef VertexDecl = void*;
typedef VertexBuffer = void*;
typedef IndexBuffer = void*;

faultdef INIT_FAILED,
         CREATE_FAILED;

constset PrimType : int
{
    LINE_LIST      = 0,
    LINE_STRIP     = 1,
    LINE_LOOP      = 2,
    TRIANGLE_LIST  = 3,
    TRIANGLE_STRIP = 4,
    TRIANGLE_FAN   = 5,
    POINT_LIST     = 6,
}

constset LineJoin : int
{
    NONE  = 0,
    BEVEL = 1,
    ROUND = 2,
    MITER = 3,
}

constset LineCap : int
{
    NONE     = 0,
    SQUARE   = 1,
    ROUND    = 2,
    TRIANGLE = 3,
    CLOSED   = 4,
}

struct Vertex
{
    float x;
    float y;
    float z;
    float u;
    float v;
    Color color;
}

extern fn uint al_get_allegro_primitives_version() @cname("al_get_allegro_primitives_version");
extern fn bool al_init_primitives_addon() @cname("al_init_primitives_addon");
extern fn bool al_is_primitives_addon_initialized() @cname("al_is_primitives_addon_initialized");
extern fn void al_shutdown_primitives_addon() @cname("al_shutdown_primitives_addon");

extern fn int al_draw_prim(void* vtxs, VertexDecl decl, Bitmap texture, int start, int end, int type) @cname("al_draw_prim");
extern fn int al_draw_indexed_prim(void* vtxs, VertexDecl decl, Bitmap texture, int* indices, int num_vtx, int type) @cname("al_draw_indexed_prim");
extern fn int al_draw_vertex_buffer(VertexBuffer vertex_buffer, Bitmap texture, int start, int end, int type) @cname("al_draw_vertex_buffer");
extern fn int al_draw_indexed_buffer(VertexBuffer vertex_buffer, Bitmap texture, IndexBuffer index_buffer, int start, int end, int type) @cname("al_draw_indexed_buffer");

extern fn void al_draw_line(float x1, float y1, float x2, float y2, Color color, float thickness) @cname("al_draw_line");
extern fn void al_draw_triangle(float x1, float y1, float x2, float y2, float x3, float y3, Color color, float thickness) @cname("al_draw_triangle");
extern fn void al_draw_rectangle(float x1, float y1, float x2, float y2, Color color, float thickness) @cname("al_draw_rectangle");
extern fn void al_draw_filled_rectangle(float x1, float y1, float x2, float y2, Color color) @cname("al_draw_filled_rectangle");
extern fn void al_draw_rounded_rectangle(float x1, float y1, float x2, float y2, float rx, float ry, Color color, float thickness) @cname("al_draw_rounded_rectangle");
extern fn void al_draw_filled_rounded_rectangle(float x1, float y1, float x2, float y2, float rx, float ry, Color color) @cname("al_draw_filled_rounded_rectangle");
extern fn void al_draw_ellipse(float cx, float cy, float rx, float ry, Color color, float thickness) @cname("al_draw_ellipse");
extern fn void al_draw_filled_ellipse(float cx, float cy, float rx, float ry, Color color) @cname("al_draw_filled_ellipse");
extern fn void al_draw_circle(float cx, float cy, float r, Color color, float thickness) @cname("al_draw_circle");
extern fn void al_draw_filled_circle(float cx, float cy, float r, Color color) @cname("al_draw_filled_circle");
extern fn void al_draw_arc(float cx, float cy, float r, float start_theta, float delta_theta, Color color, float thickness) @cname("al_draw_arc");
extern fn void al_draw_elliptical_arc(float cx, float cy, float rx, float ry, float start_theta, float delta_theta, Color color, float thickness) @cname("al_draw_elliptical_arc");
extern fn void al_draw_pieslice(float cx, float cy, float r, float start_theta, float delta_theta, Color color, float thickness) @cname("al_draw_pieslice");
extern fn void al_draw_filled_pieslice(float cx, float cy, float r, float start_theta, float delta_theta, Color color) @cname("al_draw_filled_pieslice");
extern fn void al_draw_spline(float* points, Color color, float thickness) @cname("al_draw_spline");
extern fn void al_draw_ribbon(float* points, int points_stride, Color color, float thickness, int num_segments) @cname("al_draw_ribbon");
extern fn void al_draw_filled_triangle(float x1, float y1, float x2, float y2, float x3, float y3, Color color) @cname("al_draw_filled_triangle");
extern fn void al_draw_polyline(float* vertices, int vertex_stride, int vertex_count, int join_style, int cap_style, Color color, float thickness, float miter_limit) @cname("al_draw_polyline");
extern fn void al_draw_polygon(float* vertices, int vertex_count, int join_style, Color color, float thickness, float miter_limit) @cname("al_draw_polygon");
extern fn void al_draw_filled_polygon(float* vertices, int vertex_count, Color color) @cname("al_draw_filled_polygon");

fn void? init()
{
    if (!al_init_primitives_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_primitives_addon_initialized();
fn void shutdown() => al_shutdown_primitives_addon();
fn uint addon_version() => al_get_allegro_primitives_version();

fn void draw_line(float x1, float y1, float x2, float y2, Color color, float thickness = 1.0f) => al_draw_line(x1, y1, x2, y2, color, thickness);
fn void draw_triangle(float x1, float y1, float x2, float y2, float x3, float y3, Color color, float thickness = 1.0f) => al_draw_triangle(x1, y1, x2, y2, x3, y3, color, thickness);
fn void draw_filled_triangle(float x1, float y1, float x2, float y2, float x3, float y3, Color color) => al_draw_filled_triangle(x1, y1, x2, y2, x3, y3, color);
fn void draw_rectangle(float x1, float y1, float x2, float y2, Color color, float thickness = 1.0f) => al_draw_rectangle(x1, y1, x2, y2, color, thickness);
fn void draw_filled_rectangle(float x1, float y1, float x2, float y2, Color color) => al_draw_filled_rectangle(x1, y1, x2, y2, color);
fn void draw_rounded_rectangle(float x1, float y1, float x2, float y2, float rx, float ry, Color color, float thickness = 1.0f) => al_draw_rounded_rectangle(x1, y1, x2, y2, rx, ry, color, thickness);
fn void draw_filled_rounded_rectangle(float x1, float y1, float x2, float y2, float rx, float ry, Color color) => al_draw_filled_rounded_rectangle(x1, y1, x2, y2, rx, ry, color);
fn void draw_ellipse(float cx, float cy, float rx, float ry, Color color, float thickness = 1.0f) => al_draw_ellipse(cx, cy, rx, ry, color, thickness);
fn void draw_filled_ellipse(float cx, float cy, float rx, float ry, Color color) => al_draw_filled_ellipse(cx, cy, rx, ry, color);
fn void draw_circle(float cx, float cy, float r, Color color, float thickness = 1.0f) => al_draw_circle(cx, cy, r, color, thickness);
fn void draw_filled_circle(float cx, float cy, float r, Color color) => al_draw_filled_circle(cx, cy, r, color);
fn void draw_arc(float cx, float cy, float r, float start_theta, float delta_theta, Color color, float thickness = 1.0f) => al_draw_arc(cx, cy, r, start_theta, delta_theta, color, thickness);
fn void draw_elliptical_arc(float cx, float cy, float rx, float ry, float start_theta, float delta_theta, Color color, float thickness = 1.0f) => al_draw_elliptical_arc(cx, cy, rx, ry, start_theta, delta_theta, color, thickness);
fn void draw_pieslice(float cx, float cy, float r, float start_theta, float delta_theta, Color color, float thickness = 1.0f) => al_draw_pieslice(cx, cy, r, start_theta, delta_theta, color, thickness);
fn void draw_filled_pieslice(float cx, float cy, float r, float start_theta, float delta_theta, Color color) => al_draw_filled_pieslice(cx, cy, r, start_theta, delta_theta, color);
fn void draw_spline(float[8]* points, Color color, float thickness = 1.0f) => al_draw_spline((float*)points, color, thickness);
fn void draw_polyline(float* vertices, int stride, int count, LineJoin join, LineCap cap, Color color, float thickness = 1.0f, float miter_limit = 0.0f) => al_draw_polyline(vertices, stride, count, (int)join, (int)cap, color, thickness, miter_limit);
fn void draw_polygon(float* vertices, int count, LineJoin join, Color color, float thickness = 1.0f, float miter_limit = 0.0f) => al_draw_polygon(vertices, count, (int)join, color, thickness, miter_limit);
fn void draw_filled_polygon(float* vertices, int count, Color color) => al_draw_filled_polygon(vertices, count, color);
