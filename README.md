# allegro5-c3

[C3](https://c3-lang.org/) bindings for [Allegro 5](https://liballeg.org/) (core library + addons).

## Module Layout

All modules live under `src/` in the `allegro5::*` namespace:

| Module | File | Covers |
|--------|------|--------|
| `allegro5` | `allegro5.c3` | Top-level convenience `init` / `install_*` / `init_*_addon` helpers |
| `allegro5::system` | `system.c3` | Init/uninstall, version helpers, app/org names, standard paths, cwd |
| `allegro5::display` | `display.c3` | `Display`, flags (`allegro5::display::flags`), options, display modes, clipboard |
| `allegro5::monitor` | `monitor.c3` | Video adapters, `MonitorInfo`, DPI |
| `allegro5::color` | `color.c3` | `Color`, `PixelFormat`, named constants, `allegro_color` conversions |
| `allegro5::graphics` | `graphics.c3` | `Bitmap`, drawing, clipping, locking, blending, render states, image I/O |
| `allegro5::primitives` | `primitives.c3` | Shapes, arcs, splines, polylines, polygons, vertex/index types |
| `allegro5::shader` | `shader.c3` | Programmable shaders, compilation, log, uniforms |
| `allegro5::transform` | `transform.c3` | 4x4 affine/projective `Transform` matrix |
| `allegro5::events` | `events.c3` | `Event`, `EventType`, `EventQueue`, `EventSource`, `UserEventSource` |
| `allegro5::keyboard` | `keyboard.c3` | `KeyCode`, `allegro5::keyboard::mod`, `KeyboardState` |
| `allegro5::mouse` | `mouse.c3` | `MouseButton`, `MouseState`, `MouseCursor`, system cursors |
| `allegro5::joystick` | `joystick.c3` | `Joystick`, `JoystickState` |
| `allegro5::touch` | `touch.c3` | `TouchState`, `TouchInputState` |
| `allegro5::timer` | `timer.c3` | `Timer`, unit conversion helpers |
| `allegro5::time` | `time.c3` | `now()`, `rest()`, `Timeout` |
| `allegro5::threads` | `threads.c3` | `Thread`, `Mutex`, `Cond` |
| `allegro5::file` | `file.c3` | `File`, binary/text I/O, endian helpers |
| `allegro5::filesystem` | `filesystem.c3` | `FsEntry`, directory traversal, mode flags |
| `allegro5::memory` | `memory.c3` | `malloc`, `free`, `realloc`, `calloc` wrappers |
| `allegro5::path` | `path.c3` | Portable `Path` manipulation |
| `allegro5::config` | `config.c3` | INI `Config` read/write/merge |
| `allegro5::utf8` | `utf8.c3` | Mutable UTF-8 `Ustr` strings |
| `allegro5::fixed` | `fixed.c3` | 16.16 `Fixed` point math |
| `allegro5::misc` | `misc.c3` | `State` save/restore, errno, CPU/RAM info |
| `allegro5::font` | `font.c3` | `Font`, built-in font, text metrics and drawing |
| `allegro5::ttf` | `ttf.c3` | TrueType font loading |
| `allegro5::image` | `image.c3` | Image addon init |
| `allegro5::audio` | `audio.c3` | `Voice`, `Mixer`, `Sample`, `SampleInstance`, `AudioStream` |
| `allegro5::acodec` | `acodec.c3` | Audio codec addon init |
| `allegro5::video` | `video.c3` | Video playback |
| `allegro5::dialog` | `dialog.c3` | Native file chooser, message box, text log |
| `allegro5::menu` | `menu.c3` | Native menus and popup menus |

## Design Conventions

- **Opaque handles**: Heap-allocated Allegro objects use distinct `typedef` pointer types (`typedef Display = void*;`) with dot-method syntax (`display.destroy()`, `queue.wait(&ev)`, `bitmap.draw(x, y)`).
- **Faults & optionals**: Failable functions declare module-level `faultdef`s and return `T?` / `void?`.
- **Strings**: C string parameters use `ZString` so string literals coerce with zero allocation. Borrowed string returns use `ZString` (call `.str_view()` for a zero-copy `String`). Caller-owned Allegro strings (like `current_directory` and `clipboard_text`) accept a C3 `Allocator` and free the Allegro buffer automatically.
- **Flags & enums**: Integral enums use typed C3 `enum`s with explicit backing types; bitwise flag sets live in dedicated sub-modules (e.g. `allegro5::display::flags`).

## Building & Testing

Configured for `c3c` 0.8.7 with Allegro 5.2.11.

```powershell
c3c build
c3c test
```

## Using as a `.c3l` library

This repository includes a [`manifest.json`](manifest.json) providing the `allegro5` library so it can be used directly as an `allegro5.c3l` directory or zip archive:

```json
{
  "dependencies": [ "allegro5" ],
  "linker-search-paths": [ "/path/to/allegro5/lib" ]
}
```

