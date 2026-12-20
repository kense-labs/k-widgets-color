import std;
import widgets_color from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for r_i in 0..4 {
        for a_i in 0..3 {
            for aa in 0..2 {
                for dis in 0..2 {
                    let rv = if r_i == 0 { -1 } else if r_i == 1 { 0 } else if r_i == 2 { 255 } else { 256 };
                    let av = if a_i == 0 { 128 } else if a_i == 1 { 255 } else { 300 };
                    var cp = widgets_color::ColorPicker { disabled: dis == 1, allow_alpha: aa == 1, rgb_hex: 0, alpha: 255 };
                    let ch_ok = rv >= 0 && rv <= 255 && av >= 0 && av <= 255;
                    let exp = dis == 0 && ch_ok && (aa == 1 || av == 255);
                    let res = widgets_color::pick_color(cp, rv, 100, 50, av);
                    let post = if exp {
                        res.rc == 0 && res.rgb_hex == rv * 65536 + 100 * 256 + 50 && res.luma >= 0 && res.luma <= 255
                    } else {
                        res.rc > 0 && cp.rgb_hex == 0
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
