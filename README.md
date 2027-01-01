# Sharp flux thresholds for cutoff Killing energy at extremal horizons

**Dylan Taylor** · Independent researcher · [ORCID 0009-0002-2407-2482](https://orcid.org/0009-0002-2407-2482)

[Read the preprint](Sharp-flux-thresholds-v2.pdf) · [LaTeX source](source/main.tex) · [Release v2](https://github.com/DTaylor2027/sharp-flux-thresholds/releases/tag/v2)

## What can radial measurements determine?

Two stationary stresses on the same extremal Kerr–Newman exterior can have identical contractions along both radial null directions and identical pressure-corrected energy at every cutoff. For one stress the energy integral converges absolutely. For the other, the energy oscillates between two distinct positive limiting values. Theorem 5C gives the construction.

**Horizon regularity.** Both stresses are smooth on the open exterior. Every member of this family, including the absolutely convergent example, fails the regular ingoing integrability condition of Proposition 6.

Section G.6 relates the outgoing flux to the integrated Carter expression and bounds the change to the slice-normal frame. The estimates distinguish conditions that force convergence for an entire class of stresses from information about a single stress.

## Reading and citing v2

Taylor, Dylan. *Sharp flux thresholds for cutoff Killing energy at extremal horizons*. Preprint, version 2, 1 January 2027. [Versioned release](https://github.com/DTaylor2027/sharp-flux-thresholds/releases/tag/v2) · [Citation metadata](CITATION.cff) · [Checksums](SHA256SUMS)

The new notation guide on page 4 distinguishes the two frames. Sections G.6, 2 and 4.8 give additional derivations. Pages 30–32 state and prove the horizon qualification for Theorem 5C. Pages 35–36 describe the verification, its limits and the use of AI. The results and their hypotheses are unchanged.

The [original v1 release](https://github.com/DTaylor2027/sharp-flux-thresholds/releases/tag/v1) and its [source tree](https://github.com/DTaylor2027/sharp-flux-thresholds/tree/959d27871fe60ed01aa7adb1dec8c5d7d32bec6d) remain available. The build script in this version produces v2.

## Lean verification supplement

[Repository](https://github.com/DTaylor2027/sharp-flux-thresholds-lean) · [Supplement v1](https://github.com/DTaylor2027/sharp-flux-thresholds-lean/releases/tag/v1) · [Pinned sources](https://github.com/DTaylor2027/sharp-flux-thresholds-lean/tree/f2475df124595e8e472093c357ce126bf6e895ac) · [Artifact checksums](https://github.com/DTaylor2027/sharp-flux-thresholds-lean/releases/download/v1/ARTIFACTS.sha256)

The supplement is versioned separately from the paper. Its commit is `f2475df124595e8e472093c357ce126bf6e895ac`. The same partial formalization applies to both preprint versions. No DOI has been assigned to the supplement.

A fresh run with Lean 4.37.1, Mathlib v4.37.1 and nanoda 0.4.31 reproduced the inventory of 499 named results across 71 replayed modules and both nanoda reports. The count includes auxiliary results. The coordinate hypotheses for the integrated currents in G.6 and the coefficient and balance assumptions for Theorem 5C are explicit in the [formal statements](https://github.com/DTaylor2027/sharp-flux-thresholds-lean/blob/f2475df124595e8e472093c357ce126bf6e895ac/receipts/statements.txt). The global realization of the family and its horizon behavior rely on the written proof.

## License

Dylan Taylor licenses the article, original figure, LaTeX source and documentation under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The build script is distributed under the [MIT License](LICENSE). Third-party materials retain their own terms. See [LICENSE](LICENSE) for the scope of each license.

## Rebuild the PDF

Use Bash and a TeX distribution with pdfLaTeX, Latin Modern, TikZ, AMS packages, mathtools, microtype, hyperref, geometry, fancyhdr and booktabs. The release build used TeX Live 2026. The figure, proofs and bibliography are in `source/main.tex`.

```sh
shasum -a 256 -c SHA256SUMS
bash build.sh
```

The script runs three passes with shell escape disabled, checks that references have settled and puts the rebuilt PDF in `build/`. The distributed PDF stays untouched. Font and package versions can affect the output bytes. The checksums apply to the distributed files with LF line endings.
