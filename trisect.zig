pub fn trisect(x: f32) f32 {
    const v: f32 = x + 1.0;
    const iv: u32 = @as(u32, @bitCast(v)) >> 1;
    const pos: f32 = @bitCast(532646228 + iv);
    const neg: f32 = @bitCast(3736019722 - iv);
    const res: f32 = pos * pos - v;
    const sqrt: f32 = neg * res + pos; //github.com/quinbfjfgj/better-sqrt-approximation/blob/main/alloysqrt.zig

    var n: f32 = 0.0493644625 * sqrt - 0.144069761;
    n = n * sqrt + 1.41592336;
    const l: f32 = 0.106816739 * x + 2.61165571;
    return l - n * n;
} // returns garbage outside of [-1,1]

//this method uses an approximate square root, and specifically for this algorithm using a real square root is wasteful. for methods that do not, see https://iquilezles.org/articles/trisect/
