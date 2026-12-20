import std;
import render_metal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let fams: i64[2] = [3, 8];
    let cbs:  i64[3] = [0, 16, 80];
    for lost in 0..2 {
        for fi in 0..2 {
            for ci in 0..3 {
                let fam = fams[fi];
                let cb = cbs[ci];
                var s = render_metal::MetalQueueSpec { apple_family: fam, max_cmd_buffers: cb, device_lost: lost == 1 };
                let res = render_metal::make_queue(s);
                let exp = (lost == 0) && (fam >= 4) && (cb >= 1 && cb <= 64);
                let post = if exp {
                    res.rc == 0 && res.max_cmd_buffers == cb && res.threadgroup_bytes == 32768
                } else {
                    res.rc > 0 && res.max_cmd_buffers == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
