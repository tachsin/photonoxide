# photonoxide: notes for AI coding assistants

photonoxide is photonics design and simulation software, released milestone by milestone: a Rust library whose public API can change between milestones until 1.0,
Python bindings, and the `photonoxide` program (the studio). Beside the code, the repository writes
down the methods behind it: the methods pages (`docs/methods/`), the Academy's lessons (`academy/`) and the
fabrication flows, each held to the same rule of cited sources. [ROADMAP.md](ROADMAP.md) is the plan and the record of
what is done; [CHANGELOG.md](CHANGELOG.md) has what each release changed. 0.1 to 0.6 and their
patches are released, the latest 0.6.0 (thermal and electro-optic devices: heat, thermo-optic
phase shifters as devices, Pockels modulation, travelling-wave electrodes, phase-change materials;
and 0.5.5's job editor and exports). 0.6's leftovers (#543) are on main since: the TFLN modulator
and the phase-change phase shifter as devices, the studio's temperature and field views and its
sweeps, GDS read into jobs. Two published results aren't reproduced yet and stay open, Zhang 2022's
bandwidths (#418) and He 2019's Vπ·L (#420), with the other differences from papers in docs/comparisons.md. 0.6.1,
nonlinear integrated optics, is under way on main: phase matching and the coupled-amplitude
equations (#621), the nonlinear data (#629), the same from a waveguide's modes (#630), and the
NLSE, four-wave mixing and the Lugiato–Lefever equation (#632), and its job kind and studio view
(#637); the published results it doesn't reproduce are in docs/comparisons.md. 0.6.2's eigenmode expansion and mode
tools are released in part (#432; 3D eigenmode expansion and beam and fibre coupling are left), and the fabrication engine of 0.10 (#622) has its flows and rules on
main (F1 to F4), with F6 and F7 in progress. The library stays one crate: its modules sit in layers that a test keeps (#508). The
library's modules, each with a write-up in `docs/methods/`:

- `units`, `material` (with `material::catalogue`), `geometry` (the kernel: regions, transforms,
  polygons, a spatial index), `expr` (expressions with units and parameters), `stack`, `raster`,
  `averaging` (a grid cell's permittivity from the shapes' fill, for FDFD and the rasters);
- `fabrication`: the process flow that would make a design, each step with its reason,
  alternatives and cited capabilities, the rules that choose them, the executor and its round
  trip back to the design, and how accurately each dimension is made; a job's
  `kind = "fabrication"`;
- `mode`: slabs, multilayers, planar profiles, full-vector and Hadley cross-sections, bends,
  the effective index method, Marcatili, dispersion and fields;
- `fdfd`: 2D and 3D, ports and S-parameters, adjoint gradients, direct and QMR solves;
- `fdtd`: the Yee scheme in 2D and 3D, the convolutional PML, smoothing, sources, monitors,
  dispersive media, adjoint gradients, and the GPU (`fdtd::gpu`, wgpu compute behind the `gpu`
  feature);
- `circuit`: components, netlists, the circuit solve and its adjoint, objectives for genoxide;
- `device`: components that know their geometry (a stack, parameters as expressions, shapes
  with ports, models from a fit to 3D): the strip waveguide, bend, directional coupler and rings,
  the rib, the MMIs, the Y-branch and the MZIs; the thermo-optic and phase-change phase shifters
  and the TFLN Mach–Zehnder modulator;
- `compact`: vector fitting, models over parameters, Touchstone files;
- `eme`: eigenmode expansion, 2D for slab stacks and 3D on planes of Yee's grid (a device's
  geometry cut into them by `device::Cut`); `sweep`: adaptive sweeps by AAA with an error
  estimate, modes followed by their overlaps;
- `nonlinear`: phase matching (`phase`), the coupled-amplitude equations (`coupled`), photon
  pairs (`pairs`), Miller's rule (`miller`), all of them in waveguides from the modes (`guide`),
  the nonlinear Schrödinger equation (`pulse`), four-wave mixing (`fwm`) and the Lugiato–Lefever
  equation (`resonator`); a job's `kind = "nonlinear"`, which the studio's Materials page edits;
- `thermal`, `electro`: the static solver on a cross-section (heat conduction, electrostatics,
  current continuity and its Joule heat) on graded grids, over a core inside the crate
  (`statics`) both re-export; a job's `kind = "static"`;
- `backend`: the solver backends, photonoxide's own and the external libraries' (through
  `photonoxide-native`);
- `job`, `run`: job files (a device computed at a fidelity or by FDTD: `job::from_device`), run
  records and replay; `validation`: the report's cases; `bench`: the benchmark problems;
  `convergence`: the gate a grid solve's reported number passes (its grid study, a modes job's
  `[task.convergence]`, results.json's `convergence`, the examples' `Checks::converged`), and
  `ToTolerance`, a solve refined until it meets a stated tolerance.
- `facade`: what the bindings wrap, plain types only: materials, slab and full-vector modes, jobs
  and their runs, an FDFD job's S-parameters, circuits from a netlist given as data, Touchstone
  files; and `facade::conformance()`, calls with their results for the bindings' tests. A
  change elsewhere in the API that touches it is absorbed in it, in the same PR.

photonoxide is one crate, and its modules sit in layers (#508): production code imports only
downward: [docs/architecture.md](docs/architecture.md) has the layers, `src/layering.rs` the test
that keeps them (a new module goes in its table). The checks and tests that reach above their
module, such as a geometry check that builds an FDTD structure, are in `src/cases/<module>/`, the
module's own path, and are declared by the module with `#[path]`.

## Commands

The [justfile](justfile) has these as recipes (`just` lists them), the same on Linux, macOS and
Windows. uv is the Python tool, not bare pip.

```sh
cargo test                                              # unit tests
cargo clippy --all-targets --all-features -- -D warnings
cargo run --release --example strip_waveguide           # an example: a published result, checked
just example-output <name>                          # its output, which CI compares (the bare `cargo run ... > file` on Windows PowerShell writes UTF-16 with CRLF: use this or Git Bash)
cargo test --release --test validation_report -- --ignored   # every validation case, and the report is current
cargo run -p photonoxide-native --example libraries      # the external libraries found here (CUDA, cuSPARSE, cuDSS)
cargo run -p photonoxide-native --release --example validate -- mumps   # the validation cases on a backend, beside photonoxide's own
cargo test --release --features gpu --lib fdtd::gpu      # FDTD on the GPU against the CPU (skips without a GPU)
cargo test --release --features gpu --test gpu_report -- --ignored   # docs/validation-gpu.md, before each release
just perf                                              # the studio's switch and load times and leaks against studio/scripts/perf-limits.json, before each release (Windows, a release build; docs/studio-performance.md)
cargo clippy -p photonoxide-python --all-targets -- -D warnings   # the Python package's Rust (not in the default members)
just python-test                                       # the Python package: python/.venv by uv, maturin develop, pytest
PHOTONOXIDE_VALIDATION_CASES="circuit/ components/" cargo test --release --test validation_report -- --ignored   # some cases' rows
bash .github/full-suite.sh                              # the full suite here, as the release PR runs it (--fast: no release build)
bash .github/codebase-report.sh                         # the codebase report: size by area and the download against the last release, as CI posts it on the release PR
just codebase-report-crates                             # the same with the program's code by crate (cargo-bloat; builds the release binary)
cargo machete                                           # dependencies nothing uses (a Lint step in CI and the hooks)
git diff --name-only origin/main...HEAD | AREAS_RANGE=origin/main...HEAD bash .github/areas.sh   # what CI runs for a branch
git diff --name-only origin/main...HEAD | AREAS_RANGE=origin/main...HEAD bash .github/areas.sh | bash .github/shards.sh 1   # and its jobs
cargo semver-checks check-release -p photonoxide --baseline-rev origin/main   # a branch's own breaks (CI's Semver job on a PR)
cargo semver-checks check-release -p photonoxide        # the public API against the latest release (the release PR's check)
just release-marks                                     # the release PR's marks: the milestone's ✅ in ROADMAP.md, README's status row, FALLBACK_MILESTONES, CHANGELOG (--at <tag>)
just site-check                                        # after a release and a deploy: tachsin.gr's overview, roadmap and Python reference against the latest release
just proofs                                            # the Lean proofs (proofs/README.md): Mathlib's built files fetched, then lake build
just proofs-extract                                    # the Lean model made again from the Rust by the pinned Charon and Aeneas, in the PR that changes the Rust
```

CI runs in tiers (issue #315). **Tier 1**, every PR, in few jobs on Linux: Lint (with MSRV, the
Windows and macOS compile check and the studio's lint), one job of the unit tests and one of the
validation cases and examples (.github/run-pool.sh runs them side by side) of the areas a change
touches and of the areas that use them, as the area map [.github/areas.sh](.github/areas.sh) has them,
while those cases and examples take at most 20 minutes one after the other (.github/case-times.txt;
a wider change runs them in shards by itself, no label needed); a file
in no area (the library's root, units, geometry, the manifests) runs everything, and files nothing
reads (most Markdown, the site, the other workflows) run only the docs' links. A new area, module
or test-read file gets its line in the map. A change to CI's own files alone runs actionlint, the
shards' check (.github/check-shards.sh) and a smoke run, not the suite. Every push to main runs
everything (not the 3D devices) in shards, holding up no PR. A PR that changes the library (`src/`, the root
`Cargo.toml`) also runs the Semver job, cargo-semver-checks against the PR's base on main, so a
PR answers for its own breaks only; the release PR is checked against the latest release on
crates.io. A PR runs on Linux alone (no Windows or macOS runner but for the release PR and
`full-ci`; a job compiles the library for both from Linux), nor does the merge queue or a push to
main: Windows and macOS run in the Weekly workflow (its CI run, canaries and Systems comparison). No CI job runs the studio's tests or photonoxide-native's: CI lints and
builds them. Run the studio's yourself before a push (`just studio-check`, its fast tier, which the
pre-push hook runs when a push changes what the studio reads; `just studio-slow`, the physics
solves of .github/studio-slow-tests.txt, when a push changes the studio's Rust code, a job or
circuit, a lesson or a library area the studio uses), and native's with `just native-tests` (the
Libraries workflow by hand: `gh workflow run Libraries`). Draft until done: open the PR as a draft (it runs no CI), develop with the local checks (`just`,
the pre-push hook), and mark it ready for review once, when it is done: CI runs then, once. Don't
push again and again to a ready PR, and don't merge main into it by hand: the merge queue checks
it merged onto the latest main ("CI passed") before it lands.
**Tier 2**, the release PR, a PR labelled `full-ci`, and
a change that can alter the dependencies or the features (`Cargo.lock`'s packages, the root
`Cargo.toml`'s dependency, feature, patch or workspace tables: `.github/dependencies.sh`; other
edits of the two are Tier 1): every test (and on one thread), every example, the 3D devices, the
whole validation report, on Linux, Windows and macOS for the release PR and `full-ci`, on Linux
for a dependency change (on the three in the Weekly run). The
shards ([.github/shards.sh](.github/shards.sh)) split a run's tests, cases and examples among its
jobs by measured times, each in exactly one job (the "What changed" job fails otherwise). **Tier
3**, the Weekly workflow on Mondays when code changed that week: Tier 2, every Python wheel, the
Systems comparison (the Libraries workflow's installs run by hand only); a failure opens the
issue "Weekly run failed". Run the full suite here after every merge or rebase
(`.github/full-suite.sh`; `git config core.hooksPath .github/hooks` runs it in the background).
The same hooks run CI's Lint steps (`.github/lints.sh`: fmt, the clippies, docs) before every push
that changes Rust code or a manifest, on the commit being pushed, and refuse the push when one
fails. A lint that passed on a commit, in the hook or the full suite, isn't run again on it.
**An agent's worktree** (a linked worktree under `.claude/worktrees/`; `.github/hooks/agent-worktree.sh`
tells it from the main checkout by both) does not run the suite after a merge or rebase (the hook
prints one line and stops: an hour of cargo and a `target/` of 1 to 30 GB per worktree), and its
pre-push lints build in that worktree's own `<main checkout>/target/agents/<name>` (`<name>` is the
worktree's folder under `.claude/worktrees/`, lower case; computed from the common git dir; a
`CARGO_TARGET_DIR` you set wins) and stamp there, never in a `target/` inside the worktree.
The lints themselves still run: do not push with `--no-verify`. Build by hand into the same folder
(`source .github/hooks/agent-worktree.sh && export CARGO_TARGET_DIR=$(agent_target_dir)`), never
into one another worktree uses: cargo records source paths relative to each checkout, so the crate
gets the same artifact hash in every worktree, and two worktrees building into one folder overwrite
each other's test binaries and can take each other's builds for up to date (a pass could be another
tree's result). A folder holds one tree's build (6 GB for the lints and the debug test binaries,
measured 2026-11-01, built cold in about 7 minutes; more with release builds);
`cargo clean` with that `CARGO_TARGET_DIR` empties it when you are done, and the main checkout's
post-merge removes the folders of worktrees that are gone (`just prune-agent-targets`).
`just test-hooks` checks the detection and the folders on a throwaway repository.
`.github/scripts/touch-sources.sh` (it touches the tracked build inputs so they are newer than any
build in a target folder) is for a target folder you share between checkouts by hand; the hooks no
longer run it.

The Python package ([docs/python.md](docs/python.md)) wraps `photonoxide::facade` only. A change to
the façade's functions or results changes `python/` (the native module, the Python functions
and their stubs) in the same PR; its tests compare each function with the
façade's conformance cases to the bit. A function added to the façade gets its row in
[docs/features.md](docs/features.md), the table of what works in Rust and Python (a test
checks every façade function is named there). Every other language runs the `photonoxide`
program on a job file and reads its run's folder ([docs/languages.md](docs/languages.md)): no
other language gets a package of its own. CI lints the binding crate on every code change, and
builds and tests the wheels (`.github/workflows/python-wheels.yml`) only on PRs that touch
`python/`, the façade, `jobs/`, `docs/python.md`, the method write-ups with Python calls (which
`python/tests/test_methods.py` runs) or the manifests, and weekly.

The `photonoxide` program is the studio, a Tauri app in `studio/` (Rust in `studio/src-tauri`,
the window in Svelte 5, TypeScript, Tailwind CSS with daisyUI, and three.js in `studio/src`;
`pnpm build` there lints it with oxlint, type-checks it with svelte-check, and fails on warnings). Build it with the Tauri CLI, never with
plain `cargo build`, which leaves the window pointing at the dev server:

```sh
cd studio && pnpm install && pnpm tauri build           # target/release/photonoxide(.exe)
target/release/photonoxide                                # the studio: examples, components, runs, validation
target/release/photonoxide run jobs/strip-and-ring.yaml   # a job, live in the studio window
target/release/photonoxide run jobs/strip-modes.yaml      # a strip's modes and a wavelength sweep, live
target/release/photonoxide run <job.toml> --headless      # the same run without a window
target/release/photonoxide new modes                      # a job to start from, in YAML (--list: every kind)
target/release/photonoxide schema --write docs/job.schema.json   # the job file's JSON Schema, which a test checks is current
target/release/photonoxide schema --results --write docs/results.schema.json   # results.json's, the same
target/release/photonoxide view runs/<run>                # replay a finished run
target/release/photonoxide example slab_soi               # a built-in example (--list lists them)
cargo run -p photonoxide-studio --release -- validate --write docs/validation.md   # rewrite the report
just references                                           # rewrite docs/references.md after a citation moves (CONTRIBUTING.md, "Citing a source")
target/release/photonoxide bench --threads 1,20 --write docs/benchmarks.md   # time the benchmark problems (--all: heavy too)
```

Every example in `examples/` is built into the program (`studio/src-tauri/src/examples.rs`): a
new one needs a `pub fn main`, an entry in `examples!` and a title there; a test fails otherwise.
Every job in `jobs/` is built in too (`jobs()` there), and must pass `job::check`.

CI fails when a validation case fails or `docs/validation.md` isn't the report the code writes:
regenerate and commit it with any change that adds or alters a case. A PR runs its areas' cases and
checks their rows (and the report's head and list of cases); the release PR checks every row.

## Rules

- **Rust only, but for the Python bindings and the Lean proofs** ([docs/plans/bindings.md](docs/plans/bindings.md), #271).
  - Python only in `python/`: the bindings (the `photonoxide` package for Python) and their
    tests. No Python helper scripts, no reference implementations,
    nothing else in Python, anywhere else.
  - Lean only in `proofs/`: the models Aeneas generates and the proofs about them (the next
    rule), and proofs of a method's mathematics (over the reals, or over a stated model of
    floating-point rounding), each naming the Rust it backs. Nothing else in Lean, and nothing in
    `proofs/` that the library or the program builds or runs.
  - The library stays Rust only. The bindings wrap its façade, a small module of plain types, not
    the rest of the API.
  - The binding crate writes no `unsafe` itself, and keeps `#![forbid(unsafe_code)]`: PyO3 needs
    `unsafe`, in PyO3 and in what its macros expand to, and that is all the `unsafe` there is.
  - No C or Fortran dependencies: nothing linked at build time, and the library keeps
    `#![forbid(unsafe_code)]`.
- **Proofs go through Charon, Aeneas and Lean, never Kani.** A property of the Rust code that is
  proved, not only tested, is proved this way: Charon extracts the crate, Aeneas translates the
  extract into a pure Lean model, and the theorem is stated and proved in Lean against that model.
  - The Lean model is generated, never edited by hand: regenerate it with the code it models, in
    the same PR, and name the Charon and Aeneas versions it was made with.
  - Aeneas takes only part of Rust: integer and index arithmetic, ownership, loops. Its
    floating-point support is limited, so a theorem about f64 numbers says what it assumes of
    them (exact reals, or a stated model of rounding), and the tests still check the bits.
  - A proof doesn't replace a test: an analytic test, a published result and a convergence test
    are still what makes a solver done ("Validation before features").
- **External libraries are optional backends, loaded at run time** ([docs/plans/backends.md](docs/plans/backends.md)).
  - Only through `photonoxide-native`, the one crate allowed `unsafe`. Never linked at build time, never redistributed, never GPL.
  - photonoxide's own solvers stay the default and the reference. A backend is checked against them before it is offered, and its speed counts only at equal accuracy.
  - The default build, CI and the released program work with no external library. Tests that need one skip when it isn't found, and say so.
  - A backend declares whether it gives the same bits on every run. photonoxide's own solvers must, on any thread count.
  - photonoxide's own GPU kernels (wgpu, the `gpu` feature) repeat bit for bit on the same device and driver: no floating-point atomics, fixed workgroup sizes, every sum taken in a fixed order. Against the CPU they agree to a tolerance stated per quantity (ROADMAP's principle 9). f32 on the GPU, f64 (Vulkan) for checking.
  - GitHub's runners have no GPU: the GPU's tests skip there and say so, and run on tachsin's machine before each release, which writes docs/validation-gpu.md. docs/validation.md must be the same with or without a GPU.
- **The Rust toolchain is pinned.** `rust-toolchain.toml` names the version every cargo in the checkout uses, and CI reads the same file; a bump is a pull request of its own that also fixes the new lints (CONTRIBUTING.md, "How to bump Rust"). Never write a Rust version into a workflow: a job that needs another one (the MSRV job) sets `RUSTUP_TOOLCHAIN`, a command `cargo +1.95`.
- **Minimum Rust follows the dependencies.** Use a dependency's current release; when it needs a newer Rust than `rust-version`, raise `rust-version` and the CI's MSRV job to what it needs, in the same PR, and say so in the PR.
- **The same numbers on every system** (#822; CONTRIBUTING.md has the how). *The same numbers on every system: compute with + − × ÷ and sqrt, and take every other function from `photonoxide::portable` (exp, ln, powf, powi, sin, cos, tan, atan2, hypot, the hyperbolic functions, cbrt, erf, and the complex functions). clippy.toml forbids the system's versions (`f64::sin`, `powi`, `Complex::norm`, `exp`, `sqrt`, … and `mul_add`). Sum in a fixed order, never across rayon's splits. A test may call the system's functions only as an independent reference.*
  - Never add `#[allow(clippy::disallowed_methods)]` to make clippy pass: take the portable function. `.github/scripts/check-portable.sh` counts the allows against `.github/portable-allows`, which may only go down.
  - `libm::` only inside `src/portable/`; no `mul_add`; `src/portable/` never imports `crate::`.
  - A dense QR, SVD or eigendecomposition goes through `crate::dense::fixed` (faer's, sequential), never faer's own `qr`, `svd`, `thin_svd`, `singular_values`, `eigen`, `eigenvalues` or `generalized_eigen`; a sparse LU through `crate::dense::fixed::SparseLu` (four tasks), never `sp_lu`: faer's own follow rayon's thread count, the machine's cores. faer's dense products and LUs don't, and stay on rayon's threads.
  - In the studio's window, a number shown as a result never goes through `Math.log10`, `Math.atan2`, `**` or any other `Math` function but `sqrt`, `round`, `floor`, `ceil`, `abs`, `min` and `max`: take `log10` and `atan2` from `studio/src/lib/portable.ts` (Rust's bits), a power of ten from `toExponential`, or compute it in Rust. `Math` is for drawing.
- **Verification before features.** A solver or device isn't done without what shows it solves its equations:
  - an analytic test;
  - a convergence test;
  - where they apply: an adjoint gradient against finite differences, an identity the result must obey (energy, reciprocity, a mirror image, the modes' powers adding up), another solver on the same problem.
  A reproduction of a published result is added when the paper states the whole problem; it is not what a feature waits for.
- **A comparison with a paper ends** ([docs/comparisons.md](docs/comparisons.md)), in one of three ways: *reproduced* (the paper states the whole problem and we agree: a case or an example's check), *consistent* (the paper leaves something out and we chose it: both numbers printed, each choice named, no check) or *not comparable* (the paper lacks what a comparison needs).
  - Never check a number against a paper when a width, a material, a polarization or a grid it depends on was our choice: print it beside the paper's.
  - About a day for a paper. After that the comparison gets its outcome and, if the difference is worth knowing, a row in docs/comparisons.md, and the work moves on.
  - No tolerance is widened and no value chosen to make a comparison agree.
- **Issues are work someone can do now:** a wrong result of ours, a missing feature, a decision for tachsin. A difference from a paper, a missing source, an unread supplement or a run that needs another machine is a row in docs/comparisons.md, not an issue. Don't open an issue for one, and don't split one out of another issue; an agent opens an issue only for a bug it can show (the input, our result, the result it should be).
- **Examples are published results.** Each file in `examples/` computes one paper's numbers and prints them beside the paper's; what the paper fully specifies is checked with `common::Checks` and fails when it disagrees, and what rests on a choice of ours is printed without a check. CI runs them (a PR those of its areas, the release PR all of them). See [examples/README.md](examples/README.md).
- **Cite the source.** Every method's docs name the paper it implements, by DOI. Check a DOI before citing it.
- **No GPL code.** Meep, MPB, KLayout and SPINS-B may be run as external programs for comparison. Never read them to port code. photonoxide is MIT OR Apache-2.0.
- **Material data is CC0 or our own, with provenance:** source, validity range and temperature.
- **Never quote a number without its grid,** and never quote a 2D number as a device's performance.
- **Optimizations run in the studio:**
  - the window takes the CLI job, starts by itself, shows the run live and exits when done;
  - a hard timeout is always set;
  - headless only for batches.
- **Optimizers come from genoxide.** photonoxide supplies objectives, gradients and parametrizations. A missing method is added to genoxide as a general method, not written here and not made photonics-specific.
- **A public API change that breaks 0.x semver needs `!` in the PR title** (or the `breaking`
  label); CI's Semver job enforces it, since release-plz then raises the minor version. Keep
  0.x patches compatible where it costs little: a new field on a public struct that users build
  with a literal breaks them; put new settings in a type of their own, `#[non_exhaustive]`, taken
  by a new method.
- **Commits:** no AI attribution lines (no 🤖 footer, no Co-Authored-By trailer), in any commit of a PR or in its description: a squash merge copies every commit's message into main's. CI's Attribution check fails a PR that has one, and `git config core.hooksPath .github/hooks` strips them from new commits.

## From scratch

Everything is written from scratch to the roadmap; no code is carried over from earlier projects. The roadmap's "Pitfalls ruled out by design" table lists known mistakes, and each one must have a test here.
