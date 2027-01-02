use super::Case;

pub const FAMILIES: &[&str] = &[
    "lambda_return",
    "escaped_return",
    "curry_split",
    "proc_chain",
    "proc_signature",
    "symbol_proc",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "lambda_return" => c.pick(&["proc", "lambda"]),
        "escaped_return" => c.pick(&["call", "index"]),
        "curry_split" => c.pick(&["together", "split"]),
        "proc_chain" => c.pick(&["right", "left"]),
        "proc_signature" => c.pick(&["lambda", "proc"]),
        "symbol_proc" => c.pick(&["block", "args", "add"]),
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
