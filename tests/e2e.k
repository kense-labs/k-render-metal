import std;
import render_metal from "..";

fn main() {
    var s = render_metal::MetalQueueSpec { apple_family: 8, max_cmd_buffers: 32, device_lost: false };
    let r = render_metal::make_queue(s);
    assert(r.ok && r.max_cmd_buffers == 32 && r.threadgroup_bytes == 32768);

    var bad = render_metal::MetalQueueSpec { apple_family: 8, max_cmd_buffers: 80, device_lost: false };
    let e = render_metal::make_queue(bad);
    assert(!e.ok && e.rc == 3);
    assert(render_metal::metal_diagnostic(e.rc) == "invalid_command_buffer_limit");
    print("E2E OK");
}
