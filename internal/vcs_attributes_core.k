namespace vcs_attributes_core;

import std;

fn match_ext(path: const u8[:], ext: const u8[:]) -> bool {
    if ext == "*" { return true; }
    return ends_with(path, ext);
}
