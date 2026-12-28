// Video adapters, monitor bounds, and DPI queries.
module allegro5::monitor;

const int DEFAULT_DISPLAY_ADAPTER = -1;

struct MonitorInfo
{
    int x1;
    int y1;
    int x2;
    int y2;
}

extern fn int al_get_num_video_adapters() @cname("al_get_num_video_adapters");
extern fn bool al_get_monitor_info(int adapter, MonitorInfo* info) @cname("al_get_monitor_info");
extern fn int al_get_monitor_dpi(int adapter) @cname("al_get_monitor_dpi");

fn int num_video_adapters() => al_get_num_video_adapters();
fn int dpi(int adapter) => al_get_monitor_dpi(adapter);

fn bool get_info(int adapter, MonitorInfo* info) => al_get_monitor_info(adapter, info);

fn int MonitorInfo.width(self) => self.x2 - self.x1;
fn int MonitorInfo.height(self) => self.y2 - self.y1;
