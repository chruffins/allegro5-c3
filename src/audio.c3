// Audio addon: voices, mixers, samples, sample instances, and audio streams.
module allegro5::audio;

import allegro5::events;

typedef Voice = void*;
typedef Mixer = void*;
typedef Sample = void*;
typedef SampleInstance = void*;
typedef AudioStream = void*;

faultdef INSTALL_FAILED,
         CREATE_FAILED,
         LOAD_FAILED,
         PLAY_FAILED;

constset AudioDepth : int
{
    INT8     = 0x00,
    INT16    = 0x01,
    INT24    = 0x02,
    FLOAT32  = 0x03,
    UNSIGNED = 0x08,
    UINT8    = 0x08,
    UINT16   = 0x09,
    UINT24   = 0x0A,
}

constset ChannelConf : int
{
    MONO   = 0x10,
    STEREO = 0x20,
    CH_3   = 0x30,
    CH_4   = 0x40,
    CH_5_1 = 0x51,
    CH_6_1 = 0x61,
    CH_7_1 = 0x71,
}

constset Playmode : int
{
    ONCE   = 0x100,
    LOOP   = 0x101,
    BIDIR  = 0x102,
}

constset MixerQuality : int
{
    POINT  = 0x110,
    LINEAR = 0x111,
    CUBIC  = 0x112,
}

alias MixerPostProcessCb = fn void(void* buf, uint samples, void* data);

const uint EVENT_AUDIO_STREAM_FRAGMENT = 513;
const uint EVENT_AUDIO_STREAM_FINISHED = 514;

// Driver lifecycle
extern fn bool al_install_audio() @cname("al_install_audio");
extern fn void al_uninstall_audio() @cname("al_uninstall_audio");
extern fn bool al_is_audio_installed() @cname("al_is_audio_installed");
extern fn uint al_get_allegro_audio_version() @cname("al_get_allegro_audio_version");
extern fn bool al_reserve_samples(int reserve_samples) @cname("al_reserve_samples");
extern fn Mixer al_get_default_mixer() @cname("al_get_default_mixer");
extern fn bool al_set_default_mixer(Mixer mixer) @cname("al_set_default_mixer");
extern fn bool al_restore_default_mixer() @cname("al_restore_default_mixer");
extern fn Voice al_get_default_voice() @cname("al_get_default_voice");
extern fn void al_set_default_voice(Voice voice) @cname("al_set_default_voice");

// Voice
extern fn Voice al_create_voice(uint freq, int depth, int chan_conf) @cname("al_create_voice");
extern fn void al_destroy_voice(Voice voice) @cname("al_destroy_voice");
extern fn bool al_attach_mixer_to_voice(Mixer mixer, Voice voice) @cname("al_attach_mixer_to_voice");
extern fn bool al_attach_sample_instance_to_voice(SampleInstance spl, Voice voice) @cname("al_attach_sample_instance_to_voice");
extern fn bool al_attach_audio_stream_to_voice(AudioStream stream, Voice voice) @cname("al_attach_audio_stream_to_voice");
extern fn void al_detach_voice(Voice voice) @cname("al_detach_voice");
extern fn uint al_get_voice_frequency(Voice voice) @cname("al_get_voice_frequency");
extern fn uint al_get_voice_position(Voice voice) @cname("al_get_voice_position");
extern fn bool al_get_voice_playing(Voice voice) @cname("al_get_voice_playing");
extern fn bool al_set_voice_playing(Voice voice, bool val) @cname("al_set_voice_playing");

// Mixer
extern fn Mixer al_create_mixer(uint freq, int depth, int chan_conf) @cname("al_create_mixer");
extern fn void al_destroy_mixer(Mixer mixer) @cname("al_destroy_mixer");
extern fn bool al_attach_mixer_to_mixer(Mixer stream, Mixer mixer) @cname("al_attach_mixer_to_mixer");
extern fn bool al_attach_sample_instance_to_mixer(SampleInstance spl, Mixer mixer) @cname("al_attach_sample_instance_to_mixer");
extern fn bool al_attach_audio_stream_to_mixer(AudioStream stream, Mixer mixer) @cname("al_attach_audio_stream_to_mixer");
extern fn bool al_detach_mixer(Mixer mixer) @cname("al_detach_mixer");
extern fn float al_get_mixer_gain(Mixer mixer) @cname("al_get_mixer_gain");
extern fn bool al_set_mixer_gain(Mixer mixer, float gain) @cname("al_set_mixer_gain");
extern fn bool al_set_mixer_quality(Mixer mixer, int quality) @cname("al_set_mixer_quality");
extern fn bool al_set_mixer_postprocess_callback(Mixer mixer, MixerPostProcessCb cb, void* data) @cname("al_set_mixer_postprocess_callback");
extern fn bool al_get_mixer_playing(Mixer mixer) @cname("al_get_mixer_playing");
extern fn bool al_set_mixer_playing(Mixer mixer, bool val) @cname("al_set_mixer_playing");

// Sample
extern fn Sample al_load_sample(ZString filename) @cname("al_load_sample");
extern fn void al_destroy_sample(Sample spl) @cname("al_destroy_sample");
extern fn bool al_play_sample(Sample data, float gain, float pan, float speed, int loop, void* ret_id) @cname("al_play_sample");
extern fn void al_stop_samples() @cname("al_stop_samples");
extern fn uint al_get_sample_frequency(Sample spl) @cname("al_get_sample_frequency");
extern fn uint al_get_sample_length(Sample spl) @cname("al_get_sample_length");

// Sample instance
extern fn SampleInstance al_create_sample_instance(Sample data) @cname("al_create_sample_instance");
extern fn void al_destroy_sample_instance(SampleInstance spl) @cname("al_destroy_sample_instance");
extern fn bool al_play_sample_instance(SampleInstance spl) @cname("al_play_sample_instance");
extern fn bool al_stop_sample_instance(SampleInstance spl) @cname("al_stop_sample_instance");
extern fn bool al_get_sample_instance_playing(SampleInstance spl) @cname("al_get_sample_instance_playing");
extern fn bool al_set_sample_instance_playing(SampleInstance spl, bool val) @cname("al_set_sample_instance_playing");
extern fn float al_get_sample_instance_gain(SampleInstance spl) @cname("al_get_sample_instance_gain");
extern fn bool al_set_sample_instance_gain(SampleInstance spl, float val) @cname("al_set_sample_instance_gain");
extern fn float al_get_sample_instance_pan(SampleInstance spl) @cname("al_get_sample_instance_pan");
extern fn bool al_set_sample_instance_pan(SampleInstance spl, float val) @cname("al_set_sample_instance_pan");
extern fn float al_get_sample_instance_speed(SampleInstance spl) @cname("al_get_sample_instance_speed");
extern fn bool al_set_sample_instance_speed(SampleInstance spl, float val) @cname("al_set_sample_instance_speed");
extern fn bool al_set_sample_instance_playmode(SampleInstance spl, int val) @cname("al_set_sample_instance_playmode");
extern fn bool al_detach_sample_instance(SampleInstance spl) @cname("al_detach_sample_instance");

// Audio stream
extern fn AudioStream al_load_audio_stream(ZString filename, usz buffer_count, uint samples) @cname("al_load_audio_stream");
extern fn void al_destroy_audio_stream(AudioStream stream) @cname("al_destroy_audio_stream");
extern fn bool al_detach_audio_stream(AudioStream stream) @cname("al_detach_audio_stream");
extern fn bool al_set_audio_stream_playing(AudioStream stream, bool val) @cname("al_set_audio_stream_playing");
extern fn bool al_get_audio_stream_playing(AudioStream stream) @cname("al_get_audio_stream_playing");
extern fn float al_get_audio_stream_gain(AudioStream stream) @cname("al_get_audio_stream_gain");
extern fn bool al_set_audio_stream_gain(AudioStream stream, float val) @cname("al_set_audio_stream_gain");
extern fn float al_get_audio_stream_pan(AudioStream stream) @cname("al_get_audio_stream_pan");
extern fn bool al_set_audio_stream_pan(AudioStream stream, float val) @cname("al_set_audio_stream_pan");
extern fn float al_get_audio_stream_speed(AudioStream stream) @cname("al_get_audio_stream_speed");
extern fn bool al_set_audio_stream_speed(AudioStream stream, float val) @cname("al_set_audio_stream_speed");
extern fn bool al_set_audio_stream_playmode(AudioStream stream, int val) @cname("al_set_audio_stream_playmode");
extern fn double al_get_audio_stream_position_secs(AudioStream stream) @cname("al_get_audio_stream_position_secs");
extern fn double al_get_audio_stream_length_secs(AudioStream stream) @cname("al_get_audio_stream_length_secs");
extern fn bool al_seek_audio_stream_secs(AudioStream stream, double time) @cname("al_seek_audio_stream_secs");
extern fn EventSource al_get_audio_stream_event_source(AudioStream stream) @cname("al_get_audio_stream_event_source");

// Idiomatic API
fn void? install()
{
    if (!al_install_audio()) return INSTALL_FAILED~;
}

fn void uninstall() => al_uninstall_audio();
fn bool is_installed() => al_is_audio_installed();
fn uint addon_version() => al_get_allegro_audio_version();
fn bool reserve_samples(int n) => al_reserve_samples(n);
fn Mixer default_mixer() => al_get_default_mixer();
fn bool set_default_mixer(Mixer mixer) => al_set_default_mixer(mixer);
fn bool restore_default_mixer() => al_restore_default_mixer();
fn Voice default_voice() => al_get_default_voice();
fn void set_default_voice(Voice voice) => al_set_default_voice(voice);
fn void stop_samples() => al_stop_samples();

fn Voice? create_voice(uint freq, AudioDepth depth, ChannelConf ch)
{
    Voice v = al_create_voice(freq, (int)depth, (int)ch);
    if ((void*)v == null) return CREATE_FAILED~;
    return v;
}

fn void Voice.destroy(self) => al_destroy_voice(self);
fn bool Voice.attach_mixer(self, Mixer mixer) => al_attach_mixer_to_voice(mixer, self);
fn bool Voice.attach_sample_instance(self, SampleInstance spl) => al_attach_sample_instance_to_voice(spl, self);
fn bool Voice.attach_stream(self, AudioStream stream) => al_attach_audio_stream_to_voice(stream, self);
fn void Voice.detach(self) => al_detach_voice(self);
fn uint Voice.frequency(self) => al_get_voice_frequency(self);
fn uint Voice.position(self) => al_get_voice_position(self);
fn bool Voice.is_playing(self) => al_get_voice_playing(self);
fn bool Voice.set_playing(self, bool val) => al_set_voice_playing(self, val);

fn Mixer? create_mixer(uint freq, AudioDepth depth, ChannelConf ch)
{
    Mixer m = al_create_mixer(freq, (int)depth, (int)ch);
    if ((void*)m == null) return CREATE_FAILED~;
    return m;
}

fn void Mixer.destroy(self) => al_destroy_mixer(self);
fn bool Mixer.attach_mixer(self, Mixer child) => al_attach_mixer_to_mixer(child, self);
fn bool Mixer.attach_sample_instance(self, SampleInstance spl) => al_attach_sample_instance_to_mixer(spl, self);
fn bool Mixer.attach_stream(self, AudioStream stream) => al_attach_audio_stream_to_mixer(stream, self);
fn bool Mixer.detach(self) => al_detach_mixer(self);
fn float Mixer.gain(self) => al_get_mixer_gain(self);
fn bool Mixer.set_gain(self, float g) => al_set_mixer_gain(self, g);
fn bool Mixer.set_quality(self, MixerQuality q) => al_set_mixer_quality(self, (int)q);
fn bool Mixer.set_postprocess_callback(self, MixerPostProcessCb cb, void* data) => al_set_mixer_postprocess_callback(self, cb, data);
fn bool Mixer.is_playing(self) => al_get_mixer_playing(self);
fn bool Mixer.set_playing(self, bool val) => al_set_mixer_playing(self, val);

fn Sample? load_sample(ZString filename)
{
    Sample s = al_load_sample(filename);
    if ((void*)s == null) return LOAD_FAILED~;
    return s;
}

fn void Sample.destroy(self) => al_destroy_sample(self);
fn bool Sample.play(self, float gain = 1.0f, float pan = 0.0f, float speed = 1.0f, Playmode mode = Playmode.ONCE) => al_play_sample(self, gain, pan, speed, (int)mode, null);
fn uint Sample.frequency(self) => al_get_sample_frequency(self);
fn uint Sample.length(self) => al_get_sample_length(self);

fn SampleInstance? create_sample_instance(Sample sample)
{
    SampleInstance si = al_create_sample_instance(sample);
    if ((void*)si == null) return CREATE_FAILED~;
    return si;
}

fn void SampleInstance.destroy(self) => al_destroy_sample_instance(self);
fn bool SampleInstance.play(self) => al_play_sample_instance(self);
fn bool SampleInstance.stop(self) => al_stop_sample_instance(self);
fn bool SampleInstance.is_playing(self) => al_get_sample_instance_playing(self);
fn bool SampleInstance.set_playing(self, bool val) => al_set_sample_instance_playing(self, val);
fn float SampleInstance.gain(self) => al_get_sample_instance_gain(self);
fn bool SampleInstance.set_gain(self, float val) => al_set_sample_instance_gain(self, val);
fn float SampleInstance.pan(self) => al_get_sample_instance_pan(self);
fn bool SampleInstance.set_pan(self, float val) => al_set_sample_instance_pan(self, val);
fn float SampleInstance.speed(self) => al_get_sample_instance_speed(self);
fn bool SampleInstance.set_speed(self, float val) => al_set_sample_instance_speed(self, val);
fn bool SampleInstance.set_playmode(self, Playmode mode) => al_set_sample_instance_playmode(self, (int)mode);
fn bool SampleInstance.detach(self) => al_detach_sample_instance(self);

fn AudioStream? load_stream(ZString filename, usz buffer_count = 4, uint samples = 2048)
{
    AudioStream s = al_load_audio_stream(filename, buffer_count, samples);
    if ((void*)s == null) return LOAD_FAILED~;
    return s;
}

fn void AudioStream.destroy(self) => al_destroy_audio_stream(self);
fn bool AudioStream.detach(self) => al_detach_audio_stream(self);
fn bool AudioStream.is_playing(self) => al_get_audio_stream_playing(self);
fn bool AudioStream.set_playing(self, bool val) => al_set_audio_stream_playing(self, val);
fn float AudioStream.gain(self) => al_get_audio_stream_gain(self);
fn bool AudioStream.set_gain(self, float val) => al_set_audio_stream_gain(self, val);
fn float AudioStream.pan(self) => al_get_audio_stream_pan(self);
fn bool AudioStream.set_pan(self, float val) => al_set_audio_stream_pan(self, val);
fn float AudioStream.speed(self) => al_get_audio_stream_speed(self);
fn bool AudioStream.set_speed(self, float val) => al_set_audio_stream_speed(self, val);
fn bool AudioStream.set_playmode(self, Playmode mode) => al_set_audio_stream_playmode(self, (int)mode);
fn double AudioStream.position_secs(self) => al_get_audio_stream_position_secs(self);
fn double AudioStream.length_secs(self) => al_get_audio_stream_length_secs(self);
fn bool AudioStream.seek_secs(self, double secs) => al_seek_audio_stream_secs(self, secs);
fn EventSource AudioStream.event_source(self) => al_get_audio_stream_event_source(self);
