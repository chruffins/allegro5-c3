// Mutable UTF-8 strings (ALLEGRO_USTR) and codepoint helpers.
module allegro5::utf8;

typedef Ustr = void*;

struct UstrInfo
{
    int data_tag;
    int mlen;
    int slen;
    char* data;
}

faultdef CREATE_FAILED;

extern fn Ustr al_ustr_new(ZString s) @cname("al_ustr_new");
extern fn Ustr al_ustr_new_from_buffer(char* s, usz size) @cname("al_ustr_new_from_buffer");
extern fn void al_ustr_free(Ustr us) @cname("al_ustr_free");
extern fn ZString al_cstr(Ustr us) @cname("al_cstr");
extern fn void al_ustr_to_buffer(Ustr us, char* buffer, int size) @cname("al_ustr_to_buffer");
extern fn ZString al_cstr_dup(Ustr us) @cname("al_cstr_dup");
extern fn Ustr al_ustr_dup(Ustr us) @cname("al_ustr_dup");
extern fn Ustr al_ustr_dup_substr(Ustr us, int start_pos, int end_pos) @cname("al_ustr_dup_substr");

extern fn usz al_ustr_size(Ustr us) @cname("al_ustr_size");
extern fn usz al_ustr_length(Ustr us) @cname("al_ustr_length");
extern fn int al_ustr_offset(Ustr us, int index) @cname("al_ustr_offset");
extern fn bool al_ustr_next(Ustr us, int* pos) @cname("al_ustr_next");
extern fn bool al_ustr_prev(Ustr us, int* pos) @cname("al_ustr_prev");
extern fn int al_ustr_get(Ustr us, int pos) @cname("al_ustr_get");
extern fn int al_ustr_get_next(Ustr us, int* pos) @cname("al_ustr_get_next");
extern fn int al_ustr_prev_get(Ustr us, int* pos) @cname("al_ustr_prev_get");

extern fn bool al_ustr_append(Ustr us1, Ustr us2) @cname("al_ustr_append");
extern fn bool al_ustr_append_cstr(Ustr us, ZString s) @cname("al_ustr_append_cstr");
extern fn bool al_ustr_append_chr(Ustr us, int c) @cname("al_ustr_append_chr");
extern fn bool al_ustr_truncate(Ustr us, int start_pos) @cname("al_ustr_truncate");
extern fn bool al_ustr_equal(Ustr us1, Ustr us2) @cname("al_ustr_equal");
extern fn int al_ustr_compare(Ustr us1, Ustr us2) @cname("al_ustr_compare");

fn Ustr? create(ZString s)
{
    Ustr u = al_ustr_new(s);
    if ((void*)u == null) return CREATE_FAILED~;
    return u;
}

fn Ustr? from_string(String s)
{
    Ustr u = al_ustr_new_from_buffer(s.ptr, s.len);
    if ((void*)u == null) return CREATE_FAILED~;
    return u;
}

fn void Ustr.free(self) => al_ustr_free(self);
fn ZString Ustr.cstr(self) => al_cstr(self);
fn String Ustr.str_view(self) => al_cstr(self).str_view();
fn Ustr Ustr.dup(self) => al_ustr_dup(self);
fn Ustr Ustr.dup_substr(self, int start_pos, int end_pos) => al_ustr_dup_substr(self, start_pos, end_pos);
fn usz Ustr.size(self) => al_ustr_size(self);
fn usz Ustr.length(self) => al_ustr_length(self);
fn int Ustr.offset(self, int index) => al_ustr_offset(self, index);
fn bool Ustr.append(self, Ustr other) => al_ustr_append(self, other);
fn bool Ustr.append_cstr(self, ZString s) => al_ustr_append_cstr(self, s);
fn bool Ustr.append_chr(self, int codepoint) => al_ustr_append_chr(self, codepoint);
fn bool Ustr.truncate(self, int start_pos) => al_ustr_truncate(self, start_pos);
fn bool Ustr.equals(self, Ustr other) => al_ustr_equal(self, other);
fn int Ustr.compare(self, Ustr other) => al_ustr_compare(self, other);
