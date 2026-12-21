namespace render_metal_core;

import std;

inline fn tier_threadgroup_mem(family: i64) -> i64 {
    if family >= 7 { return 32768; }
    return 16384;
}
