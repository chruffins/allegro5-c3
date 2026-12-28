// Filesystem entries, directory traversal, and file metadata.
module allegro5::filesystem;

import allegro5::file;

typedef FsEntry = void*;

faultdef CREATE_FAILED;

extern fn FsEntry al_create_fs_entry(ZString path) @cname("al_create_fs_entry");
extern fn void al_destroy_fs_entry(FsEntry e) @cname("al_destroy_fs_entry");
extern fn ZString al_get_fs_entry_name(FsEntry e) @cname("al_get_fs_entry_name");
extern fn bool al_update_fs_entry(FsEntry e) @cname("al_update_fs_entry");
extern fn uint al_get_fs_entry_mode(FsEntry e) @cname("al_get_fs_entry_mode");
extern fn long al_get_fs_entry_atime(FsEntry e) @cname("al_get_fs_entry_atime");
extern fn long al_get_fs_entry_mtime(FsEntry e) @cname("al_get_fs_entry_mtime");
extern fn long al_get_fs_entry_ctime(FsEntry e) @cname("al_get_fs_entry_ctime");
extern fn long al_get_fs_entry_size(FsEntry e) @cname("al_get_fs_entry_size");
extern fn bool al_fs_entry_exists(FsEntry e) @cname("al_fs_entry_exists");
extern fn bool al_remove_fs_entry(FsEntry e) @cname("al_remove_fs_entry");

extern fn bool al_open_directory(FsEntry e) @cname("al_open_directory");
extern fn FsEntry al_read_directory(FsEntry e) @cname("al_read_directory");
extern fn bool al_close_directory(FsEntry e) @cname("al_close_directory");

extern fn bool al_filename_exists(ZString path) @cname("al_filename_exists");
extern fn bool al_remove_filename(ZString path) @cname("al_remove_filename");
extern fn bool al_make_directory(ZString path) @cname("al_make_directory");
extern fn File al_open_fs_entry(FsEntry e, ZString mode) @cname("al_open_fs_entry");

fn FsEntry? create_entry(ZString path)
{
    FsEntry e = al_create_fs_entry(path);
    if ((void*)e == null) return CREATE_FAILED~;
    return e;
}

fn bool filename_exists(ZString path) => al_filename_exists(path);
fn bool remove_filename(ZString path) => al_remove_filename(path);
fn bool make_directory(ZString path) => al_make_directory(path);

fn void FsEntry.destroy(self) => al_destroy_fs_entry(self);
fn ZString FsEntry.name(self) => al_get_fs_entry_name(self);
fn bool FsEntry.update(self) => al_update_fs_entry(self);
fn uint FsEntry.mode(self) => al_get_fs_entry_mode(self);
fn long FsEntry.atime(self) => al_get_fs_entry_atime(self);
fn long FsEntry.mtime(self) => al_get_fs_entry_mtime(self);
fn long FsEntry.ctime(self) => al_get_fs_entry_ctime(self);
fn long FsEntry.size(self) => al_get_fs_entry_size(self);
fn bool FsEntry.exists(self) => al_fs_entry_exists(self);
fn bool FsEntry.remove(self) => al_remove_fs_entry(self);
fn bool FsEntry.open_dir(self) => al_open_directory(self);
fn FsEntry FsEntry.read_dir(self) => al_read_directory(self);
fn bool FsEntry.close_dir(self) => al_close_directory(self);
fn File FsEntry.open(self, ZString mode) => al_open_fs_entry(self, mode);

module allegro5::filesystem::mode;

const uint READ    = 1;
const uint WRITE   = 1 << 1;
const uint EXECUTE = 1 << 2;
const uint HIDDEN  = 1 << 3;
const uint ISFILE  = 1 << 4;
const uint ISDIR   = 1 << 5;
