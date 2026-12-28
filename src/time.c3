// Monotonic time queries, sleep, and wait timeouts.
module allegro5::time;

struct Timeout
{
    ulong pad1;
    ulong pad2;
}

extern fn double al_get_time() @cname("al_get_time");
extern fn void al_rest(double seconds) @cname("al_rest");
extern fn void al_init_timeout(Timeout* timeout, double seconds) @cname("al_init_timeout");

fn double now() => al_get_time();
fn void rest(double seconds) => al_rest(seconds);

fn Timeout timeout_after(double seconds)
{
    Timeout t;
    al_init_timeout(&t, seconds);
    return t;
}
