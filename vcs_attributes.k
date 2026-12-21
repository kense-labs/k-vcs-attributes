namespace vcs_attributes;

import std;
import .internal.vcs_attributes_core;

struct AttrRules {
    count:     i64         = 0,
    exts:      u8[..15][8] = [""; 8],
    is_binary: bool[8]     = [false; 8],
}

struct AttrOut {
    ok:            bool = false,
    rc:            i64  = 0,
    binary:        bool = false,
    matched_rules: i64  = 0,
}

fn attributes_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_target_path"; }
    return "unknown_error";
}

fn add_rule(r: AttrRules&, ext: const u8[:], binary: bool) -> bool {
    if r.count >= 8 || ext.len == 0 { return false; }
    let i = r.count;
    r.exts[i] = ext;
    r.is_binary[(i) & 7] = binary;
    r.count = i + 1;
    return true;
}

fn resolve_attrs(rules: AttrRules&, path: const u8[:]) -> AttrOut {
    if path.len == 0 {
        return AttrOut { ok: false, rc: 1, .. };
    }
    var bin = false;
    var matched = false;
    var hits: i64 = 0;
    for i in 0..rules.count {
        if vcs_attributes_core::match_ext(path, rules.exts[i][..]) {
            bin = rules.is_binary[(i) & 7];
            matched = true;
            hits += 1;
        }
    }
    let _ = matched;
    return AttrOut { ok: true, rc: 0, binary: bin, matched_rules: hits };
}
