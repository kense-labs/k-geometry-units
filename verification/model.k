import std;
import geometry_units from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vals:  const i64[2] = [-1, 10];
    let froms: const i64[4] = [1, 4, 5, 9];
    let tos:   const i64[2] = [1, 4];
    for vi in 0..2 {
        for fi in 0..4 {
            for ti in 0..2 {
                let exp = vals[vi] >= 0 && froms[fi] != 9;
                let r = geometry_units::convert_units(vals[vi], froms[fi], tos[ti]);
                var post = false;
                if exp {
                    let inch_ok = if froms[fi] == 4 && tos[ti] == 1 { r.value_out == 254 } else { true };
                    let ft_ok = if froms[fi] == 5 && tos[ti] == 4 { r.value_out == 120 } else { true };
                    post = r.rc == 0 && inch_ok && ft_ok;
                } else {
                    post = r.rc > 0;
                }
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
