# Changelog

All notable changes to photonoxide are documented in this file, generated from the pull request titles by [release-plz](https://release-plz.dev/).

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and photonoxide adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.6.5](https://github.com/tachsin/photonoxide/compare/v0.6.4...v0.6.5) - 2026-12-22

### <!-- 0 -->Added

- *(studio)* the workspace reworked page by page, and a Mission page ([#790](https://github.com/tachsin/photonoxide/pull/790))
- *(academy)* the tracks, and four silicon photonics lessons with nine laid out ([#774](https://github.com/tachsin/photonoxide/pull/774)) ([#791](https://github.com/tachsin/photonoxide/pull/791))
- mixed-precision direct solve for 3D FDFD (part of #789; the GPU's QMR not yet) ([#795](https://github.com/tachsin/photonoxide/pull/795))
- inverse design for 0.7, topology optimization I1 to I7 (part of #761) ([#796](https://github.com/tachsin/photonoxide/pull/796))
- Docker support: a headless image, signals, and a Slurm cluster in Docker (part of #805) ([#807](https://github.com/tachsin/photonoxide/pull/807))
- inverse design I8, lithography inside the loop (part of #761) ([#806](https://github.com/tachsin/photonoxide/pull/806))
- *(native)* the multigrid without its finest matrix on the GPU, and the GPU's hierarchy kept between solves (part of #337) ([#802](https://github.com/tachsin/photonoxide/pull/802))
- *(portable)* the same numbers on every platform, the portable module and the ban on the system's functions (part of #822) ([#826](https://github.com/tachsin/photonoxide/pull/826))
- *(portable)* the solvers use the portable maths (part of #822) ([#828](https://github.com/tachsin/photonoxide/pull/828))
- *(portable)* the physics areas use the portable maths (part of #822) ([#830](https://github.com/tachsin/photonoxide/pull/830))
- *(portable)* the rest of the library, the examples and the tests use the portable maths (part of #822) ([#831](https://github.com/tachsin/photonoxide/pull/831))
- *(portable)* the studio, native and crosscode use the portable maths (part of #822) ([#833](https://github.com/tachsin/photonoxide/pull/833))
- inverse design I9, adjoints for the other solvers (part of #761) ([#835](https://github.com/tachsin/photonoxide/pull/835))
- inverse design I10, quantum objectives (part of #761) ([#838](https://github.com/tachsin/photonoxide/pull/838))
- *(job)* the modes job warns when its numbers can be wrong, and run --strict (part of #783) ([#840](https://github.com/tachsin/photonoxide/pull/840))
- inverse design I11, device and circuit co-design (part of #761) ([#843](https://github.com/tachsin/photonoxide/pull/843))
- *(portable)* P5, the rows that now agree lose their "digits vary" mark (part of #822) ([#844](https://github.com/tachsin/photonoxide/pull/844))
- *(job)* rings, chips and optimizations warn when their numbers can be wrong (part of #783) ([#847](https://github.com/tachsin/photonoxide/pull/847))
- *(topology)* the testbed's metagrating, explored in 2D and verified in 3D (part of #761) ([#846](https://github.com/tachsin/photonoxide/pull/846))
- *(topology)* Piggott et al.'s demultiplexer, explored in 2D and verified in 3D (part of #761) ([#849](https://github.com/tachsin/photonoxide/pull/849))
- *(topology)* Frellsen et al.'s mode multiplexer, explored in 2D and verified in 3D (part of #761) ([#851](https://github.com/tachsin/photonoxide/pull/851))
- *(eme)* a mode at an oblique interface at second order, on Yee's plane with Farjadpour's whole tensor (closes #815) ([#852](https://github.com/tachsin/photonoxide/pull/852))
- *(topology)* Piggott et al.'s three-way splitter, explored in 2D and verified in 3D (part of #761) ([#853](https://github.com/tachsin/photonoxide/pull/853))
- *(topology)* Su et al.'s grating coupler, designed in 2D and verified on finer grids (part of #761) ([#855](https://github.com/tachsin/photonoxide/pull/855))
- *(proofs)* the FDTD grid's cell index is a bijection, proved in Lean through Charon and Aeneas ([#875](https://github.com/tachsin/photonoxide/pull/875))
- *(proofs)* the FDTD stability limit and the time step's rounding, proved in Lean ([#876](https://github.com/tachsin/photonoxide/pull/876))

### <!-- 1 -->Fixed

- job files and the command line say when a result is not to be trusted (part of #783) ([#787](https://github.com/tachsin/photonoxide/pull/787))
- AlN in the studio, a lift-off film on the etched floor, and the O⁺ range model (part of #622) ([#794](https://github.com/tachsin/photonoxide/pull/794))
- the lints of clippy 1.100 (needless_range_loop and the rest) ([#800](https://github.com/tachsin/photonoxide/pull/800))
- *(just)* the recipes that write generated files write UTF-8 with LF on Windows (closes #829) ([#839](https://github.com/tachsin/photonoxide/pull/839))
- *(native)* MUMPS and SuperLU never run during a threaded OpenBLAS call, which deadlocked in OpenBLAS 0.3.34's OpenMP build (closes #812) ([#837](https://github.com/tachsin/photonoxide/pull/837))
- *(bench)* the reference of guide-qmr-44 and guide-qmr-free-44 is the direct solve (closes #819) ([#841](https://github.com/tachsin/photonoxide/pull/841))
- *(cases)* the Kerr gradient case's math renders on GitHub; the PR path checks every case's math ([#842](https://github.com/tachsin/photonoxide/pull/842))
- *(dense)* faer's QR, SVD, eigenvectors and least squares give the same bits on any number of threads (part of #822) ([#834](https://github.com/tachsin/photonoxide/pull/834))
- *(bench)* the memory a 3D direct solve is expected to take is its peak, 4.3 GB for the 44-cell guide, not 2.0 ([#845](https://github.com/tachsin/photonoxide/pull/845))
- *(validation)* the Kerr and S-matrix gradient rows' own error reads the same on every system (closes #854) ([#856](https://github.com/tachsin/photonoxide/pull/856))
- *(simox)* what the sources in hand say about the buried oxides and Smith's range table (part of #820) ([#857](https://github.com/tachsin/photonoxide/pull/857))
- *(examples)* Passoni's grating couplers searched in the paper's own design space, the grid study from 20 × 10 nm (part of #817) ([#869](https://github.com/tachsin/photonoxide/pull/869))
- *(fdtd)* a run's setup hears its time limit and a stop and says how far it is, and a run cut off before its fields decay says so (part of #783) ([#871](https://github.com/tachsin/photonoxide/pull/871))
- *(expr)* a product or quotient of unit powers past ±127 is an error, not a panic (closes #873) ([#874](https://github.com/tachsin/photonoxide/pull/874))
- site-check reads the roadmap timeline's progress counts ([#782](https://github.com/tachsin/photonoxide/pull/782))
- *(studio)* typing commits before the click, units shown in fields, honest labels (part of #783) ([#785](https://github.com/tachsin/photonoxide/pull/785))
- the studio's tests stay under the Windows runner's memory (a followup of #795) ([#797](https://github.com/tachsin/photonoxide/pull/797))

### <!-- 4 -->Documentation

- the studio first for newcomers, and claims that say what is checked (part of #783) ([#784](https://github.com/tachsin/photonoxide/pull/784))
- decisions taken on 2026-11-10 for 0.8, germanium and the performance limits ([#788](https://github.com/tachsin/photonoxide/pull/788))
- the fabrication umbrella says what is built (part of #622) ([#793](https://github.com/tachsin/photonoxide/pull/793))
- the EME umbrella says what is built (part of #432) ([#798](https://github.com/tachsin/photonoxide/pull/798))
- *(subpixel_holes)* the paper's slope from every marker, band 2's reference, the k sweep (part of #816) ([#848](https://github.com/tachsin/photonoxide/pull/848))
- *(device)* the 2 µm MMI in 3D, where its power goes: the last 0.021 dB is the faces' reflections (closes #814) ([#868](https://github.com/tachsin/photonoxide/pull/868))
- verification before features, and how a comparison with a paper ends ([#870](https://github.com/tachsin/photonoxide/pull/870))
- *(agents)* proofs go through Charon, Aeneas and Lean, never Kani ([#872](https://github.com/tachsin/photonoxide/pull/872))

## [0.6.4](https://github.com/tachsin/photonoxide/compare/v0.6.3...v0.6.4) - 2026-11-09

### <!-- 0 -->Added

- *(studio)* the source designer shows broadband squeezing at high gain ([#765](https://github.com/tachsin/photonoxide/pull/765))
- *(readme)* a new 30-second hero, ten scenes of the studio as it is now ([#771](https://github.com/tachsin/photonoxide/pull/771))
- *(site)* the roadmap as a timeline, example cards in Markdown, and KaTeX in the examples ([#772](https://github.com/tachsin/photonoxide/pull/772))
- *(readme)* the hero again, eight scenes without captions, the ring's switch to 3D clean ([#775](https://github.com/tachsin/photonoxide/pull/775))

### <!-- 1 -->Fixed

- LPCVD nitride's film stress, about 1 GPa, where Campbell's 3rd edition prints 12 to 18 GPa (part of #595) ([#762](https://github.com/tachsin/photonoxide/pull/762))
- a choice of TiN film with its resistance following the heater's temperature, and the Elmer pair E5's input (part of #595) ([#764](https://github.com/tachsin/photonoxide/pull/764))
- Mie's 650 nm spheres, Lalanne's échelette and the RCWA's TM static limit (3 lines, part of #595) ([#766](https://github.com/tachsin/photonoxide/pull/766))
- the project site follows a release (the release looked up every ten minutes, its milestone done, checks on the release PR and the live site) ([#769](https://github.com/tachsin/photonoxide/pull/769))
- the quantum and coupler leftovers, Peruzzo's panels explained (4 lines, part of #595) ([#770](https://github.com/tachsin/photonoxide/pull/770))
- the device-model gaps against papers in hand, Passoni's bandwidths explained (5 lines, part of #595) ([#776](https://github.com/tachsin/photonoxide/pull/776))
- the release-marks check accepts a patch release that has no milestone of its own ([#778](https://github.com/tachsin/photonoxide/pull/778))
- *(studio)* state an unbounded acceptance bandwidth as unbounded ([#777](https://github.com/tachsin/photonoxide/pull/777))
- the Release marks workflow parses, its condition quoted ([#779](https://github.com/tachsin/photonoxide/pull/779))

### <!-- 4 -->Documentation

- statements that went stale at 0.6.3 ([#767](https://github.com/tachsin/photonoxide/pull/767))
- where the Python API reference comes from since 0.6.3 ([#768](https://github.com/tachsin/photonoxide/pull/768))
- the plan for 0.8, carrier modulators, signals and programmable circuits ([#780](https://github.com/tachsin/photonoxide/pull/780))

## [0.6.3](https://github.com/tachsin/photonoxide/compare/v0.6.2...v0.6.3) - 2026-11-09

### <!-- 0 -->Added

- Afshar and Monro's n̄₂, a noise-aware sweep stop, a branch that refines itself, and GDS files in the editor (part of #595) ([#714](https://github.com/tachsin/photonoxide/pull/714))
- *(fabrication)* SIMOX as the second bare-silicon start, from the published points (part of #622) ([#716](https://github.com/tachsin/photonoxide/pull/716))
- *(studio)* a new Home page and a paper engine: modules, examples, a feed of the latest papers, and papers read inside the studio (closes #715) ([#718](https://github.com/tachsin/photonoxide/pull/718))
- *(eme)* an eme job and taper steps placed where the response changes (part of #432) ([#717](https://github.com/tachsin/photonoxide/pull/717))
- *(eme)* 3D cross-sections: the modes of a section, their overlaps, mirror walls and a taper checked against 3D FDFD (part of #432) ([#720](https://github.com/tachsin/photonoxide/pull/720))
- *(academy)* the lesson Grating couplers (part of #228) ([#721](https://github.com/tachsin/photonoxide/pull/721))
- *(academy)* the lesson Multimode interference couplers (part of #228) ([#723](https://github.com/tachsin/photonoxide/pull/723))
- *(eme)* 3D sections from a device and the eme job's planes, checked against 3D FDFD (part of #432) ([#722](https://github.com/tachsin/photonoxide/pull/722))
- *(academy)* the lesson Photonic crystals and band gaps (part of #228) ([#724](https://github.com/tachsin/photonoxide/pull/724))
- *(academy)* the lesson Metasurfaces and metalenses (part of #228) ([#727](https://github.com/tachsin/photonoxide/pull/727))
- *(academy)* the lesson FDFD and adjoint gradients (part of #228) ([#729](https://github.com/tachsin/photonoxide/pull/729))
- *(academy)* the lesson Modulators and phase shifters (part of #228) ([#731](https://github.com/tachsin/photonoxide/pull/731))
- *(academy)* the lesson Nonlinear integrated optics (part of #228) ([#732](https://github.com/tachsin/photonoxide/pull/732))
- *(academy)* the lesson Surface plasmons and Mie scattering (part of #228) ([#725](https://github.com/tachsin/photonoxide/pull/725))
- *(academy)* the lesson Crossings and converters (part of #228) ([#733](https://github.com/tachsin/photonoxide/pull/733))
- *(eme)* S over wavelength from a few solves with a stated error (part of #432) ([#726](https://github.com/tachsin/photonoxide/pull/726))
- *(academy)* the lesson How FDTD works (part of #228) ([#734](https://github.com/tachsin/photonoxide/pull/734))
- *(eme)* periodic sections with Bloch modes from one period's S (part of #432) ([#735](https://github.com/tachsin/photonoxide/pull/735))
- *(quantum)* linear-optical statistics (part of #737) ([#738](https://github.com/tachsin/photonoxide/pull/738))
- *(eme)* bends by the conformal map (part of #432) ([#739](https://github.com/tachsin/photonoxide/pull/739))
- *(quantum)* sources and Gaussian states (part of #737) ([#742](https://github.com/tachsin/photonoxide/pull/742))
- *(quantum)* real components in quantum circuits (part of #737) ([#743](https://github.com/tachsin/photonoxide/pull/743))
- *(studio)* the quantum view of the Chip page (part of #737) ([#746](https://github.com/tachsin/photonoxide/pull/746))
- *(eme)* a job's own drawing cut into 3D sections (part of #432) ([#745](https://github.com/tachsin/photonoxide/pull/745))
- quantum studio, NbN and the remaining 0.6.3 items (part of #737) ([#749](https://github.com/tachsin/photonoxide/pull/749))
- *(academy)* the quantum lessons (part of #228) ([#751](https://github.com/tachsin/photonoxide/pull/751))
- *(eme)* the expansion's façade function, Python and studio view, and a Gaussian beam on the modes (part of #432) ([#754](https://github.com/tachsin/photonoxide/pull/754))
- a 1D RCWA, and Reddy's patterned stack (part of #595, #743) ([#757](https://github.com/tachsin/photonoxide/pull/757))
- *(quantum)* broadband squeezing at high gain, MoSi in the catalogue, and Vernon's Fig. 3 explained (part of #737) ([#759](https://github.com/tachsin/photonoxide/pull/759))
- *(studio)* a journal picker and images in the Home feed (part of #715) ([#736](https://github.com/tachsin/photonoxide/pull/736))

### <!-- 1 -->Fixed

- *(eigen, eme)* a shift on an eigenvalue moved off it, EME's mode limit traced, three more leftovers (part of #595) ([#711](https://github.com/tachsin/photonoxide/pull/711))
- *(sweep)* the noise-aware stop does not depend on the last bits of the samples (part of #595) ([#730](https://github.com/tachsin/photonoxide/pull/730))
- *(eme)* pair a period's Bloch eigenvalues closest first, and show a guided Bloch mode lossless (part of #432) ([#740](https://github.com/tachsin/photonoxide/pull/740))
- 30 leftovers from #595 (nonlinear job, mode quantities, slab_fd, grid drive, EME bends, fabrication exports, dependencies) ([#750](https://github.com/tachsin/photonoxide/pull/750))
- 10 leftovers from #595 (native tests share the library's build, a real-setup test, quantum clicks with means and the MMI's HOM order, a k(T) heat solve, a resonant ring in the nonlinear job, an interpolated fdfd sweep) ([#752](https://github.com/tachsin/photonoxide/pull/752))
- leftovers from #595 (5 fixed or explained, 8 measured and narrowed) ([#755](https://github.com/tachsin/photonoxide/pull/755))
- 3 EME and modes leftovers from #595 (modes followed by overlap and an interpolated modes sweep, a pulse in the nonlinear job, the angled facet's modes measured) (part of #595) ([#758](https://github.com/tachsin/photonoxide/pull/758))

### <!-- 4 -->Documentation

- four #595 paper gaps tested candidate by candidate, Fig. 12 re-read, --beams for Passoni (part of #595) ([#713](https://github.com/tachsin/photonoxide/pull/713))
- *(fabrication)* the thermal-ordering rule cited by its pages in Plummer, Deal and Griffin ([#719](https://github.com/tachsin/photonoxide/pull/719))
- *(academy)* use the newly read papers in the crossings and metasurface lessons (part of #228) ([#741](https://github.com/tachsin/photonoxide/pull/741))
- *(roadmap)* tick quantum Q1 to Q3 and the EME phases that landed (part of #737, #432) ([#744](https://github.com/tachsin/photonoxide/pull/744))
- correct statements after reading the newly added papers (part of #228, #622, #737) ([#747](https://github.com/tachsin/photonoxide/pull/747))
- the quantum lesson and methods page corrected against the papers now read (part of #228, #737) ([#753](https://github.com/tachsin/photonoxide/pull/753))

## [0.6.2](https://github.com/tachsin/photonoxide/compare/v0.6.1...v0.6.2) - 2026-11-04

### <!-- 0 -->Added

- *(libraries)* MUMPS 5.9.1, macOS 27.0.1, oneMKL 2026.2 and cuDSS 1.0 checked against photonoxide's solvers ([#312](https://github.com/tachsin/photonoxide/pull/312)) ([#647](https://github.com/tachsin/photonoxide/pull/647))
- *(examples)* optimize_grating_pareto re-solves Passoni's own designs from the supplement ([#646](https://github.com/tachsin/photonoxide/pull/646))
- *(crosscode)* the T-rail electrodes and a finer mesh for the lossy line, openEMS against photonoxide (part of the cross-code pairs) ([#645](https://github.com/tachsin/photonoxide/pull/645))
- *(studio)* a Fabrication page on the rail, the flow from the bare wafer step by step in 2D and 3D ([#643](https://github.com/tachsin/photonoxide/pull/643))
- *(line, device)* a line job takes the catalogue's loss tangents; the TiN heater's resistance from its film and a voltage drive (part of #595) ([#655](https://github.com/tachsin/photonoxide/pull/655))
- *(studio)* a run's Fabrication tab, conformal films, the exposure by polarity and the animation tested (part of #622) ([#657](https://github.com/tachsin/photonoxide/pull/657))
- *(libraries)* the release issue covers every library: crates, pnpm packages and Python requirements ([#312](https://github.com/tachsin/photonoxide/pull/312)) ([#663](https://github.com/tachsin/photonoxide/pull/663))
- *(fabrication)* an SOI flow may start from bare silicon, its wafer made by Smart Cut (part of #622) ([#662](https://github.com/tachsin/photonoxide/pull/662))
- *(validation)* Edwards and Lawrence's Table II as a case, its wavelengths read in air (part of #595) ([#666](https://github.com/tachsin/photonoxide/pull/666))
- *(sweep)* a branch shows where it chose between two modes at an anticrossing (part of #595) ([#669](https://github.com/tachsin/photonoxide/pull/669))
- *(docs)* the references index, every source and every place that cites it (part of #674) ([#686](https://github.com/tachsin/photonoxide/pull/686))
- *(libraries)* one issue for every library and dependency check (part of #312) ([#692](https://github.com/tachsin/photonoxide/pull/692))
- *(studio)* the job editor as one shared component, and a survey of how every component holds its job (part of #668) ([#696](https://github.com/tachsin/photonoxide/pull/696))
- *(site)* a Dependencies page for every library and dependency version, replacing the release issue and Dependabot (part of #699) ([#700](https://github.com/tachsin/photonoxide/pull/700))
- *(studio)* every component has the job editor, a Design tab makes components, and every design is a job file (part of #668) ([#703](https://github.com/tachsin/photonoxide/pull/703))
- *(studio)* the Simulate tab uses the full job editor, and the last tabs and models are checked (closes #668) ([#704](https://github.com/tachsin/photonoxide/pull/704))
- *(academy)* the lesson How a chip is made, the ::fabrication block, and Fabricate beside the examples (part of #622) ([#705](https://github.com/tachsin/photonoxide/pull/705))
- *(fabrication)* the studio chooses the start of an SOI flow (part of #622) ([#706](https://github.com/tachsin/photonoxide/pull/706))

### <!-- 1 -->Fixed

- *(hooks)* an agent's worktree skips the post-merge suite and lints in the shared target (<main checkout>/target/audit) ([#648](https://github.com/tachsin/photonoxide/pull/648))
- *(nonlinear)* a ridge job's media at the task's temperature, its d tensor by Miller's rule, Zhao 2020's guide through a job as cases ([#652](https://github.com/tachsin/photonoxide/pull/652))
- *(mode)* E_z takes its parity at a mirror wall, so a folded window's fields are the whole window's ([#654](https://github.com/tachsin/photonoxide/pull/654))
- *(validation)* the ridge job's efficiency row reads 4160.12 since E_z's parity ([#654](https://github.com/tachsin/photonoxide/pull/654)) ([#658](https://github.com/tachsin/photonoxide/pull/658))
- *(validation)* the adjoint checks at δ = 4e-3, measured spreads for qmr-plateau and recycle-parks-table, a measured basis for step-reflection-te, and the sweep's floor on rough samples (part of #595) ([#656](https://github.com/tachsin/photonoxide/pull/656))
- *(hooks)* each agent worktree builds into a target folder of its own (part of #595) ([#665](https://github.com/tachsin/photonoxide/pull/665))
- *(docs)* catalogue's backslashes restored, and the OpenMP builds of OpenBLAS checked weekly on Linux (part of #595) ([#673](https://github.com/tachsin/photonoxide/pull/673))
- *(site)* the Dependencies page follows changes sooner: our files five minutes, the registries fifteen (part of #699) ([#708](https://github.com/tachsin/photonoxide/pull/708))
- *(studio)* a nightly built in the studio installs with photonoxide's own setup, not Tauri's NSIS one ([#649](https://github.com/tachsin/photonoxide/pull/649))
- *(native)* an OpenBLAS load runs alone, as a threaded call does; OpenMP builds held per thread by omp_set_num_threads (#557) ([#653](https://github.com/tachsin/photonoxide/pull/653))
- *(studio)* the update check on opening goes ahead after a failed one, and every check shows how it ended ([#660](https://github.com/tachsin/photonoxide/pull/660))
- *(ci)* bound apt-get update to three 3-minute tries and give the jobs time limits (part of #595) ([#664](https://github.com/tachsin/photonoxide/pull/664))

### <!-- 2 -->Performance

- *(studio)* measure page, tab and component switches in the studio's window (part of #676) ([#679](https://github.com/tachsin/photonoxide/pull/679))
- *(studio)* 3D views release their WebGL context when they close (part of #676) ([#684](https://github.com/tachsin/photonoxide/pull/684))
- *(studio)* the component library is built as the program starts, not on the first visit to Components (part of #676) ([#687](https://github.com/tachsin/photonoxide/pull/687))
- *(studio)* the run list is read off the window's thread, two lines a run, once (part of #676) ([#691](https://github.com/tachsin/photonoxide/pull/691))
- *(studio)* a closed page's 3D view lets go of its page, so switching leaves nothing behind (part of #676) ([#695](https://github.com/tachsin/photonoxide/pull/695))
- *(studio)* the components list shows at once, the solved-mode waveguide filled in when its modes are solved (part of #676) ([#698](https://github.com/tachsin/photonoxide/pull/698))
- *(studio)* a pre-release check that fails when a load or a switch gets slower (closes #676) ([#702](https://github.com/tachsin/photonoxide/pull/702))

### <!-- 4 -->Documentation

- *(brand)* light meets Rust, a new tagline, banners and descriptions ([#661](https://github.com/tachsin/photonoxide/pull/661))
- *(contributing)* a fix that corrects a wrong result is a patch release even when numbers move ([#667](https://github.com/tachsin/photonoxide/pull/667))
- *(community)* issue forms, a pull request template, a security policy and a code of conduct ([#672](https://github.com/tachsin/photonoxide/pull/672))
- an index of the documentation, the front door to the methods, the Academy and the fabrication flows (part of #674) ([#675](https://github.com/tachsin/photonoxide/pull/675))
- *(readme)* the aim, an open reference for photonic design, and the four parts on the first screen (part of #674) ([#677](https://github.com/tachsin/photonoxide/pull/677))
- *(readme)* the job walkthrough, the build profiles and the solver badges moved, the status rows cut to one line (part of #674) ([#678](https://github.com/tachsin/photonoxide/pull/678))
- *(contributing)* ways to contribute beyond code: a methods page, a lesson, a paper, a correction, a validation case (part of #674) ([#680](https://github.com/tachsin/photonoxide/pull/680))
- the package and site descriptions follow the aim (part of #674) ([#681](https://github.com/tachsin/photonoxide/pull/681))
- *(community)* the issue forms apply the paper, method and academy labels (part of #674) ([#682](https://github.com/tachsin/photonoxide/pull/682))
- *(contributing)* a paper is cited by the earlier of its print and online years ([#688](https://github.com/tachsin/photonoxide/pull/688))
- *(roadmap)* a ridge job's media default to 25 °C, silica was read at 20 °C before (part of #595) ([#690](https://github.com/tachsin/photonoxide/pull/690))
- say what photonoxide is, not "an open reference" (part of #674) ([#694](https://github.com/tachsin/photonoxide/pull/694))
- *(contributing)* a PR is one issue's work, its phases commits of one PR ([#697](https://github.com/tachsin/photonoxide/pull/697))
- *(roadmap)* the eigenmode milestone is 0.6.2 and quantum light 0.6.3 ([#709](https://github.com/tachsin/photonoxide/pull/709))

## [0.6.1](https://github.com/tachsin/photonoxide/compare/v0.6.0...v0.6.1) - 2026-10-31

### <!-- 0 -->Added

- *(validation)* every tolerance from a rule, its measure, basis and our own error beside it; the static cases first ([#556](https://github.com/tachsin/photonoxide/pull/556))
- *(native)* cuDSS 1.0 found and loaded beside 0.x, its double precision emulated and its memory hybrid ([#555](https://github.com/tachsin/photonoxide/pull/555))
- *(validation)* the material, units, stack, averaging and generator cases' rules; our own error in the rule's measure (part of #544) ([#558](https://github.com/tachsin/photonoxide/pull/558))
- *(validation)* the mode, thermo and Pockels cases' rules; the group index and Marcatili's guide refined until their own error can judge them (part of #544) ([#560](https://github.com/tachsin/photonoxide/pull/560))
- *(studio)* photonoxide's own Windows setup, smaller than NSIS's, and the installers' look ([#562](https://github.com/tachsin/photonoxide/pull/562))
- *(validation)* the geometry cases' rules (part of #544) ([#565](https://github.com/tachsin/photonoxide/pull/565))
- *(validation)* the FDFD and FDFD 3D cases' rules ([#566](https://github.com/tachsin/photonoxide/pull/566))
- *(validation)* the FDTD cases' rules ([#567](https://github.com/tachsin/photonoxide/pull/567))
- *(studio)* one-click library installs, Express and Advanced setup, and builds tuned to this CPU (part of #564) ([#569](https://github.com/tachsin/photonoxide/pull/569))
- *(validation)* the device, component, compact, circuit and job cases' rules (part of #544) ([#570](https://github.com/tachsin/photonoxide/pull/570))
- *(validation)* the line cases' rules, and every case must have one (part of #544) ([#571](https://github.com/tachsin/photonoxide/pull/571))
- *(validation)* the GPU report's rules, its tolerances from f32's and f64's unit round-off (part of #544) ([#572](https://github.com/tachsin/photonoxide/pull/572))
- *(device)* the phase-change phase shifter (part of #543) ([#577](https://github.com/tachsin/photonoxide/pull/577))
- *(validation)* the Valdez 2023 modulator, and why He 2019's is not yet a case (part of #543) ([#576](https://github.com/tachsin/photonoxide/pull/576))
- *(device)* the thin-film lithium niobate Mach-Zehnder modulator (part of #543)
- *(material)* TiN films' electrical resistivity (part of #543)
- *(eme)* eigenmode expansion for slab stacks, with its validation (part of #432)
- *(material)* a TiN film's thermal conductivity (part of #543)
- *(geometry)* a GDS file's layers read into a structure job (part of #543)
- *(material)* amorphous Sb2S3's density (part of #543)
- *(material)* a barium titanate film's dispersion (part of #543)
- *(studio)* the temperature and electrode-field views (part of #543)
- *(material)* microwave permittivities and loss tangents (part of #543) ([#578](https://github.com/tachsin/photonoxide/pull/578))
- *(material)* lithium tantalate's thermo-optic coefficients measured in the infrared (part of #543) ([#580](https://github.com/tachsin/photonoxide/pull/580))
- *(studio)* the modulator's electrode-field view and the Vπ·L and bandwidth sweeps (part of #543) ([#594](https://github.com/tachsin/photonoxide/pull/594))
- *(mode)* effective area, confinement and the orthogonality check (part of #432) ([#599](https://github.com/tachsin/photonoxide/pull/599))
- *(convergence)* the mode solver, FDFD and EME driven to a stated tolerance, with each grid recorded (part of #432) ([#603](https://github.com/tachsin/photonoxide/pull/603))
- *(sweep)* adaptive sweeps with AAA, an error estimate and crossings followed by overlap (part of #432) ([#600](https://github.com/tachsin/photonoxide/pull/600))
- *(studio)* the Pockels Δn over the mode, the bandwidth against the cladding and a stated error for the analytic bandwidth (part of #421) ([#608](https://github.com/tachsin/photonoxide/pull/608))
- *(device)* sidewall roughness loss from the volume-current method (part of #432) ([#601](https://github.com/tachsin/photonoxide/pull/601))
- *(studio)* the transient temperature view and sweeps saved as a study job (part of #421) ([#609](https://github.com/tachsin/photonoxide/pull/609))
- *(studio)* the RF line's own field on the modulator page (part of #421) ([#611](https://github.com/tachsin/photonoxide/pull/611))
- *(device)* the phase-change film conformal over the rib and the slab, and the TM mode (part of #420) ([#610](https://github.com/tachsin/photonoxide/pull/610))
- *(examples)* the self-configuring mesh of Pérez-López 2020 and the ring-loaded MZI filter of Wang 2022, optimized as in the papers (part of #244) ([#617](https://github.com/tachsin/photonoxide/pull/617))
- *(fdfd)* the MMI and the Y-branch in full 3D, the iterative solver built from a structure, and the 2D models' errors stated (part of #377) ([#618](https://github.com/tachsin/photonoxide/pull/618))
- *(crosscode)* more cross-code pairs for Elmer and openEMS (part of #536) ([#613](https://github.com/tachsin/photonoxide/pull/613))
- *(nonlinear)* phase matching, QPM and the acceptance bandwidths, the first part of 0.6.1 (part of the roadmap's 0.6.1) ([#621](https://github.com/tachsin/photonoxide/pull/621))
- *(device)* the MMI in full 3D against its length: where the 2D image length is off (part of #377) ([#626](https://github.com/tachsin/photonoxide/pull/626))
- *(python)* the Python examples print their setup first and record their output, checked in the Python job (part of #291) ([#627](https://github.com/tachsin/photonoxide/pull/627))
- *(material)* undoped LiTaO3's temperature-dependent index, the Kerr coefficients of Si, SiN, LiNbO3 and AlN, and Miller's rule (the data lane of 0.6.1) ([#629](https://github.com/tachsin/photonoxide/pull/629))
- *(fabrication)* the process flow of a design, suggested, checked and shown (part of #622) ([#628](https://github.com/tachsin/photonoxide/pull/628))
- *(nonlinear)* phase matching, overlaps and SPDC in waveguides, from their modes (the waveguide part of 0.6.1) ([#630](https://github.com/tachsin/photonoxide/pull/630))
- *(examples)* the apodized grating coupler Pareto front (Passoni 2017) and the Y-branch by PSO (Zhang 2013), as in the papers (part of #244) ([#624](https://github.com/tachsin/photonoxide/pull/624))
- *(fabrication)* the rule engine: resolution, selectivity, thermal budget, overlay and the accuracy of each dimension (F4 of #622) ([#631](https://github.com/tachsin/photonoxide/pull/631))
- *(nonlinear)* the nonlinear Schrödinger equation, four-wave mixing and the Lugiato–Lefever equation from a waveguide's modes (χ(3) of 0.6.1) ([#632](https://github.com/tachsin/photonoxide/pull/632))
- *(fabrication)* the flows in Python and their export to JSON, Markdown and SVG (F7 of #622) ([#633](https://github.com/tachsin/photonoxide/pull/633))
- *(nonlinear)* XPM, two-photon and free-carrier absorption, heralding, resonant rings, parametric oscillators and the published examples (0.6.1) ([#636](https://github.com/tachsin/photonoxide/pull/636))
- *(fabrication)* flows for silicon nitride, phase-change cells, AlN and GaAs (F6 of #622) ([#635](https://github.com/tachsin/photonoxide/pull/635))
- *(studio)* nonlinear jobs and the studio's nonlinear view (the Studio and job-format parts of 0.6.1) ([#637](https://github.com/tachsin/photonoxide/pull/637))
- *(libraries)* the releases issue is one line per library, the version we use and the newest ([#639](https://github.com/tachsin/photonoxide/pull/639))
- *(studio)* the Components list's groups fold away, as the rail's System group does ([#547](https://github.com/tachsin/photonoxide/pull/547))
- *(studio)* a material's header in order, and the page whole in a narrow window ([#548](https://github.com/tachsin/photonoxide/pull/548))
- *(studio)* the Components, Chip and Academy lists in the rail, under their pages ([#549](https://github.com/tachsin/photonoxide/pull/549))
- *(studio)* the Materials list in the rail, under its page ([#550](https://github.com/tachsin/photonoxide/pull/550))
- *(studio)* the version compact at the status bar's right, commits' local times, and Check in the nightly dialog ([#552](https://github.com/tachsin/photonoxide/pull/552))
- *(studio)* Home for work, the mark in the rail, and what is running at its foot ([#551](https://github.com/tachsin/photonoxide/pull/551))
- *(studio)* a welcome on the first start that asks for the channel, in place of the tour ([#563](https://github.com/tachsin/photonoxide/pull/563))
- *(studio)* the CPU's cores, P and E cores, caches and NUMA nodes on the first-start advice (part of #564) ([#575](https://github.com/tachsin/photonoxide/pull/575))
- *(studio)* the library suggestions ranked by this machine's own benchmark records (part of #564) ([#616](https://github.com/tachsin/photonoxide/pull/616))

### <!-- 1 -->Fixed

- *(device)* the doped shifter's analytic model described as it computes, not as a fin ([#553](https://github.com/tachsin/photonoxide/pull/553))
- *(studio)* a copy that isn't installed installs the nightly or the release, instead of refusing ([#568](https://github.com/tachsin/photonoxide/pull/568))
- the sweep module is placed in the mode layer of the layering test and of docs/architecture.md ([#607](https://github.com/tachsin/photonoxide/pull/607))
- *(gpu)* the kernels multiply by 1/Δ rather than divide, so an f64 run repeats bit for bit; the GPU report passes ([#638](https://github.com/tachsin/photonoxide/pull/638))
- *(validation)* the Systems workflow's report in four shards, and three rows that read the same on every system ([#641](https://github.com/tachsin/photonoxide/pull/641)) ([#644](https://github.com/tachsin/photonoxide/pull/644))
- *(native)* OpenBLAS built with OpenMP held to one thread on every calling thread ([#559](https://github.com/tachsin/photonoxide/pull/559))
- *(academy)* the chart test's Bragg number from its closed form, and the leaky lesson's Tamir & Oliner wording (part of #543) ([#574](https://github.com/tachsin/photonoxide/pull/574))

### <!-- 3 -->Changed

- *(job)* job/mod.rs split by what it does, a pure move (part of #509) ([#590](https://github.com/tachsin/photonoxide/pull/590))
- richardson, triad, least_squares and Etch move down, removing four dependency cycles, pure moves (part of #508) ([#591](https://github.com/tachsin/photonoxide/pull/591))
- the Krylov solvers and the dense kernels move below fdfd and sparse, a pure move (part of #508) ([#592](https://github.com/tachsin/photonoxide/pull/592))
- the thermo-optic phase shifter moves up to its own module, removing the thermal/shifter dependency cycle, a pure move (part of #508) ([#593](https://github.com/tachsin/photonoxide/pull/593))
- *(job)* job kinds as one trait and one registry (part of #509) ([#596](https://github.com/tachsin/photonoxide/pull/596))
- *(circuit)* the sampled and measured components stop importing job, run and validation (part of #508) ([#597](https://github.com/tachsin/photonoxide/pull/597))
- the error type, the verdict types and Stop move down, pure moves (part of #508) ([#598](https://github.com/tachsin/photonoxide/pull/598))
- checks that reach above their layer move up, the architecture page and a layering test (part of #508) ([#602](https://github.com/tachsin/photonoxide/pull/602))

### <!-- 4 -->Documentation

- *(eme)* name the module in the crate's list (part of #432)
- the citations of Oser 2020, Konno 2024 and Khan 2024 checked against the papers (part of #543)
- *(validation)* the report written again with the nine PRs merged
- the 0.6 close-out: ROADMAP, README and AGENTS state what is done and what is open (part of #411) ([#614](https://github.com/tachsin/photonoxide/pull/614))
- *(python)* the API reference on the site, every public item documented, and a test that keeps it so (part of #291) ([#615](https://github.com/tachsin/photonoxide/pull/615))
- photonoxide stays one crate: the crate-split plans and the Public API job are removed (part of #508) ([#619](https://github.com/tachsin/photonoxide/pull/619))
- *(device)* He 2019's push-pull Vπ·L: which electro-optic coefficient the measurement probes (part of #420) ([#620](https://github.com/tachsin/photonoxide/pull/620))
- a plan for a fabrication engine: the process flow of a design, suggested and animated (roadmap entry) ([#623](https://github.com/tachsin/photonoxide/pull/623))
- *(examples)* every example prints its setup first, a design page, and the job file in the README ([#625](https://github.com/tachsin/photonoxide/pull/625))
- the roadmap states the 0.6.1 nonlinear optics that has landed and what is left ([#634](https://github.com/tachsin/photonoxide/pull/634))

### <!-- 5 -->Project setup

- merge main into mat-tin-resistivity
- Merge origin/main into device-tfln-mzm: the phase-change shifters beside the modulator
- merge #583 into merge-train
- merge #585 into merge-train
- merge #586 into merge-train
- merge #582 into merge-train
- merge #584 into merge-train
- merge #588 into merge-train
- merge #579 into merge-train

## [0.6.0](https://github.com/tachsin/photonoxide/compare/v0.5.4...v0.6.0) - 2026-10-26

### <!-- 0 -->Added

- *(thermal, electro)* the static solver on a cross-section: heat, electrostatics and current with its Joule heat, on graded grids ([#423](https://github.com/tachsin/photonoxide/pull/423))
- *(fdtd, studio)* run_until_decayed stops when the fields grow; kept shapes in the Custom device's top view, a static run in the window, the chip's port names ([#425](https://github.com/tachsin/photonoxide/pull/425))
- *(studio)* chip jobs that reach the circuit examples' closed forms through the chip's optimize task (part of #244) ([#427](https://github.com/tachsin/photonoxide/pull/427))
- *(job)* leaky modes in modes jobs, with a PML, each with its loss ([#429](https://github.com/tachsin/photonoxide/pull/429))
- *(job)* photonoxide new <kind>, a job to start from in YAML (part of #430) ([#434](https://github.com/tachsin/photonoxide/pull/434))
- *(job)* results.json in every run folder, a failed event, and the run command's timeout and exit codes ([#439](https://github.com/tachsin/photonoxide/pull/439))
- *(examples)* the ring checked like for like, the through port read over the paper's record as its code reads it (part of #256) ([#443](https://github.com/tachsin/photonoxide/pull/443))
- *(job)* the job file's JSON Schema, derived from the structs the tasks are read into (part of #430) ([#437](https://github.com/tachsin/photonoxide/pull/437))
- *(thermal)* transient heat on the cross-section, and a heater's time constant ([#413](https://github.com/tachsin/photonoxide/pull/413)) ([#440](https://github.com/tachsin/photonoxide/pull/440))
- *(facade)* a Stop for device_spectrum, and the catalogue's stacks by name ([#446](https://github.com/tachsin/photonoxide/pull/446))
- *(export)* a modes job's complex fields and summary table, as npz and csv (part of #431) ([#442](https://github.com/tachsin/photonoxide/pull/442))
- *(examples)* long FDTD runs print their progress to stderr every few minutes ([#453](https://github.com/tachsin/photonoxide/pull/453))
- *(studio)* the Academy's material dispersion lesson, from the driven oscillator to silicon's dispersion ([#457](https://github.com/tachsin/photonoxide/pull/457))
- *(material)* silicon from Frey, Leviton and Madison 2006, a smooth temperature-dependent Sellmeier ([#462](https://github.com/tachsin/photonoxide/pull/462))
- *(job)* units in values, shapes one to a line and YAML anchors, beside today's keys ([#467](https://github.com/tachsin/photonoxide/pull/467))
- *(material)* silicon and silica take a temperature, by Li's Eq. (22), Frey's and Leviton & Frey's dn/dT, and SOI's temperature corners run ([#466](https://github.com/tachsin/photonoxide/pull/466))
- *(material)* a crystal's orientation in a job, its tensor in the modes solver, and the types for biaxial crystals ([#468](https://github.com/tachsin/photonoxide/pull/468))
- *(mode)* a temperature field in a mode, by first-order perturbation and by re-solve ([#471](https://github.com/tachsin/photonoxide/pull/471))
- *(job)* an optimization's continuation, the optimizer's state kept across its stages ([#477](https://github.com/tachsin/photonoxide/pull/477))
- *(material, thermal)* thermal conductivities in the catalogue beside the indices, which heat jobs take (part of #414) ([#479](https://github.com/tachsin/photonoxide/pull/479))
- the built-in jobs in YAML, each the job its TOML was to the bit, the TOML still read (part of #430) ([#480](https://github.com/tachsin/photonoxide/pull/480))
- [**breaking**] grid convergence gates a reported number: a modes job's [task.convergence], results.json's checks and the examples' Checks::converged ([#481](https://github.com/tachsin/photonoxide/pull/481))
- *(studio)* the examples a job can describe as jobs, checked to the bit, and the rest with what the format lacks (part of #430) ([#484](https://github.com/tachsin/photonoxide/pull/484))
- *(studio)* device, study, fit and optimize jobs written in YAML, and the API docs' jobs in YAML (part of #430) ([#486](https://github.com/tachsin/photonoxide/pull/486))
- *(fdfd, fdtd)* a cut crystal's tensor in FDFD and FDTD, each component of E its own entry (part of #432) ([#487](https://github.com/tachsin/photonoxide/pull/487))
- *(export)* every job kind's tables by default, and its fields when asked (part of #431) ([#489](https://github.com/tachsin/photonoxide/pull/489))
- *(mode, electro)* the Pockels effect in a mode, Δn by perturbation and one Vπ·L, on lithium niobate (part of #417) ([#491](https://github.com/tachsin/photonoxide/pull/491))
- *(export)* a finished run's tables from photonoxide export, the studio's Export dialog, and Python and MATLAB (part of #431) ([#493](https://github.com/tachsin/photonoxide/pull/493))
- *(job)* Vπ·L from a job, a static job's electro_optic table from the electrodes' field to the mode (part of #417) ([#494](https://github.com/tachsin/photonoxide/pull/494))
- *(thermal)* the thermo-optic phase shifter: Pπ, its time and crosstalk through the chain, Jacques et al.'s two heaters reproduced (part of #415) ([#492](https://github.com/tachsin/photonoxide/pull/492))
- *(material, mode)* barium titanate and lithium tantalate in the catalogue with their spread and cases (part of #417) ([#496](https://github.com/tachsin/photonoxide/pull/496))
- *(thermal)* the phase shifter's crosstalk against Jacques et al.'s neighbours and a deep trench, and Harris et al.'s doped heater bounded in 2D (closes #415) ([#497](https://github.com/tachsin/photonoxide/pull/497))
- *(material)* phase-change materials, Sb₂Se₃, Sb₂S₃ and GST in both states, Delaney 2020 reproduced (part of #419) ([#498](https://github.com/tachsin/photonoxide/pull/498))
- *(thermal)* dynamic thermal compact models fitted to a phase shifter's step responses, Coenen et al.'s Foster and Cauer networks, and a circuit heated through them (part of #416) ([#501](https://github.com/tachsin/photonoxide/pull/501))
- *(export)* Zstandard for the exported fields, the user's own libzstd loaded at run time (part of #431) ([#495](https://github.com/tachsin/photonoxide/pull/495))
- *(thermal, job)* a heat pulse's peak in a phase-change film and what it switches (part of #419) ([#505](https://github.com/tachsin/photonoxide/pull/505))
- *(thermal)* crosstalk correction posed for genoxide, Gurses et al.'s lumped networks and corrected array (closes #416) ([#506](https://github.com/tachsin/photonoxide/pull/506))
- *(export)* HDF5 files of the exported fields, the user's own libhdf5 loaded at run time (part of #431) ([#499](https://github.com/tachsin/photonoxide/pull/499))
- *(export, run)* a run's fields written again with their size estimated first, and heavy arrays beside events.jsonl in events.bin (closes #431) ([#513](https://github.com/tachsin/photonoxide/pull/513))
- *(material)* silicon to 5 K by Komma 2012, silicon nitride's dn/dT by Arbabi & Goddard 2013 and Elshaari 2016, and Glassbrenner & Slack 1964's silicon conductivity (part of #411) ([#512](https://github.com/tachsin/photonoxide/pull/512))
- *(material, mode)* lithium tantalate's and barium titanate's index models, Abel et al.'s BTO guide's Vπ·L (part of #411) ([#514](https://github.com/tachsin/photonoxide/pull/514))
- *(material)* Sb₂Se₃'s and Sb₂S₃'s thermal conductivities measured, Aryana et al. 2023 (part of #411) ([#515](https://github.com/tachsin/photonoxide/pull/515))
- *(electro, job)* travelling-wave electrodes, the quasi-TEM line, its losses and the EO response (part of #418) ([#511](https://github.com/tachsin/photonoxide/pull/511))
- *(material)* lithium tantalate's n(λ, T) by Abedin & Ito 1996, and Bond 1965's table checked against the paper (part of #411) ([#516](https://github.com/tachsin/photonoxide/pull/516))
- *(device)* the thermo-optic phase shifters as devices, a metal heater and doped heaters at analytic, 2D and measured fidelity, Jacques et al. 2019 through them (part of #420) ([#517](https://github.com/tachsin/photonoxide/pull/517))
- *(python)* [**breaking**] no MATLAB wrappers; every other language through the program, with a guide and the site's Python and any-language pages (part of #291) ([#518](https://github.com/tachsin/photonoxide/pull/518))
- *(electro, job)* segmented electrodes, each period's ABCD cascade and its Bloch wave, Shin et al.'s loaded line, Kharel et al.'s quartz rows (part of #418) ([#520](https://github.com/tachsin/photonoxide/pull/520))
- *(job)* results.json's JSON Schema, derived from its types, and types generated from it in any language ([#519](https://github.com/tachsin/photonoxide/pull/519))
- *(material)* GST's and Sb₂S₃'s melting points, heat capacities and densities from Kalb 2003, Zhao 2022, Njoroge 2002 and Gurevich 2002, each state's ρc_p (part of #411) ([#522](https://github.com/tachsin/photonoxide/pull/522))
- *(crosscode)* openEMS against the quasi-TEM line, local only: Z₀ within 0.2% and n within 4e-5 (part of #422) ([#523](https://github.com/tachsin/photonoxide/pull/523))
- *(crosscode)* Elmer against the static solver, local only: a coplanar line's n and Z₀ and a heater's rise within 5e-4 (part of #422) ([#524](https://github.com/tachsin/photonoxide/pull/524))
- *(device)* Harris et al.'s in-guide heater as a third thermo-optic phase shifter, at analytic, 2D and measured fidelity (part of #420) ([#539](https://github.com/tachsin/photonoxide/pull/539))
- *(electro)* a travelling-wave electrode's full-wave RF mode, the metal a lossy medium (part of #418) ([#540](https://github.com/tachsin/photonoxide/pull/540))
- *(electro)* Heinrich's coplanar line's R and L and Frankel et al.'s radiation into the substrate as full-wave cases (part of #418) ([#542](https://github.com/tachsin/photonoxide/pull/542))
- *(studio)* the Academy's strip waveguide lesson, from hybrid modes to the device's fidelities ([#410](https://github.com/tachsin/photonoxide/pull/410))
- *(studio)* the axes in the design views, and a frame switch between the chip's and the cross-section's ([#461](https://github.com/tachsin/photonoxide/pull/461))
- *(studio)* the cut and its across axis in every design view, a cursor readout in both frames, and the crystals a job uses for the crystal frame ([#465](https://github.com/tachsin/photonoxide/pull/465))
- *(studio)* the job's text beside its design, the schema's keys and docs at the cursor, and the check's error where it points (part of #430) ([#469](https://github.com/tachsin/photonoxide/pull/469))
- *(studio)* the crystal frame: the chip's axes named by the crystal's, its axes on what it fills, and the 3D view along its c axis ([#470](https://github.com/tachsin/photonoxide/pull/470))
- *(studio)* click a structure beside the job's text to select its entry and edit it in a sidebar (part of #430) ([#472](https://github.com/tachsin/photonoxide/pull/472))
- *(studio)* the dispersion lesson's D from Frey's smooth silicon ([#473](https://github.com/tachsin/photonoxide/pull/473))
- *(studio)* the sidebar in the form's 3D and Top views, a medium's index, range and source in it, and a crystal's orientation set there (closes #435) ([#474](https://github.com/tachsin/photonoxide/pull/474))
- *(studio)* an expression's functions, units and parameters with their values, and the sidebar's values, in the editor's popover; a key's method page on hover (part of #430) ([#476](https://github.com/tachsin/photonoxide/pull/476))
- *(studio)* the job editor's tabs for open jobs, and beside the text a Reference of the whole job and every problem, each a click from its place (part of #430) ([#478](https://github.com/tachsin/photonoxide/pull/478))
- *(academy)* the leaky and bent guides lesson, its diagram and three exact charts (part of #228) ([#483](https://github.com/tachsin/photonoxide/pull/483))
- *(site)* the cross-code comparison as a docs page, its chart drawn light and dark ([#531](https://github.com/tachsin/photonoxide/pull/531))

### <!-- 1 -->Fixed

- three tests steady under load: a worker's handshake by the clock, a cancelled build's processes ended as a job, the farm's deadline on a yardstick ([#475](https://github.com/tachsin/photonoxide/pull/475))
- *(examples)* strip_waveguide quotes Hadley's index, gated by its grids ([#485](https://github.com/tachsin/photonoxide/pull/485))
- *(studio)* a nightly's version is main's, with the date and commit as build metadata ([#428](https://github.com/tachsin/photonoxide/pull/428))
- *(studio)* one WebGL context for every preview, so many cards don't go white ([#490](https://github.com/tachsin/photonoxide/pull/490))
- *(studio)* a finished FDFD sweep shows the field its job asks for, not its last point ([#503](https://github.com/tachsin/photonoxide/pull/503))
- *(studio)* links open again: the opener's URL scope allowed, and a toast when one can't ([#533](https://github.com/tachsin/photonoxide/pull/533))
- *(studio)* the Libraries page fits a narrow window: its cards' grid and the page may shrink ([#535](https://github.com/tachsin/photonoxide/pull/535))

### <!-- 2 -->Performance

- *(fdfd)* [**breaking**] a multigrid without the finest matrix, its smoother from the stencil and its coarse levels rediscretized ([#351](https://github.com/tachsin/photonoxide/pull/351))
- *(studio)* KaTeX's fonts as woff2 alone, 0.8 MiB less in every installer ([#504](https://github.com/tachsin/photonoxide/pull/504))

### <!-- 4 -->Documentation

- 0.5.4 is released ([#408](https://github.com/tachsin/photonoxide/pull/408))
- *(fdtd)* Liu and Poon's mode converter, splitter-rotator and ring at 15 cells, and the crossing with the coupling tensor ([#436](https://github.com/tachsin/photonoxide/pull/436))
- *(roadmap)* 0.5.5 the job editor and exports, 0.6.3 eigenmode expansion and the mode solver's tools ([#433](https://github.com/tachsin/photonoxide/pull/433))
- *(python)* the MATLAB wrappers' reference, and Python examples against their papers (part of #291) ([#441](https://github.com/tachsin/photonoxide/pull/441))
- *(python)* import photonoxide as phox ([#444](https://github.com/tachsin/photonoxide/pull/444))
- Rust and Python first examples, install with uv, building from source with its profiles, and a justfile ([#447](https://github.com/tachsin/photonoxide/pull/447))
- *(methods)* the Python and MATLAB calls beside the Rust ones (part of #291) ([#448](https://github.com/tachsin/photonoxide/pull/448))
- *(fdtd)* Liu and Poon's ring like for like at 15 and 20 cells, and the splitter-rotator at 20 (part of #256) ([#452](https://github.com/tachsin/photonoxide/pull/452))
- *(python)* a hosted API reference, made by pdoc in CI from the package's docstrings and stubs ([#463](https://github.com/tachsin/photonoxide/pull/463))
- YAML first in the docs and the bindings, and the façade's device_job case in YAML (part of #430) ([#482](https://github.com/tachsin/photonoxide/pull/482))
- *(crosscode)* errors in percent and each code's time in the cross-code reports, and a table of them all (part of #411) ([#525](https://github.com/tachsin/photonoxide/pull/525))
- *(crosscode)* the computer named, photonoxide's own numbers in the tables, openEMS's time explained, and the README linked from the reports ([#527](https://github.com/tachsin/photonoxide/pull/527))
- *(crosscode)* times only where two codes solve the same problem, Elmer's from its own log ([#528](https://github.com/tachsin/photonoxide/pull/528))
- *(crosscode)* one chart of every case and code, error against time, light and dark ([#529](https://github.com/tachsin/photonoxide/pull/529))
- *(crosscode)* one name, one aim and one results table; the chart as each code's time and error on the same mesh ([#534](https://github.com/tachsin/photonoxide/pull/534))
- *(crosscode)* the comparison by pair, photonoxide against Elmer (accuracy and speed) and against openEMS (accuracy), and no chart ([#537](https://github.com/tachsin/photonoxide/pull/537))
- *(crosscode)* the Elmer pair's times taken again with nothing else running ([#541](https://github.com/tachsin/photonoxide/pull/541))
- 0.6.0 in the README, the roadmap and AGENTS.md, and the GPU's report written again ([#545](https://github.com/tachsin/photonoxide/pull/545))
- *(academy)* the leaky lesson checked against Tamir and Oliner's two papers (part of #228) ([#510](https://github.com/tachsin/photonoxide/pull/510))
- *(crosscode)* a README for the cross-code harness: the results, how to run it, what's in it ([#526](https://github.com/tachsin/photonoxide/pull/526))
- *(studio)* the hero GIF recorded again, the ring lit at resonance in 3D, 20.5 s ([#532](https://github.com/tachsin/photonoxide/pull/532))

## [0.5.4](https://github.com/tachsin/photonoxide/compare/v0.5.3...v0.5.4) - 2026-10-16

### <!-- 0 -->Added

- *(native)* the GPU's iterative solves on every case and problem, cuSPARSE's products chosen to repeat, and AmgX examined ([#356](https://github.com/tachsin/photonoxide/pull/356))
- *(studio)* the Academy's slab waveguide lesson, from total internal reflection to the b–V diagram ([#358](https://github.com/tachsin/photonoxide/pull/358))
- *(studio)* five pages on the rail where there are fourteen, and nothing lost ([#359](https://github.com/tachsin/photonoxide/pull/359))
- *(device)* photonoxide::device, with the waveguide, bend, directional coupler and ring ([#360](https://github.com/tachsin/photonoxide/pull/360))
- *(studio)* a component's page, its Overview and Design ([#362](https://github.com/tachsin/photonoxide/pull/362))
- *(geometry)* paths: straights, arcs, clothoids, partial Euler, Bézier, sine and parametric segments with a width along them ([#363](https://github.com/tachsin/photonoxide/pull/363))
- *(stack)* custom stacks, partial etches and sidewall angles through every solver (part of #227) ([#364](https://github.com/tachsin/photonoxide/pull/364))
- *(geometry)* regions between two curves, polar, parametric and implicit, and masks (part of #227) ([#365](https://github.com/tachsin/photonoxide/pull/365))
- *(geometry)* booleans, offsets and corner rounding of any shapes, exact and on polygons (part of #227) ([#366](https://github.com/tachsin/photonoxide/pull/366))
- *(geometry)* arrays, lattices and references, with defects and index expressions (part of #227) ([#367](https://github.com/tachsin/photonoxide/pull/367))
- *(generator)* component generators with ports by name: waveguides, bends, resonators, couplers, MMIs (part of #227) ([#368](https://github.com/tachsin/photonoxide/pull/368))
- *(generator)* gratings, photonic crystals and the edge coupler, with Wang et al. 2011's gratings drawn (part of #227) ([#369](https://github.com/tachsin/photonoxide/pull/369))
- *(fdfd)* the solvers read fill fractions: Farjadpour's tensor in 2D FDFD, its diagonal in 3D, averaged rasters (part of #227) ([#371](https://github.com/tachsin/photonoxide/pull/371))
- *(geometry)* 3D bodies and graded media, shared with FDTD's smoothing, in jobs; the L3 cavity in 3D FDTD (part of #227) ([#372](https://github.com/tachsin/photonoxide/pull/372))
- *(device)* the MMI, Y-branch, MZI and rib waveguide as devices, on custom stacks and partial etches ([#375](https://github.com/tachsin/photonoxide/pull/375))
- *(studio)* a component's Model and Simulate tabs, and job::from_device, which computes a device at a fidelity (part of #342) ([#381](https://github.com/tachsin/photonoxide/pull/381))
- *(studio)* the Job builder retired into the Custom device, which keeps a job's parameters and sweeps ([#384](https://github.com/tachsin/photonoxide/pull/384))
- *(native)* any BLAS and LAPACK's interface measured, AMD AOCL and Arm PL as providers, the fronts' dense kernels benchmarked against PARDISO ([#382](https://github.com/tachsin/photonoxide/pull/382))
- *(job)* a device's studies, sweeps of one or two parameters and the corners of a process, as jobs (part of #344) ([#386](https://github.com/tachsin/photonoxide/pull/386))
- *(studio)* a component's Study tab, its sweeps, maps and corners in place, and overlays in place of Compare ([#387](https://github.com/tachsin/photonoxide/pull/387))
- *(job)* a device's optimization as a job, each device's objectives and constraints, and the Optimize tab, run live by genoxide (part of #244) ([#390](https://github.com/tachsin/photonoxide/pull/390))
- *(mode)* a multilayer's reflectance derivatives, and Bennet's Bragg mirror found by DE and polished on them (part of #244) ([#392](https://github.com/tachsin/photonoxide/pull/392))
- *(examples)* Little's maximally flat ring filters and Jinguji's half-band lattice found by optimization on the circuit adjoint (part of #244) ([#394](https://github.com/tachsin/photonoxide/pull/394))
- *(examples)* an add-drop ring's Pareto front of drop against width, by NSGA-II and SMS-EMOA against its closed form (part of #244) ([#395](https://github.com/tachsin/photonoxide/pull/395))
- *(examples)* Clements meshes fitted to Haar-random unitaries from Pai's Haar initialization, and its statistics (part of #244) ([#396](https://github.com/tachsin/photonoxide/pull/396))
- *(job)* chips of devices as jobs, their studies and optimization through the devices' derivatives (part of #346) ([#399](https://github.com/tachsin/photonoxide/pull/399))
- *(compact)* a parametric model's exact derivatives, its file, its passivity over its range, and Ye et al.'s MZI fit reproduced (part of #345) ([#398](https://github.com/tachsin/photonoxide/pull/398))
- *(studio)* the chip built from devices: instances carrying a design and its fidelity, Open device and back, the chip's studies and optimization ([#400](https://github.com/tachsin/photonoxide/pull/400))
- *(device)* compact models fitted from a device's own runs over its parameters, and the compact fidelity they give (part of #345) ([#401](https://github.com/tachsin/photonoxide/pull/401))
- *(studio)* a device's compact model fitted from its Model tab, used as its compact fidelity, saved next to it and placed on the chip ([#345](https://github.com/tachsin/photonoxide/pull/345)) ([#403](https://github.com/tachsin/photonoxide/pull/403))
- *(facade)* devices in the façade and netlists naming them, for Python and MATLAB ([#402](https://github.com/tachsin/photonoxide/pull/402))

### <!-- 1 -->Fixed

- *(fdtd)* the late growth in a CPML is the grid's: a finer grid removes it, and jobs stop and say so ([#258](https://github.com/tachsin/photonoxide/pull/258))
- *(mode)* only guided modes from the façade, and the library tells them from the window's own ([#374](https://github.com/tachsin/photonoxide/pull/374))
- *(averaging)* a seam where two shapes of one material abut is no interface ([#376](https://github.com/tachsin/photonoxide/pull/376)) ([#383](https://github.com/tachsin/photonoxide/pull/383))
- *(farm)* a stopped farm leaves its points in flight on Windows too ([#407](https://github.com/tachsin/photonoxide/pull/407))

### <!-- 4 -->Documentation

- Wang et al.'s Bragg gratings are cited by their online year, 2010 ([#370](https://github.com/tachsin/photonoxide/pull/370))
- *(readme)* the optional backends' libraries as plain badges, each linking to its install guide ([#379](https://github.com/tachsin/photonoxide/pull/379))
- on Linux the .deb or .rpm first, and the AppImage where they don't fit; each release says which file to take ([#380](https://github.com/tachsin/photonoxide/pull/380))
- the roadmap and README brought up to date with what's in since 0.5.3 ([#389](https://github.com/tachsin/photonoxide/pull/389))
- *(methods)* a method study on Bennet's Bragg mirror, BO, DE, CMA-ES and L-BFGS-B over 31 seeds each (part of #244) ([#397](https://github.com/tachsin/photonoxide/pull/397))
- *(validation)* the GPU's report for 0.5.4, on the RTX 4060 ([#405](https://github.com/tachsin/photonoxide/pull/405))

## [0.5.3](https://github.com/tachsin/photonoxide/compare/v0.5.2...v0.5.3) - 2026-10-12

### <!-- 0 -->Added

- *(native)* MUMPS 5.9.0 and 5.9.1, and the validation cases run on MUMPS ([#322](https://github.com/tachsin/photonoxide/pull/322))
- *(studio)* the Academy's directional coupler lesson, from supermodes to the 3 dB coupler ([#329](https://github.com/tachsin/photonoxide/pull/329))
- *(fdfd)* QMR without the matrix, chosen by Product and in the benchmark, and when the matrix wouldn't fit ([#334](https://github.com/tachsin/photonoxide/pull/334))
- *(site)* the methods by what they compute, and an index of their algorithms ([#335](https://github.com/tachsin/photonoxide/pull/335))

### <!-- 1 -->Fixed

- *(job)* a modes job keeps only its guided modes, never the window's own ([#348](https://github.com/tachsin/photonoxide/pull/348))
- *(studio)* Nightly offers to revalidate when main has moved on, and says when the installed builder is too old ([#330](https://github.com/tachsin/photonoxide/pull/330))
- *(site)* the overview follows the roadmap, its highlights and hero line from their milestones ([#331](https://github.com/tachsin/photonoxide/pull/331))

### <!-- 4 -->Documentation

- a PyPI badge beside the crates.io one ([#325](https://github.com/tachsin/photonoxide/pull/325))

## [0.5.2](https://github.com/tachsin/photonoxide/compare/v0.5.1...v0.5.2) - 2026-10-10

### <!-- 0 -->Added

- *(facade)* a small, stable façade of plain types for the bindings, with conformance cases ([#288](https://github.com/tachsin/photonoxide/pull/288))
- *(python)* the photonoxide package for Python over the façade, MATLAB wrappers, wheels and PyPI publishing ([#290](https://github.com/tachsin/photonoxide/pull/290))
- *(mode)* Krylov–Schur restarts for shift-and-invert, and every guided mode above an n_eff threshold ([#298](https://github.com/tachsin/photonoxide/pull/298))
- *(fdfd)* recycling across 3D solves: earlier solutions and GCRO-DR, a sweep's, ports', adjoints' ([#300](https://github.com/tachsin/photonoxide/pull/300))
- *(studio)* the Academy's Mach–Zehnder lesson, from Mach and Zehnder to thin-film lithium niobate ([#301](https://github.com/tachsin/photonoxide/pull/301))
- *(farm)* a sweep's points and whole jobs farmed to worker processes, here or over TCP, gathered by index ([#297](https://github.com/tachsin/photonoxide/pull/297))
- *(studio)* the ring lesson goes on to the Q factor, critical coupling and fitting a measured spectrum ([#310](https://github.com/tachsin/photonoxide/pull/310))
- *(studio)* the Academy's whole curriculum laid out, each lesson's subsections marked coming soon ([#308](https://github.com/tachsin/photonoxide/pull/308))

### <!-- 1 -->Fixed

- *(fdfd)* block QMR's checks hold on every system: portable inputs, and no count compared where it runs on rounding ([#286](https://github.com/tachsin/photonoxide/pull/286))
- *(run)* a run is Sync, UnwindSafe and RefUnwindSafe again, its farm's points behind a mutex ([#318](https://github.com/tachsin/photonoxide/pull/318))
- *(studio)* Nightly installs on Windows: the installer after the old app exits, its failure reported, an earlier watchdog superseded ([#293](https://github.com/tachsin/photonoxide/pull/293))

### <!-- 4 -->Documentation

- Python bindings in this repository, in python/ only: the rule, the roadmap and the plan's decisions ([#287](https://github.com/tachsin/photonoxide/pull/287))
- a table of what works in Rust, Python and MATLAB, checked against the façade ([#292](https://github.com/tachsin/photonoxide/pull/292))
- Stewart's Krylov–Schur paper cited by its online year, December 2001 ([#299](https://github.com/tachsin/photonoxide/pull/299))
- 0.5.2 released, many solves at once; 0.6 next ([#316](https://github.com/tachsin/photonoxide/pull/316))

## [0.5.1](https://github.com/tachsin/photonoxide/compare/v0.5.0...v0.5.1) - 2026-10-10

### <!-- 0 -->Added

- *(native)* the install guides checked on clean machines, the page written from them, and two discovery fixes they found ([#255](https://github.com/tachsin/photonoxide/pull/255))
- *(backend)* auto chooses the direct solver from this machine's benchmark records ([#254](https://github.com/tachsin/photonoxide/pull/254))
- *(studio)* the Academy opens each lesson on a drawing of its device, in 2D and 3D ([#274](https://github.com/tachsin/photonoxide/pull/274))
- *(native)* MUMPS as a direct solver, its sequential build, releases 5.4 to 5.8 ([#260](https://github.com/tachsin/photonoxide/pull/260))
- *(native)* SuperLU as a direct solver, releases 5 to 7 ([#261](https://github.com/tachsin/photonoxide/pull/261))
- *(mode)* every mode in a region of n_eff by contour integrals (Sakurai–Sugiura, FEAST) ([#276](https://github.com/tachsin/photonoxide/pull/276))
- *(studio)* release channels, Stable and Nightly, Nightly built here from main ([#277](https://github.com/tachsin/photonoxide/pull/277))
- *(native)* Apple Accelerate's sparse solvers as a direct solver on macOS ([#263](https://github.com/tachsin/photonoxide/pull/263))
- *(native)* MUMPS's block low-rank factorization as the backend mumps-blr, refined ([#278](https://github.com/tachsin/photonoxide/pull/278))
- *(backend)* the multifrontal fronts' dense kernels as a trait, with OpenBLAS, oneMKL and Accelerate behind it ([#269](https://github.com/tachsin/photonoxide/pull/269))
- *(fdfd)* block QMR for all of a 3D S-matrix's ports at once, opt-in ([#284](https://github.com/tachsin/photonoxide/pull/284))

### <!-- 1 -->Fixed

- the same example outputs on Linux, Windows and macOS, exp, sin and cos in pure Rust where a result hangs on the last bit ([#282](https://github.com/tachsin/photonoxide/pull/282))

### <!-- 2 -->Performance

- *(fdtd)* smoothing passes over the shapes out of a cell's reach by their boxes, and CI runs the 3D examples on runners of their own ([#265](https://github.com/tachsin/photonoxide/pull/265))
- *(fdfd)* QMR on the curl-curl operator without its matrix, a product 1.6 to 2.6 times faster at a sixth of the memory ([#259](https://github.com/tachsin/photonoxide/pull/259))

### <!-- 4 -->Documentation

- *(plans)* Wang et al.'s review of integrated photonic quantum technologies is from October 2019 ([#262](https://github.com/tachsin/photonoxide/pull/262))
- the README cut to what photonoxide does, without the padding ([#268](https://github.com/tachsin/photonoxide/pull/268))
- *(plans)* Python and MATLAB bindings, a plan and the decisions it needs ([#272](https://github.com/tachsin/photonoxide/pull/272))
- the Academy in the README's studio GIFs, in place of the themes ([#270](https://github.com/tachsin/photonoxide/pull/270))
- papers cited by the year they were published online ([#266](https://github.com/tachsin/photonoxide/pull/266))
- plans, roadmap and notes written in my own voice, not about "the owner" ([#273](https://github.com/tachsin/photonoxide/pull/273))
- *(plans)* Ryser's permanent read in Lundow and Markström 2022, his 1963 book being out of print ([#279](https://github.com/tachsin/photonoxide/pull/279))
- *(roadmap)* 0.5.1 releases the channels, backends and mode search now; many solves at once moves to 0.5.2 ([#283](https://github.com/tachsin/photonoxide/pull/283))
- 0.5.1 released, its GPU report measured on an idle machine, 0.5.2 next ([#285](https://github.com/tachsin/photonoxide/pull/285))

## [0.5.0](https://github.com/tachsin/photonoxide/compare/v0.4.3...v0.5.0) - 2026-10-09

### <!-- 0 -->Added

- *(backend)* solver backends: DirectSolver, Analysis and Factorization traits, a registry, and a choice in the solvers and in job files ([#193](https://github.com/tachsin/photonoxide/pull/193))
- *(bench)* a catalogue of problem families at many sizes, each with its task, its memory and its accuracy check ([#195](https://github.com/tachsin/photonoxide/pull/195))
- *(fdtd)* the Yee scheme in 2D and 3D with the convolutional PML ([#160](https://github.com/tachsin/photonoxide/pull/160)) ([#201](https://github.com/tachsin/photonoxide/pull/201))
- *(native)* photonoxide-native, finding and loading external libraries at run time, with smoke tests ([#202](https://github.com/tachsin/photonoxide/pull/202))
- *(fdtd)* sources: dipoles, total-field/scattered-field, one-way mode sources and Gaussian beams ([#162](https://github.com/tachsin/photonoxide/pull/162)) ([#203](https://github.com/tachsin/photonoxide/pull/203))
- *(fdtd)* Bloch-periodic boundaries and dispersive media by auxiliary differential equations ([#164](https://github.com/tachsin/photonoxide/pull/164)) ([#204](https://github.com/tachsin/photonoxide/pull/204))
- *(bench)* the benchmark runner over problems, backends and threads, with a results database ([#207](https://github.com/tachsin/photonoxide/pull/207))
- *(fdtd)* subpixel smoothing, isotropic and anisotropic ([#161](https://github.com/tachsin/photonoxide/pull/161)) ([#206](https://github.com/tachsin/photonoxide/pull/206))
- *(native)* oneMKL's PARDISO as a direct solver ([#211](https://github.com/tachsin/photonoxide/pull/211))
- *(native)* photonoxide's QMR on the GPU with cuSPARSE, an iterative backend ([#214](https://github.com/tachsin/photonoxide/pull/214))
- *(native)* QMR with ILU(0) on the GPU, photonoxide's factors and cuSPARSE's triangular solves ([#216](https://github.com/tachsin/photonoxide/pull/216))
- *(fdtd)* refuse a smoothed ε⁻¹ at the nodes that isn't positive definite ([#209](https://github.com/tachsin/photonoxide/pull/209)) ([#213](https://github.com/tachsin/photonoxide/pull/213))
- *(fdtd)* monitors: DFT fields, flux, mode overlaps and resonances by harmonic inversion ([#215](https://github.com/tachsin/photonoxide/pull/215))
- *(bench)* factor entries in the measurements and the runner's records ([#225](https://github.com/tachsin/photonoxide/pull/225))
- *(native)* GMRES with photonoxide's multigrid on the GPU ([#229](https://github.com/tachsin/photonoxide/pull/229))
- *(studio)* the Academy: lessons with live charts from the library, the ring resonator and Bragg gratings ([#233](https://github.com/tachsin/photonoxide/pull/233))
- *(fdtd)* Coupling::Triplets, Werner, Bauer & Cary's smoothing stable at any contrast ([#234](https://github.com/tachsin/photonoxide/pull/234))
- *(geometry)* the kernel: regions, primitives, transforms, polygons within a tolerance, fills and a spatial index ([#235](https://github.com/tachsin/photonoxide/pull/235))
- *(expr)* an expression language with units and parameters, in job files and sweeps ([#237](https://github.com/tachsin/photonoxide/pull/237))
- *(studio)* FDTD jobs, live field propagation and monitors ([#239](https://github.com/tachsin/photonoxide/pull/239))
- *(fdtd)* [**breaking**] Werner, Bauer and Cary's triplets are the default smoothing ([#240](https://github.com/tachsin/photonoxide/pull/240))
- *(fdtd)* adjoint gradients in 3D from FDTD runs, the mode's imaginary part included ([#246](https://github.com/tachsin/photonoxide/pull/246))
- *(bench)* the catalogue's remaining problems: stretched PMLs on the device boxes, Diel and the strip with ports at other sizes, Hadley's corners ([#242](https://github.com/tachsin/photonoxide/pull/242))
- *(fdtd)* FDTD on the GPU through wgpu compute, deterministic, judged against the blocked CPU kernel ([#252](https://github.com/tachsin/photonoxide/pull/252))
- *(fdtd)* Liu and Poon's six PDK devices in 3D FDTD against their published Lumerical FDTD and Tidy3D results; Coupling::Diagonal, a faster smoothing that keeps the blocked kernel; PortMode3d::moved_to public ([#253](https://github.com/tachsin/photonoxide/pull/253))
- *(native)* NVIDIA cuDSS, a sparse direct solver on the GPU ([#205](https://github.com/tachsin/photonoxide/pull/205))
- *(native)* cuDSS's complex symmetric L D Lᵀ ([#222](https://github.com/tachsin/photonoxide/pull/222))
- *(studio)* a Libraries page: what is found, licences, and guided installs the user confirms ([#221](https://github.com/tachsin/photonoxide/pull/221))
- *(studio)* a Benchmarks page: runs on the user's machine, charts, and which library wins where ([#226](https://github.com/tachsin/photonoxide/pull/226))

### <!-- 1 -->Fixed

- 3D direct solves were wrong on AMD Zen 3 under Windows, faer's threaded product kernel now the fixed 0.1.22 ([#192](https://github.com/tachsin/photonoxide/pull/192))
- [**breaking**] the ring's closed forms, Marcuse's loss and Marcatili's normalized constant return errors, not NaN, infinities or panics ([#191](https://github.com/tachsin/photonoxide/pull/191))

### <!-- 2 -->Performance

- *(fdtd)* the CPU kernel in f32 and f64, row by row, the same bits as the plain loops ([#218](https://github.com/tachsin/photonoxide/pull/218))
- *(fdtd)* spatial and wavefront diamond blocking, about 4 times the memory's roof beyond the caches ([#248](https://github.com/tachsin/photonoxide/pull/248))

### <!-- 3 -->Changed

- *(bench)* the catalogue's Family, Task and Entry non-exhaustive and Family::ALL a slice, so new families aren't breaking changes ([#197](https://github.com/tachsin/photonoxide/pull/197))

### <!-- 4 -->Documentation

- the plan for optional external libraries loaded at run time, and AGENTS.md's rule for them ([#196](https://github.com/tachsin/photonoxide/pull/196))
- other tools described by what they do, without comparisons that run them down; no oxiphoton ([#198](https://github.com/tachsin/photonoxide/pull/198))
- no more alpha: released milestone by milestone, and the site follows the latest release by itself ([#199](https://github.com/tachsin/photonoxide/pull/199))
- the README says what 0.4.2 and 0.4.3 released, and that 0.5 is next ([#230](https://github.com/tachsin/photonoxide/pull/230))
- no promises to fabricate: foundry and process names out of the plan, the site and the banner ([#231](https://github.com/tachsin/photonoxide/pull/231))
- *(roadmap)* 0.6.1, nonlinear integrated optics, and the materials' transparency windows ([#232](https://github.com/tachsin/photonoxide/pull/232))
- *(roadmap)* Herr et al.'s solitons paper is from December 2013 ([#236](https://github.com/tachsin/photonoxide/pull/236))
- *(plans)* the owner's decisions on the GPU: determinism, precision and where its tests run ([#241](https://github.com/tachsin/photonoxide/pull/241))
- *(plans)* photonic quantum computing: a survey and a plan for photonoxide ([#243](https://github.com/tachsin/photonoxide/pull/243))
- *(plans)* optimization in photonic design: a survey and a plan with genoxide ([#245](https://github.com/tachsin/photonoxide/pull/245))
- *(roadmap)* 0.6.2, quantum light and linear-optical statistics, and the owner's decisions on both plans ([#249](https://github.com/tachsin/photonoxide/pull/249))
- 0.5 released, FDTD and the backends in the README, 0.5.1 next ([#257](https://github.com/tachsin/photonoxide/pull/257))
- *(academy)* the Bragg lesson cites Macleod's fifth edition ([#238](https://github.com/tachsin/photonoxide/pull/238))

## [0.4.3](https://github.com/tachsin/photonoxide/compare/v0.4.2...v0.4.3) - 2026-10-05

### <!-- 0 -->Added

- the direct solves by a multifrontal LU and L D Lᵀ with static pivoting, at PARDISO's fill, 2 to 9 times faster than faer's LU ([#157](https://github.com/tachsin/photonoxide/pull/157))

## [0.4.2](https://github.com/tachsin/photonoxide/compare/v0.4.1...v0.4.2) - 2026-10-05

### <!-- 0 -->Added

- *(bench)* a benchmark harness: fixed problems timed at a stated accuracy, and `photonoxide bench` ([#135](https://github.com/tachsin/photonoxide/pull/135))
- *(fdfd)* GMRES preconditioned by a multigrid cycle for high-contrast 3D problems ([#144](https://github.com/tachsin/photonoxide/pull/144))
- *(job)* job files in JSON and YAML as well as TOML, the same job in each ([#145](https://github.com/tachsin/photonoxide/pull/145))
- *(fdfd)* QMR for complex symmetric matrices on the curl-curl operator's symmetric similarity, twice as fast ([#149](https://github.com/tachsin/photonoxide/pull/149))
- *(bench)* the bandwidth each iterative solve reaches, its bytes counted by the kernels, against the triad ([#152](https://github.com/tachsin/photonoxide/pull/152))
- *(bench)* the direct solvers' systems exported as Matrix Market files, and photonoxide's factorization timed on them ([#153](https://github.com/tachsin/photonoxide/pull/153))

### <!-- 1 -->Fixed

- *(fdfd)* a 3D port's guided mode whose plane crosses PMLs goes forward, not backward ([#136](https://github.com/tachsin/photonoxide/pull/136))

### <!-- 2 -->Performance

- *(job)* a sweep's points solved side by side on rayon's threads, recorded in order ([#146](https://github.com/tachsin/photonoxide/pull/146))
- *(fdfd)* the 3D direct solver orders its LU by nested dissection, twice as fast as COLAMD at 40³ cells ([#147](https://github.com/tachsin/photonoxide/pull/147))
- *(fdfd)* QMR's vector work fused into two passes on rayon's threads, deterministic sums, nothing allocated an iteration ([#148](https://github.com/tachsin/photonoxide/pull/148))
- the examples that sweep by hand solve their points side by side, through parallel::map_in_order ([#151](https://github.com/tachsin/photonoxide/pull/151))

### <!-- 4 -->Documentation

- *(fdfd)* parallel ILU(0) measured on our matrices, both halves, and not used ([#150](https://github.com/tachsin/photonoxide/pull/150))
- photonoxide's direct solvers against PARDISO and MUMPS, where the difference comes from, and what would close it in pure Rust ([#155](https://github.com/tachsin/photonoxide/pull/155))

## [0.4.1](https://github.com/tachsin/photonoxide/compare/v0.4.0...v0.4.1) - 2026-10-04

### <!-- 0 -->Added

- light travels along x in every kind of job ([#102](https://github.com/tachsin/photonoxide/pull/102))
- *(studio)* the settings preview the theme in use and keep the other themes behind "More themes" ([#103](https://github.com/tachsin/photonoxide/pull/103))
- *(studio)* the structure's outline on 2D fields, how a run was solved, and the field from the guide's start ([#104](https://github.com/tachsin/photonoxide/pull/104))
- *(studio)* every length in µm or nm, app-wide, switched by clicking its unit ([#107](https://github.com/tachsin/photonoxide/pull/107))
- *(studio)* a menu that folds without anything in it moving, hints beside folded items, and bars that keep still ([#108](https://github.com/tachsin/photonoxide/pull/108))
- *(material)* crystal tags from the point group, what is coming and from which paper, and the Materials page's stale error ([#123](https://github.com/tachsin/photonoxide/pull/123))
- *(material)* five gaps filled from their papers: MgO:LiNbO3's r13, r33 and r22, LiNbO3's d22, AlGaAs's r41 and AlGaN's d31 and d33 ([#124](https://github.com/tachsin/photonoxide/pull/124))

### <!-- 1 -->Fixed

- *(site)* the overview's version pill shows the release number only, and the title fits a 320 px phone ([#96](https://github.com/tachsin/photonoxide/pull/96))
- *(site)* the hero's name on one line on an iPhone, sized for its monospace width ([#97](https://github.com/tachsin/photonoxide/pull/97))
- *(site)* the hero's animation pauses while the page scrolls, so the sticky bar doesn't shiver on an iPhone ([#98](https://github.com/tachsin/photonoxide/pull/98))
- *(studio)* the viewer follows a running sweep, and an FDFD sweep's points each have their field ([#100](https://github.com/tachsin/photonoxide/pull/100))
- *(job)* the check refuses a wavelength a material has no data at, as the run does ([#101](https://github.com/tachsin/photonoxide/pull/101))
- *(job)* the check refuses badly placed fdfd ports, PMLs that leave no room and a grid too fine, as the run does ([#105](https://github.com/tachsin/photonoxide/pull/105))
- *(job)* an fdfd run's pictures leave out the PMLs, so the light starts and ends where the device is drawn ([#106](https://github.com/tachsin/photonoxide/pull/106))
- *(studio)* the builder's four-column rows drop to two on a narrow form, so a 5-digit nm value isn't clipped ([#109](https://github.com/tachsin/photonoxide/pull/109))
- clear errors for degenerate inputs that hung, filled the memory or gave NaNs ([#110](https://github.com/tachsin/photonoxide/pull/110))
- *(studio)* a 960-wide window fits every page, and the console and the build are quiet ([#111](https://github.com/tachsin/photonoxide/pull/111))
- the check refuses jobs that ran on something else, vector_fit refuses repeated samples, and the viewer fits 960 px ([#121](https://github.com/tachsin/photonoxide/pull/121))
- *(mode)* a bent slab is solved in milliseconds whatever its radius ([#126](https://github.com/tachsin/photonoxide/pull/126))
- a long mode solve heeds the stop and the time limit, and a modes job asks for at most 50 modes ([#125](https://github.com/tachsin/photonoxide/pull/125))
- *(eigen)* six or more modes of a cross-section converge, each restart taking a larger Krylov space ([#129](https://github.com/tachsin/photonoxide/pull/129))

### <!-- 4 -->Documentation

- 0.4.0 is released, and 0.4.1's preconditioner is next ([#93](https://github.com/tachsin/photonoxide/pull/93))
- a performance plan (GPU, distributed, kernels) and the roadmap it changes ([#127](https://github.com/tachsin/photonoxide/pull/127))
- 0.4.1 ships as polish, and the preconditioner moves to 0.4.2 ([#130](https://github.com/tachsin/photonoxide/pull/130))

## [0.4.0](https://github.com/tachsin/photonoxide/compare/v0.3.3...v0.4.0) - 2026-10-03

### Breaking

- `ParametricModel::fit` takes an `Interpolation` in place of the polynomial degree: `Interpolation::Polynomial { degree }` for the previous fit, `Interpolation::PiecewiseLinear` for Triverio's ([#86](https://github.com/tachsin/photonoxide/pull/86))
- 2D FDFD ports: with H along z, S's reflections are the tangential E's, as the 3D ports' and mode expansions', and so minus those before 0.4.0; a mode's backward amplitude follows ([#90](https://github.com/tachsin/photonoxide/pull/90))
- `Boundaries3d` has a new public field, `real_stretch`: struct literals need it, or `..Boundaries3d::pml(cells)` ([#84](https://github.com/tachsin/photonoxide/pull/84))

### <!-- 0 -->Added

- components and netlists, the foundation of circuits ([#71](https://github.com/tachsin/photonoxide/pull/71))
- the circuit solve: one sparse system per netlist, checked against Filipsson's sub-network growth ([#74](https://github.com/tachsin/photonoxide/pull/74))
- read and write Touchstone files, Version 1 and 2.0 ([#72](https://github.com/tachsin/photonoxide/pull/72))
- the circuit adjoint: every parameter's gradient from one transposed solve ([#75](https://github.com/tachsin/photonoxide/pull/75))
- optimization at circuit level through genoxide: a splitter, a ring at critical coupling and a fit ([#76](https://github.com/tachsin/photonoxide/pull/76))
- compact models by vector fitting, over parameters, and the measured fidelity ([#78](https://github.com/tachsin/photonoxide/pull/78))
- 3D FDFD ports: the grid's own full-vector port modes, one-way mode sources and a reciprocal S-matrix ([#77](https://github.com/tachsin/photonoxide/pull/77))
- the first components: waveguide, bend, couplers, MMI, Y-branch, rings and MZI ([#79](https://github.com/tachsin/photonoxide/pull/79))
- *(studio)* a component library and a chip view ([#80](https://github.com/tachsin/photonoxide/pull/80))
- validate against measured Mach-Zehnder interferometers (Dwivedi 2015) ([#85](https://github.com/tachsin/photonoxide/pull/85))
- *(material)* AlN's index (Rigler 2015), AlGaN films (Rigler 2013), and InGaP beyond Tanaka's range (Ferrini 2002) ([#87](https://github.com/tachsin/photonoxide/pull/87))
- [**breaking**] compact models checked against their papers: Triverio's piecewise-linear model with an exact uniform stability test ([#86](https://github.com/tachsin/photonoxide/pull/86))
- [**breaking**] QMR preconditioned by ILU(0) on Shin and Fan's operator, with PMLs stretched as much as they absorb ([#84](https://github.com/tachsin/photonoxide/pull/84))

### <!-- 1 -->Fixed

- a 3D direct solve reaches round-off on any machine, finishing by QMR on an inaccurate factorization ([#82](https://github.com/tachsin/photonoxide/pull/82))
- 0.4 follow-ups: MMI port polarization, provenance -0.000, parallel spectra, roadmap ([#83](https://github.com/tachsin/photonoxide/pull/83))
- [**breaking**] 2D reflections with H along z by the tangential E's convention, as the 3D ports' ([#90](https://github.com/tachsin/photonoxide/pull/90))

### <!-- 4 -->Documentation

- bring the README up to date with 0.3.3 and the 0.4 work on main ([#88](https://github.com/tachsin/photonoxide/pull/88))
- bring the site, getting started, the studio's README and AGENTS.md up to date ([#89](https://github.com/tachsin/photonoxide/pull/89))
- animate the studio in the README, recorded by a script ([#91](https://github.com/tachsin/photonoxide/pull/91))
- describe the crate as 0.4.0 has it, with FDTD, inverse design, layout and PDKs as planned ([#92](https://github.com/tachsin/photonoxide/pull/92))

## [0.3.3](https://github.com/tachsin/photonoxide/compare/v0.3.2...v0.3.3) - 2026-10-03

### <!-- 0 -->Added

- the selected mode travels along its guide in the 3D viewer, and job previews show a modes job whole ([#61](https://github.com/tachsin/photonoxide/pull/61))
- *(validation)* the cases' math as LaTeX, rendered by KaTeX in the studio and on the site ([#62](https://github.com/tachsin/photonoxide/pull/62))
- flip through a sweep's points in the viewer, each with its structure and its modes ([#67](https://github.com/tachsin/photonoxide/pull/67))
- a materials catalogue with provenance, and a Materials page in the studio ([#70](https://github.com/tachsin/photonoxide/pull/70))

### <!-- 1 -->Fixed

- *(studio)* a release in the making is announced as on its way, not as an error ([#58](https://github.com/tachsin/photonoxide/pull/58))
- the check refuses windows that run backwards, a step that isn't positive and sweeps a run can't take; a width sweep's point shows its own cross-section ([#68](https://github.com/tachsin/photonoxide/pull/68))
- new run events go after the old ones, so their discriminants keep their values ([#69](https://github.com/tachsin/photonoxide/pull/69))

### <!-- 4 -->Documentation

- method write-ups' math as GitHub renders it ([#63](https://github.com/tachsin/photonoxide/pull/63))

## [0.3.2](https://github.com/tachsin/photonoxide/compare/v0.3.1...v0.3.2) - 2026-10-02

### <!-- 0 -->Added

- *(studio)* rings, 3D previews of every job, and a steady 3D view ([#54](https://github.com/tachsin/photonoxide/pull/54))
- *(studio)* look for a new release every hour while the window is open ([#56](https://github.com/tachsin/photonoxide/pull/56))

## [0.3.1](https://github.com/tachsin/photonoxide/compare/v0.3.0...v0.3.1) - 2026-10-02

### <!-- 0 -->Added

- *(studio)* the studio as a workspace, with examples inside and updates by one click ([#52](https://github.com/tachsin/photonoxide/pull/52))

## [0.3.0](https://github.com/tachsin/photonoxide/compare/v0.2.0...v0.3.0) - 2026-10-02

### <!-- 0 -->Added

- [**breaking**] make the studio a Tauri app with a 3D view, and the photonoxide program ([#36](https://github.com/tachsin/photonoxide/pull/36))
- open the studio's start page with a bare photonoxide, and release binaries ([#38](https://github.com/tachsin/photonoxide/pull/38))
- add a multilayer stack's reflection and transmission of a plane wave ([#40](https://github.com/tachsin/photonoxide/pull/40))
- add 2D FDFD with stretched-coordinate PMLs and its exact power flux ([#41](https://github.com/tachsin/photonoxide/pull/41))
- add 2D FDFD ports: the grid's own modes, one-way sources and a reciprocal S-matrix ([#42](https://github.com/tachsin/photonoxide/pull/42))
- reuse an FDFD matrix's symbolic analysis across a sweep ([#43](https://github.com/tachsin/photonoxide/pull/43))
- add an fdfd job: a device on one layer by 2D FDFD with ports, live in the studio ([#44](https://github.com/tachsin/photonoxide/pull/44))
- add adjoint gradients for 2D FDFD, checked against finite differences ([#45](https://github.com/tachsin/photonoxide/pull/45))
- add Hadley's high-accuracy interface and corner equations as a full-vector mode solver ([#47](https://github.com/tachsin/photonoxide/pull/47))
- add 3D FDFD on the Yee grid with stretched-coordinate PMLs ([#46](https://github.com/tachsin/photonoxide/pull/46))
- add a QMR iterative solver for 3D FDFD, on the curl-curl operator or Shin and Fan's ([#48](https://github.com/tachsin/photonoxide/pull/48))

### <!-- 1 -->Fixed

- *(fdfd)* put Shin and Fan's ε⁻¹ at the nodes, inside the gradient ([#50](https://github.com/tachsin/photonoxide/pull/50))

### <!-- 4 -->Documentation

- reshape the roadmap around components, circuits and active photonics ([#49](https://github.com/tachsin/photonoxide/pull/49))
- mark 0.2 and 0.3 done in the roadmap ([#51](https://github.com/tachsin/photonoxide/pull/51))

## [0.2.0](https://github.com/tachsin/photonoxide/compare/v0.1.1...v0.2.0) - 2026-10-02

### <!-- 0 -->Added

- add the exact TE and TM modes of three-layer slabs ([#14](https://github.com/tachsin/photonoxide/pull/14))
- add the full-vector finite-difference mode solver, with shift-and-invert Arnoldi ([#16](https://github.com/tachsin/photonoxide/pull/16))
- add mirror walls to the vector mode solver, and validate its corners against Hadley ([#20](https://github.com/tachsin/photonoxide/pull/20))
- add group index, dispersion, loss and mode tracking ([#21](https://github.com/tachsin/photonoxide/pull/21))
- add exact multilayer slab modes and leaky waves by transfer matrices ([#22](https://github.com/tachsin/photonoxide/pull/22))
- add a PML to the vector mode solver for leaky modes ([#23](https://github.com/tachsin/photonoxide/pull/23))
- add the effective index method, with its error against the vector solver ([#24](https://github.com/tachsin/photonoxide/pull/24))
- add bends: an exact bent slab, and bent cross-sections in the vector solver ([#26](https://github.com/tachsin/photonoxide/pull/26))
- add a vector mode's full fields, power and coupling into another mode ([#28](https://github.com/tachsin/photonoxide/pull/28))
- add Marcatili's approximation, validated against the vector solver in its regime ([#29](https://github.com/tachsin/photonoxide/pull/29))
- add planar profiles by 1D finite differences, with a PML ([#30](https://github.com/tachsin/photonoxide/pull/30))
- add the studio's mode viewer, with sweeps over wavelength and width ([#31](https://github.com/tachsin/photonoxide/pull/31))

### <!-- 4 -->Documentation

- add examples, each reproducing a published result ([#18](https://github.com/tachsin/photonoxide/pull/18))
- add the banner, logo and README badges ([#19](https://github.com/tachsin/photonoxide/pull/19))
- add the project site, method write-ups and example outputs ([#25](https://github.com/tachsin/photonoxide/pull/25))
- describe 0.2 as released ([#35](https://github.com/tachsin/photonoxide/pull/35))

## [0.1.1](https://github.com/tachsin/photonoxide/compare/v0.1.0...v0.1.1) - 2026-10-01

### <!-- 0 -->Added

- check the material data against Li, Malitson and Luke, and validate silica against Malitson's Table I ([#11](https://github.com/tachsin/photonoxide/pull/11))

### <!-- 4 -->Documentation

- cite the book's page and words for the 220 nm on 2 um SOI stack ([#13](https://github.com/tachsin/photonoxide/pull/13))

## [0.1.0](https://github.com/tachsin/photonoxide/releases/tag/v0.1.0) - 2026-10-01

0.1 Foundations (ROADMAP.md).

### <!-- 0 -->Added

- add the error type, and CI on Linux, macOS and Windows ([#1](https://github.com/tachsin/photonoxide/pull/1))
- add typed lengths, wavelengths and frequencies, and the e^(-iwt) convention ([#2](https://github.com/tachsin/photonoxide/pull/2))
- add materials with their provenance: Si (Li 1980), SiO2 (Malitson 1965), Si3N4 (Luke 2015) ([#3](https://github.com/tachsin/photonoxide/pull/3))
- add planar shapes, layer stacks with SOI and nitride presets, and structures ([#4](https://github.com/tachsin/photonoxide/pull/4))
- add job files, run directories, event records with exact replay, and stops ([#5](https://github.com/tachsin/photonoxide/pull/5))
- add the validation harness, its report and the photonoxide validate command ([#6](https://github.com/tachsin/photonoxide/pull/6))
- add the studio window, structure jobs and permittivity rasters ([#7](https://github.com/tachsin/photonoxide/pull/7))
- read refractiveindex.info files: its nine formulas, tabulated n, k and nk, with their provenance ([#8](https://github.com/tachsin/photonoxide/pull/8))

### <!-- 3 -->Changed

- raise the minimum Rust to 1.95 for eframe and egui 0.36 ([#9](https://github.com/tachsin/photonoxide/pull/9))
