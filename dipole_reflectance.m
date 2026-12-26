function R = dipole_reflectance(rho,mua,musp,n)
%DIPOLE_REFLECTANCE  Diffuse reflectance (1/mm^2) at distance rho from a pencil beam.
%   rho (mm), mua absorption, musp reduced scattering (1/mm), n tissue index (air outside)
%   Diffusion dipole of Farrell, Patterson and Wilson, Med. Phys. 19, 879 (1992).
ri = -1.440/n^2+0.710/n+0.668+0.0636*n; A = (1+ri)/(1-ri); mt = mua+musp; D = 1./(3*mt); me = sqrt(3*mua.*mt);
z0 = 1./mt; zb = 2*A*D; r1 = sqrt(z0.^2+rho.^2); r2 = sqrt((z0+2*zb).^2+rho.^2);
R = musp./mt/(4*pi).*(z0.*(me+1./r1).*exp(-me.*r1)./r1.^2+(z0+2*zb).*(me+1./r2).*exp(-me.*r2)./r2.^2);
end
