import std;
import build_flags from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for i0 in 0..5 {
        for i1 in 0..4 {
            let f0 = if i0 == 0 { "-O0" } else if i0 == 1 { "-O2" } else if i0 == 2 { "-O" } else if i0 == 3 { "-O9" } else { "bad" };
            let f1 = if i1 == 0 { "" } else if i1 == 1 { "-Wall" } else if i1 == 2 { "-O3" } else { "-D;x" };
            let ok0 = i0 == 0 || i0 == 1;
            let ok1 = i1 <= 2;
            let exp = ok0 && ok1;
            let want_opt = if i1 == 2 { 3 } else if i0 == 1 { 2 } else { 0 };
            let want_cnt = 1 + (if i1 == 0 { 0 } else { 1 });
            let r = build_flags::normalize_flags(f0, f1);
            let post = if exp { r.rc == 0 && r.opt_level == want_opt && r.valid_count == want_cnt } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
