// Audio codec addon (WAV, FLAC, OGG, Opus, MP3, etc.).
module allegro5::acodec;

faultdef INIT_FAILED;

extern fn bool al_init_acodec_addon() @cname("al_init_acodec_addon");
extern fn bool al_is_acodec_addon_initialized() @cname("al_is_acodec_addon_initialized");
extern fn uint al_get_allegro_acodec_version() @cname("al_get_allegro_acodec_version");

fn void? init()
{
    if (!al_init_acodec_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_acodec_addon_initialized();
fn uint addon_version() => al_get_allegro_acodec_version();
