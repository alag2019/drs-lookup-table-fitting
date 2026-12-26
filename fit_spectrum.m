function [p,Rfit,se] = fit_spectrum(lam,R,m,p0)
%FIT_SPECTRUM  Blood, oxygenation, melanin and scattering from a reflectance spectrum.
%   lam (nm), R measured reflectance (same units as the table), m from fit_lut,
%   p0 start values, see tissue_optics. Damped least squares on log(R); no toolbox.
%   p result, Rfit fitted spectrum, se standard errors from the residual
if nargin < 4, p0 = [0.02 0.6 0.003 3 1.2]; end
lo = [1e-5 1e-3 1e-7 0.3 0]; hi = [0.3 0.999 0.1 10 4]; lam = lam(:); R = R(:);
g = @(u) lo+(hi-lo)./(1+exp(-u)); u = -log((hi-lo)./(min(max(p0,lo+1e-9),hi-1e-9)-lo)-1);
f = @(u) model(lam,m,g(u))-log(R); r = f(u); L = 1e-2;
for it = 1:300
    J = zeros(numel(R),5); for k = 1:5, v = u; v(k) = v(k)+1e-5; J(:,k) = (f(v)-r)/1e-5; end
    d = -((J.'*J+L*diag(diag(J.'*J)+1e-12))\(J.'*r)).'; rn = f(u+d);
    if sum(rn.^2) < sum(r.^2), u = u+d; done = norm(d) < 1e-8; r = rn; L = L/5; if done, break, end
    else, L = 4*L; if L > 1e10, break, end, end
end
p = g(u); Rfit = R.*exp(r); J = zeros(numel(R),5);
for k = 1:5, h = 1e-5*max(p(k),1e-3); q = p; q(k) = q(k)+h; J(:,k) = (model(lam,m,q)-model(lam,m,p))/h; end
se = sqrt(diag(pinv(J.'*J)).'*sum(r.^2)/max(numel(R)-5,1));
end
function y = model(lam,m,p)
[a,s] = tissue_optics(lam,p); y = log(10)*(lut_terms(m,a,s)*m.c);
end
