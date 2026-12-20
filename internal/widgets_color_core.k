namespace widgets_color_core;

fn pack_rgb(r: i64, g: i64, b: i64) -> i64 {
    return r * 65536 + g * 256 + b;
}

fn luma_255(r: i64, g: i64, b: i64) -> i64 {
    return (299 * r + 587 * g + 114 * b) / 1000;
}
