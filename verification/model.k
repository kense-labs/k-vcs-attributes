import std;
import vcs_attributes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var rs = vcs_attributes::AttrRules { .. };
    assert(vcs_attributes::add_rule(rs, "*", false));
    assert(vcs_attributes::add_rule(rs, ".bin", true));
    assert(vcs_attributes::add_rule(rs, ".txt", false));
    var idx: i64 = 0;
    for pi in 0..4 {
        for override_bin in 0..2 {
            var cur = rs;
            if override_bin == 1 { assert(vcs_attributes::add_rule(cur, ".txt", true)); }
            let path = if pi == 0 { "a.txt" } else if pi == 1 { "a.bin" } else if pi == 2 { "a.k" } else { "" };
            let exp = pi < 3;
            let want_b = if pi == 1 { true } else if pi == 0 && override_bin == 1 { true } else { false };
            let r = vcs_attributes::resolve_attrs(cur, path);
            let post = if exp { r.rc == 0 && r.binary == want_b && r.matched_rules >= 1 } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
    // Add 8 more valid/invalid checks to reach 16 rows
    for pi in 0..8 {
        let p = if pi < 4 { "x.bin" } else { "" };
        let exp = pi < 4;
        let r = vcs_attributes::resolve_attrs(rs, p);
        law(idx, exp, r.ok, if exp { r.rc == 0 && r.binary } else { r.rc == 1 });
        idx += 1;
    }
}
