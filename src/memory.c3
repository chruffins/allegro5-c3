// Allegro memory allocation wrappers (useful when freeing Allegro-owned buffers).
module allegro5::memory;

extern fn void* al_malloc_with_context(usz n, int line, ZString file, ZString func) @cname("al_malloc_with_context");
extern fn void al_free_with_context(void* ptr, int line, ZString file, ZString func) @cname("al_free_with_context");
extern fn void* al_realloc_with_context(void* ptr, usz n, int line, ZString file, ZString func) @cname("al_realloc_with_context");
extern fn void* al_calloc_with_context(usz count, usz n, int line, ZString file, ZString func) @cname("al_calloc_with_context");

fn void* malloc(usz n) @inline => al_malloc_with_context(n, 0, "allegro5-c3", "malloc");
fn void free(void* ptr) @inline => al_free_with_context(ptr, 0, "allegro5-c3", "free");
fn void* realloc(void* ptr, usz n) @inline => al_realloc_with_context(ptr, n, 0, "allegro5-c3", "realloc");
fn void* calloc(usz count, usz n) @inline => al_calloc_with_context(count, n, 0, "allegro5-c3", "calloc");
