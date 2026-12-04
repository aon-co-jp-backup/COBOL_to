#!/usr/bin/env bash
# 見本を Python / Rust / Java へ変換して実行し、Python の出力と比べる。
# Convert the samples to Python, Rust and Java, run them, and compare with the Python output.
# 比較しないもの / not compared: sql*(Rust・Java は SQL の実行先の登録が必要 / need a handler), misc(Python 側が例外 / Python raises)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export CARGO_TARGET_DIR="${CARGO_T:-$ROOT/target/e2e}"
cargo build --release --quiet --manifest-path "$ROOT/Cargo.toml"
BIN="$CARGO_TARGET_DIR/release/cobol_to"
W="$(mktemp -d)"
trap 'rm -rf "$W"' EXIT
for t in fastapi rust-poem java; do
  "$BIN" --src "$ROOT/tests/samples" --target "$t" --out "$W/$t" </dev/null >/dev/null
done
mkdir -p "$W/rust-poem/src/bin"
cat > "$W/rust-poem/src/bin/run.rs" <<'EOF'
fn main() {
    let want = std::env::args().nth(1).unwrap_or_default();
    let (_, f) = cobol_to_out::PROGRAMS.iter().find(|(n, _)| *n == want).expect("unknown program");
    print!("{}", f());
}
EOF
(cd "$W/rust-poem" && cargo build --release --quiet)
RUN="$CARGO_TARGET_DIR/release/run"
(cd "$W/java" && javac -nowarn -encoding UTF-8 -d build src/cobolto/*.java)
fail=0; same=0
for f in "$ROOT"/tests/samples/*.cbl; do
  n="$(basename "$f" .cbl)"
  case "$n" in sql*|misc) continue ;; esac
  c="P$(printf '%s' "${n:0:1}" | tr '[:lower:]' '[:upper:]')${n:1}"
  mkdir -p "$W/run/$n/py" "$W/run/$n/rs" "$W/run/$n/java"
  (cd "$W/run/$n/py" && PYTHONPATH="$W/fastapi" python3 -c "import sys; from programs import $n as m; sys.stdout.write(m.run())" </dev/null >../py.out)
  (cd "$W/run/$n/rs" && "$RUN" "$n" </dev/null >../rs.out) || { echo "NG $n: rust failed"; fail=1; continue; }
  (cd "$W/run/$n/java" && java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -cp "$W/java/build" "cobolto.$c" </dev/null >../java.out) || { echo "NG $n: java failed"; fail=1; continue; }
  for l in rs java; do
    if diff <(tr -d '\r' <"$W/run/$n/py.out") <(tr -d '\r' <"$W/run/$n/$l.out") >/dev/null; then
      same=$((same + 1))
    else
      echo "NG $n: $l differs"; diff <(tr -d '\r' <"$W/run/$n/py.out") <(tr -d '\r' <"$W/run/$n/$l.out") | head -10; fail=1
    fi
  done
done
echo "same=$same fail=$fail"
test "$same" -gt 0
exit "$fail"
