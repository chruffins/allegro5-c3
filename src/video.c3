// Video playback addon (Ogg Theora/Vorbis).
module allegro5::video;

import allegro5::audio;
import allegro5::events;
import allegro5::graphics;

typedef Video = void*;

faultdef INIT_FAILED,
         OPEN_FAILED;

constset VideoPositionType : int
{
    ACTUAL       = 0,
    VIDEO_DECODE = 1,
    AUDIO_DECODE = 2,
}

const uint EVENT_VIDEO_FRAME_SHOW = 550;
const uint EVENT_VIDEO_FINISHED   = 551;

extern fn bool al_init_video_addon() @cname("al_init_video_addon");
extern fn bool al_is_video_addon_initialized() @cname("al_is_video_addon_initialized");
extern fn void al_shutdown_video_addon() @cname("al_shutdown_video_addon");
extern fn uint al_get_allegro_video_version() @cname("al_get_allegro_video_version");

extern fn Video al_open_video(ZString filename) @cname("al_open_video");
extern fn void al_close_video(Video video) @cname("al_close_video");
extern fn void al_start_video(Video video, Mixer mixer) @cname("al_start_video");
extern fn void al_start_video_with_voice(Video video, Voice voice) @cname("al_start_video_with_voice");
extern fn EventSource al_get_video_event_source(Video video) @cname("al_get_video_event_source");
extern fn void al_set_video_playing(Video video, bool play) @cname("al_set_video_playing");
extern fn bool al_is_video_playing(Video video) @cname("al_is_video_playing");
extern fn double al_get_video_audio_rate(Video video) @cname("al_get_video_audio_rate");
extern fn double al_get_video_fps(Video video) @cname("al_get_video_fps");
extern fn float al_get_video_scaled_width(Video video) @cname("al_get_video_scaled_width");
extern fn float al_get_video_scaled_height(Video video) @cname("al_get_video_scaled_height");
extern fn Bitmap al_get_video_frame(Video video) @cname("al_get_video_frame");
extern fn double al_get_video_position(Video video, int which) @cname("al_get_video_position");
extern fn bool al_seek_video(Video video, double pos_in_seconds) @cname("al_seek_video");

fn void? init()
{
    if (!al_init_video_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_video_addon_initialized();
fn void shutdown() => al_shutdown_video_addon();
fn uint addon_version() => al_get_allegro_video_version();

fn Video? open(ZString filename)
{
    Video v = al_open_video(filename);
    if ((void*)v == null) return OPEN_FAILED~;
    return v;
}

fn void Video.close(self) => al_close_video(self);
fn void Video.start(self, Mixer mixer) => al_start_video(self, mixer);
fn void Video.start_with_voice(self, Voice voice) => al_start_video_with_voice(self, voice);
fn EventSource Video.event_source(self) => al_get_video_event_source(self);
fn void Video.set_playing(self, bool play) => al_set_video_playing(self, play);
fn bool Video.is_playing(self) => al_is_video_playing(self);
fn double Video.audio_rate(self) => al_get_video_audio_rate(self);
fn double Video.fps(self) => al_get_video_fps(self);
fn float Video.scaled_width(self) => al_get_video_scaled_width(self);
fn float Video.scaled_height(self) => al_get_video_scaled_height(self);
fn Bitmap Video.frame(self) => al_get_video_frame(self);
fn double Video.position(self, VideoPositionType which = VideoPositionType.ACTUAL) => al_get_video_position(self, (int)which);
fn bool Video.seek(self, double secs) => al_seek_video(self, secs);
