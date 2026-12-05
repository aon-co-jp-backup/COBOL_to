> Latest translations / 翻訳の最新版: [0-LATEST-TRANSLATIONS.md](0-LATEST-TRANSLATIONS.md)

# COBOL_to

**日本語 → English**

COBOL の方言・版・書式を**自動判定**し、選んだスタックのプロジェクトへ変換するツールです。
*Detects the COBOL dialect, standard and source format automatically and converts to the stack you choose.*

- リポジトリ / Repository: https://github.com/aon-co-jp/COBOL_to
- ライセンス / License: MIT

## 日本語

### できること
- **自動判定**: IBM Enterprise(メインフレーム)/ Micro Focus / GnuCOBOL / ACUCOBOL-GT / Fujitsu NetCOBOL / 日立 COBOL、規格は COBOL-68・74・85・2002/2014、書式は固定・自由。根拠つきで `COBOL_to-REPORT.md` に出力します。
- **変換先を選択**(4種):
  1. 最新 Python + 最新 FastAPI + Next.js/Node.js + HTML5/CSS3/TypeScript/Bootstrap
  2. 最新 Python + 最新 RFastAPI + 同上
  3. 最新 Rust + 最新 Poem
  4. 最新 Rust + 最新 RPoem(Bootstrap・TypeScript・Next.js・Node.js は使わない。RPoem は Rust→WASM 方針)
- **フォルダ選択**: 引数なしで起動すると、エクスプローラー(ファイル選択ダイアログ)が開き、プログラムや複数プロジェクトの上位フォルダを選べます。出力先は既存フォルダの選択も、新しい名前の入力(空欄は `<元>-converted`)もできます。
- **API**: Connect 形式 `POST /cobol_to.Program/Run`(REST は使いません)。

### 使い方
```
cobol_to                                  # フォルダ選択ダイアログが開く
cobol_to --src <dir> --target <fastapi|rfastapi|rust-poem|rpoem> --out <dir>
```

### 現在の制限(正直な状態)
- 変換できる構文: `PROGRAM-ID` / `01〜49・77・88`(PIC・VALUE・OCCURS・REDEFINES〈同型のみ別名、他は別領域+注記〉)/ `DISPLAY`(`WITH NO ADVANCING`)・`ACCEPT` / `MOVE`・`ADD`・`SUBTRACT`・`MULTIPLY`・`DIVIDE`(`REMAINDER`)・`COMPUTE`(小数=固定小数点、`ROUNDED`)/ `IF`(条件名・`NUMERIC`/`ALPHABETIC`)・`EVALUATE`(`THRU`)/ `PERFORM`(段落・`THRU`・`TIMES`・`UNTIL`・`VARYING`・インライン)・`GO TO`(`DEPENDING ON`)/ `STRING`・`UNSTRING`・`INSPECT`(`TALLYING FOR ALL`・`REPLACING ALL/FIRST`・`CONVERTING`)/ `INITIALIZE`・`SET` / `CALL "名前" USING`(生成物の `EXTERNAL`/`run_with` に登録)/ `COPY`(変換前に展開、`REPLACING ==a== BY ==b==` 可)/ 順編成ファイル(`SELECT`・`FD`・`OPEN`・`READ`・`WRITE`・`CLOSE`・`FILE STATUS`)/ `FUNCTION`(`LENGTH`・`UPPER-CASE`・`LOWER-CASE`・`REVERSE`・`MAX`・`MIN`・`ABS`・`MOD`・`NUMVAL`)。`samples/features.cbl`・`fileio.cbl`・`misc.cbl` を Python と Rust の両方で実行し、同じ出力になることを確認済み。
- **未対応(`TODO(COBOL_to)` として表示、黙って落とさない)**: `SORT`/`MERGE`/`SEARCH`、`EXEC SQL`/`EXEC CICS`、索引ファイル・相対ファイル(`INDEXED`/`RELATIVE`)・`REWRITE`/`START`/`DELETE`、`COMP-3` 等のバイナリ表現(桁だけ扱う)、参照修飾の書き込み側(`MOVE ... TO X(a:b)`)、多次元の添字、`STRING ... WITH POINTER`・`ON OVERFLOW`、`ON SIZE ERROR`、`SET ... TO FALSE`、`INSPECT ... BEFORE/AFTER`、動的 `CALL`、`WRITE ... ADVANCING`(改行のみ)、`REDEFINES` のメモリ重ね合わせ。`DISPLAY` は小数を小数点つきで表示(COBOL の暗黙小数点とは異なる)。`CALL` の引数は値渡しで、呼び先が変えた値は戻らない。
- メインフレームの EBCDIC ファイルは変換せず、レポートに載せるだけです(UTF-8/ASCII へ変換してから実行)。
- 生成物は「プログラムの登録表 + 雛形」までで、FastAPI/RFastAPI/RPoem 実サーバーへの接続、Next.js 画面の自動生成は未実装です。
- 生成プロジェクトの依存は**固定しません**(最新版は version-control の通知に従う)。

### インストーラー
| OS | 形式 | 作り方 |
|---|---|---|
| Windows x64 / ARM64 | `COBOL_to-Setup-x64.exe` / `-arm64.exe`(Inno Setup、ユーザー単位、PATH 追加は任意) | `installer/cobol_to.iss` |
| Linux amd64 / arm64 | `cobol-to_<版>_<arch>.deb`、`.tar.gz` | `installer/build-deb.sh` |
| macOS arm64 / x64 | `COBOL_to-<版>-macos-<arch>.pkg`(未署名) | `installer/build-pkg.sh` |

タグ `v*` の push で `.github/workflows/release.yml` が全 OS 分を作り、各 OS で install→実行→uninstall の通し試験をしてから Release に添付します。
検証状況: **v0.1.2 の CI で全6ジョブ成功**(Windows x64/ARM64・Linux amd64/arm64・macOS arm64/x64 で install→実行→uninstall の通し試験を通過)し、[Release v0.1.2](https://github.com/aon-co-jp/COBOL_to/releases/tag/v0.1.2) に 8 個のインストーラーと `SHA256SUMS.txt` を添付。実機での確認は Windows x64 と Linux amd64(WSL)のみで、他は CI のランナー上。macOS の署名・公証は未対応(未署名の .pkg は警告が出る)。

### 更新通知
自動更新しきれないものは、登録した 2 つのメールへ Claude 向けメッセージとして送ります → [NOTIFY.md](NOTIFY.md)(日英独露)。

## English

### What it does
- **Auto-detection**: IBM Enterprise (mainframe) / Micro Focus / GnuCOBOL / ACUCOBOL-GT / Fujitsu NetCOBOL / Hitachi COBOL; standards COBOL-68, 74, 85, 2002/2014; fixed or free format. Evidence goes to `COBOL_to-REPORT.md`.
- **Choose the target** (4 stacks): (1) latest Python + latest FastAPI + Next.js/Node.js + HTML5/CSS3/TypeScript/Bootstrap; (2) latest Python + latest RFastAPI + the same; (3) latest Rust + latest Poem; (4) latest Rust + latest RPoem (no Bootstrap, TypeScript, Next.js or Node.js; RPoem is Rust→WASM).
- **Folder picker**: started without arguments, a native file dialog opens so you can pick the top folder of a program or a multi-project tree. For the output you can pick an existing folder or type a new name (empty = `<source>-converted`).
- **API**: Connect style `POST /cobol_to.Program/Run` (no REST).

### Usage
```
cobol_to                                  # opens the folder picker
cobol_to --src <dir> --target <fastapi|rfastapi|rust-poem|rpoem> --out <dir>
```

### Current limits (honest status)
- Converted: `PROGRAM-ID`; `01–49/77/88` (PIC, VALUE, OCCURS, REDEFINES — aliased only when the types match, otherwise a separate area plus a note); `DISPLAY` (`WITH NO ADVANCING`), `ACCEPT`; `MOVE`, `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` (`REMAINDER`), `COMPUTE` (decimals as fixed point, `ROUNDED`); `IF` (condition names, `NUMERIC`/`ALPHABETIC`), `EVALUATE` (`THRU`); `PERFORM` (paragraph, `THRU`, `TIMES`, `UNTIL`, `VARYING`, inline), `GO TO` (`DEPENDING ON`); `STRING`, `UNSTRING`, `INSPECT` (`TALLYING FOR ALL`, `REPLACING ALL/FIRST`, `CONVERTING`); `INITIALIZE`, `SET`; `CALL "name" USING` (register the callee in the generated `EXTERNAL` / `run_with`); `COPY` (expanded before conversion, `REPLACING ==a== BY ==b==`); sequential files (`SELECT`, `FD`, `OPEN`, `READ`, `WRITE`, `CLOSE`, `FILE STATUS`); `FUNCTION` (`LENGTH`, `UPPER-CASE`, `LOWER-CASE`, `REVERSE`, `MAX`, `MIN`, `ABS`, `MOD`, `NUMVAL`). `samples/features.cbl`, `fileio.cbl` and `misc.cbl` run in both generated Python and Rust with identical output.
- **Not supported (shown as `TODO(COBOL_to)`, never dropped silently)**: `SORT`/`MERGE`/`SEARCH`, `EXEC SQL`/`EXEC CICS`, indexed/relative files (`INDEXED`/`RELATIVE`) and `REWRITE`/`START`/`DELETE`, binary representations such as `COMP-3` (only the digit count is used), reference modification as a target (`MOVE ... TO X(a:b)`; reads work), multi-dimensional subscripts, `STRING ... WITH POINTER` / `ON OVERFLOW`, `ON SIZE ERROR`, `SET ... TO FALSE`, `INSPECT ... BEFORE/AFTER`, dynamic `CALL`, `WRITE ... ADVANCING` (newline only), true memory overlay for `REDEFINES`. `DISPLAY` prints decimals with a decimal point (COBOL's implied point is not shown). `CALL` arguments are passed by value; changes made by the callee are not returned.
- EBCDIC mainframe files are not converted, only listed in the report (convert to UTF-8/ASCII first).
- Output is a program registry plus a skeleton; wiring into a real FastAPI/RFastAPI/RPoem server and generating the Next.js UI are not implemented.
- Dependencies of generated projects are **not pinned** (latest versions follow version-control notifications).

### Installers
See the table above. Tagging `v*` builds every installer in `.github/workflows/release.yml`, smoke-tests install → run → uninstall on each OS, then attaches them to the Release. Status: **all 6 jobs of the v0.1.2 CI passed** (install → run → uninstall on Windows x64/ARM64, Linux amd64/arm64, macOS arm64/x64) and [Release v0.1.2](https://github.com/aon-co-jp/COBOL_to/releases/tag/v0.1.2) carries 8 installers plus `SHA256SUMS.txt`. Real-machine checks exist only for Windows x64 and Linux amd64 (WSL); the rest ran on CI runners. macOS signing/notarization is not done (the unsigned .pkg shows a warning).

### Update notifications
What cannot be updated automatically is mailed to two registered addresses as a Claude message → [NOTIFY.md](NOTIFY.md) (JA/EN/DE/RU).

> このリポジトリの変換機能は `pl2pl` に統合され、組み合わせ選択は pl2pl が最優先で進めます。/ The conversion features of this repository are being merged into `pl2pl`, which now carries the selectable-stack feature as top priority. https://github.com/aon-co-jp/pl2pl

## 最優先機能 / Top-priority feature: 組み合わせを選べる変換 (`pl2pl web --backend ...`) (2026-11-19, 10 languages)

```
pl2pl web <dir> --backend <rust-axum|rust-poem|fastapi|rfastapi|rpoem|rporea>
                [--frontend bootstrap-ts|rust-wasm|none] [--db none|mysql|mariadb|postgres|sqlite] --out <dir>
```
COBOL は変換器で、C / C++ / Fortran は「そのままビルドして呼ぶ橋渡し」(`legacy/build.sh`)で、選んだ組み合わせのアプリの骨組みになります。Axum 版は実際に起動して呼び出しの成功を確認済みです(COBOL と C/C++)。RPoem / RPoRea は Bootstrap・TypeScript なし(Rust→WASM)。

### 日本語
やさしく言うと、「古いプログラム(COBOL・C・C++・Fortran)を、今のウェブのしくみに乗せる」機能です。サーバーは Axum・Poem・FastAPI・RPoem・RPoRea から、画面は HTML5・CSS3・TypeScript・Bootstrap から、データベースは MySQL・MariaDB・PostgreSQL・SQLite から、好きな組み合わせを選べます。COBOL は書き換えて変換します。C・C++・Fortran は元のまま動かし、ウェブから呼べるようにします(まだ Rust への書き換えはしません)。メインフレーム・UNIX・Linux・Windows・Mac の COBOL を別の OS の COBOL へ直す機能は `pl2pl cobol`(IBM→GnuCOBOL)にあります。
### English
In simple words: it puts old programs (COBOL, C, C++, Fortran) onto today's web. You pick the server (Axum, Poem, FastAPI, RPoem or RPoRea), the screen (HTML5, CSS3, TypeScript, Bootstrap) and the database (MySQL, MariaDB, PostgreSQL or SQLite) in any allowed mix. COBOL is rewritten. C, C++ and Fortran keep running as they are, and the web calls them (they are not rewritten into Rust yet). Turning COBOL from one OS into COBOL for another OS is `pl2pl cobol` (IBM to GnuCOBOL).
### 简体中文
简单地说:把旧程序(COBOL、C、C++、Fortran)放到今天的网页上。服务器可选 Axum、Poem、FastAPI、RPoem、RPoRea;界面可选 HTML5、CSS3、TypeScript、Bootstrap;数据库可选 MySQL、MariaDB、PostgreSQL、SQLite,自由组合。COBOL 会被改写;C、C++、Fortran 保持原样运行,由网页调用(暂不改写成 Rust)。把 COBOL 从一个系统转到另一个系统用 `pl2pl cobol`。
### 繁體中文
簡單地說:把舊程式(COBOL、C、C++、Fortran)放到現在的網頁上。伺服器可選 Axum、Poem、FastAPI、RPoem、RPoRea;畫面可選 HTML5、CSS3、TypeScript、Bootstrap;資料庫可選 MySQL、MariaDB、PostgreSQL、SQLite,自由搭配。COBOL 會被改寫;C、C++、Fortran 維持原樣執行,由網頁呼叫(暫不改寫成 Rust)。把 COBOL 從一個系統轉到另一個系統用 `pl2pl cobol`。
### 한국어
쉽게 말하면, 오래된 프로그램(COBOL, C, C++, Fortran)을 지금의 웹에 올려 주는 기능입니다. 서버는 Axum, Poem, FastAPI, RPoem, RPoRea 중에서, 화면은 HTML5, CSS3, TypeScript, Bootstrap 중에서, 데이터베이스는 MySQL, MariaDB, PostgreSQL, SQLite 중에서 마음대로 조합할 수 있습니다. COBOL은 다시 써서 변환하고, C·C++·Fortran은 그대로 실행하면서 웹에서 부릅니다(아직 Rust로 다시 쓰지는 않습니다). COBOL을 다른 OS의 COBOL로 바꾸는 일은 `pl2pl cobol`이 합니다.
### Deutsch
Einfach gesagt: Alte Programme (COBOL, C, C++, Fortran) werden ins heutige Web gebracht. Man wählt Server (Axum, Poem, FastAPI, RPoem oder RPoRea), Oberfläche (HTML5, CSS3, TypeScript, Bootstrap) und Datenbank (MySQL, MariaDB, PostgreSQL oder SQLite) frei im erlaubten Rahmen. COBOL wird umgeschrieben; C, C++ und Fortran laufen unverändert und werden vom Web aus aufgerufen (noch nicht nach Rust umgeschrieben). COBOL für ein anderes Betriebssystem erzeugt `pl2pl cobol`.
### Français
En termes simples : on met de vieux programmes (COBOL, C, C++, Fortran) sur le web d'aujourd'hui. On choisit le serveur (Axum, Poem, FastAPI, RPoem ou RPoRea), l'écran (HTML5, CSS3, TypeScript, Bootstrap) et la base de données (MySQL, MariaDB, PostgreSQL ou SQLite) dans les combinaisons permises. Le COBOL est réécrit ; C, C++ et Fortran tournent tels quels et sont appelés par le web (pas encore réécrits en Rust). Pour du COBOL d'un autre système, voir `pl2pl cobol`.
### Español
En palabras sencillas: lleva programas antiguos (COBOL, C, C++, Fortran) a la web de hoy. Eliges el servidor (Axum, Poem, FastAPI, RPoem o RPoRea), la pantalla (HTML5, CSS3, TypeScript, Bootstrap) y la base de datos (MySQL, MariaDB, PostgreSQL o SQLite) con las combinaciones permitidas. El COBOL se reescribe; C, C++ y Fortran siguen funcionando tal cual y la web los llama (todavía no se reescriben en Rust). Para COBOL de otro sistema operativo, usa `pl2pl cobol`.
### Português
Em palavras simples: leva programas antigos (COBOL, C, C++, Fortran) para a web de hoje. Você escolhe o servidor (Axum, Poem, FastAPI, RPoem ou RPoRea), a tela (HTML5, CSS3, TypeScript, Bootstrap) e o banco de dados (MySQL, MariaDB, PostgreSQL ou SQLite) nas combinações permitidas. O COBOL é reescrito; C, C++ e Fortran continuam rodando como estão e a web os chama (ainda não são reescritos em Rust). Para COBOL de outro sistema, use `pl2pl cobol`.
### Русский
Простыми словами: старые программы (COBOL, C, C++, Fortran) переносятся в сегодняшний веб. Сервер выбирается из Axum, Poem, FastAPI, RPoem, RPoRea; интерфейс — из HTML5, CSS3, TypeScript, Bootstrap; база данных — из MySQL, MariaDB, PostgreSQL, SQLite, в допустимых сочетаниях. COBOL переписывается; C, C++ и Fortran работают как есть, а веб их вызывает (в Rust пока не переписываются). COBOL для другой ОС делает `pl2pl cobol`.

**確認したこと / Verified**: Axum(COBOL 7本・C・C++)を起動して `POST /cobol_to.Program/Run` が正しい出力を返す。全組み合わせの検査は単体試験。**まだ / Not yet**: gfortran の実機ビルド(この PC の WSL に無い)、C/C++/Fortran→Rust の書き換え、COBOL→別 OS の COBOL の拡張、Axum 以外の起動確認。**進め方 / How we work**: 未了は確認せず自動で進める(元のリポジトリの削除だけは最後に確認)。 / Unfinished items go on automatically without asking (only deleting the original repos is confirmed first).

## 現状と完成予定 (2026-11-20) / Status and plan
### 日本語
**現状(確認済み)**: COBOL の方言・書式を自動判定し、FastAPI/RFastAPI/Rust+Poem/Rust+RPoem へ変換(Connect)。IF/EVALUATE/PERFORM/GO TO/小数/OCCURS/REDEFINES/88/STRING/UNSTRING/INSPECT(一部)/COPY/CALL/順編成ファイル I/O/ACCEPT FROM DATE・TIME・DAY・DAY-OF-WEEK。単体試験 11 件、Python と Rust の出力一致。
**完成予定(未了・この順で確認なしに進める)**: ①ON SIZE ERROR(PICTURE の桁数情報が要る) ②INSPECT BEFORE/AFTER ③SORT/MERGE/SEARCH ④索引・相対ファイルと REWRITE/START/DELETE ⑤COMP-3 などのバイナリ表現 ⑥参照修飾の書き込み・多次元添字 ⑦実際のメインフレーム由来の大きなプログラムでの通し ⑧EXEC SQL/CICS(未対応のまま TODO 表示)。
**約束**: 実機で確かめてから「できた」と書く/未対応は黙って落とさず明示する/秘密は書かない/新しい REST は作らない(Connect のみ)。
### English
**Current state (verified)**: Auto-detects the COBOL dialect and format and converts to FastAPI/RFastAPI/Rust+Poem/Rust+RPoem (Connect). Covers IF/EVALUATE/PERFORM/GO TO, decimals, OCCURS, REDEFINES, level 88, STRING/UNSTRING, part of INSPECT, COPY, CALL, sequential file I/O and ACCEPT FROM DATE/TIME/DAY/DAY-OF-WEEK. 11 unit tests; Python and Rust outputs match.
**Planned (open, continued automatically in this order)**: (1) ON SIZE ERROR (needs per-field PICTURE digit info), (2) INSPECT BEFORE/AFTER, (3) SORT/MERGE/SEARCH, (4) indexed/relative files with REWRITE/START/DELETE, (5) COMP-3 and other binary representations, (6) reference-modification writes and multi-dimensional subscripts, (7) an end-to-end run on large real mainframe programs, (8) EXEC SQL/CICS (stays flagged as TODO).
**Rules**: say "done" only after checking on a real system; never drop unsupported items silently, always flag them; keep secrets out; no new REST (Connect only).


### 追記 (2026-11-20) 紹介ページ / Intro pages
**日本語**: 紹介ページ https://easy-web.tokyo/COBOL_to/ とデモ https://easy-web.tokyo/COBOL_to/demo/(実際に変換・実行した入出力の記録)を公開した。VPS の `/root/easy-web-intros/COBOL_to/`(静的、ポート 8141)と `domains.toml` の `path_prefix` で配信。生成は runo の `scripts/gen-converters-intro.py`。日英のみで、他言語は準備中。
**English**: The intro page https://easy-web.tokyo/COBOL_to/ and the demo https://easy-web.tokyo/COBOL_to/demo/ (a record of real conversion/run input and output) are live. They are served statically from `/root/easy-web-intros/COBOL_to/` on the VPS (port 8141) through a `path_prefix` entry in `domains.toml`; generated by `scripts/gen-converters-intro.py` in runo. Japanese and English only; other languages are in preparation.

## 多言語: 現状と完成予定 / Status and plan in 10 languages (ja, en above)

### 简体中文 — 现状与计划 (2026-11-20)
*以下为 AI 翻译,并已由 AI 按母语水平审校;尚未经人类母语者校对。*

**现状(已验证)**: 自动识别 COBOL 的方言、版本和书写格式,并转换为 FastAPI / RFastAPI / Rust+Poem / Rust+RPoem(API 为 Connect)。支持 IF / EVALUATE / PERFORM / GO TO、定点小数、OCCURS、REDEFINES、88 级条件名、STRING / UNSTRING / INSPECT(部分)、COPY、CALL、顺序文件 I/O、ACCEPT FROM DATE/TIME。不支持的语法会标为 TODO(COBOL_to)。单元测试 11 项通过,Python 与 Rust 输出一致。

**计划(未完成,按此顺序自动推进)**: ON SIZE ERROR、INSPECT BEFORE/AFTER、SORT / SEARCH、索引文件、COMP-3、EXEC SQL/CICS,以及在大型真实主机程序上的完整验证。

原则:先在真实环境确认再说“完成”;不支持的内容绝不悄悄丢弃,而是明确标出;不写入机密;不新增 REST(仅 Connect)。

### 繁體中文(台灣) — 現況與計畫 (2026-11-20)
*以下為 AI 翻譯,並已由 AI 以母語水準審校;尚未經人類母語者校對。*

**現況(已驗證)**: 自動辨識 COBOL 的方言、版本與書寫格式,並轉換為 FastAPI / RFastAPI / Rust+Poem / Rust+RPoem(API 為 Connect)。支援 IF / EVALUATE / PERFORM / GO TO、定點小數、OCCURS、REDEFINES、88 層條件名、STRING / UNSTRING / INSPECT(部分)、COPY、CALL、循序檔案 I/O、ACCEPT FROM DATE/TIME。不支援的語法會標為 TODO(COBOL_to)。單元測試 11 項通過,Python 與 Rust 輸出一致。

**計畫(未完成,依此順序自動推進)**: ON SIZE ERROR、INSPECT BEFORE/AFTER、SORT / SEARCH、索引檔案、COMP-3、EXEC SQL/CICS,以及在大型真實主機程式上的完整驗證。

原則:先在真實環境確認才說「完成」;不支援的內容絕不悄悄丟棄,而是明確標出;不寫入機密;不新增 REST(僅 Connect)。

### 한국어 — 현황과 계획 (2026-11-20)
*아래는 AI가 번역하고 AI가 원어민 수준으로 검수한 것이며, 사람 원어민의 검수는 아직 받지 않았습니다.*

**현황(검증 완료)**: COBOL의 방언·버전·소스 형식을 자동 판별하여 FastAPI / RFastAPI / Rust+Poem / Rust+RPoem으로 변환합니다(API는 Connect). IF / EVALUATE / PERFORM / GO TO, 고정 소수점, OCCURS, REDEFINES, 88 조건명, STRING / UNSTRING / INSPECT(일부), COPY, CALL, 순차 파일 I/O, ACCEPT FROM DATE/TIME를 지원합니다. 지원하지 않는 구문은 TODO(COBOL_to)로 표시합니다. 단위 테스트 11건 통과, Python과 Rust의 출력이 같습니다.

**계획(미완료, 이 순서대로 자동 진행)**: ON SIZE ERROR, INSPECT BEFORE/AFTER, SORT / SEARCH, 인덱스 파일, COMP-3, EXEC SQL/CICS, 그리고 대규모 실제 메인프레임 프로그램에서의 전체 검증.

원칙: 실제 환경에서 확인한 뒤에만 "완료"라고 씁니다. 지원하지 않는 항목은 조용히 버리지 않고 명확히 표시합니다. 비밀 정보는 쓰지 않으며 새 REST는 만들지 않습니다(Connect만).

### Deutsch — Stand und Plan (2026-11-20)
*Die folgenden Texte wurden von einer KI übersetzt und von einer KI auf muttersprachliche Natürlichkeit geprüft; eine Prüfung durch menschliche Muttersprachler steht noch aus.*

**Aktueller Stand (geprüft)**: Erkennt Dialekt, Version und Quellformat von COBOL automatisch und wandelt nach FastAPI / RFastAPI / Rust+Poem / Rust+RPoem um (API: Connect). Unterstützt: IF / EVALUATE / PERFORM / GO TO, Festkommazahlen, OCCURS, REDEFINES, Bedingungsnamen der Stufe 88, STRING / UNSTRING / INSPECT (teilweise), COPY, CALL, sequenzielle Datei-E/A, ACCEPT FROM DATE/TIME. Nicht Unterstütztes wird als TODO(COBOL_to) markiert. 11 Unit-Tests bestehen; Python und Rust liefern dieselbe Ausgabe.

**Geplant (offen, wird in dieser Reihenfolge automatisch fortgesetzt)**: ON SIZE ERROR, INSPECT BEFORE/AFTER, SORT / SEARCH, indizierte Dateien, COMP-3, EXEC SQL/CICS sowie ein vollständiger Durchlauf mit großen echten Mainframe-Programmen.

Regeln: „Fertig“ erst nach Prüfung auf einem echten System; Nicht-Unterstütztes nie stillschweigend weglassen, sondern klar kennzeichnen; keine Geheimnisse ablegen; keine neue REST-API (nur Connect).

### Français — État et plan (2026-11-20)
*Les textes suivants ont été traduits par une IA et relus par une IA pour leur naturel ; ils n'ont pas encore été relus par des locuteurs natifs humains.*

**État actuel (vérifié)**: Détecte automatiquement le dialecte, la version et le format source de COBOL et convertit vers FastAPI / RFastAPI / Rust+Poem / Rust+RPoem (API : Connect). Prend en charge IF / EVALUATE / PERFORM / GO TO, décimaux en virgule fixe, OCCURS, REDEFINES, noms de condition de niveau 88, STRING / UNSTRING / INSPECT (en partie), COPY, CALL, E/S de fichiers séquentiels, ACCEPT FROM DATE/TIME. Ce qui n'est pas pris en charge est signalé par TODO(COBOL_to). 11 tests unitaires réussis ; Python et Rust donnent la même sortie.

**Prévu (ouvert, poursuivi automatiquement dans cet ordre)**: ON SIZE ERROR, INSPECT BEFORE/AFTER, SORT / SEARCH, fichiers indexés, COMP-3, EXEC SQL/CICS, ainsi qu'un essai complet sur de grands programmes mainframe réels.

Règles : n'écrire « terminé » qu'après vérification sur un système réel ; ne jamais abandonner en silence ce qui n'est pas pris en charge, mais le signaler clairement ; aucun secret ; pas de nouvelle API REST (Connect uniquement).

### Español — Estado y plan (2026-11-20)
*Los textos siguientes fueron traducidos por una IA y revisados por una IA en cuanto a naturalidad; aún no los ha revisado un hablante nativo humano.*

**Estado actual (verificado)**: Detecta automáticamente el dialecto, la versión y el formato fuente de COBOL y convierte a FastAPI / RFastAPI / Rust+Poem / Rust+RPoem (API: Connect). Admite IF / EVALUATE / PERFORM / GO TO, decimales de coma fija, OCCURS, REDEFINES, nombres de condición de nivel 88, STRING / UNSTRING / INSPECT (en parte), COPY, CALL, E/S de archivos secuenciales y ACCEPT FROM DATE/TIME. Lo que no se admite se marca con TODO(COBOL_to). 11 pruebas unitarias correctas; Python y Rust dan la misma salida.

**Previsto (pendiente, se continúa automáticamente en este orden)**: ON SIZE ERROR, INSPECT BEFORE/AFTER, SORT / SEARCH, archivos indexados, COMP-3, EXEC SQL/CICS y una prueba completa con programas grandes reales de mainframe.

Reglas: decir «terminado» solo tras comprobarlo en un sistema real; nunca descartar en silencio lo no admitido, sino señalarlo claramente; sin secretos; sin nuevas API REST (solo Connect).

### Português (BR) — Estado e plano (2026-11-20)
*Os textos a seguir foram traduzidos por uma IA e revisados por uma IA quanto à naturalidade; ainda não foram revisados por falantes nativos humanos.*

**Estado atual (verificado)**: Detecta automaticamente o dialeto, a versão e o formato-fonte do COBOL e converte para FastAPI / RFastAPI / Rust+Poem / Rust+RPoem (API: Connect). Suporta IF / EVALUATE / PERFORM / GO TO, decimais de ponto fixo, OCCURS, REDEFINES, nomes de condição de nível 88, STRING / UNSTRING / INSPECT (em parte), COPY, CALL, E/S de arquivos sequenciais e ACCEPT FROM DATE/TIME. O que não é suportado é marcado como TODO(COBOL_to). 11 testes unitários passam; Python e Rust dão a mesma saída.

**Planejado (em aberto, seguido automaticamente nesta ordem)**: ON SIZE ERROR, INSPECT BEFORE/AFTER, SORT / SEARCH, arquivos indexados, COMP-3, EXEC SQL/CICS e um teste completo com programas grandes reais de mainframe.

Regras: só dizer «concluído» depois de verificar em um sistema real; nunca descartar em silêncio o que não é suportado, mas sinalizar claramente; sem segredos; sem novas APIs REST (somente Connect).

### Русский — Состояние и план (2026-11-20)
*Следующие тексты переведены ИИ и проверены ИИ на естественность звучания; носители языка — люди — их пока не проверяли.*

**Текущее состояние (проверено)**: Автоматически определяет диалект, версию и формат исходника COBOL и преобразует в FastAPI / RFastAPI / Rust+Poem / Rust+RPoem (API — Connect). Поддерживает IF / EVALUATE / PERFORM / GO TO, десятичные числа с фиксированной точкой, OCCURS, REDEFINES, имена условий уровня 88, STRING / UNSTRING / INSPECT (частично), COPY, CALL, ввод-вывод последовательных файлов, ACCEPT FROM DATE/TIME. Неподдерживаемые конструкции помечаются как TODO(COBOL_to). 11 модульных тестов проходят; Python и Rust выдают одинаковый вывод.

**Планируется (не завершено, продолжается автоматически в таком порядке)**: ON SIZE ERROR, INSPECT BEFORE/AFTER, SORT / SEARCH, индексированные файлы, COMP-3, EXEC SQL/CICS, а также полная проверка на больших реальных мейнфрейм-программах.

Правила: писать «готово» только после проверки на реальной системе; неподдерживаемое никогда не отбрасывать молча, а явно помечать; не хранить секреты; не создавать новый REST (только Connect).

## アラビア語・ペルシャ語(イラン) / Arabic and Persian (Iran) — AI翻訳+AIネイティブ確認、人間のネイティブ確認はまだ

### العربية — الحالة والخطة (2026-11-20)

<div dir="rtl" lang="ar">

*النص التالي ترجمه الذكاء الاصطناعي وراجعه الذكاء الاصطناعي من حيث سلامة اللغة، ولم يراجعه بعدُ متحدث أصلي من البشر.*

**الحالة الحالية (تم التحقق منها)**: يكتشف تلقائيًا لهجة COBOL وإصدارها وتنسيق المصدر، ويحوّل البرنامج إلى FastAPI / RFastAPI / Rust+Poem / Rust+RPoem (الواجهة: Connect). يدعم IF / EVALUATE / PERFORM / GO TO، والأعداد العشرية ذات الفاصلة الثابتة، وOCCURS، وREDEFINES، وأسماء الشروط من المستوى 88، وSTRING / UNSTRING / INSPECT (جزئيًا)، وCOPY، وCALL، وإدخال/إخراج الملفات التسلسلية، وACCEPT FROM DATE/TIME. تُوسَم العبارات غير المدعومة بـ TODO(COBOL_to). نجح 11 اختبارًا من اختبارات الوحدة، ويعطي Python وRust المخرجات نفسها.

**المخطَّط له (غير مكتمل، يُتابَع تلقائيًا بهذا الترتيب)**: ON SIZE ERROR وINSPECT BEFORE/AFTER وSORT / SEARCH والملفات المفهرسة وCOMP-3 وEXEC SQL/CICS، إضافةً إلى تجربة كاملة على برامج حواسيب مركزية (mainframe) حقيقية كبيرة.

المبادئ: لا نكتب «تم» إلا بعد التحقق على نظام حقيقي؛ لا نُسقِط ما لا يُدعَم بصمت بل نضع عليه علامة واضحة؛ لا نكتب أسرارًا؛ لا نضيف واجهات REST جديدة (Connect فقط).

</div>

### فارسی (ایران) — وضعیت و برنامه (2026-11-20)

<div dir="rtl" lang="fa">

*متن زیر را هوش مصنوعی ترجمه و از نظر روانی زبان بازبینی کرده است؛ هنوز هیچ فارسی‌زبانِ بومیِ انسانی آن را بررسی نکرده است.*

**وضعیت کنونی (بررسی‌شده)**: گویش، نسخه و قالب کد منبع COBOL را خودکار تشخیص می‌دهد و برنامه را به FastAPI / RFastAPI / Rust+Poem / Rust+RPoem تبدیل می‌کند (API از نوع Connect است). از IF / EVALUATE / PERFORM / GO TO، اعداد اعشاری با ممیز ثابت، OCCURS، REDEFINES، نام شرط سطح ۸۸، STRING / UNSTRING / INSPECT (بخشی)، COPY، CALL، ورودی/خروجی فایل ترتیبی و ACCEPT FROM DATE/TIME پشتیبانی می‌کند. نحو پشتیبانی‌نشده با TODO(COBOL_to) علامت می‌خورد. ۱۱ آزمون واحد موفق است و خروجی Python و Rust یکسان است.

**برنامه‌ریزی‌شده (ناتمام؛ به‌صورت خودکار و با همین ترتیب ادامه می‌یابد)**: ON SIZE ERROR، INSPECT BEFORE/AFTER، SORT / SEARCH، فایل‌های اندیس‌دار، COMP-3، EXEC SQL/CICS و نیز آزمایش کامل روی برنامه‌های بزرگ و واقعی رایانهٔ مرکزی (مین‌فریم).

اصول: فقط پس از بررسی روی یک سامانهٔ واقعی می‌نویسیم «انجام شد»؛ آنچه پشتیبانی نمی‌شود هرگز بی‌صدا حذف نمی‌شود و آشکارا علامت می‌خورد؛ رازی (مانند گذرواژه و کلید) نمی‌نویسیم؛ REST جدید نمی‌سازیم (فقط Connect).

</div>


## 2026-11-21 更新: ON SIZE ERROR に対応 / Update: ON SIZE ERROR is supported

**日本語**: `ADD`・`SUBTRACT`・`MULTIPLY`・`DIVIDE`・`COMPUTE` の `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` を変換できるようになりました。結果が代入先の PICTURE の桁数をあふれる、または 0 で割るときは、代入せずエラー側の文を実行します(そうでなければ代入して `NOT ON SIZE ERROR` 側を実行)。Python と Rust の両方で、`ADD 5`→`OK1`、`ADD 20`(あふれ)→`OVER2`、`DIVIDE 10 BY 0`→`ZERO`、最終値 `95` と同じ出力になることを実際に動かして確認しました。単体試験は 12 件成功です。**まだ**: `ADD a b TO c d` のように対象が複数ある形は、あふれの判定をせず `TODO(COBOL_to)` を残します。他の言語の節にある「完成予定」の一覧は、毎朝の翻訳更新で順に直します(それまでは古い記述が残ります)。残りの完成予定: INSPECT BEFORE/AFTER、SORT/MERGE/SEARCH、索引・相対ファイル、COMP-3、EXEC SQL/CICS。

**English**: `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` on `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` and `COMPUTE` is now converted. When the result overflows the target's PICTURE digits, or the divisor is zero, the target is left unchanged and the error branch runs (otherwise the value is stored and the `NOT ON SIZE ERROR` branch runs). We ran the generated Python and Rust: `ADD 5` -> `OK1`, `ADD 20` (overflow) -> `OVER2`, `DIVIDE 10 BY 0` -> `ZERO`, final value `95`, identical in both. 12 unit tests pass. **Not yet**: forms with several targets, such as `ADD a b TO c d`, get no overflow check and keep a `TODO(COBOL_to)`. The "planned" lists in the other language sections will be corrected by the daily translation update (until then they are stale). Still planned: INSPECT BEFORE/AFTER, SORT/MERGE/SEARCH, indexed and relative files, COMP-3, EXEC SQL/CICS.

## 2026-11-21 更新: INSPECT の BEFORE/AFTER INITIAL に対応 / Update: INSPECT BEFORE/AFTER INITIAL is supported

**日本語**: `INSPECT ... TALLYING / REPLACING / CONVERTING` に `AFTER INITIAL a` と `BEFORE INITIAL b`(両方でも可)を付けた形を変換できます。対象は「a が最初に現れた直後から、b が最初に現れる直前まで」で、a が見つからなければ範囲は空、b が見つからなければ末尾までです。`"AXBXCXDXE"` に `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` を実行すると `AXB-C-DXE` になり、`TALLYING ... AFTER INITIAL "B"` の数は 3 で、Python と Rust の出力が一致することを実際に動かして確認しました。単体試験は 13 件成功です。**まだ**: `FOR CHARACTERS` / `LEADING` / `REPLACING LEADING` などは `TODO(COBOL_to)` のままです。残りの完成予定: SORT/MERGE/SEARCH、索引・相対ファイル、COMP-3、EXEC SQL/CICS。

**English**: `INSPECT ... TALLYING / REPLACING / CONVERTING` with `AFTER INITIAL a` and `BEFORE INITIAL b` (either or both) is now converted. The affected region runs from just after the first `a` to just before the first `b`; if `a` is not found the region is empty, and if `b` is not found it runs to the end. `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` on `"AXBXCXDXE"` gives `AXB-C-DXE`, and `TALLYING ... AFTER INITIAL "B"` counts 3; the generated Python and Rust were run and give identical output. 13 unit tests pass. **Not yet**: `FOR CHARACTERS`, `LEADING` and `REPLACING LEADING` still stay as `TODO(COBOL_to)`. Still planned: SORT/MERGE/SEARCH, indexed and relative files, COMP-3, EXEC SQL/CICS.
## 世界の言語での 2026-11-21 更新(ON SIZE ERROR・INSPECT BEFORE/AFTER) / 2026-11-21 update in 10 more languages (AI翻訳+AI確認、人間のネイティブ確認はまだ)

### 简体中文 — 更新 (2026-11-21)

*以下为 AI 翻译,并已由 AI 按母语水平审校;尚未经人类母语者校对。*

现已支持 `ADD`、`SUBTRACT`、`MULTIPLY`、`DIVIDE`、`COMPUTE` 的 `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx`:当结果超出目标 PICTURE 的位数,或除数为 0 时,不会赋值,而是执行错误分支;否则赋值并执行 `NOT ON SIZE ERROR` 分支。同时支持在 `INSPECT ... TALLYING / REPLACING / CONVERTING` 后加 `AFTER INITIAL a` 和 `BEFORE INITIAL b`(可只写其中一个):作用范围从第一个 a 之后开始,到第一个 b 之前结束;找不到 a 时范围为空,找不到 b 时一直到末尾。我们实际运行了生成的 Python 和 Rust:`ADD 5` 得到 `OK1`,`ADD 20`(溢出)得到 `OVER2`,`DIVIDE 10 BY 0` 得到 `ZERO`;对 `"AXBXCXDXE"` 执行 `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` 得到 `AXB-C-DXE`,两种语言的输出完全一致。单元测试 13 项通过。**尚未支持**:有多个目标的形式(如 `ADD a b TO c d`)不做溢出判断,仍保留 `TODO(COBOL_to)`;`FOR CHARACTERS`、`LEADING` 仍为 `TODO(COBOL_to)`。其余计划:SORT/MERGE/SEARCH、索引文件与相对文件、COMP-3、EXEC SQL/CICS。上面各语言章节中的“计划”清单已经过时,将由每日翻译更新来修正。

### 繁體中文(台灣) — 更新 (2026-11-21)

*以下為 AI 翻譯,並已由 AI 以母語水準審校;尚未經人類母語者校對。*

現已支援 `ADD`、`SUBTRACT`、`MULTIPLY`、`DIVIDE`、`COMPUTE` 的 `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx`:當結果超出目標 PICTURE 的位數,或除數為 0 時,不會賦值,而是執行錯誤分支;否則賦值並執行 `NOT ON SIZE ERROR` 分支。同時支援在 `INSPECT ... TALLYING / REPLACING / CONVERTING` 後加上 `AFTER INITIAL a` 與 `BEFORE INITIAL b`(可只寫其中一個):作用範圍從第一個 a 之後開始,到第一個 b 之前結束;找不到 a 時範圍為空,找不到 b 時則一直到結尾。我們實際執行了產生的 Python 與 Rust:`ADD 5` 得到 `OK1`,`ADD 20`(溢位)得到 `OVER2`,`DIVIDE 10 BY 0` 得到 `ZERO`;對 `"AXBXCXDXE"` 執行 `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` 得到 `AXB-C-DXE`,兩種語言的輸出完全相同。單元測試 13 項通過。**尚未支援**:有多個目標的形式(如 `ADD a b TO c d`)不做溢位判斷,仍保留 `TODO(COBOL_to)`;`FOR CHARACTERS`、`LEADING` 仍為 `TODO(COBOL_to)`。其餘計畫:SORT/MERGE/SEARCH、索引檔案與相對檔案、COMP-3、EXEC SQL/CICS。上方各語言章節中的「計畫」清單已經過時,將由每日翻譯更新來修正。

### 한국어 — 업데이트 (2026-11-21)

*아래는 AI가 번역하고 AI가 원어민 수준으로 검수한 것이며, 사람 원어민의 검수는 아직 받지 않았습니다.*

이제 `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE`, `COMPUTE`의 `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx`를 변환합니다. 결과가 대상 PICTURE의 자릿수를 넘치거나 0으로 나누면 값을 대입하지 않고 오류 쪽 문장을 실행하며, 그렇지 않으면 값을 대입한 뒤 `NOT ON SIZE ERROR` 쪽을 실행합니다. 또한 `INSPECT ... TALLYING / REPLACING / CONVERTING`에 `AFTER INITIAL a`와 `BEFORE INITIAL b`(한쪽만 써도 됨)를 붙인 형태도 지원합니다. 범위는 처음 나타난 a 바로 뒤부터 처음 나타난 b 바로 앞까지이며, a가 없으면 범위가 비고 b가 없으면 끝까지입니다. 생성된 Python과 Rust를 실제로 실행해 확인했습니다. `ADD 5`는 `OK1`, `ADD 20`(넘침)은 `OVER2`, `DIVIDE 10 BY 0`은 `ZERO`였고, `"AXBXCXDXE"`에 `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"`를 실행하면 `AXB-C-DXE`가 되어 두 언어의 출력이 같았습니다. 단위 테스트 13건이 통과했습니다. **아직 지원하지 않는 것**: `ADD a b TO c d`처럼 대상이 여러 개인 형태는 넘침 판정을 하지 않고 `TODO(COBOL_to)`로 남기며, `FOR CHARACTERS`와 `LEADING`도 `TODO(COBOL_to)`입니다. 남은 계획: SORT/MERGE/SEARCH, 인덱스 파일과 상대 파일, COMP-3, EXEC SQL/CICS. 위의 다른 언어 절에 있는 "계획" 목록은 지금은 오래된 내용이며, 매일의 번역 갱신에서 고칩니다.

### Deutsch — Aktualisierung (2026-11-21)

*Die folgenden Texte wurden von einer KI übersetzt und von einer KI auf muttersprachliche Natürlichkeit geprüft; eine Prüfung durch menschliche Muttersprachler steht noch aus.*

Jetzt werden `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` bei `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` und `COMPUTE` umgewandelt: Läuft das Ergebnis über die PICTURE-Stellen des Ziels hinaus oder ist der Divisor 0, wird nichts zugewiesen und stattdessen der Fehlerzweig ausgeführt; andernfalls wird zugewiesen und der Zweig `NOT ON SIZE ERROR` ausgeführt. Ebenso werden `INSPECT ... TALLYING / REPLACING / CONVERTING` mit `AFTER INITIAL a` und `BEFORE INITIAL b` (einzeln oder zusammen) unterstützt: Der Bereich reicht von direkt nach dem ersten a bis direkt vor dem ersten b; fehlt a, ist der Bereich leer, fehlt b, reicht er bis zum Ende. Wir haben das erzeugte Python und Rust tatsächlich ausgeführt: `ADD 5` ergibt `OK1`, `ADD 20` (Überlauf) ergibt `OVER2`, `DIVIDE 10 BY 0` ergibt `ZERO`; `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` auf `"AXBXCXDXE"` ergibt `AXB-C-DXE`, und beide Sprachen liefern dieselbe Ausgabe. 13 Unit-Tests bestehen. **Noch nicht unterstützt**: Formen mit mehreren Zielen wie `ADD a b TO c d` erhalten keine Überlaufprüfung und bleiben als `TODO(COBOL_to)` stehen; `FOR CHARACTERS` und `LEADING` bleiben ebenfalls `TODO(COBOL_to)`. Weiter geplant: SORT/MERGE/SEARCH, indizierte und relative Dateien, COMP-3, EXEC SQL/CICS. Die Listen „Geplant“ in den übrigen Sprachabschnitten oben sind damit veraltet und werden durch die tägliche Übersetzungsaktualisierung korrigiert.

### Français — Mise à jour (2026-11-21)

*Les textes suivants ont été traduits par une IA et relus par une IA pour leur naturel ; ils n'ont pas encore été relus par des locuteurs natifs humains.*

`ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` est désormais converti pour `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` et `COMPUTE` : si le résultat dépasse le nombre de chiffres de la PICTURE de la cible, ou si le diviseur est 0, rien n'est affecté et la branche d'erreur s'exécute ; sinon la valeur est affectée et la branche `NOT ON SIZE ERROR` s'exécute. Les formes `INSPECT ... TALLYING / REPLACING / CONVERTING` avec `AFTER INITIAL a` et `BEFORE INITIAL b` (l'un ou l'autre, ou les deux) sont aussi prises en charge : la zone va juste après le premier a jusqu'à juste avant le premier b ; si a est introuvable, la zone est vide, et si b est introuvable, elle va jusqu'à la fin. Nous avons réellement exécuté le Python et le Rust générés : `ADD 5` donne `OK1`, `ADD 20` (dépassement) donne `OVER2`, `DIVIDE 10 BY 0` donne `ZERO` ; `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` sur `"AXBXCXDXE"` donne `AXB-C-DXE`, et les deux langages produisent la même sortie. 13 tests unitaires réussis. **Pas encore pris en charge** : les formes à plusieurs cibles, comme `ADD a b TO c d`, n'ont pas de contrôle de dépassement et restent signalées par `TODO(COBOL_to)` ; `FOR CHARACTERS` et `LEADING` restent aussi `TODO(COBOL_to)`. Reste prévu : SORT/MERGE/SEARCH, fichiers indexés et relatifs, COMP-3, EXEC SQL/CICS. Les listes « Prévu » des autres sections de langue ci-dessus sont donc périmées ; la mise à jour quotidienne des traductions les corrigera.

### Español — Actualización (2026-11-21)

*Los textos siguientes fueron traducidos por una IA y revisados por una IA en cuanto a naturalidad; aún no los ha revisado un hablante nativo humano.*

Ahora se convierte `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` en `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` y `COMPUTE`: si el resultado desborda los dígitos de la PICTURE del destino, o si el divisor es 0, no se asigna nada y se ejecuta la rama de error; en caso contrario se asigna el valor y se ejecuta la rama `NOT ON SIZE ERROR`. También se admiten `INSPECT ... TALLYING / REPLACING / CONVERTING` con `AFTER INITIAL a` y `BEFORE INITIAL b` (uno solo o ambos): la zona va desde justo después de la primera a hasta justo antes de la primera b; si no se encuentra a, la zona queda vacía, y si no se encuentra b, llega hasta el final. Ejecutamos realmente el Python y el Rust generados: `ADD 5` da `OK1`, `ADD 20` (desbordamiento) da `OVER2`, `DIVIDE 10 BY 0` da `ZERO`; `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` sobre `"AXBXCXDXE"` da `AXB-C-DXE`, y ambos lenguajes producen la misma salida. Pasan 13 pruebas unitarias. **Aún no admitido**: las formas con varios destinos, como `ADD a b TO c d`, no comprueban el desbordamiento y se quedan como `TODO(COBOL_to)`; `FOR CHARACTERS` y `LEADING` también siguen como `TODO(COBOL_to)`. Sigue previsto: SORT/MERGE/SEARCH, archivos indexados y relativos, COMP-3, EXEC SQL/CICS. Las listas «Previsto» de las demás secciones de idioma de arriba han quedado desactualizadas; la actualización diaria de traducciones las corregirá.

### Português (BR) — Atualização (2026-11-21)

*Os textos a seguir foram traduzidos por uma IA e revisados por uma IA quanto à naturalidade; ainda não foram revisados por falantes nativos humanos.*

Agora `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` é convertido em `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` e `COMPUTE`: se o resultado estourar os dígitos da PICTURE do destino, ou se o divisor for 0, nada é atribuído e o ramo de erro é executado; caso contrário, o valor é atribuído e o ramo `NOT ON SIZE ERROR` é executado. Também são suportados `INSPECT ... TALLYING / REPLACING / CONVERTING` com `AFTER INITIAL a` e `BEFORE INITIAL b` (um deles ou os dois): a região vai de logo depois do primeiro a até logo antes do primeiro b; se a não for encontrado, a região fica vazia, e se b não for encontrado, vai até o fim. Executamos de fato o Python e o Rust gerados: `ADD 5` dá `OK1`, `ADD 20` (estouro) dá `OVER2`, `DIVIDE 10 BY 0` dá `ZERO`; `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` sobre `"AXBXCXDXE"` dá `AXB-C-DXE`, e as duas linguagens produzem a mesma saída. 13 testes unitários passam. **Ainda não suportado**: formas com vários destinos, como `ADD a b TO c d`, não têm verificação de estouro e continuam como `TODO(COBOL_to)`; `FOR CHARACTERS` e `LEADING` também continuam como `TODO(COBOL_to)`. Continua planejado: SORT/MERGE/SEARCH, arquivos indexados e relativos, COMP-3, EXEC SQL/CICS. As listas «Planejado» das demais seções de idioma acima estão desatualizadas; a atualização diária das traduções vai corrigi-las.

### Русский — Обновление (2026-11-21)

*Следующие тексты переведены ИИ и проверены ИИ на естественность звучания; носители языка — люди — их пока не проверяли.*

Теперь преобразуется `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` для `ADD`, `SUBTRACT`, `MULTIPLY`, `DIVIDE` и `COMPUTE`: если результат не помещается в число разрядов PICTURE получателя или делитель равен 0, значение не присваивается, а выполняется ветка ошибки; иначе значение присваивается и выполняется ветка `NOT ON SIZE ERROR`. Также поддерживаются `INSPECT ... TALLYING / REPLACING / CONVERTING` с `AFTER INITIAL a` и `BEFORE INITIAL b` (с одним из них или с обоими): область начинается сразу после первого a и заканчивается сразу перед первым b; если a не найдено, область пуста, а если не найдено b — идёт до конца. Мы действительно запустили сгенерированные Python и Rust: `ADD 5` даёт `OK1`, `ADD 20` (переполнение) даёт `OVER2`, `DIVIDE 10 BY 0` даёт `ZERO`; `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` для `"AXBXCXDXE"` даёт `AXB-C-DXE`, и вывод обоих языков совпадает. Проходят 13 модульных тестов. **Пока не поддерживается**: формы с несколькими получателями, например `ADD a b TO c d`, не проверяются на переполнение и остаются как `TODO(COBOL_to)`; `FOR CHARACTERS` и `LEADING` тоже остаются `TODO(COBOL_to)`. По-прежнему планируется: SORT/MERGE/SEARCH, индексированные и относительные файлы, COMP-3, EXEC SQL/CICS. Списки «Планируется» в остальных языковых разделах выше устарели; их исправит ежедневное обновление переводов.

### العربية — تحديث (2026-11-21)

<div dir="rtl" lang="ar">

*النص التالي ترجمه الذكاء الاصطناعي وراجعه الذكاء الاصطناعي من حيث سلامة اللغة، ولم يراجعه بعدُ متحدث أصلي من البشر.*

أصبح `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` مدعومًا الآن في `ADD` و`SUBTRACT` و`MULTIPLY` و`DIVIDE` و`COMPUTE`: إذا تجاوزت النتيجة عدد خانات PICTURE الخاصة بالهدف، أو كان المقسوم عليه 0، فلا تُسند القيمة ويُنفَّذ فرع الخطأ؛ وإلا تُسند القيمة ويُنفَّذ فرع `NOT ON SIZE ERROR`. ويُدعَم كذلك `INSPECT ... TALLYING / REPLACING / CONVERTING` مع `AFTER INITIAL a` و`BEFORE INITIAL b` (أحدهما أو كلاهما): يبدأ النطاق مباشرةً بعد أول a وينتهي مباشرةً قبل أول b؛ فإن لم يوجد a كان النطاق فارغًا، وإن لم يوجد b امتد إلى النهاية. شغّلنا فعليًا شيفرتَي Python وRust المولَّدتين: `ADD 5` يعطي `OK1`، و`ADD 20` (تجاوز) يعطي `OVER2`، و`DIVIDE 10 BY 0` يعطي `ZERO`؛ وتنفيذ `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` على `"AXBXCXDXE"` يعطي `AXB-C-DXE`، وكان ناتج اللغتين متطابقًا. نجح 13 اختبارًا من اختبارات الوحدة. **غير مدعوم بعدُ**: الصيغ ذات الأهداف المتعددة مثل `ADD a b TO c d` لا يُفحَص فيها التجاوز وتبقى موسومة بـ `TODO(COBOL_to)`؛ كما يبقى `FOR CHARACTERS` و`LEADING` موسومَين بـ `TODO(COBOL_to)`. ولا يزال مخططًا: SORT/MERGE/SEARCH، والملفات المفهرسة والنسبية، وCOMP-3، وEXEC SQL/CICS. وقوائم «المخطَّط له» في أقسام اللغات الأخرى أعلاه صارت قديمة، وسيصحّحها التحديث اليومي للترجمات.

</div>

### فارسی (ایران) — به‌روزرسانی (2026-11-21)

<div dir="rtl" lang="fa">

*متن زیر را هوش مصنوعی ترجمه و از نظر روانی زبان بازبینی کرده است؛ هنوز هیچ فارسی‌زبانِ بومیِ انسانی آن را بررسی نکرده است.*

اکنون `ON SIZE ERROR ... NOT ON SIZE ERROR ... END-xxx` در `ADD`، `SUBTRACT`، `MULTIPLY`، `DIVIDE` و `COMPUTE` تبدیل می‌شود: اگر نتیجه از تعداد ارقام PICTURE مقصد بیشتر شود یا مقسوم‌علیه 0 باشد، مقداری انتساب داده نمی‌شود و شاخهٔ خطا اجرا می‌شود؛ در غیر این صورت مقدار انتساب داده می‌شود و شاخهٔ `NOT ON SIZE ERROR` اجرا می‌گردد. همچنین `INSPECT ... TALLYING / REPLACING / CONVERTING` همراه با `AFTER INITIAL a` و `BEFORE INITIAL b` (یکی از آن‌ها یا هر دو) پشتیبانی می‌شود: محدوده درست بعد از اولین a آغاز می‌شود و درست پیش از اولین b پایان می‌یابد؛ اگر a پیدا نشود محدوده خالی است و اگر b پیدا نشود تا انتها ادامه می‌یابد. کدهای تولیدشدهٔ Python و Rust را واقعاً اجرا کردیم: `ADD 5` خروجی `OK1`، `ADD 20` (سرریز) خروجی `OVER2` و `DIVIDE 10 BY 0` خروجی `ZERO` می‌دهد؛ اجرای `REPLACING ALL "X" BY "-" AFTER INITIAL "B" BEFORE INITIAL "D"` روی `"AXBXCXDXE"` نتیجهٔ `AXB-C-DXE` را می‌دهد و خروجی هر دو زبان یکسان بود. ۱۳ آزمون واحد موفق است. **هنوز پشتیبانی نمی‌شود**: شکل‌های دارای چند مقصد، مانند `ADD a b TO c d`، بررسی سرریز ندارند و با `TODO(COBOL_to)` باقی می‌مانند؛ `FOR CHARACTERS` و `LEADING` نیز همچنان `TODO(COBOL_to)` هستند. برنامهٔ باقی‌مانده: SORT/MERGE/SEARCH، فایل‌های اندیس‌دار و نسبی، COMP-3 و EXEC SQL/CICS. فهرست‌های «برنامه‌ریزی‌شده» در بخش‌های زبانی دیگرِ بالا اکنون قدیمی است و به‌روزرسانی روزانهٔ ترجمه‌ها آن را اصلاح خواهد کرد.

</div>


## 2026-11-22 現状と完成予定と課題 / Status, plan and issues

### 日本語
**現状**: COBOL を Python(FastAPI/RFastAPI)と Rust(Poem/RPoem)へ変換。数値は10の累乗で拡大した整数、ファイルは固定長テキスト。対応済み: INSPECT(TALLYING/REPLACING/LEADING/CHARACTERS)、SEARCH/SEARCH ALL、SORT/MERGE(USING/GIVING と入出力手続き、RELEASE/RETURN)、COMP-3/COMP の記録、EXEC SQL(SELECT INTO・カーソル・SQLCODE・WHENEVER・指示変数)。Python は実 sqlite3 で、Rust は疑似ハンドラーで実行確認。試験20件成功。
**完成予定**: SQLSTATE/SQLERRM、NEXT 以外の FETCH、動的 SQL(PREPARE/EXECUTE)、表の SORT、COLLATING SEQUENCE、複数項目レコードの READ INTO、真の二分探索 SEARCH ALL、索引/相対ファイル、バイト単位の COMP-3、EXEC CICS。
**課題**: Rust の SQL は実 DB 接続が無く(C 依存の SQLite を使わない方針)疑似ハンドラーでしか検証していない。COMP-3/2進はファイル入出力で桁の文字として扱う制限がある。未対応の文は黙って落とさず TODO として出力する。

### English
**Status**: Converts COBOL to Python (FastAPI/RFastAPI) and Rust (Poem/RPoem). Numbers are integers scaled by powers of ten; files are fixed-width text. Done: INSPECT (TALLYING/REPLACING/LEADING/CHARACTERS), SEARCH/SEARCH ALL, SORT/MERGE (USING/GIVING, input/output procedures, RELEASE/RETURN), COMP-3/COMP recorded, EXEC SQL (SELECT INTO, cursors, SQLCODE, WHENEVER, indicator variables). Python verified with real sqlite3, Rust with a fake handler. 20 tests pass.
**Planned**: SQLSTATE/SQLERRM, FETCH other than NEXT, dynamic SQL (PREPARE/EXECUTE), table SORT, COLLATING SEQUENCE, READ INTO for multi-field records, true binary SEARCH ALL, indexed/relative files, byte-level COMP-3, EXEC CICS.
**Issues**: Rust SQL has no real DB connection (we avoid C-based SQLite) and is verified only with a fake handler. COMP-3/binary fields are handled as digit characters in file I/O. Unsupported statements are emitted as TODO, never silently dropped.

## 2026-11-22 追記: INDICATOR キーワード形 (日本語)
`:変数 INDICATOR :指示変数` の形を、`:変数:指示変数` と同じに扱うようにしました(パラメーターと `INTO` の両方)。`tests/samples/sql4.cbl` で、Python・Rust とも `sql3.cbl` と同じ出力になることを試験しました(21件成功)。固定形式の72桁を超える行は切り捨てられるため、長い EXEC SQL は折り返して書きます。残り: SQLSTATE・動的SQL・EXEC CICS。

## 2026-11-22 追記: SQLSTATE (日本語)
ソースに `SQLSTATE` が出てくるプログラムでは、SQL 文のたびに `SQLSTATE`(PIC X(5)、未宣言なら自動で追加)を SQLCODE から導きます(0→`00000`、100→`02000`、それ以外→`HY000`)。生成した Python を実際に動かし、`00000` と `02000` が出ることを確認しました(`tests/samples/sql5.cbl`、試験22件成功)。DBごとの細かい状態コードの対応は未了です。残り: 動的SQL・EXEC CICS。

## 2026-11-22 追記: EXECUTE IMMEDIATE(動的 SQL・日本語)
- `EXEC SQL EXECUTE IMMEDIATE :変数 END-EXEC` に対応しました。SQL 文を変数の中身(前後の空白は除去)から実行し、SQLCODE を更新します(Python・Rust 両方)。文字列定数を直接渡す形は通常の SQL 文として扱います。
- 試験は23件成功。生成した Python を実行し、CREATE・INSERT・SELECT の結果 `0` と `7` が出ることを確認しました(`tests/samples/sql6.cbl`)。Rust は生成コードの確認のみで、実行は未確認です。
- 未了: PREPARE/EXECUTE(`?` の引数つき)、EXEC CICS。

## 2026-11-23 追記: PREPARE / EXECUTE ... USING(日本語)
- `EXEC SQL PREPARE 名 FROM :変数` で SQL 文を名前つきで保存し、`EXEC SQL EXECUTE 名 [USING :a, :b]` で `?` に値を渡して実行できます(Python・Rust 両方)。未準備の名前を実行すると SQLCODE は -518 です。
- 試験は24件成功。生成した Python を実行し、`INSERT ... VALUES (?)` に 5 を渡して SELECT で 5 が返ることを確認しました(`tests/samples/sql7.cbl`)。Rust は生成コードの確認のみです。
- 未了: EXEC CICS、`DESCRIBE`/SQLDA を使う完全な動的 SQL。

## 2026-11-23 追記: EXEC CICS の最小対応(日本語)
- **調査(英語・日本語のWeb検索とGitHub)**: EXEC CICS を実際に Python/Rust へ変換するオープンソースは見つかりませんでした。多くのツールは CICS 部分に TODO を付けて人手に任せ、`viper-mf` は CICS を変換せずエミュレーターで動かす方式、`cobol-py` は EXEC CICS を抜き出す解析だけです。
- **実装**: `EXEC CICS SEND TEXT FROM(変数 または '文字列')` は表示に、`RETURN` と `ABEND` は終了にします。`READ FILE`・`XCTL`・`SEND MAP` など、ほかの命令は黙って落とさず「未対応」の TODO として残します。
- 試験は25件成功(`exec_cics_minimal`)。生成した Python の文字列確認までで、画面(BMS マップ)の再現はしていません。
- 未了: SEND/RECEIVE MAP(BMS)、READ/WRITE FILE、XCTL/LINK、COMMAREA。

- 2026-11-23 追記: `EXEC CICS LINK PROGRAM('X') [COMMAREA(x)]` を CALL へ、`XCTL` は CALL のあと終了へ移すようにしました(PROGRAM が変数の動的指定、SEND/RECEIVE MAP、READ/WRITE FILE は引き続き TODO)。試験25件成功。

- 2026-11-23 update: `EXEC CICS LINK PROGRAM('X') [COMMAREA(x)]` now becomes a CALL, and `XCTL` becomes a CALL followed by a stop (dynamic PROGRAM names, SEND/RECEIVE MAP and READ/WRITE FILE remain TODO). 25 tests pass.

## 2026-11-25 現況・未了 / Status and open items

*日本語・English が基本、ほかの言語は AI 翻訳(ネイティブ確認前)。 / Japanese and English are the base; other languages are AI-translated, not native-checked.*

### 日本語

現状: COBOL の方言・規格・書式を自動判定し、選んだスタックへ変換する道具。最近は EXEC CICS の LINK/XCTL を CALL へ移し、SEND TEXT/RETURN/ABEND の最小対応、動的 SQL(EXECUTE IMMEDIATE・PREPARE・EXECUTE USING)に対応した。残り: Mac・iPhone の実機での確認(ここには実機がありません)。翻訳: AI 翻訳(ja/en 以外)、ネイティブの確認はまだです。

### English

Status: a tool that auto-detects the COBOL dialect, standard and source format and converts to the stack you choose. Recently it ported EXEC CICS LINK/XCTL to CALL, added minimal SEND TEXT/RETURN/ABEND support, and handles dynamic SQL (EXECUTE IMMEDIATE, PREPARE, EXECUTE USING). Open: checks on a real Mac and iPhone (no such devices here). Translations: AI-translated (other than ja/en), not yet checked by native speakers.

### 简体中文

现状:自动判别 COBOL 方言、标准与书写格式,并转换到所选技术栈的工具。最近把 EXEC CICS 的 LINK/XCTL 迁移为 CALL,最小化支持了 SEND TEXT/RETURN/ABEND,并支持动态 SQL(EXECUTE IMMEDIATE、PREPARE、EXECUTE USING)。待办:在真实的 Mac 和 iPhone 上验证(这里没有这些设备)。翻译:由 AI 翻译,尚未经母语者确认。

### 繁體中文

現況:自動判別 COBOL 方言、標準與書寫格式,並轉換到所選技術堆疊的工具。最近把 EXEC CICS 的 LINK/XCTL 移轉為 CALL,以最小範圍支援 SEND TEXT/RETURN/ABEND,並支援動態 SQL(EXECUTE IMMEDIATE、PREPARE、EXECUTE USING)。待辦:在實體 Mac 和 iPhone 上驗證(這裡沒有這些裝置)。翻譯:由 AI 翻譯,尚未經母語人士確認。

### 한국어

현황: COBOL의 방언·표준·소스 형식을 자동으로 판별해 선택한 스택으로 변환하는 도구입니다. 최근 EXEC CICS의 LINK/XCTL을 CALL로 옮겼고, SEND TEXT/RETURN/ABEND를 최소 범위로 지원하며, 동적 SQL(EXECUTE IMMEDIATE, PREPARE, EXECUTE USING)을 처리합니다. 남은 일: 실제 Mac과 iPhone에서의 확인(여기에는 해당 기기가 없습니다). 번역: AI 번역이며 원어민의 확인은 아직 받지 않았습니다.

### Deutsch

Stand: ein Werkzeug, das COBOL-Dialekt, Standard und Quellformat automatisch erkennt und in den gewählten Stack umwandelt. Zuletzt wurden EXEC CICS LINK/XCTL auf CALL abgebildet, SEND TEXT/RETURN/ABEND minimal unterstützt und dynamisches SQL (EXECUTE IMMEDIATE, PREPARE, EXECUTE USING) ergänzt. Offen: Prüfung auf einem echten Mac und iPhone (solche Geräte haben wir hier nicht). Übersetzungen: KI-übersetzt, noch nicht von Muttersprachlern geprüft.

### Français

État : un outil qui détecte automatiquement le dialecte, la norme et le format source COBOL et convertit vers la pile choisie. Récemment, EXEC CICS LINK/XCTL a été porté vers CALL, SEND TEXT/RETURN/ABEND est pris en charge a minima et le SQL dynamique (EXECUTE IMMEDIATE, PREPARE, EXECUTE USING) est géré. Reste à faire : vérifier sur un vrai Mac et un vrai iPhone (nous n'avons pas ces appareils ici). Traductions : faites par IA, pas encore relues par des locuteurs natifs.

### Español

Estado: una herramienta que detecta automáticamente el dialecto, el estándar y el formato fuente de COBOL y convierte a la pila elegida. Hace poco se portó EXEC CICS LINK/XCTL a CALL, se añadió un soporte mínimo de SEND TEXT/RETURN/ABEND y se admite SQL dinámico (EXECUTE IMMEDIATE, PREPARE, EXECUTE USING). Pendiente: comprobar en un Mac y un iPhone reales (aquí no tenemos esos dispositivos). Traducciones: hechas por IA, aún sin revisión de hablantes nativos.

### Português

Situação: uma ferramenta que detecta automaticamente o dialeto, o padrão e o formato-fonte do COBOL e converte para a pilha escolhida. Recentemente portou EXEC CICS LINK/XCTL para CALL, ganhou suporte mínimo a SEND TEXT/RETURN/ABEND e trata SQL dinâmico (EXECUTE IMMEDIATE, PREPARE, EXECUTE USING). Pendente: verificar em um Mac e um iPhone de verdade (não temos esses aparelhos aqui). Traduções: feitas por IA, ainda não revisadas por falantes nativos.

### Русский

Состояние: инструмент, который автоматически определяет диалект, стандарт и формат исходного текста COBOL и преобразует его в выбранный стек. Недавно EXEC CICS LINK/XCTL перенесены на CALL, добавлена минимальная поддержка SEND TEXT/RETURN/ABEND и динамического SQL (EXECUTE IMMEDIATE, PREPARE, EXECUTE USING). Осталось: проверка на настоящих Mac и iPhone (таких устройств у нас здесь нет). Переводы: выполнены ИИ, носители языка их пока не проверяли.

### العربية

الوضع: أداة تكتشف تلقائيًا لهجة COBOL ومعيارها وصيغة المصدر وتحوّلها إلى المكدس الذي تختاره. نُقل مؤخرًا EXEC CICS LINK/XCTL إلى CALL، وأُضيف دعم أدنى لـ SEND TEXT/RETURN/ABEND، ودعم SQL الديناميكي (EXECUTE IMMEDIATE وPREPARE وEXECUTE USING). المتبقي: التحقق على جهازَي Mac وiPhone حقيقيين (لا تتوفر لدينا هذه الأجهزة هنا). الترجمات: أنجزها الذكاء الاصطناعي ولم يراجعها بعدُ متحدثون أصليون.

### فارسی

وضعیت: ابزاری که گویش، استاندارد و قالب متن COBOL را خودکار تشخیص می‌دهد و به پشتهٔ انتخابی تبدیل می‌کند. اخیراً EXEC CICS LINK/XCTL به CALL منتقل شده، پشتیبانی حداقلی از SEND TEXT/RETURN/ABEND افزوده شده و SQL پویا (EXECUTE IMMEDIATE، PREPARE، EXECUTE USING) پشتیبانی می‌شود. باقی‌مانده: بررسی روی Mac و iPhone واقعی (این دستگاه‌ها را اینجا نداریم). ترجمه‌ها: با هوش مصنوعی انجام شده و هنوز گویشوران بومی آن‌ها را بررسی نکرده‌اند.

<!-- directive-20261125-1130 -->
## 2026-11-25 指示(11:30 まで確認不要) / Directive (no confirmation until 11:30)
**日本語**: 2026-11-25 11:30 まで、未了は確認なしで完成まで自動で進める。需要が少ない・必要性が低いと判断される、あるいは1から大規模に作り直す必要があっても、別の方式で済ませず、正面から作り直す。同時に開発する対象: COBOL_to・Java_to・RFastAPI・2RFastAPI(他の言語・フレームワークから RFastAPI 互換へ。Node.js・TypeScript は例外的に選べ、選ばない選択も可能)・RMojo・RPoRea(RPoem と Reaxt の統合)・2RPoRea(他の言語・フレームワークから RPoRea へ)・Reaxt(React+Next.js+Nuxt.js+Nest.js の統合)。1つ変えたら他を確認し、README・CLAUDE・PORTING・POLICY を日英で同じ日に更新する。
**English**: Until 2026-11-25 11:30, carry unfinished work through to completion automatically without asking. Even if demand looks low or a large from-scratch rewrite is needed, do not substitute another approach; do the real work. Developed together: COBOL_to, Java_to, RFastAPI, 2RFastAPI (converts other languages and frameworks to RFastAPI-compatible code; Node.js and TypeScript are an optional exception and choosing neither is allowed), RMojo, RPoRea (RPoem and Reaxt integrated), 2RPoRea (converts other languages and frameworks to RPoRea) and Reaxt (React + Next.js + Nuxt.js + Nest.js integrated). When one changes, check the others and update README, CLAUDE, PORTING and POLICY in Japanese and English the same day.

<!-- directive-20261125-mojo -->
## 2026-11-25 追記: RFastAPI は Mojo から使えること / Addendum: RFastAPI must be usable from Mojo
**日本語**: RFastAPI は **Mojo から使用できる仕様**を保つ(Python 構文・Rust 実装・Mojo 対応、Windows では RMojo の `compat/wsl-bridge` 経由で WSL 上の Mojo を使う)。2RFastAPI の変換結果も Mojo から使えること。現状: `mojo/` は参照実装で、段階B・Cのサーバーは実験的。Mojo からの呼び出しの実機確認は、確認済みの範囲だけを「確認済み」と書く。11:30 まで確認なしで自動で進める。
**English**: RFastAPI keeps the **specification of being usable from Mojo** (Python syntax, Rust core, Mojo support; on Windows the real Mojo in WSL is driven through RMojo's `compat/wsl-bridge`). Output of 2RFastAPI must be usable from Mojo too. Current state: `mojo/` is a reference implementation and its stage B/C servers are experimental. Only what was actually run is called "verified". Continue automatically without asking until 11:30.

## 2026-11-26 追記: Java 出力のファイル入出力・SORT・SQL・範囲つき INSPECT / Java output: file I/O, SORT, SQL, scoped INSPECT
**日本語**
- `--target java` で、ファイル入出力(OPEN/CLOSE/READ/WRITE、固定長レコード・FILE STATUS)、SORT/MERGE(RELEASE/RETURN、入力・出力手続き)、EXEC SQL(SELECT INTO・カーソル・指示変数・PREPARE/EXECUTE・EXECUTE IMMEDIATE)、AFTER/BEFORE つき INSPECT を、Rust 版と同じ動きで出力するようにした。TODO の注記は出なくなった。
- SQL の実行先は生成クラスの `setSqlHandler(SqlHandler)` で登録する(未登録なら SQLCODE=-1)。Java には標準の sqlite が無いため、試験では Python 版と同じ sqlite3 の既定処理を橋渡しで呼ぶハンドラーを登録して比べた。
- **確認済み(javac・java で実行し、Python 出力と比較)**: fileio・inspect2・merge1・sort1・sort2・sql1〜7 の12本が一致。ほかに hello・calc・comp3・eval・eval2・features・search1 も一致。misc は Python 側が例外で止まるため比較対象外。生成サーバーは hello 200・未知 404・不正JSON 400・GET 405、fileio も 200 を確認。`cargo test` 26件成功。

**English**
- `--target java` now emits file I/O (OPEN/CLOSE/READ/WRITE, fixed-width records, FILE STATUS), SORT/MERGE (RELEASE/RETURN, input/output procedures), EXEC SQL (SELECT INTO, cursors, indicators, PREPARE/EXECUTE, EXECUTE IMMEDIATE) and INSPECT with AFTER/BEFORE, behaving like the Rust output. No TODO notes remain for these.
- Register the SQL backend with the generated class's `setSqlHandler(SqlHandler)` (SQLCODE -1 when none). Java has no built-in sqlite, so the test registered a handler that bridges to the same sqlite3 default as the Python output.
- **Verified (javac/java, compared with the Python output)**: fileio, inspect2, merge1, sort1, sort2 and sql1-7 (12) match; hello, calc, comp3, eval, eval2, features and search1 also match. misc is excluded because the Python side stops with an exception. The generated server returns hello 200, unknown 404, bad JSON 400, GET 405, and fileio 200. `cargo test`: 26 passed.

## Versionless API の方針 / Versionless API policy (2026-11-25)
**日本語**: このリポジトリのAPIは **Versionless**(URL・パッケージ名に `v1` 等を付けず、互換性を壊さず足すだけで進化させる)。欄は足すだけ・足す欄は省略可能・知らない欄は無視・名前変更は新名を足して旧を非推奨に(期限は既定で6か月以上、使用0を確認してから削除)・enumは未知の値を許容・安全上の緊急修正は例外。既存の `.v1` は呼び出し側を壊さないよう当面残し、版なしの別名を追加して段階的に畳む。詳細・出典は [`runo/API-POLICY.md`](https://github.com/aon-co-jp/runo/blob/main/API-POLICY.md) 末尾。適用はこれから順に行う。
**English**: This repository's APIs are **Versionless**: no `v1` in URLs or package names; evolve by adding only, without breaking compatibility. Only add fields, new fields are optional, ignore unknown fields, rename by adding the new name and deprecating the old (default deadline 6 months or more, remove only after confirming zero use), tolerate unknown enum values, emergency security fixes are the exception. Existing `.v1` names stay for now so callers do not break; a versionless alias is added and `.v1` is retired in stages. Details and sources: the end of [`runo/API-POLICY.md`](https://github.com/aon-co-jp/runo/blob/main/API-POLICY.md). Rollout is step by step.

## API 方針: REST 全廃・gRPC / Connect へ
**日本語**: このリポジトリでは **REST API を新規に作らない**。ブラウザ・`curl` から呼ぶ API は **Connect の単純呼び出し**(`POST /<パッケージ>.<Service>/<Method>`、`content-type: application/json`)、サービス間は **gRPC / gRPC-web**。GraphQL は読み取り専用。既存の REST は触るときに移し、移したら旧経路は消す。JSON は RS-JSON(`from_str_secure` / `parse_secure`)で読む。例外は相手の規格が形を決めるもの(ACME、OAuth/OIDC のコールバック、第三者の Webhook、ヘルスチェック、静的ファイル、OTLP)のみ。迷ったら Connect。正本は [`runo/API-POLICY.md`](https://github.com/aon-co-jp/runo/blob/main/API-POLICY.md)。
**English**: This repository **does not add new REST APIs**. APIs called from browsers or `curl` use **Connect unary calls** (`POST /<package>.<Service>/<Method>`, `content-type: application/json`); service-to-service calls use **gRPC / gRPC-web**. GraphQL is read-only. Existing REST is migrated when touched and the old route is removed. Read JSON with RS-JSON (`from_str_secure` / `parse_secure`). Exceptions are only shapes dictated by someone else's standard (ACME, OAuth/OIDC callbacks, third-party webhooks, health checks, static files, OTLP). When in doubt, use Connect. Source of truth: the link above.

## 完成まで作り切る方針 / Finish everything policy (2026-11-27)
**日本語**: 全リポジトリで、**未確認は自動で確認し、未実施は実施し、未了は完成させる**(確認を求めず進める)。使用頻度が低いと判断される機能や、**1から作り直す大規模開発になる内容でも、やめずに最後まで開発・TEST・DEBUGする**(別の方式で済ませない、後回しにしない)。進め方: 調査(英語・日本語の検索とGitHub) → 設計 → 実装 → 実機/実データで確認 → 失敗は原因を直して再試験 → README・CLAUDE・PORTING・POLICY を日英で更新 → push。「できた」と書くのは実測した範囲だけ、確認できなかった所は「未確認」と正直に書く。例外(確認を取る): 元に戻せない削除、秘密の公開、所有者の認証・決済・実機操作が要るもの、利用者のシステム設定の変更。
**English**: In every repository, **verify what is unverified, do what is not yet done, and finish what is unfinished** automatically, without asking. Even features that look rarely used, or work that means **a large rewrite from scratch, are developed, tested and debugged to the end** (no substituting another approach, no postponing). Method: research (English and Japanese search plus GitHub) -> design -> implement -> verify on real devices or data -> fix causes and retest on failure -> update README, CLAUDE, PORTING and POLICY in Japanese and English -> push. Write "done" only for what was measured, and say "unverified" honestly for the rest. Exceptions that still need confirmation: irreversible deletions, publishing secrets, anything needing the owner's authentication, payment or real-device actions, and changes to the user's system settings.

## 2026-12-03 生成した Rust の整形と RPoem の既定の場所 / Formatting generated Rust and the RPoem default path

**日本語**
- `pl2pl web` が出力した Rust を `rustfmt` で整えるようにした(無い場合は知らせるだけ)。
- COBOL_to の RPoem の既定の場所を `F:/RPoem` から `../RPoem` に変えた(環境変数 `RPOEM_DIR` は従来どおり)。以前の記録の「既定 `F:/RPoem`」はこの変更で古くなりました。Windows で `F:\RPoem` の隣でない場所に出力する場合は `RPOEM_DIR` を指定してください。
- 確認(WSL): C と COBOL × rust-axum・rust-poem・rpoem の6通りで、整形の差分なし、ビルド・起動・呼び出し成功、画面200。試験は pl2pl 104件、COBOL_to 26件成功。
- 未確認: fortran・cpp の出力の整形後の実行、Windows 上の生成。

**English**
- `pl2pl web` now formats the generated Rust with `rustfmt` (it only reports when rustfmt is unavailable).
- COBOL_to's default RPoem location changed from `F:/RPoem` to `../RPoem` (`RPOEM_DIR` works as before). Earlier notes saying the default is `F:/RPoem` are outdated. On Windows, set `RPOEM_DIR` if the output is not next to RPoem.
- Verified on WSL: C and COBOL with rust-axum, rust-poem and rpoem (six combinations) have no formatting diff, build, start, answer calls and serve the page (200). pl2pl 104 tests and COBOL_to 26 tests pass.
- Unverified: running Fortran and C++ outputs after formatting, and generation on Windows.

**再開メッセージ / Resume message**: 前の続きです。`F:\runo\PORTING.md` の末尾を読み、変換系(Fortran・C++ の出力、DB 付きの出力、2RPoRea、Reaxt、言語間変換)を生成物を実行して確かめながら 2026-12-03 21:00 まで確認なしで進めてください。 / Continuing: read the end of `F:\runo\PORTING.md` and keep verifying converter outputs (Fortran and C++, outputs with a database, 2RPoRea, Reaxt, cross-language conversion) until 2026-12-03 21:00 without asking.

## 2026-12-03 Windows 上での pl2pl 生成を確認 / pl2pl generation checked on Windows

**日本語**
- Windows で COBOL の小さな見本を `pl2pl web --backend rust-axum` で変換し、ビルド・起動・呼び出し(`{"program":"hello"}` で200)を確認。画面200、無い名前404、約70KBの本文413。
- COBOL_to を修正: 生成する `Cargo.toml` の古い `F:\RPoem` の注記と、変換コードの命名警告をなくした。試験26件成功。
- 条件: `cobol_to` が PATH に必要。呼び出し名はファイル名(小文字の `hello`)。
- 未確認: この PC に C コンパイラが無いため、C・C++・Fortran の Windows 上の生成。ほかの backend の Windows 上のビルド。

**English**
- On Windows, a small COBOL sample converted with `pl2pl web --backend rust-axum` builds, starts and answers (200 for `{"program":"hello"}`); page 200, unknown name 404, ~70 KB body 413.
- Fixed COBOL_to: removed the stale `F:\RPoem` comment in the generated `Cargo.toml` and the naming warning in converted code. 26 tests pass.
- Requirements: `cobol_to` must be on PATH; the call name is the file name (lowercase `hello`).
- Unverified: C, C++ and Fortran generation on Windows (no C compiler on this PC), and other backends on Windows.

**再開メッセージ / Resume message**: 前の続きです。`F:\runo\PORTING.md` の末尾を読み、Windows 上の他の backend の生成、rust-wasm 画面、RMojo を進めてください。 / Continuing: read the end of `F:\runo\PORTING.md`, then check other backends on Windows, the rust-wasm page and RMojo.

## 2026-12-03 COBOL の NOT AT END を修正と混在プロジェクト試験 / COBOL NOT AT END fix and mixed-project test

**日本語**
- 不具合を修正(COBOL_to): `AT END MOVE "Y" TO E NOT AT END DISPLAY REC` の `NOT AT END` を直前の `MOVE` が転記先として読み、読み込んだ行が表示されず末尾に余分な表示が出ていた。`NOT` は予約語なので、対象や転記先の区切りにした。試験27件成功。見本20本の rust-poem 向け出力は修正前と同じ。
- 実測(WSL): ファイル出力と読み込みをする COBOL が go・rust-axum・rpoem で `ALPHA`、`BETA` の2行を返す。同じフォルダーの C・Go・Python は legacy アプリとして別に生成され、3 backend とも呼び出し成功。
- 制限と未確認: cobol アプリと legacy アプリは同じ 127.0.0.1:8080 を使うので同時には起動できない。本物の COBOL 処理系(GnuCOBOL)との出力比較、SQL を使う COBOL の go 出力、引数・入力、PHP の実行は未確認。

**English**
- Fixed a bug in COBOL_to: in `AT END MOVE "Y" TO E NOT AT END DISPLAY REC`, the preceding `MOVE` read `NOT AT END` as targets, so records were not displayed and one extra line appeared at the end. `NOT` is reserved, so it now ends operand and target lists. 27 tests pass; rust-poem output for the 20 samples is unchanged.
- Verified on WSL: a COBOL program that writes and reads a file returns `ALPHA` and `BETA` with go, rust-axum and rpoem. C, Go and Python in the same folder are generated as a separate legacy app and answer on all three backends.
- Limits and unverified: the cobol and legacy apps both use 127.0.0.1:8080, so they cannot run at the same time. No comparison with a real COBOL compiler (GnuCOBOL); COBOL using SQL with go, arguments or input, and running PHP are unverified.

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: 前の続きです。`github.com/aon-co-jp/pl2pl`、`COBOL_to`、`runo` を clone し、`runo/PORTING.md` の末尾を読んでください。次は引数・入力を持つプログラム、SQL を使う COBOL の go 出力、PHP の実行確認(php-cli が必要)です。pl2pl 最優先、確認不要、実測してから完了、秘密は書かない、新しい REST は作らない、毎回日英で README・CLAUDE・PORTING・POLICY を更新して commit・push・VPS 反映、返答は日本語のみ。期限は 2026-12-04 07:00。
- English: Continuing. Clone `aon-co-jp/pl2pl`, `COBOL_to` and `runo` and read the end of `runo/PORTING.md`. Next: programs with arguments or input, COBOL using SQL with go, and running the PHP bridge (needs php-cli). pl2pl first, no confirmation needed, verify before claiming done, no secrets, no new REST, update the four docs in Japanese and English, commit, push and update the VPS each time, reply in Japanese. Deadline 2026-12-04 07:00.

## 2026-12-04 COBOL の Java 出力サーバーが固まらない・例外に応答する / COBOL Java output server: no hang, errors answered

**日本語**
- 直した内容(COBOL_to と pl2pl 同梱版): プログラムが例外を出すと応答なしで切断していたのを 500 に、30秒で終わらないと 504 に、64KiB 超の本文は 400 から 413 に、応答に nosniff を追加。変換先の説明文の古い「ファイル入出力などは未対応」も直した。
- 実測(Windows・Java 17): 見本20本と無限ループ1本を Java に変換・コンパイルして呼び出し。19本が200、`misc`(CALL の呼び先が未登録)は500、無限ループは504。無い名前404、壊れた本文400、大きい本文413、GET 405、その後も応答。Rust の試験は両方27件成功。
- 注意: 504 の後もそのスレッドは動き続ける。SQL の見本はハンドラ未登録のため SQLCODE=-1。出力内容と Python 版との一致は今回は比べていない。
- 姉妹の確認: 2RPoRea・Reaxt・RMojo・2RFastAPI のコードに 0.0.0.0 の指定は見つからない。RPoRea の 0.0.0.0 は接続元が不明なときの値で待ち受けではない。Reaxt を RPoRea で動かすと本文は 1MiB が上限(コードで確認、今回は実行していない)。

**English**
- Fixed (COBOL_to and the copy bundled in pl2pl): a program exception dropped the connection and now answers 500; a run over 30 s answers 504; a body over 64 KiB answers 413 instead of 400; responses send nosniff. The outdated target description saying file I/O was unsupported is corrected.
- Verified (Windows, Java 17): 20 samples plus one endless loop converted, compiled and called. 19 answer 200, `misc` (unregistered CALL target) 500, the loop 504. Unknown name 404, broken body 400, large body 413, GET 405, and the server keeps answering. 27 Rust tests pass in both copies.
- Note: the thread keeps running after a 504. SQL samples report SQLCODE=-1 without a handler. Output text was not compared with the Python target this time.
- Sister repositories: no 0.0.0.0 setting found in 2RPoRea, Reaxt, RMojo or 2RFastAPI code. The 0.0.0.0 in RPoRea is the unknown-peer value, not a listen address. A Reaxt app on RPoRea limits bodies to 1 MiB (read in code, not run this time).

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: 前の続きです。`github.com/aon-co-jp/pl2pl` と `runo` を clone し、`runo/PORTING.md` の末尾を読んでください。次は COBOL の Java 出力と Python 出力の内容の一致確認、COBOL の Rust・Python 出力のサーバーの例外と時間切れの確認。期限は 2026-12-05 12:55。pl2pl 関連最優先、実測してから完了(push 後は CI も確認)、秘密は書かない、新しい REST は作らない、日英で README・CLAUDE・PORTING・POLICY を読んで更新して commit・push・VPS 反映、返答は日本語のみ。php-cli・Sinatra・Mojolicious の導入と RFastAPI の公開は許可があるまで行わない。
- English: Continuing. Clone `aon-co-jp/pl2pl` and `runo` and read the end of `runo/PORTING.md`. Next: compare COBOL Java output with Python output, and check error and timeout handling of the COBOL Rust and Python servers. Deadline 2026-12-05 12:55. pl2pl first, verify before claiming done (check CI after pushing), no secrets, no new REST, update the four docs in Japanese and English, commit, push and update the VPS, reply in Japanese. Do not install php-cli, Sinatra or Mojolicious, or publish RFastAPI, until permitted.

## 2026-12-04 COBOL の出力3種の内容比較と RPoem サーバーの例外・時間切れ / COBOL outputs compared; RPoem server errors and timeouts

**日本語**
- 直した内容(COBOL_to と pl2pl 同梱版): COBOL_to が単独で出す RPoem サーバーに、例外は 500、30秒超は 504、全応答に nosniff を追加。変換プログラムは別の実行場所で動かします。
- 実測(Windows): 見本20本の Java 出力と RPoem 出力を Python 出力と比べ、どちらも12本が一致。一致しない8本は、`misc`(CALL の呼び先が未登録で3種とも失敗)と SQL の7本(Java・Rust は DB の実行先が未登録のため SQLCODE=-1 などになり、Python と結果が違う)。無限ループは 504、無い名前404、壊れた本文400、大きい本文413。
- 実測(WSL): `pl2pl web` の COBOL × rpoem・rporea・rust-axum・go は、呼び出し200・無い名前404・画面200・大きい本文413。Rust の試験は両方27件成功。
- 未対応: Java・Rust 出力の SQL を、登録なしで Python 出力と同じ結果にすること。504 の後も処理は止まりません。

**English**
- Fixed (COBOL_to and the copy bundled in pl2pl): the stand-alone RPoem server from COBOL_to now answers 500 on a program panic and 504 after 30 s, and sends nosniff on every response. Converted programs run off the async threads.
- Verified (Windows): Java and RPoem outputs of 20 samples compared with the Python output; 12 match in each. The 8 others are `misc` (unregistered CALL target, fails in all three) and the 7 SQL samples (Java and Rust have no database handler registered, so they report SQLCODE=-1 and differ from Python). Endless loop 504, unknown name 404, broken body 400, large body 413.
- Verified (WSL): `pl2pl web` COBOL with rpoem, rporea, rust-axum and go gives call 200, unknown name 404, page 200, large body 413. 27 Rust tests pass in both copies.
- Unsupported: making SQL in the Java and Rust outputs match Python without registering a handler. Work keeps running after a 504.

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: 前の続きです。`github.com/aon-co-jp/pl2pl` と `runo` を clone し、`runo/PORTING.md` の末尾を読んでください。次は Java・Rust 出力の SQL にハンドラを登録した場合の Python との一致確認、open-web-server-wire の非推奨警告(rustls の default_provider)の調査。期限は 2026-12-05 12:55。pl2pl 関連最優先、実測してから完了(push 後は CI も確認)、秘密は書かない、新しい REST は作らない、日英で README・CLAUDE・PORTING・POLICY を読んで更新して commit・push・VPS 反映、返答は日本語のみ。php-cli・Sinatra・Mojolicious の導入と RFastAPI の公開は許可があるまで行わない。
- English: Continuing. Clone `aon-co-jp/pl2pl` and `runo` and read the end of `runo/PORTING.md`. Next: compare SQL results of the Java and Rust outputs with Python once a handler is registered, and look into the deprecation warning in open-web-server-wire (rustls default_provider). Deadline 2026-12-05 12:55. pl2pl first, verify before claiming done (check CI after pushing), no secrets, no new REST, update the four docs in Japanese and English, commit, push and update the VPS, reply in Japanese. Do not install php-cli, Sinatra or Mojolicious, or publish RFastAPI, until permitted.

## 2026-12-04 COBOL の Rust 出力の SQL はハンドラ登録で Python と一致 / COBOL SQL in the Rust output matches Python with a handler

**日本語**
- 実測(Windows): Rust 出力に SQLite の実行先を登録すると、SQL の見本7本(sql1〜sql7)の出力がすべて Python 出力と一致。直前の記録の差は、実行先が未登録だったためでした。
- 登録の例を `docs/SQL-HANDLER.md`(pl2pl では `converters/cobol_to/docs/`)に置きました。生成コード自体は変えていません。
- 未確認: Java 出力への実行先の登録(SQLite 用の JDBC ドライバーのダウンロードが必要なため行っていません)。
- 記録: RPoem 版のビルドで、open-web-server-wire に rustls の `ring::default_provider` が非推奨(耐量子の方式に未対応)という警告が出ます。暗号の部品の入れ替えはビルド条件が変わるため、今回は変えていません。
- 前回 push の CI(pl2pl の test)は成功。

**English**
- Verified (Windows): with a SQLite handler registered, the Rust output of all seven SQL samples (sql1 to sql7) matches the Python output. The earlier differences came from the missing handler.
- An example is in `docs/SQL-HANDLER.md` (`converters/cobol_to/docs/` in pl2pl). The generated code is unchanged.
- Unverified: registering a handler in the Java output (it needs downloading a SQLite JDBC driver, which was not done).
- Note: building the RPoem output shows a warning in open-web-server-wire that rustls `ring::default_provider` is deprecated (no post-quantum support). Swapping the crypto provider changes build requirements, so it was left unchanged.
- The CI of the previous push (pl2pl test) succeeded.

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: 前の続きです。`github.com/aon-co-jp/pl2pl` と `runo` を clone し、`runo/PORTING.md` の末尾を読んでください。次は COBOL 以外の言語の出力の内容比較(Java→各出力、Fortran・C の web 出力)の抜けの確認。期限は 2026-12-05 12:55。pl2pl 関連最優先、実測してから完了(push 後は CI も確認)、秘密は書かない、新しい REST は作らない、日英で README・CLAUDE・PORTING・POLICY を読んで更新して commit・push・VPS 反映、返答は日本語のみ。php-cli・Sinatra・Mojolicious の導入、JDBC ドライバーの取得、RFastAPI の公開は許可があるまで行わない。
- English: Continuing. Clone `aon-co-jp/pl2pl` and `runo` and read the end of `runo/PORTING.md`. Next: look for gaps in output comparisons for other languages (Java conversions, Fortran and C web outputs). Deadline 2026-12-05 12:55. pl2pl first, verify before claiming done (check CI after pushing), no secrets, no new REST, update the four docs in Japanese and English, commit, push and update the VPS, reply in Japanese. Do not install php-cli, Sinatra or Mojolicious, download a JDBC driver, or publish RFastAPI until permitted.

## 2026-12-05 出力の通し比較と試験の CI / End-to-end output comparison and a test workflow

**日本語**
- `tests/run-e2e.sh` を追加。見本を Python・Rust・Java へ変換して実行し、Python の出力と比べる。SQL の見本と misc(Python 側が例外)は比較しない。
- `.github/workflows/test.yml` を追加(3つの OS の単体試験、通し比較、RPoem 出力のビルド検査。push と毎日)。
- 手元(Windows)の結果: 単体27件、通し比較は24件すべて一致、RPoem 出力の `cargo check` 成功。

**English**
- Added `tests/run-e2e.sh`: converts the samples to Python, Rust and Java, runs them and compares with the Python output. SQL samples and misc (the Python output raises) are not compared.
- Added `.github/workflows/test.yml` (unit tests on three OSes, the comparison, and a build check of the RPoem output; on push and daily).
- Local results (Windows): 27 unit tests pass, all 24 comparisons match, `cargo check` of the RPoem output succeeds.

## 2026-12-05 opentelemetry-api 1.46.0 を除外 / Exclude opentelemetry-api 1.46.0

**日本語**
- 症状: 最新を入れると FastAPI のアプリが全リクエストで 500(`TypeError: get_logger() takes 1 positional argument ...`)。
- 確認(WSL): fastapi 0.165.1 は opentelemetry-api 1.46.0 で失敗し、1.45.0 では 200。
- 対応: 生成する `requirements.txt` と CI の `pip install` に `opentelemetry-api!=1.46.0` を足した。この版だけを除くので、直った後の版はそのまま入る。
- すでに生成したアプリは、この1行を自分で足してください。

**English**
- Symptom: with the latest packages every request to a FastAPI app returned 500 (`TypeError: get_logger() takes 1 positional argument ...`).
- Verified (WSL): fastapi 0.165.1 fails with opentelemetry-api 1.46.0 and returns 200 with 1.45.0.
- Fix: added `opentelemetry-api!=1.46.0` to generated `requirements.txt` files and CI `pip install` lines. Only that release is excluded, so later fixed releases are picked up.
- Apps generated earlier need that line added by hand.

## 2026-12-05 PHP と Laravel への変換を追加 / Added PHP and Laravel targets

**日本語**
- `--target php`(PHP の標準機能だけ。`php -S 127.0.0.1:8080 server.php`)と `--target laravel`(Laravel 13。`composer install` のあと `php -S 127.0.0.1:8080 -t public public/index.php`)を追加(pl2pl 同梱版から反映)。入口は Connect の `POST /cobol_to.Program/Run` だけ。
- 実測: 単体試験27件成功。手元の PHP で SQL を使わない見本12本が Python 版と一致、入口は 200・404・405・413。SQL の7本は手元の PHP に SQLite の PDO が無く未確認で、CI の `tests/run-php.sh`・`tests/run-laravel.sh` で確かめる(結果は push 後)。

**English**
- Added `--target php` (plain PHP; `php -S 127.0.0.1:8080 server.php`) and `--target laravel` (Laravel 13; `composer install`, then `php -S 127.0.0.1:8080 -t public public/index.php`), ported from the copy bundled in pl2pl. The only entry is the Connect call `POST /cobol_to.Program/Run`.
- Measured: 27 unit tests pass. With the local PHP the 12 samples without SQL match the Python output; the entry answers 200, 404, 405 and 413. The 7 SQL samples are unverified locally (no SQLite PDO) and are checked in CI by `tests/run-php.sh` and `tests/run-laravel.sh` (after pushing).

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: `github.com/aon-co-jp/COBOL_to` と `pl2pl`・`runo` を clone し、各 PORTING.md の末尾を読んでください。次は test の CI(PHP・Laravel)の確認。秘密は書かない、新しい REST は作らない、実測してから完了、返答は日本語のみ。
- English: Clone `github.com/aon-co-jp/COBOL_to`, `pl2pl` and `runo` and read the end of each PORTING.md. Next: check the PHP and Laravel steps of the test workflow. No secrets, no new REST, verify before claiming done, reply in Japanese.

## 2026-12-05 PHP と Laravel の CI 確認 / PHP and Laravel verified in CI

**日本語**
- `1841ec9` の test の CI が全ジョブ成功。PHP と Laravel の出力はどちらも見本19本が Python 版と一致(SQL は SQLite)。`misc` は Python 版も失敗するため対象外。SQLite 以外の実データベースは未確認。

**English**
- All jobs of the test workflow passed for `1841ec9`. Both PHP and Laravel outputs match the Python output on 19 samples (SQL on SQLite). `misc` is excluded because the Python output itself fails. Real databases other than SQLite are unverified.

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: `github.com/aon-co-jp/COBOL_to` と `pl2pl`・`runo` を clone し、各 PORTING.md の末尾を読んでください。秘密は書かない、新しい REST は作らない、実測してから完了、返答は日本語のみ。
- English: Clone `github.com/aon-co-jp/COBOL_to`, `pl2pl` and `runo` and read the end of each PORTING.md. No secrets, no new REST, verify before claiming done, reply in Japanese.

## 2026-12-05 本物のデータベースでの確認と MySQL の不具合修正 / Real database checks and a MySQL fix

**日本語**
- CI の中の使い捨ての本物のデータベースで、COBOL の EXEC SQL を確認した(pl2pl の `realdb` ワークフロー)。PostgreSQL 17・CockroachDB・MySQL 8.4・MariaDB 11.4 のすべてで、Python(FastAPI)と Laravel の出力が SQL の見本7本とも SQLite の実行と一致した。
- 見つけて直した不具合: 変換後の SQL が `COUNT ( * )` となり、MySQL と MariaDB で文法エラーになっていた。関数名と `(` の間を空けないようにした(試験を追加、変換器の試験28件成功)。
- 未確認: Oracle・SQL Server・Db2・Snowflake・Redshift・TiDB・YugabyteDB・aruaru-db、Java(JDBC)の出力、Rust と Go の出力(SQLite のみ)。

**English**
- COBOL EXEC SQL was checked against real throwaway databases inside CI (the `realdb` workflow in pl2pl). On PostgreSQL 17, CockroachDB, MySQL 8.4 and MariaDB 11.4 both the Python (FastAPI) and Laravel outputs match the SQLite run on all 7 SQL samples.
- Bug found and fixed: converted SQL read `COUNT ( * )`, a syntax error on MySQL and MariaDB. No space is now put between a function name and `(` (test added; 28 converter tests pass).
- Unverified: Oracle, SQL Server, Db2, Snowflake, Redshift, TiDB, YugabyteDB, aruaru-db, the Java (JDBC) output, and Rust and Go output beyond SQLite.

**引っ越し可能な再開メッセージ / Portable resume message**
- 日本語: 前の続きです。`github.com/aon-co-jp/pl2pl`・`COBOL_to`・`runo` を clone し、`runo/PORTING.md` の末尾を読んでください。次の候補は、Java(JDBC)の出力を本物の DB で確認、SQL Server・Oracle・TiDB・YugabyteDB の追加確認。pl2pl 関連最優先、実測してから完了(push 後は CI も確認)、秘密は書かない、新しい REST は作らない、日英で README・CLAUDE・PORTING・POLICY を読んで更新して commit・push・VPS 反映、返答は日本語のみ。
- English: Continuing. Clone `aon-co-jp/pl2pl`, `COBOL_to` and `runo` and read the end of `runo/PORTING.md`. Candidates next: checking the Java (JDBC) output against real databases, and adding SQL Server, Oracle, TiDB and YugabyteDB. Verify before claiming done (check CI after pushing), no secrets, no new REST, update the four docs in Japanese and English, commit, push and update the VPS, reply in Japanese.
