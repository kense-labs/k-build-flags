namespace build_flags;

import std;
import .internal.build_flags_core;

struct NormFlags {
    ok:          bool = false,
    rc:          i64  = 0,
    opt_level:   i64  = 0,
    valid_count: i64  = 0,
}

inline fn flags_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_or_unsafe_flag"; }
    if rc == 2 { return "invalid_opt_level_flag"; }
    return "unknown_error";
}

inline fn normalize_flags(f0: const u8[:], f1: const u8[:]) -> NormFlags {
    var opt: i64 = 0;
    var cnt: i64 = 0;
    for k in 0..2 {
        let f = if k == 0 { f0 } else { f1 };
        if f.len == 0 { continue; }
        if !build_flags_core::is_valid_flag(f) {
            return NormFlags { ok: false, rc: 1, .. };
        }
        if f.len == 2 && f[1] == 79 {
            return NormFlags { ok: false, rc: 2, .. };
        }
        if f.len == 3 && f[1] == 79 {
            let d = (f[2] as i64) - 48;
            if d < 0 || d > 3 {
                return NormFlags { ok: false, rc: 2, .. };
            }
            opt = d;
        }
        cnt += 1;
    }
    return NormFlags { ok: true, rc: 0, opt_level: opt, valid_count: cnt };
}
