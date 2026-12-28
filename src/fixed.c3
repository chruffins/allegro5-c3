// 16.16 fixed-point type and conversion helpers.
module allegro5::fixed;

typedef Fixed = int;

const Fixed PI_256 = (Fixed)128;

fn Fixed from_int(int x) @inline => (Fixed)(x << 16);
fn int to_int(Fixed x) @inline => (int)x >> 16;
fn Fixed from_float(float x) @inline => (Fixed)(int)(x * 65536.0f + (x < 0.0f ? -0.5f : 0.5f));
fn float to_float(Fixed x) @inline => (float)(int)x / 65536.0f;
fn Fixed from_double(double x) @inline => (Fixed)(int)(x * 65536.0 + (x < 0.0 ? -0.5 : 0.5));
fn double to_double(Fixed x) @inline => (double)(int)x / 65536.0;

extern fn Fixed al_fixsqrt(Fixed x) @cname("al_fixsqrt");
extern fn Fixed al_fixhypot(Fixed x, Fixed y) @cname("al_fixhypot");
extern fn Fixed al_fixatan(Fixed x) @cname("al_fixatan");
extern fn Fixed al_fixatan2(Fixed y, Fixed x) @cname("al_fixatan2");

fn Fixed Fixed.sqrt(self) => al_fixsqrt(self);
fn Fixed Fixed.atan(self) => al_fixatan(self);
fn Fixed hypot(Fixed x, Fixed y) => al_fixhypot(x, y);
fn Fixed atan2(Fixed y, Fixed x) => al_fixatan2(y, x);
