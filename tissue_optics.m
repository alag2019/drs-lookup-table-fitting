function [mua,musp] = tissue_optics(lam,p)
%TISSUE_OPTICS  Absorption and reduced scattering (1/mm) of skin at lam (nm).
%   p = [blood fraction, oxygen saturation, melanosome fraction, a (1/mm at 500 nm), b]
%   All pigments are treated as mixed evenly in the probed volume.
persistent T
if isempty(T), T = readmatrix(fullfile(fileparts(mfilename('fullpath')),'haemoglobin.csv'),'NumHeaderLines',2); end
oxy = interp1(T(:,1),T(:,2),lam)/10; deoxy = interp1(T(:,1),T(:,3),lam)/10; mel = 6.6e10*lam.^-3.33;
mua = p(1)*(p(2)*oxy+(1-p(2))*deoxy)+p(3)*mel; musp = p(4)*(lam/500).^-p(5);
end
