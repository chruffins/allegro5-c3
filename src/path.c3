// Portable filesystem path manipulation.
module allegro5::path;

typedef Path = void*;

faultdef CREATE_FAILED;

const char NATIVE_PATH_SEP = '\\';
const char NATIVE_DRIVE_SEP = ':';

extern fn Path al_create_path(ZString str) @cname("al_create_path");
extern fn Path al_create_path_for_directory(ZString str) @cname("al_create_path_for_directory");
extern fn Path al_clone_path(Path path) @cname("al_clone_path");
extern fn void al_destroy_path(Path path) @cname("al_destroy_path");

extern fn int al_get_path_num_components(Path path) @cname("al_get_path_num_components");
extern fn ZString al_get_path_component(Path path, int i) @cname("al_get_path_component");
extern fn void al_replace_path_component(Path path, int i, ZString s) @cname("al_replace_path_component");
extern fn void al_remove_path_component(Path path, int i) @cname("al_remove_path_component");
extern fn void al_insert_path_component(Path path, int i, ZString s) @cname("al_insert_path_component");
extern fn ZString al_get_path_tail(Path path) @cname("al_get_path_tail");
extern fn void al_drop_path_tail(Path path) @cname("al_drop_path_tail");
extern fn void al_append_path_component(Path path, ZString s) @cname("al_append_path_component");
extern fn bool al_join_paths(Path path, Path tail) @cname("al_join_paths");
extern fn bool al_rebase_path(Path head, Path tail) @cname("al_rebase_path");
extern fn ZString al_path_cstr(Path path, char delim) @cname("al_path_cstr");
extern fn void al_set_path_drive(Path path, ZString drive) @cname("al_set_path_drive");
extern fn ZString al_get_path_drive(Path path) @cname("al_get_path_drive");
extern fn void al_set_path_filename(Path path, ZString filename) @cname("al_set_path_filename");
extern fn ZString al_get_path_filename(Path path) @cname("al_get_path_filename");
extern fn ZString al_get_path_extension(Path path) @cname("al_get_path_extension");
extern fn bool al_set_path_extension(Path path, ZString extension) @cname("al_set_path_extension");
extern fn ZString al_get_path_basename(Path path) @cname("al_get_path_basename");
extern fn bool al_make_path_canonical(Path path) @cname("al_make_path_canonical");

fn Path? create(ZString str)
{
    Path p = al_create_path(str);
    if ((void*)p == null) return CREATE_FAILED~;
    return p;
}

fn Path? create_for_directory(ZString str)
{
    Path p = al_create_path_for_directory(str);
    if ((void*)p == null) return CREATE_FAILED~;
    return p;
}

fn Path Path.clone(self) => al_clone_path(self);
fn void Path.destroy(self) => al_destroy_path(self);
fn int Path.num_components(self) => al_get_path_num_components(self);
fn ZString Path.component(self, int i) => al_get_path_component(self, i);
fn void Path.replace_component(self, int i, ZString s) => al_replace_path_component(self, i, s);
fn void Path.remove_component(self, int i) => al_remove_path_component(self, i);
fn void Path.insert_component(self, int i, ZString s) => al_insert_path_component(self, i, s);
fn ZString Path.tail(self) => al_get_path_tail(self);
fn void Path.drop_tail(self) => al_drop_path_tail(self);
fn void Path.append_component(self, ZString s) => al_append_path_component(self, s);
fn bool Path.join(self, Path tail) => al_join_paths(self, tail);
fn bool Path.rebase(self, Path head) => al_rebase_path(head, self);
fn ZString Path.cstr(self, char delim = NATIVE_PATH_SEP) => al_path_cstr(self, delim);
fn void Path.set_drive(self, ZString drive) => al_set_path_drive(self, drive);
fn ZString Path.drive(self) => al_get_path_drive(self);
fn void Path.set_filename(self, ZString filename) => al_set_path_filename(self, filename);
fn ZString Path.filename(self) => al_get_path_filename(self);
fn ZString Path.extension(self) => al_get_path_extension(self);
fn bool Path.set_extension(self, ZString ext) => al_set_path_extension(self, ext);
fn ZString Path.basename(self) => al_get_path_basename(self);
fn bool Path.make_canonical(self) => al_make_path_canonical(self);
