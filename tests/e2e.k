import std;
import vcs_attributes from "..";

fn main() {
    var rs = vcs_attributes::AttrRules { .. };
    assert(vcs_attributes::add_rule(rs, "*", false));
    assert(vcs_attributes::add_rule(rs, ".png", true));

    let p = vcs_attributes::resolve_attrs(rs, "logo.png");
    assert(p.ok && p.binary && p.matched_rules == 2);
    let k = vcs_attributes::resolve_attrs(rs, "main.k");
    assert(k.ok && !k.binary && k.matched_rules == 1);

    let e = vcs_attributes::resolve_attrs(rs, "");
    assert(!e.ok && e.rc == 1);
    assert(vcs_attributes::attributes_diagnostic(e.rc) == "empty_target_path");
    assert(vcs_attributes::attributes_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
