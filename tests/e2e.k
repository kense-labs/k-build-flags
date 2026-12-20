import std;
import build_flags from "..";

fn main() {
    let r = build_flags::normalize_flags("-O1", "-O3");
    assert(r.ok && r.opt_level == 3 && r.valid_count == 2);

    let e1 = build_flags::normalize_flags("-O", "-Wall");
    assert(!e1.ok && e1.rc == 2);
    assert(build_flags::flags_diagnostic(e1.rc) == "invalid_opt_level_flag");

    let e2 = build_flags::normalize_flags("-D;rm", "");
    assert(!e2.ok && e2.rc == 1);
    assert(build_flags::flags_diagnostic(99) == "unknown_error");
    let e3 = build_flags::normalize_flags("-O9", "");
    assert(!e3.ok && e3.rc == 2);
    print("E2E OK");
}
