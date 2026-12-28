// Native menus (part of the native dialog addon).
module allegro5::menu;

import allegro5::display;
import allegro5::events;
import allegro5::graphics;

typedef Menu = void*;

faultdef CREATE_FAILED;

const uint EVENT_MENU_CLICK = 601;

extern fn Menu al_create_menu() @cname("al_create_menu");
extern fn Menu al_create_popup_menu() @cname("al_create_popup_menu");
extern fn void al_destroy_menu(Menu menu) @cname("al_destroy_menu");
extern fn void al_append_menu_item(Menu parent, ZString title, ushort id, int flags, Bitmap icon, Menu submenu) @cname("al_append_menu_item");
extern fn void al_insert_menu_item(Menu parent, int pos, ZString title, ushort id, int flags, Bitmap icon, Menu submenu) @cname("al_insert_menu_item");
extern fn bool al_remove_menu_item(Menu menu, int pos) @cname("al_remove_menu_item");
extern fn bool al_enable_menu_event_source(Menu menu) @cname("al_enable_menu_event_source");
extern fn EventSource al_get_default_menu_event_source() @cname("al_get_default_menu_event_source");
extern fn bool al_set_display_menu(Display display, Menu menu) @cname("al_set_display_menu");
extern fn Menu al_get_display_menu(Display display) @cname("al_get_display_menu");
extern fn bool al_popup_menu(Menu popup, Display display) @cname("al_popup_menu");
extern fn int al_get_menu_item_flags(Menu menu, int pos) @cname("al_get_menu_item_flags");
extern fn void al_set_menu_item_flags(Menu menu, int pos, int flags) @cname("al_set_menu_item_flags");
extern fn ZString al_get_menu_item_caption(Menu menu, int pos) @cname("al_get_menu_item_caption");
extern fn void al_set_menu_item_caption(Menu menu, int pos, ZString caption) @cname("al_set_menu_item_caption");
extern fn int al_toggle_menu_item_flags(Menu menu, int pos, int flags) @cname("al_toggle_menu_item_flags");

fn Menu? create()
{
    Menu m = al_create_menu();
    if ((void*)m == null) return CREATE_FAILED~;
    return m;
}

fn Menu? create_popup()
{
    Menu m = al_create_popup_menu();
    if ((void*)m == null) return CREATE_FAILED~;
    return m;
}

fn EventSource default_event_source() => al_get_default_menu_event_source();
fn bool set_display_menu(Display display, Menu menu) => al_set_display_menu(display, menu);
fn Menu get_display_menu(Display display) => al_get_display_menu(display);

fn void Menu.destroy(self) => al_destroy_menu(self);
fn void Menu.append(self, ZString title, ushort id, int flags = 0, Bitmap icon = (Bitmap)null, Menu submenu = (Menu)null) => al_append_menu_item(self, title, id, flags, icon, submenu);
fn void Menu.insert(self, int pos, ZString title, ushort id, int flags = 0, Bitmap icon = (Bitmap)null, Menu submenu = (Menu)null) => al_insert_menu_item(self, pos, title, id, flags, icon, submenu);
fn bool Menu.remove(self, int pos) => al_remove_menu_item(self, pos);
fn bool Menu.enable_event_source(self) => al_enable_menu_event_source(self);
fn bool Menu.popup(self, Display display) => al_popup_menu(self, display);
fn int Menu.item_flags(self, int pos) => al_get_menu_item_flags(self, pos);
fn void Menu.set_item_flags(self, int pos, int flags) => al_set_menu_item_flags(self, pos, flags);
fn ZString Menu.item_caption(self, int pos) => al_get_menu_item_caption(self, pos);
fn void Menu.set_item_caption(self, int pos, ZString caption) => al_set_menu_item_caption(self, pos, caption);
fn int Menu.toggle_item_flags(self, int pos, int flags) => al_toggle_menu_item_flags(self, pos, flags);

module allegro5::menu::flags;

const int ENABLED  = 0;
const int CHECKBOX = 1;
const int CHECKED  = 2;
const int DISABLED = 4;
