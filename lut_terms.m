function P = lut_terms(m,mua,musp)
%LUT_TERMS  Polynomial terms at the points (mua,musp), one row per point.
x = 2*(sqrt(mua(:))-m.lim(1,1))/diff(m.lim(1,:))-1; y = 2*(log10(musp(:))-m.lim(2,1))/diff(m.lim(2,:))-1; P = [];
for s = 0:m.deg, for j = 0:s, P = [P x.^(s-j).*y.^j]; end, end %#ok<AGROW>
end
