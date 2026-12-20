namespace core;

import std;

fn round_div(num: i64, den: i64) -> i64 {
    return (num + den / 2) / den;
}
