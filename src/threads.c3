// Portable threads, mutexes, and condition variables.
module allegro5::threads;

import allegro5::time;

typedef Thread = void*;
typedef Mutex = void*;
typedef Cond = void*;

faultdef CREATE_FAILED;

alias ThreadProc = fn void*(Thread thread, void* arg);
alias DetachedThreadProc = fn void*(void* arg);

extern fn Thread al_create_thread(ThreadProc proc, void* arg) @cname("al_create_thread");
extern fn void al_start_thread(Thread outer) @cname("al_start_thread");
extern fn void al_join_thread(Thread outer, void** ret_value) @cname("al_join_thread");
extern fn void al_set_thread_should_stop(Thread outer) @cname("al_set_thread_should_stop");
extern fn bool al_get_thread_should_stop(Thread outer) @cname("al_get_thread_should_stop");
extern fn void al_destroy_thread(Thread thread) @cname("al_destroy_thread");
extern fn void al_run_detached_thread(DetachedThreadProc proc, void* arg) @cname("al_run_detached_thread");

extern fn Mutex al_create_mutex() @cname("al_create_mutex");
extern fn Mutex al_create_mutex_recursive() @cname("al_create_mutex_recursive");
extern fn void al_lock_mutex(Mutex mutex) @cname("al_lock_mutex");
extern fn void al_unlock_mutex(Mutex mutex) @cname("al_unlock_mutex");
extern fn void al_destroy_mutex(Mutex mutex) @cname("al_destroy_mutex");

extern fn Cond al_create_cond() @cname("al_create_cond");
extern fn void al_destroy_cond(Cond cond) @cname("al_destroy_cond");
extern fn void al_wait_cond(Cond cond, Mutex mutex) @cname("al_wait_cond");
extern fn int al_wait_cond_until(Cond cond, Mutex mutex, Timeout* timeout) @cname("al_wait_cond_until");
extern fn void al_broadcast_cond(Cond cond) @cname("al_broadcast_cond");
extern fn void al_signal_cond(Cond cond) @cname("al_signal_cond");

fn Thread? create_thread(ThreadProc proc, void* arg = null)
{
    Thread t = al_create_thread(proc, arg);
    if ((void*)t == null) return CREATE_FAILED~;
    return t;
}

fn void Thread.start(self) => al_start_thread(self);
fn void Thread.join(self, void** ret_value = null) => al_join_thread(self, ret_value);
fn void Thread.set_should_stop(self) => al_set_thread_should_stop(self);
fn bool Thread.should_stop(self) => al_get_thread_should_stop(self);
fn void Thread.destroy(self) => al_destroy_thread(self);

fn Mutex? create_mutex()
{
    Mutex m = al_create_mutex();
    if ((void*)m == null) return CREATE_FAILED~;
    return m;
}

fn Mutex? create_mutex_recursive()
{
    Mutex m = al_create_mutex_recursive();
    if ((void*)m == null) return CREATE_FAILED~;
    return m;
}

fn void Mutex.lock(self) => al_lock_mutex(self);
fn void Mutex.unlock(self) => al_unlock_mutex(self);
fn void Mutex.destroy(self) => al_destroy_mutex(self);

fn Cond? create_cond()
{
    Cond c = al_create_cond();
    if ((void*)c == null) return CREATE_FAILED~;
    return c;
}

fn void Cond.destroy(self) => al_destroy_cond(self);
fn void Cond.wait(self, Mutex mutex) => al_wait_cond(self, mutex);
fn bool Cond.wait_until(self, Mutex mutex, Timeout* timeout) => al_wait_cond_until(self, mutex, timeout) == 0;
fn void Cond.broadcast(self) => al_broadcast_cond(self);
fn void Cond.signal(self) => al_signal_cond(self);
