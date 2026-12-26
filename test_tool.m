% The dipole integrated over the surface must give the closed-form total reflectance.
n = 1.4; mua = 0.05; ms = 2; r = logspace(-4,2.2,40000); I = trapz(r,2*pi*r.*dipole_reflectance(r,mua,ms,n));
ri = -1.440/n^2+0.710/n+0.668+0.0636*n; A = (1+ri)/(1-ri); ap = ms/(mua+ms); q = sqrt(3*(1-ap)); Rt = ap/2*(1+exp(-4/3*A*q))*exp(-q);
assert(abs(I/Rt-1) < 1e-3,'total reflectance');
lut = build_lut(logspace(-2.7,0.7,45),linspace(0.5,8,40),1,n); m = fit_lut(lut); assert(m.err < 0.01,'table fit');
R = 10.^(lut_terms(m,0.123,3.21)*m.c); assert(abs(R/dipole_reflectance(1,0.123,3.21,n)-1) < 0.01,'between grid points');
lam = (450:5:800).'; t = [0.02 0.6 0.006 3 1.5]; [a,s] = tissue_optics(lam,t); y = 10.^(lut_terms(m,a,s)*m.c);
[p,Rf] = fit_spectrum(lam,y,m,[0.05 0.4 0.002 4 1]); assert(all(abs(p./t-1) < 1e-3) && max(abs(Rf./y-1)) < 1e-6,'recovers the input');
disp('PASS drs-lookup-table-fitting');
