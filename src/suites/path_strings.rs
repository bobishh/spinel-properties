use super::{Case, wire};
pub const FAMILIES: &[&str] = &[
    "path_leaf",
    "path_parent",
    "path_join",
    "path_expand",
    "path_absolute",
    "path_glob",
    "path_escape",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let a = c.pick(&[
        "", "a", "b", "ABC.RB", "x.rb", "/", "//", ".", "..", ".a", ".a.b", "lib/a", "é", "a\0b",
        "a/../", "/a/b/",
    ]);
    let b = c.pick(&["", ".rb", ".", "/", "..", "//x", "/../a", "/.a", "/b.rb"]);
    let ext = c.pick(&["", "rb", ".rb", ".*", "a", "/b/"]);
    let glob = c.pick(&["*", "**/*", "?.rb", "[ab]*", "a/**", "?", "[!x]"]);
    format!(
        "{}:{}:{}:{}",
        wire(&format!("{a}{b}")),
        wire(ext),
        wire(glob),
        c.int(-1, 31)
    )
}
