namespace build_flags_core;

import std;

inline fn is_valid_flag(f: const u8[:]) -> bool {
    if f.len < 2 || f[0] != 45 { return false; }
    for i in 0..f.len {
        if f[i] == 32 || f[i] == 59 || f[i] == 10 { return false; }
    }
    let c = f[1];
    return c == 79 || c == 68 || c == 87 || c == 73 || c == 103;
}
