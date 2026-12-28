// Miscellaneous utilities: CPU info, error numbers, and state save/restore.
module allegro5::misc;

/// Opaque storage matching `ALLEGRO_STATE` (1024 bytes).
struct State
{
    char[1024] tls;
}

extern fn void al_store_state(State* state, int flags) @cname("al_store_state");
extern fn void al_restore_state(State* state) @cname("al_restore_state");

extern fn int al_get_errno() @cname("al_get_errno");
extern fn void al_set_errno(int errnum) @cname("al_set_errno");

extern fn int al_get_cpu_count() @cname("al_get_cpu_count");
extern fn int al_get_ram_size() @cname("al_get_ram_size");

fn void State.store(State* self, int flags) => al_store_state(self, flags);
fn void State.restore(State* self) => al_restore_state(self);

fn int get_errno() => al_get_errno();
fn void set_errno(int errnum) => al_set_errno(errnum);
fn int cpu_count() => al_get_cpu_count();
fn int ram_size_mb() => al_get_ram_size();

module allegro5::misc::state_flags;

const int NEW_DISPLAY_PARAMETERS = 0x0001;
const int NEW_BITMAP_PARAMETERS  = 0x0002;
const int DISPLAY                = 0x0004;
const int TARGET_BITMAP          = 0x0008;
const int BLENDER                = 0x0010;
const int NEW_FILE_INTERFACE     = 0x0020;
const int TRANSFORM              = 0x0040;
const int PROJECTION_TRANSFORM   = 0x0080;
const int BITMAP                 = TARGET_BITMAP | NEW_BITMAP_PARAMETERS;
const int ALL                    = 0xffff;
