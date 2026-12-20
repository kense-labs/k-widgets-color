import std;
import widgets_color from "..";

fn main() {
    var cp = widgets_color::ColorPicker { disabled: false, allow_alpha: true, rgb_hex: 0, alpha: 255 };
    let res = widgets_color::pick_color(cp, 255, 128, 0, 200);
    assert(res.ok && res.rgb_hex == 16744448 && cp.alpha == 200);

    let bad = widgets_color::pick_color(cp, 300, 0, 0, 255);
    assert(!bad.ok && bad.rc == 2);
    assert(widgets_color::color_diagnostic(bad.rc) == "channel_out_of_range");

    cp.allow_alpha = false;
    let na = widgets_color::pick_color(cp, 10, 20, 30, 128);
    assert(!na.ok && na.rc == 3);
    assert(widgets_color::color_diagnostic(0) == "ok");
    assert(widgets_color::color_diagnostic(1) == "picker_disabled");
    assert(widgets_color::color_diagnostic(2) == "channel_out_of_range");
    assert(widgets_color::color_diagnostic(3) == "alpha_not_allowed");
    assert(widgets_color::color_diagnostic(99) == "unknown_error");
    var cov_s_1 = widgets_color::ColorPicker { disabled: true, allow_alpha: true, rgb_hex: 0, alpha: 255 };
    let cov_r_1 = widgets_color::pick_color(cov_s_1, 255, 128, 0, 200);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
