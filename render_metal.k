namespace render_metal;

import std;
import .internal.render_metal_core;

struct MetalQueueSpec {
    apple_family:    i64  = 8,
    max_cmd_buffers: i64  = 16,
    device_lost:     bool = false,
}

struct MetalQueue {
    ok:                bool = false,
    rc:                i64  = 0,
    max_cmd_buffers:   i64  = 0,
    threadgroup_bytes: i64  = 0,
}

inline fn metal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "metal_device_lost"; }
    if rc == 2 { return "unsupported_gpu_family"; }
    if rc == 3 { return "invalid_command_buffer_limit"; }
    return "unknown_error";
}

inline fn make_queue(req: MetalQueueSpec&) -> MetalQueue {
    if req.device_lost {
        return MetalQueue { ok: false, rc: 1, .. };
    }
    if req.apple_family < 4 || req.apple_family > 9 {
        return MetalQueue { ok: false, rc: 2, .. };
    }
    if req.max_cmd_buffers <= 0 || req.max_cmd_buffers > 64 {
        return MetalQueue { ok: false, rc: 3, .. };
    }
    return MetalQueue {
        ok:                true,
        rc:                0,
        max_cmd_buffers:   req.max_cmd_buffers,
        threadgroup_bytes: render_metal_core::tier_threadgroup_mem(req.apple_family),
    };
}
