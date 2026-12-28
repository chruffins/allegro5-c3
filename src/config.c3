// INI-style configuration file reader and writer.
module allegro5::config;

typedef Config = void*;
typedef ConfigSection = void*;
typedef ConfigEntry = void*;

faultdef CREATE_FAILED,
         LOAD_FAILED,
         SAVE_FAILED;

extern fn Config al_create_config() @cname("al_create_config");
extern fn void al_destroy_config(Config config) @cname("al_destroy_config");
extern fn void al_add_config_section(Config config, ZString name) @cname("al_add_config_section");
extern fn void al_set_config_value(Config config, ZString section, ZString key, ZString value) @cname("al_set_config_value");
extern fn void al_add_config_comment(Config config, ZString section, ZString comment) @cname("al_add_config_comment");
extern fn ZString al_get_config_value(Config config, ZString section, ZString key) @cname("al_get_config_value");
extern fn Config al_load_config_file(ZString filename) @cname("al_load_config_file");
extern fn bool al_save_config_file(ZString filename, Config config) @cname("al_save_config_file");
extern fn void al_merge_config_into(Config master, Config add) @cname("al_merge_config_into");
extern fn Config al_merge_config(Config cfg1, Config cfg2) @cname("al_merge_config");
extern fn bool al_remove_config_section(Config config, ZString section) @cname("al_remove_config_section");
extern fn bool al_remove_config_key(Config config, ZString section, ZString key) @cname("al_remove_config_key");
extern fn ZString al_get_first_config_section(Config config, ConfigSection** iterator) @cname("al_get_first_config_section");
extern fn ZString al_get_next_config_section(ConfigSection** iterator) @cname("al_get_next_config_section");
extern fn ZString al_get_first_config_entry(Config config, ZString section, ConfigEntry** iterator) @cname("al_get_first_config_entry");
extern fn ZString al_get_next_config_entry(ConfigEntry** iterator) @cname("al_get_next_config_entry");

fn Config? create()
{
    Config c = al_create_config();
    if ((void*)c == null) return CREATE_FAILED~;
    return c;
}

fn Config? load(ZString filename)
{
    Config c = al_load_config_file(filename);
    if ((void*)c == null) return LOAD_FAILED~;
    return c;
}

fn void Config.destroy(self) => al_destroy_config(self);
fn void Config.add_section(self, ZString name) => al_add_config_section(self, name);
fn void Config.set_value(self, ZString section, ZString key, ZString value) => al_set_config_value(self, section, key, value);
fn void Config.add_comment(self, ZString section, ZString comment) => al_add_config_comment(self, section, comment);
fn ZString Config.get_value(self, ZString section, ZString key) => al_get_config_value(self, section, key);
fn void? Config.save(self, ZString filename)
{
    if (!al_save_config_file(filename, self)) return SAVE_FAILED~;
}
fn void Config.merge_into(self, Config add) => al_merge_config_into(self, add);
fn Config Config.merge(self, Config other) => al_merge_config(self, other);
fn bool Config.remove_section(self, ZString section) => al_remove_config_section(self, section);
fn bool Config.remove_key(self, ZString section, ZString key) => al_remove_config_key(self, section, key);
