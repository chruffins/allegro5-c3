// Binary file I/O abstraction (ALLEGRO_FILE).
module allegro5::file;

typedef File = void*;

faultdef OPEN_FAILED;

constset Seek : int
{
    SET = 0,
    CUR = 1,
    END = 2,
}

extern fn File al_fopen(ZString path, ZString mode) @cname("al_fopen");
extern fn File al_fopen_fd(int fd, ZString mode) @cname("al_fopen_fd");
extern fn File al_fopen_slice(File fp, usz initial_size, ZString mode) @cname("al_fopen_slice");
extern fn bool al_fclose(File f) @cname("al_fclose");
extern fn usz al_fread(File f, void* ptr, usz size) @cname("al_fread");
extern fn usz al_fwrite(File f, void* ptr, usz size) @cname("al_fwrite");
extern fn bool al_fflush(File f) @cname("al_fflush");
extern fn long al_ftell(File f) @cname("al_ftell");
extern fn bool al_fseek(File f, long offset, int whence) @cname("al_fseek");
extern fn bool al_feof(File f) @cname("al_feof");
extern fn int al_ferror(File f) @cname("al_ferror");
extern fn ZString al_ferrmsg(File f) @cname("al_ferrmsg");
extern fn void al_fclearerr(File f) @cname("al_fclearerr");
extern fn int al_fungetc(File f, int c) @cname("al_fungetc");
extern fn long al_fsize(File f) @cname("al_fsize");
extern fn int al_fgetc(File f) @cname("al_fgetc");
extern fn int al_fputc(File f, int c) @cname("al_fputc");
extern fn short al_fread16le(File f) @cname("al_fread16le");
extern fn short al_fread16be(File f) @cname("al_fread16be");
extern fn usz al_fwrite16le(File f, short w) @cname("al_fwrite16le");
extern fn usz al_fwrite16be(File f, short w) @cname("al_fwrite16be");
extern fn int al_fread32le(File f) @cname("al_fread32le");
extern fn int al_fread32be(File f) @cname("al_fread32be");
extern fn usz al_fwrite32le(File f, int l) @cname("al_fwrite32le");
extern fn usz al_fwrite32be(File f, int l) @cname("al_fwrite32be");
extern fn ZString al_fgets(File f, char* p, usz max) @cname("al_fgets");
extern fn int al_fputs(File f, ZString p) @cname("al_fputs");
extern fn File al_make_temp_file(ZString template_str, void** ret_path) @cname("al_make_temp_file");

fn File? open(ZString path, ZString mode)
{
    File f = al_fopen(path, mode);
    if ((void*)f == null) return OPEN_FAILED~;
    return f;
}

fn bool File.close(self) => al_fclose(self);
fn usz File.read(self, char[] buf) => al_fread(self, buf.ptr, buf.len);
fn usz File.write(self, char[] data) => al_fwrite(self, data.ptr, data.len);
fn bool File.flush(self) => al_fflush(self);
fn long File.tell(self) => al_ftell(self);
fn bool File.seek(self, long offset, Seek whence = Seek.SET) => al_fseek(self, offset, (int)whence);
fn bool File.eof(self) => al_feof(self);
fn int File.error(self) => al_ferror(self);
fn ZString File.errmsg(self) => al_ferrmsg(self);
fn void File.clear_error(self) => al_fclearerr(self);
fn long File.size(self) => al_fsize(self);
fn int File.getc(self) => al_fgetc(self);
fn int File.putc(self, int c) => al_fputc(self, c);
fn int File.ungetc(self, int c) => al_fungetc(self, c);
fn int File.puts(self, ZString s) => al_fputs(self, s);
fn short File.read_i16_le(self) => al_fread16le(self);
fn short File.read_i16_be(self) => al_fread16be(self);
fn usz File.write_i16_le(self, short v) => al_fwrite16le(self, v);
fn usz File.write_i16_be(self, short v) => al_fwrite16be(self, v);
fn int File.read_i32_le(self) => al_fread32le(self);
fn int File.read_i32_be(self) => al_fread32be(self);
fn usz File.write_i32_le(self, int v) => al_fwrite32le(self, v);
fn usz File.write_i32_be(self, int v) => al_fwrite32be(self, v);
