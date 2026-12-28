// High-resolution timers and unit conversion helpers.
module allegro5::timer;

import allegro5::events;

typedef Timer = void*;

faultdef CREATE_FAILED;

fn double usecs_to_secs(double x) @inline => x / 1_000_000.0;
fn double msecs_to_secs(double x) @inline => x / 1_000.0;
fn double bps_to_secs(double x) @inline => 1.0 / x;
fn double bpm_to_secs(double x) @inline => 60.0 / x;

extern fn Timer al_create_timer(double speed_secs) @cname("al_create_timer");
extern fn void al_destroy_timer(Timer timer) @cname("al_destroy_timer");
extern fn void al_start_timer(Timer timer) @cname("al_start_timer");
extern fn void al_stop_timer(Timer timer) @cname("al_stop_timer");
extern fn void al_resume_timer(Timer timer) @cname("al_resume_timer");
extern fn bool al_get_timer_started(Timer timer) @cname("al_get_timer_started");
extern fn double al_get_timer_speed(Timer timer) @cname("al_get_timer_speed");
extern fn void al_set_timer_speed(Timer timer, double speed_secs) @cname("al_set_timer_speed");
extern fn long al_get_timer_count(Timer timer) @cname("al_get_timer_count");
extern fn void al_set_timer_count(Timer timer, long count) @cname("al_set_timer_count");
extern fn void al_add_timer_count(Timer timer, long diff) @cname("al_add_timer_count");
extern fn EventSource al_get_timer_event_source(Timer timer) @cname("al_get_timer_event_source");

fn Timer? create(double speed_secs)
{
    Timer t = al_create_timer(speed_secs);
    if ((void*)t == null) return CREATE_FAILED~;
    return t;
}

fn void Timer.destroy(self) => al_destroy_timer(self);
fn void Timer.start(self) => al_start_timer(self);
fn void Timer.stop(self) => al_stop_timer(self);
fn void Timer.resume(self) => al_resume_timer(self);
fn bool Timer.is_started(self) => al_get_timer_started(self);
fn double Timer.speed(self) => al_get_timer_speed(self);
fn void Timer.set_speed(self, double speed_secs) => al_set_timer_speed(self, speed_secs);
fn long Timer.count(self) => al_get_timer_count(self);
fn void Timer.set_count(self, long count) => al_set_timer_count(self, count);
fn void Timer.add_count(self, long diff) => al_add_timer_count(self, diff);
fn EventSource Timer.event_source(self) => al_get_timer_event_source(self);
