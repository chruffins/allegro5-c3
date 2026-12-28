// Top-level convenience module for allegro5-c3.
// Individual subsystems live under allegro5::<name>.
module allegro5;

import allegro5::system;
import allegro5::display;
import allegro5::color;
import allegro5::graphics;
import allegro5::primitives;
import allegro5::events;
import allegro5::keyboard;
import allegro5::mouse;
import allegro5::joystick;
import allegro5::touch;
import allegro5::timer;
import allegro5::time;
import allegro5::font;
import allegro5::ttf;
import allegro5::image;
import allegro5::audio;
import allegro5::acodec;
import allegro5::video;
import allegro5::dialog;

// Common initialization helpers
fn void? init() => system::init();
fn void uninstall() => system::uninstall();
fn bool is_installed() => system::is_installed();
fn uint version() => system::version();

fn void? install_keyboard() => keyboard::install();
fn void? install_mouse() => mouse::install();
fn void? install_joystick() => joystick::install();
fn void? install_touch_input() => touch::install();
fn void? install_audio() => audio::install();

fn void? init_primitives_addon() => primitives::init();
fn void? init_image_addon() => image::init();
fn void? init_font_addon() => font::init();
fn void? init_ttf_addon() => ttf::init();
fn void? init_acodec_addon() => acodec::init();
fn void? init_video_addon() => video::init();
fn void? init_native_dialog_addon() => dialog::init();

fn double get_time() => time::now();
fn void rest(double seconds) => time::rest(seconds);
