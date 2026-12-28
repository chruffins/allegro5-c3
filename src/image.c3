// Image addon initialization (PNG, JPEG, BMP, TGA, etc. loaders).
module allegro5::image;

faultdef INIT_FAILED;

extern fn bool al_init_image_addon() @cname("al_init_image_addon");
extern fn bool al_is_image_addon_initialized() @cname("al_is_image_addon_initialized");
extern fn void al_shutdown_image_addon() @cname("al_shutdown_image_addon");
extern fn uint al_get_allegro_image_version() @cname("al_get_allegro_image_version");

fn void? init()
{
    if (!al_init_image_addon()) return INIT_FAILED~;
}

fn bool is_initialized() => al_is_image_addon_initialized();
fn void shutdown() => al_shutdown_image_addon();
fn uint addon_version() => al_get_allegro_image_version();
