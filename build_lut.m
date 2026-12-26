function lut = build_lut(mua,musp,rho,n)
%BUILD_LUT  Reflectance table on a grid of absorption and reduced scattering (1/mm).
%   lut.mua, lut.musp grid vectors; lut.R(i,j) reflectance at mua(i), musp(j)
%   Replace lut.R by your own Monte Carlo or phantom table of the same layout to use
%   the real response of a probe; the other functions do not change.
[A,S] = ndgrid(mua,musp); lut = struct('mua',mua(:).','musp',musp(:).','rho',rho,'R',dipole_reflectance(rho,A,S,n));
end
