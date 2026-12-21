namespace widgets_color;

import std;
import .internal.widgets_color_core;

struct ColorPicker {
    disabled:    bool = false,
    allow_alpha: bool = true,
    rgb_hex:     i64  = 0,
    alpha:       i64  = 255,
}

struct ColorResult {
    ok:      bool = false,
    rc:      i64  = 0,
    rgb_hex: i64  = 0,
    luma:    i64  = 0,
}

inline fn color_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "picker_disabled"; }
    if rc == 2 { return "channel_out_of_range"; }
    if rc == 3 { return "alpha_not_allowed"; }
    return "unknown_error";
}

inline fn pick_color(p: ColorPicker&, r: i64, g: i64, b: i64, a: i64) -> ColorResult {
    if p.disabled {
        return ColorResult { ok: false, rc: 1, .. };
    }
    if r < 0 || r > 255 || g < 0 || g > 255 || b < 0 || b > 255 || a < 0 || a > 255 {
        return ColorResult { ok: false, rc: 2, .. };
    }
    if !p.allow_alpha && a != 255 {
        return ColorResult { ok: false, rc: 3, .. };
    }
    let hex = widgets_color_core::pack_rgb(r, g, b);
    let lum = widgets_color_core::luma_255(r, g, b);
    p.rgb_hex = hex;
    p.alpha = a;
    return ColorResult { ok: true, rc: 0, rgb_hex: hex, luma: lum };
}
