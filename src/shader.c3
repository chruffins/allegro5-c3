// Programmable-pipeline shaders and uniform setters.
module allegro5::shader;

import allegro5::graphics;
import allegro5::transform;

typedef Shader = void*;

faultdef CREATE_FAILED,
         ATTACH_FAILED,
         BUILD_FAILED;

constset ShaderType : int
{
    VERTEX = 1,
    PIXEL  = 2,
}

constset ShaderPlatform : int
{
    AUTO          = 0,
    GLSL          = 1,
    HLSL          = 2,
    AUTO_MINIMAL  = 3,
    GLSL_MINIMAL  = 4,
    HLSL_MINIMAL  = 5,
    HLSL_SM_3_0   = 6,
}

extern fn Shader al_create_shader(int platform) @cname("al_create_shader");
extern fn bool al_attach_shader_source(Shader shader, int type, ZString source) @cname("al_attach_shader_source");
extern fn bool al_attach_shader_source_file(Shader shader, int type, ZString filename) @cname("al_attach_shader_source_file");
extern fn bool al_build_shader(Shader shader) @cname("al_build_shader");
extern fn ZString al_get_shader_log(Shader shader) @cname("al_get_shader_log");
extern fn int al_get_shader_platform(Shader shader) @cname("al_get_shader_platform");
extern fn bool al_use_shader(Shader shader) @cname("al_use_shader");
extern fn void al_destroy_shader(Shader shader) @cname("al_destroy_shader");

extern fn bool al_set_shader_sampler(ZString name, Bitmap bitmap, int unit) @cname("al_set_shader_sampler");
extern fn bool al_set_shader_matrix(ZString name, Transform* matrix) @cname("al_set_shader_matrix");
extern fn bool al_set_shader_int(ZString name, int i) @cname("al_set_shader_int");
extern fn bool al_set_shader_float(ZString name, float f) @cname("al_set_shader_float");
extern fn bool al_set_shader_int_vector(ZString name, int num_components, int* i, int num_elems) @cname("al_set_shader_int_vector");
extern fn bool al_set_shader_float_vector(ZString name, int num_components, float* f, int num_elems) @cname("al_set_shader_float_vector");
extern fn bool al_set_shader_bool(ZString name, bool b) @cname("al_set_shader_bool");
extern fn ZString al_get_default_shader_source(int platform, int type) @cname("al_get_default_shader_source");

fn Shader? create(ShaderPlatform platform = ShaderPlatform.AUTO)
{
    Shader s = al_create_shader((int)platform);
    if ((void*)s == null) return CREATE_FAILED~;
    return s;
}

fn void use_none() => al_use_shader((Shader)null);
fn bool set_sampler(ZString name, Bitmap bitmap, int unit) => al_set_shader_sampler(name, bitmap, unit);
fn bool set_matrix(ZString name, Transform* matrix) => al_set_shader_matrix(name, matrix);
fn bool set_int(ZString name, int v) => al_set_shader_int(name, v);
fn bool set_float(ZString name, float v) => al_set_shader_float(name, v);
fn bool set_bool(ZString name, bool v) => al_set_shader_bool(name, v);
fn bool set_int_vector(ZString name, int num_components, int* data, int num_elems) => al_set_shader_int_vector(name, num_components, data, num_elems);
fn bool set_float_vector(ZString name, int num_components, float* data, int num_elems) => al_set_shader_float_vector(name, num_components, data, num_elems);
fn ZString default_source(ShaderPlatform platform, ShaderType type) => al_get_default_shader_source((int)platform, (int)type);

fn void Shader.destroy(self) => al_destroy_shader(self);
fn void? Shader.attach_source(self, ShaderType type, ZString source)
{
    if (!al_attach_shader_source(self, (int)type, source)) return ATTACH_FAILED~;
}
fn void? Shader.attach_source_file(self, ShaderType type, ZString filename)
{
    if (!al_attach_shader_source_file(self, (int)type, filename)) return ATTACH_FAILED~;
}
fn void? Shader.build(self)
{
    if (!al_build_shader(self)) return BUILD_FAILED~;
}
fn ZString Shader.log(self) => al_get_shader_log(self);
fn ShaderPlatform Shader.platform(self) => (ShaderPlatform)al_get_shader_platform(self);
fn bool Shader.use(self) => al_use_shader(self);
