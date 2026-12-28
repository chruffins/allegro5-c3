module allegro5::smoke_test;

import allegro5;
import allegro5::system;
import allegro5::color;
import allegro5::display;
import allegro5::events;
import allegro5::keyboard;
import allegro5::mouse;
import allegro5::timer;
import allegro5::time;
import allegro5::transform;
import allegro5::config;
import allegro5::path;
import allegro5::utf8;
import allegro5::fixed;
import allegro5::misc;

fn void test_color_helpers() @test
{
    Color c = color::rgb(255, 128, 0);
    assert(c.r == 1.0f);
    assert(c.a == 1.0f);
    assert(color::BLACK.r == 0.0f);
    assert(color::WHITE.g == 1.0f);
}

fn void test_fixed_conversions() @test
{
    Fixed f = fixed::from_int(42);
    assert(fixed::to_int(f) == 42);

    Fixed half = fixed::from_float(0.5f);
    float back = fixed::to_float(half);
    assert(back > 0.49f && back < 0.51f);
}

fn void test_version_formatting() @test
{
    char[32] buf;
    String s = system::version_to_string(system::VERSION_INT, &buf);
    assert(s == "5.2.11 r4");
}

fn void test_event_type_helpers() @test
{
    assert(!events::is_user_event_type((uint)EventType.TIMER));
    uint custom = events::make_event_type('T', 'E', 'S', 'T');
    assert(events::is_user_event_type(custom));
}

fn void test_headless_lifecycle() @test
{
    allegro5::init()!!;
    defer allegro5::uninstall();

    assert(allegro5::is_installed());
    assert(system::version() > 0);
    assert(misc::cpu_count() >= 1);

    // Config round-trip
    Config cfg = config::create()!!;
    defer cfg.destroy();
    cfg.set_value("video", "width", "1280");
    assert(cfg.get_value("video", "width").str_view() == "1280");

    // Path manipulation
    Path p = path::create("assets/sprites/hero.png")!!;
    defer p.destroy();
    assert(p.filename().str_view() == "hero.png");
    assert(p.extension().str_view() == ".png");

    // UTF-8 string
    Ustr u = utf8::from_string("hello c3")!!;
    defer u.free();
    assert(u.length() == 8);
    assert(u.str_view() == "hello c3");

    // Transform
    Transform t = transform::identity();
    float x = 1.0f;
    float y = 2.0f;
    t.translate(10.0f, 20.0f);
    t.transform_point(&x, &y);
    assert(x > 10.9f && x < 11.1f);
    assert(y > 21.9f && y < 22.1f);

    // Event queue + timer
    EventQueue q = events::create_queue()!!;
    defer q.destroy();
    Timer tm = timer::create(timer::msecs_to_secs(10.0))!!;
    defer tm.destroy();
    q.register(tm.event_source());
    assert(q.is_registered(tm.event_source()));
    tm.start();
    assert(tm.is_started());
    tm.stop();
}
