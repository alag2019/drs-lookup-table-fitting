function m = fit_lut(lut,deg)
%FIT_LUT  Smooth polynomial through a table: log10(R) in sqrt(mua) and log10(musp).
%   deg  total degree (default 8, 45 coefficients; use a lower one for small tables). Entries with R <= 0 are ignored.
%   m.c coefficients, m.err largest relative error of the fit over the table
if nargin < 2, deg = 8; end
[A,S] = ndgrid(lut.mua,lut.musp); k = lut.R > 0 & isfinite(lut.R); m.deg = deg;
m.lim = [min(sqrt(lut.mua)) max(sqrt(lut.mua)); min(log10(lut.musp)) max(log10(lut.musp))]; m.c = 0;
P = lut_terms(m,A(k),S(k)); m.c = P\log10(lut.R(k)); m.err = max(abs(10.^(P*m.c)./lut.R(k)-1));
end
