# Sharp flux thresholds for cutoff Killing energy at extremal horizons

**Dylan Taylor** · Independent researcher · [ORCID 0009-0002-2407-2482](https://orcid.org/0009-0002-2407-2482)

[Read the preprint](Sharp-flux-thresholds-v1.pdf) · [LaTeX source](source/main.tex) · [Release v1](https://github.com/DTaylor2027/sharp-flux-thresholds/releases/tag/v1)

## What can radial measurements determine?

Two stationary stresses on the same extremal Kerr–Newman exterior can have identical contractions along both radial null directions and identical pressure-corrected energy at every cutoff. For one stress the energy integral converges absolutely. For the other, the energy oscillates between two distinct positive limiting values. Theorem 5C gives the construction.

Section G.6 relates the outgoing flux to the integrated Carter expression and bounds the change to the slice-normal frame. The estimates distinguish conditions that force convergence for an entire class of stresses from information about a single stress.

## Reading and citing v1

Taylor, Dylan. *Sharp flux thresholds for cutoff Killing energy at extremal horizons*. Preprint, version 1. Manuscript dated 31 December 2026.

Cite the versioned GitHub release tagged `v1`. The attached PDF and the tracked PDF in this tag have identical filenames. Cite the companion data separately using the Harvard Dataverse citation for *Replication data for “Sharp flux thresholds for cutoff Killing energy at extremal horizons”*. The article describes related manuscripts and AI assistance on page 32.

## Verification materials

The companion inventory contains 369 named results in the earlier Lean project and 130 in its extension. The extension treats the flux comparison under explicit coordinate assumptions and the cancellation and asymptotic steps of Theorem 5C. Establishing the global exterior family still relies on the written proof. The full inventory includes background results beyond this paper.

## License

Dylan Taylor licenses the article, original figure, LaTeX source and documentation under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The build script is distributed under the [MIT License](LICENSE). Third-party materials retain their own terms. See [LICENSE](LICENSE) for the scope of each license.

## Rebuild the PDF

Use Bash and a TeX distribution with pdfLaTeX, Latin Modern, TikZ, AMS packages, mathtools, microtype, hyperref, geometry, fancyhdr and booktabs. The release build used TeX Live 2026. The figure, proofs and bibliography are in `source/main.tex`.

```sh
shasum -a 256 -c SHA256SUMS
bash build.sh
```

The script runs three passes with shell escape disabled, checks that references have settled and puts the rebuilt PDF in `build/`. The distributed PDF stays untouched. Font and package versions can affect the output bytes. The checksums apply to the distributed files with LF line endings.
