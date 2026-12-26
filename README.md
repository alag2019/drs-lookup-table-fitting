# Fitting diffuse reflectance with a lookup table

Find blood content, oxygenation, melanin and scattering of tissue from a measured reflectance spectrum.

![Output of the example](example.png)

## Background

Diffuse reflectance spectroscopy sends white light into tissue and collects it a small distance away. A table of reflectance against absorption and reduced scattering is made once (here with diffusion theory; you can insert your own Monte Carlo or phantom table). A smooth polynomial through the table makes the forward model very fast, and a damped least-squares fit then finds the tissue composition that explains the spectrum.

## Requirements

Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

## Files

| File | Content |
|---|---|
| `build_lut.m` | Reflectance table on a grid of absorption and reduced scattering (1/mm). |
| `dipole_reflectance.m` | Diffuse reflectance (1/mm^2) at distance rho from a pencil beam. |
| `fit_lut.m` | Smooth polynomial through a table: log10(R) in sqrt(mua) and log10(musp). |
| `fit_spectrum.m` | Blood, oxygenation, melanin and scattering from a reflectance spectrum. |
| `lut_terms.m` | Polynomial terms at the points (mua,musp), one row per point. |
| `tissue_optics.m` | Absorption and reduced scattering (1/mm) of skin at lam (nm). |
| `run_example.m` | Example that draws the figure above |
| `test_tool.m` | Checks; prints PASS |
| `haemoglobin.csv` | Absorption of blood and water (published table) |

## Functions: inputs and outputs

```text
lut = build_lut(mua,musp,rho,n)
   Reflectance table on a grid of absorption and reduced scattering (1/mm).
      lut.mua, lut.musp grid vectors; lut.R(i,j) reflectance at mua(i), musp(j)
      Replace lut.R by your own Monte Carlo or phantom table of the same layout to use
      the real response of a probe; the other functions do not change.

R = dipole_reflectance(rho,mua,musp,n)
   Diffuse reflectance (1/mm^2) at distance rho from a pencil beam.
      rho (mm), mua absorption, musp reduced scattering (1/mm), n tissue index (air outside)
      Diffusion dipole of Farrell, Patterson and Wilson, Med. Phys. 19, 879 (1992).

m = fit_lut(lut,deg)
   Smooth polynomial through a table: log10(R) in sqrt(mua) and log10(musp).
      deg  total degree (default 8, 45 coefficients; use a lower one for small tables). Entries with R <= 0 are ignored.
      m.c coefficients, m.err largest relative error of the fit over the table

[p,Rfit,se] = fit_spectrum(lam,R,m,p0)
   Blood, oxygenation, melanin and scattering from a reflectance spectrum.
      lam (nm), R measured reflectance (same units as the table), m from fit_lut,
      p0 start values, see tissue_optics. Damped least squares on log(R); no toolbox.
      p result, Rfit fitted spectrum, se standard errors from the residual

P = lut_terms(m,mua,musp)
   Polynomial terms at the points (mua,musp), one row per point.

[mua,musp] = tissue_optics(lam,p)
   Absorption and reduced scattering (1/mm) of skin at lam (nm).
      p = [blood fraction, oxygen saturation, melanosome fraction, a (1/mm at 500 nm), b]
      All pigments are treated as mixed evenly in the probed volume.
```

## Checks

`test_tool.m` checks: The dipole formula integrated over the surface equals the closed formula for total reflectance; the polynomial follows the table within 1 %, also between grid points; the fit recovers known values from noise-free data.

## Limits

Diffusion theory needs a distance of more than about one transport mean free path and scattering stronger than absorption; strong absorption below 450 nm is outside this range. All pigments are assumed to be evenly mixed. `haemoglobin.csv` holds the published absorption table of whole blood and water compiled by S. Prahl and S. L. Jacques (omlc.org); please keep this credit.

## Origin

- Author: G. Alagappan
- Original codes: 2025-06-10 to 2026-04-26
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2025-06-10 to 2026-04-26; rewritten or packaged in December 2026.

The first scripts on this task were by colleagues. This tool was written anew and contains none of their files.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- Z. Y. Xu, S. A. Low, R. Anjana, M. Olivo, and G. Alagappan, "In-silico models of Skin – A Review", Nature Computational Science (to be submitted).

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
