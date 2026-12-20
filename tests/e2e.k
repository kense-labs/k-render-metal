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
    assert(render_metal::metal_diagnostic(0) == "ok");
    assert(render_metal::metal_diagnostic(1) == "metal_device_lost");
    assert(render_metal::metal_diagnostic(2) == "unsupported_gpu_family");
    assert(render_metal::metal_diagnostic(3) == "invalid_command_buffer_limit");
    assert(render_metal::metal_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_metal::MetalQueueSpec { apple_family: 8, max_cmd_buffers: 32, device_lost: true };
    let cov_r_1 = render_metal::make_queue(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_metal::MetalQueueSpec { apple_family: 3, max_cmd_buffers: 32, device_lost: false };
    let cov_r_2 = render_metal::make_queue(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    var cov_low = render_metal::MetalQueueSpec { apple_family: 5, max_cmd_buffers: 8, device_lost: false };
    let cov_rl = render_metal::make_queue(cov_low);
    assert(cov_rl.ok && cov_rl.threadgroup_bytes == 16384);
    print("E2E OK");
}
